.class final Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;
.super Landroid/net/http/internal/com/google/protobuf/CodedInputStream;
.source "CodedInputStream.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/http/internal/com/google/protobuf/CodedInputStream;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "UnsafeDirectNioDecoder"
.end annotation


# instance fields
.field private final blacklist address:J

.field private final blacklist buffer:Ljava/nio/ByteBuffer;

.field private blacklist bufferSizeAfterLimit:I

.field private blacklist currentLimit:I

.field private blacklist enableAliasing:Z

.field private final blacklist immutable:Z

.field private blacklist lastTag:I

.field private blacklist limit:J

.field private blacklist pos:J

.field private blacklist startPos:J


# direct methods
.method private constructor blacklist <init>(Ljava/nio/ByteBuffer;Z)V
    .registers 7
    .param p1, "buffer"    # Ljava/nio/ByteBuffer;
    .param p2, "immutable"    # Z

    .line 1324
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream;-><init>(Landroid/net/http/internal/com/google/protobuf/CodedInputStream-IA;)V

    .line 1318
    const v0, 0x7fffffff

    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->currentLimit:I

    .line 1326
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object v0

    iput-object v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->buffer:Ljava/nio/ByteBuffer;

    .line 1327
    invoke-static {p1}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->addressOffset(Ljava/nio/ByteBuffer;)J

    move-result-wide v0

    iput-wide v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->address:J

    .line 1328
    iget-wide v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->address:J

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->limit()I

    move-result v2

    int-to-long v2, v2

    add-long/2addr v0, v2

    iput-wide v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->limit:J

    .line 1329
    iget-wide v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->address:J

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result v2

    int-to-long v2, v2

    add-long/2addr v0, v2

    iput-wide v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->pos:J

    .line 1330
    iget-wide v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->pos:J

    iput-wide v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->startPos:J

    .line 1331
    iput-boolean p2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->immutable:Z

    .line 1332
    return-void
.end method

.method synthetic constructor blacklist <init>(Ljava/nio/ByteBuffer;ZLandroid/net/http/internal/com/google/protobuf/CodedInputStream-IA;)V
    .registers 4

    invoke-direct {p0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;-><init>(Ljava/nio/ByteBuffer;Z)V

    return-void
.end method

.method private blacklist bufferPos(J)I
    .registers 5
    .param p1, "pos"    # J

    .line 1986
    iget-wide v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->address:J

    sub-long v0, p1, v0

    long-to-int v0, v0

    return v0
.end method

.method static blacklist isSupported()Z
    .registers 1

    .line 1321
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->hasUnsafeByteBufferOperations()Z

    move-result v0

    return v0
.end method

.method private blacklist recomputeBufferSizeAfterLimit()V
    .registers 6

    .line 1970
    iget-wide v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->limit:J

    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->bufferSizeAfterLimit:I

    int-to-long v2, v2

    add-long/2addr v0, v2

    iput-wide v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->limit:J

    .line 1971
    iget-wide v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->limit:J

    iget-wide v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->startPos:J

    sub-long/2addr v0, v2

    long-to-int v0, v0

    .line 1972
    .local v0, "bufferEnd":I
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->currentLimit:I

    if-le v0, v1, :cond_21

    .line 1974
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->currentLimit:I

    sub-int v1, v0, v1

    iput v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->bufferSizeAfterLimit:I

    .line 1975
    iget-wide v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->limit:J

    iget v3, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->bufferSizeAfterLimit:I

    int-to-long v3, v3

    sub-long/2addr v1, v3

    iput-wide v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->limit:J

    goto :goto_24

    .line 1977
    :cond_21
    const/4 v1, 0x0

    iput v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->bufferSizeAfterLimit:I

    .line 1979
    :goto_24
    return-void
.end method

.method private blacklist remaining()I
    .registers 5

    .line 1982
    iget-wide v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->limit:J

    iget-wide v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->pos:J

    sub-long/2addr v0, v2

    long-to-int v0, v0

    return v0
.end method

.method private blacklist skipRawVarint()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1731
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->remaining()I

    move-result v0

    const/16 v1, 0xa

    if-lt v0, v1, :cond_c

    .line 1732
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->skipRawVarintFastPath()V

    goto :goto_f

    .line 1734
    :cond_c
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->skipRawVarintSlowPath()V

    .line 1736
    :goto_f
    return-void
.end method

.method private blacklist skipRawVarintFastPath()V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1739
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1
    const/16 v1, 0xa

    if-ge v0, v1, :cond_16

    .line 1740
    iget-wide v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->pos:J

    const-wide/16 v3, 0x1

    add-long/2addr v3, v1

    iput-wide v3, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->pos:J

    invoke-static {v1, v2}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getByte(J)B

    move-result v1

    if-ltz v1, :cond_13

    .line 1741
    return-void

    .line 1739
    :cond_13
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 1744
    .end local v0    # "i":I
    :cond_16
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->malformedVarint()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    throw v0
.end method

.method private blacklist skipRawVarintSlowPath()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1748
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1
    const/16 v1, 0xa

    if-ge v0, v1, :cond_f

    .line 1749
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->readRawByte()B

    move-result v1

    if-ltz v1, :cond_c

    .line 1750
    return-void

    .line 1748
    :cond_c
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 1753
    .end local v0    # "i":I
    :cond_f
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->malformedVarint()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    throw v0
.end method

.method private blacklist slice(JJ)Ljava/nio/ByteBuffer;
    .registers 10
    .param p1, "begin"    # J
    .param p3, "end"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1990
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    .line 1991
    .local v0, "prevPos":I
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->limit()I

    move-result v1

    .line 1994
    .local v1, "prevLimit":I
    iget-object v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->buffer:Ljava/nio/ByteBuffer;

    .line 1996
    .local v2, "asBuffer":Ljava/nio/Buffer;
    :try_start_e
    invoke-direct {p0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->bufferPos(J)I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/nio/Buffer;->position(I)Ljava/nio/Buffer;

    .line 1997
    invoke-direct {p0, p3, p4}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->bufferPos(J)I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/nio/Buffer;->limit(I)Ljava/nio/Buffer;

    .line 1998
    iget-object v3, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->buffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->slice()Ljava/nio/ByteBuffer;

    move-result-object v3
    :try_end_22
    .catch Ljava/lang/IllegalArgumentException; {:try_start_e .. :try_end_22} :catch_2b
    .catchall {:try_start_e .. :try_end_22} :catchall_29

    .line 2004
    invoke-virtual {v2, v0}, Ljava/nio/Buffer;->position(I)Ljava/nio/Buffer;

    .line 2005
    invoke-virtual {v2, v1}, Ljava/nio/Buffer;->limit(I)Ljava/nio/Buffer;

    .line 1998
    return-object v3

    .line 2004
    :catchall_29
    move-exception v3

    goto :goto_35

    .line 1999
    :catch_2b
    move-exception v3

    .line 2000
    .local v3, "e":Ljava/lang/IllegalArgumentException;
    :try_start_2c
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->truncatedMessage()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v4

    .line 2001
    .local v4, "ex":Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
    invoke-virtual {v4, v3}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->initCause(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    .line 2002
    nop

    .end local v0    # "prevPos":I
    .end local v1    # "prevLimit":I
    .end local v2    # "asBuffer":Ljava/nio/Buffer;
    .end local p0    # "this":Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;
    .end local p1    # "begin":J
    .end local p3    # "end":J
    throw v4
    :try_end_35
    .catchall {:try_start_2c .. :try_end_35} :catchall_29

    .line 2004
    .end local v3    # "e":Ljava/lang/IllegalArgumentException;
    .end local v4    # "ex":Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
    .restart local v0    # "prevPos":I
    .restart local v1    # "prevLimit":I
    .restart local v2    # "asBuffer":Ljava/nio/Buffer;
    .restart local p0    # "this":Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;
    .restart local p1    # "begin":J
    .restart local p3    # "end":J
    :goto_35
    invoke-virtual {v2, v0}, Ljava/nio/Buffer;->position(I)Ljava/nio/Buffer;

    .line 2005
    invoke-virtual {v2, v1}, Ljava/nio/Buffer;->limit(I)Ljava/nio/Buffer;

    .line 2006
    throw v3
.end method


# virtual methods
.method public blacklist checkLastTagWas(I)V
    .registers 3
    .param p1, "value"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 1352
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->lastTag:I

    if-ne v0, p1, :cond_5

    .line 1355
    return-void

    .line 1353
    :cond_5
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->invalidEndTag()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    throw v0
.end method

.method public blacklist enableAliasing(Z)V
    .registers 2
    .param p1, "enabled"    # Z

    .line 1877
    iput-boolean p1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->enableAliasing:Z

    .line 1878
    return-void
.end method

.method public blacklist getBytesUntilLimit()I
    .registers 3

    .line 1910
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->currentLimit:I

    const v1, 0x7fffffff

    if-ne v0, v1, :cond_9

    .line 1911
    const/4 v0, -0x1

    return v0

    .line 1914
    :cond_9
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->currentLimit:I

    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->getTotalBytesRead()I

    move-result v1

    sub-int/2addr v0, v1

    return v0
.end method

.method public blacklist getLastTag()I
    .registers 2

    .line 1359
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->lastTag:I

    return v0
.end method

.method public blacklist getTotalBytesRead()I
    .registers 5

    .line 1924
    iget-wide v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->pos:J

    iget-wide v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->startPos:J

    sub-long/2addr v0, v2

    long-to-int v0, v0

    return v0
.end method

.method public blacklist isAtEnd()Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1919
    iget-wide v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->pos:J

    iget-wide v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->limit:J

    cmp-long v0, v0, v2

    if-nez v0, :cond_a

    const/4 v0, 0x1

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    :goto_b
    return v0
.end method

.method public blacklist popLimit(I)V
    .registers 2
    .param p1, "oldLimit"    # I

    .line 1904
    iput p1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->currentLimit:I

    .line 1905
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->recomputeBufferSizeAfterLimit()V

    .line 1906
    return-void
.end method

.method public blacklist pushLimit(I)I
    .registers 4
    .param p1, "byteLimit"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 1887
    if-ltz p1, :cond_16

    .line 1890
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->getTotalBytesRead()I

    move-result v0

    add-int/2addr p1, v0

    .line 1891
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->currentLimit:I

    .line 1892
    .local v0, "oldLimit":I
    if-gt p1, v0, :cond_11

    .line 1895
    iput p1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->currentLimit:I

    .line 1897
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->recomputeBufferSizeAfterLimit()V

    .line 1899
    return v0

    .line 1893
    :cond_11
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->truncatedMessage()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v1

    throw v1

    .line 1888
    .end local v0    # "oldLimit":I
    :cond_16
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->negativeSize()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    throw v0
.end method

.method public blacklist readBool()Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1481
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->readRawVarint64()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_c

    const/4 v0, 0x1

    goto :goto_d

    :cond_c
    const/4 v0, 0x0

    :goto_d
    return v0
.end method

.method public blacklist readByteArray()[B
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1623
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->readRawVarint32()I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->readRawBytes(I)[B

    move-result-object v0

    return-object v0
.end method

.method public blacklist readByteBuffer()Ljava/nio/ByteBuffer;
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1628
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->readRawVarint32()I

    move-result v0

    .line 1629
    .local v0, "size":I
    if-lez v0, :cond_3a

    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->remaining()I

    move-result v1

    if-gt v0, v1, :cond_3a

    .line 1633
    iget-boolean v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->immutable:Z

    if-nez v1, :cond_25

    iget-boolean v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->enableAliasing:Z

    if-eqz v1, :cond_25

    .line 1634
    iget-wide v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->pos:J

    iget-wide v3, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->pos:J

    int-to-long v5, v0

    add-long/2addr v3, v5

    invoke-direct {p0, v1, v2, v3, v4}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->slice(JJ)Ljava/nio/ByteBuffer;

    move-result-object v1

    .line 1635
    .local v1, "result":Ljava/nio/ByteBuffer;
    iget-wide v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->pos:J

    int-to-long v4, v0

    add-long/2addr v2, v4

    iput-wide v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->pos:J

    .line 1636
    return-object v1

    .line 1639
    .end local v1    # "result":Ljava/nio/ByteBuffer;
    :cond_25
    new-array v6, v0, [B

    .line 1640
    .local v6, "bytes":[B
    iget-wide v4, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->pos:J

    const-wide/16 v7, 0x0

    int-to-long v9, v0

    invoke-static/range {v4 .. v10}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->copyMemory(J[BJJ)V

    .line 1641
    iget-wide v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->pos:J

    int-to-long v3, v0

    add-long/2addr v1, v3

    iput-wide v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->pos:J

    .line 1642
    invoke-static {v6}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v1

    return-object v1

    .line 1647
    .end local v6    # "bytes":[B
    :cond_3a
    if-nez v0, :cond_3f

    .line 1648
    sget-object v1, Landroid/net/http/internal/com/google/protobuf/Internal;->EMPTY_BYTE_BUFFER:Ljava/nio/ByteBuffer;

    return-object v1

    .line 1650
    :cond_3f
    if-gez v0, :cond_46

    .line 1651
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->negativeSize()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v1

    throw v1

    .line 1653
    :cond_46
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->truncatedMessage()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v1

    throw v1
.end method

.method public blacklist readBytes()Landroid/net/http/internal/com/google/protobuf/ByteString;
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1597
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->readRawVarint32()I

    move-result v0

    .line 1598
    .local v0, "size":I
    if-lez v0, :cond_3e

    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->remaining()I

    move-result v1

    if-gt v0, v1, :cond_3e

    .line 1599
    iget-boolean v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->immutable:Z

    if-eqz v1, :cond_29

    iget-boolean v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->enableAliasing:Z

    if-eqz v1, :cond_29

    .line 1600
    iget-wide v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->pos:J

    iget-wide v3, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->pos:J

    int-to-long v5, v0

    add-long/2addr v3, v5

    invoke-direct {p0, v1, v2, v3, v4}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->slice(JJ)Ljava/nio/ByteBuffer;

    move-result-object v1

    .line 1601
    .local v1, "result":Ljava/nio/ByteBuffer;
    iget-wide v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->pos:J

    int-to-long v4, v0

    add-long/2addr v2, v4

    iput-wide v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->pos:J

    .line 1602
    invoke-static {v1}, Landroid/net/http/internal/com/google/protobuf/ByteString;->wrap(Ljava/nio/ByteBuffer;)Landroid/net/http/internal/com/google/protobuf/ByteString;

    move-result-object v2

    return-object v2

    .line 1605
    .end local v1    # "result":Ljava/nio/ByteBuffer;
    :cond_29
    new-array v5, v0, [B

    .line 1606
    .local v5, "bytes":[B
    iget-wide v3, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->pos:J

    const-wide/16 v6, 0x0

    int-to-long v8, v0

    invoke-static/range {v3 .. v9}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->copyMemory(J[BJJ)V

    .line 1607
    iget-wide v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->pos:J

    int-to-long v3, v0

    add-long/2addr v1, v3

    iput-wide v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->pos:J

    .line 1608
    invoke-static {v5}, Landroid/net/http/internal/com/google/protobuf/ByteString;->wrap([B)Landroid/net/http/internal/com/google/protobuf/ByteString;

    move-result-object v1

    return-object v1

    .line 1612
    .end local v5    # "bytes":[B
    :cond_3e
    if-nez v0, :cond_43

    .line 1613
    sget-object v1, Landroid/net/http/internal/com/google/protobuf/ByteString;->EMPTY:Landroid/net/http/internal/com/google/protobuf/ByteString;

    return-object v1

    .line 1615
    :cond_43
    if-gez v0, :cond_4a

    .line 1616
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->negativeSize()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v1

    throw v1

    .line 1618
    :cond_4a
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->truncatedMessage()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v1

    throw v1
.end method

.method public blacklist readDouble()D
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1446
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->readRawLittleEndian64()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Double;->longBitsToDouble(J)D

    move-result-wide v0

    return-wide v0
.end method

.method public blacklist readEnum()I
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1663
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->readRawVarint32()I

    move-result v0

    return v0
.end method

.method public blacklist readFixed32()I
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1476
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->readRawLittleEndian32()I

    move-result v0

    return v0
.end method

.method public blacklist readFixed64()J
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1471
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->readRawLittleEndian64()J

    move-result-wide v0

    return-wide v0
.end method

.method public blacklist readFloat()F
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1451
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->readRawLittleEndian32()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v0

    return v0
.end method

.method public blacklist readGroup(ILandroid/net/http/internal/com/google/protobuf/Parser;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/MessageLite;
    .registers 6
    .param p1, "fieldNumber"    # I
    .param p3, "extensionRegistry"    # Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Landroid/net/http/internal/com/google/protobuf/MessageLite;",
            ">(I",
            "Landroid/net/http/internal/com/google/protobuf/Parser<",
            "TT;>;",
            "Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;",
            ")TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1546
    .local p2, "parser":Landroid/net/http/internal/com/google/protobuf/Parser;, "Landroid/net/http/internal/com/google/protobuf/Parser<TT;>;"
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->checkRecursionLimit()V

    .line 1547
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->groupDepth:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->groupDepth:I

    .line 1548
    invoke-interface {p2, p0, p3}, Landroid/net/http/internal/com/google/protobuf/Parser;->parsePartialFrom(Landroid/net/http/internal/com/google/protobuf/CodedInputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/MessageLite;

    .line 1549
    .local v0, "result":Landroid/net/http/internal/com/google/protobuf/MessageLite;, "TT;"
    const/4 v1, 0x4

    invoke-static {p1, v1}, Landroid/net/http/internal/com/google/protobuf/WireFormat;->makeTag(II)I

    move-result v1

    invoke-virtual {p0, v1}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->checkLastTagWas(I)V

    .line 1550
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->groupDepth:I

    add-int/lit8 v1, v1, -0x1

    iput v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->groupDepth:I

    .line 1551
    return-object v0
.end method

.method public blacklist readGroup(ILandroid/net/http/internal/com/google/protobuf/MessageLite$Builder;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)V
    .registers 5
    .param p1, "fieldNumber"    # I
    .param p2, "builder"    # Landroid/net/http/internal/com/google/protobuf/MessageLite$Builder;
    .param p3, "extensionRegistry"    # Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1533
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->checkRecursionLimit()V

    .line 1534
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->groupDepth:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->groupDepth:I

    .line 1535
    invoke-interface {p2, p0, p3}, Landroid/net/http/internal/com/google/protobuf/MessageLite$Builder;->mergeFrom(Landroid/net/http/internal/com/google/protobuf/CodedInputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/MessageLite$Builder;

    .line 1536
    const/4 v0, 0x4

    invoke-static {p1, v0}, Landroid/net/http/internal/com/google/protobuf/WireFormat;->makeTag(II)I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->checkLastTagWas(I)V

    .line 1537
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->groupDepth:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->groupDepth:I

    .line 1538
    return-void
.end method

.method public blacklist readInt32()I
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1466
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->readRawVarint32()I

    move-result v0

    return v0
.end method

.method public blacklist readInt64()J
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1461
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->readRawVarint64()J

    move-result-wide v0

    return-wide v0
.end method

.method public blacklist readMessage(Landroid/net/http/internal/com/google/protobuf/Parser;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/MessageLite;
    .registers 7
    .param p2, "extensionRegistry"    # Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Landroid/net/http/internal/com/google/protobuf/MessageLite;",
            ">(",
            "Landroid/net/http/internal/com/google/protobuf/Parser<",
            "TT;>;",
            "Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;",
            ")TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1581
    .local p1, "parser":Landroid/net/http/internal/com/google/protobuf/Parser;, "Landroid/net/http/internal/com/google/protobuf/Parser<TT;>;"
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->readRawVarint32()I

    move-result v0

    .line 1582
    .local v0, "length":I
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->checkRecursionLimit()V

    .line 1583
    invoke-virtual {p0, v0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->pushLimit(I)I

    move-result v1

    .line 1584
    .local v1, "oldLimit":I
    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->messageDepth:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->messageDepth:I

    .line 1585
    invoke-interface {p1, p0, p2}, Landroid/net/http/internal/com/google/protobuf/Parser;->parsePartialFrom(Landroid/net/http/internal/com/google/protobuf/CodedInputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/http/internal/com/google/protobuf/MessageLite;

    .line 1586
    .local v2, "result":Landroid/net/http/internal/com/google/protobuf/MessageLite;, "TT;"
    const/4 v3, 0x0

    invoke-virtual {p0, v3}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->checkLastTagWas(I)V

    .line 1587
    iget v3, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->messageDepth:I

    add-int/lit8 v3, v3, -0x1

    iput v3, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->messageDepth:I

    .line 1588
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->getBytesUntilLimit()I

    move-result v3

    if-nez v3, :cond_2b

    .line 1591
    invoke-virtual {p0, v1}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->popLimit(I)V

    .line 1592
    return-object v2

    .line 1589
    :cond_2b
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->truncatedMessage()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v3

    throw v3
.end method

.method public blacklist readMessage(Landroid/net/http/internal/com/google/protobuf/MessageLite$Builder;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)V
    .registers 6
    .param p1, "builder"    # Landroid/net/http/internal/com/google/protobuf/MessageLite$Builder;
    .param p2, "extensionRegistry"    # Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1565
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->readRawVarint32()I

    move-result v0

    .line 1566
    .local v0, "length":I
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->checkRecursionLimit()V

    .line 1567
    invoke-virtual {p0, v0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->pushLimit(I)I

    move-result v1

    .line 1568
    .local v1, "oldLimit":I
    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->messageDepth:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->messageDepth:I

    .line 1569
    invoke-interface {p1, p0, p2}, Landroid/net/http/internal/com/google/protobuf/MessageLite$Builder;->mergeFrom(Landroid/net/http/internal/com/google/protobuf/CodedInputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/MessageLite$Builder;

    .line 1570
    const/4 v2, 0x0

    invoke-virtual {p0, v2}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->checkLastTagWas(I)V

    .line 1571
    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->messageDepth:I

    add-int/lit8 v2, v2, -0x1

    iput v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->messageDepth:I

    .line 1572
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->getBytesUntilLimit()I

    move-result v2

    if-nez v2, :cond_28

    .line 1575
    invoke-virtual {p0, v1}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->popLimit(I)V

    .line 1576
    return-void

    .line 1573
    :cond_28
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->truncatedMessage()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v2

    throw v2
.end method

.method public blacklist readRawByte()B
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1929
    iget-wide v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->pos:J

    iget-wide v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->limit:J

    cmp-long v0, v0, v2

    if-eqz v0, :cond_14

    .line 1932
    iget-wide v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->pos:J

    const-wide/16 v2, 0x1

    add-long/2addr v2, v0

    iput-wide v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->pos:J

    invoke-static {v0, v1}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getByte(J)B

    move-result v0

    return v0

    .line 1930
    :cond_14
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->truncatedMessage()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    throw v0
.end method

.method public blacklist readRawBytes(I)[B
    .registers 9
    .param p1, "length"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1937
    if-ltz p1, :cond_1e

    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->remaining()I

    move-result v0

    if-gt p1, v0, :cond_1e

    .line 1938
    new-array v0, p1, [B

    .line 1939
    .local v0, "bytes":[B
    iget-wide v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->pos:J

    iget-wide v3, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->pos:J

    int-to-long v5, p1

    add-long/2addr v3, v5

    invoke-direct {p0, v1, v2, v3, v4}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->slice(JJ)Ljava/nio/ByteBuffer;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 1940
    iget-wide v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->pos:J

    int-to-long v3, p1

    add-long/2addr v1, v3

    iput-wide v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->pos:J

    .line 1941
    return-object v0

    .line 1944
    .end local v0    # "bytes":[B
    :cond_1e
    if-gtz p1, :cond_2a

    .line 1945
    if-nez p1, :cond_25

    .line 1946
    sget-object v0, Landroid/net/http/internal/com/google/protobuf/Internal;->EMPTY_BYTE_ARRAY:[B

    return-object v0

    .line 1948
    :cond_25
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->negativeSize()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    throw v0

    .line 1952
    :cond_2a
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->truncatedMessage()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    throw v0
.end method

.method public blacklist readRawLittleEndian32()I
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1843
    iget-wide v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->pos:J

    .line 1845
    .local v0, "tempPos":J
    iget-wide v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->limit:J

    sub-long/2addr v2, v0

    const-wide/16 v4, 0x4

    cmp-long v2, v2, v4

    if-ltz v2, :cond_39

    .line 1849
    add-long/2addr v4, v0

    iput-wide v4, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->pos:J

    .line 1850
    invoke-static {v0, v1}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getByte(J)B

    move-result v2

    and-int/lit16 v2, v2, 0xff

    const-wide/16 v3, 0x1

    add-long/2addr v3, v0

    .line 1851
    invoke-static {v3, v4}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getByte(J)B

    move-result v3

    and-int/lit16 v3, v3, 0xff

    shl-int/lit8 v3, v3, 0x8

    or-int/2addr v2, v3

    const-wide/16 v3, 0x2

    add-long/2addr v3, v0

    .line 1852
    invoke-static {v3, v4}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getByte(J)B

    move-result v3

    and-int/lit16 v3, v3, 0xff

    shl-int/lit8 v3, v3, 0x10

    or-int/2addr v2, v3

    const-wide/16 v3, 0x3

    add-long/2addr v3, v0

    .line 1853
    invoke-static {v3, v4}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getByte(J)B

    move-result v3

    and-int/lit16 v3, v3, 0xff

    shl-int/lit8 v3, v3, 0x18

    or-int/2addr v2, v3

    .line 1850
    return v2

    .line 1846
    :cond_39
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->truncatedMessage()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v2

    throw v2
.end method

.method public blacklist readRawLittleEndian64()J
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1858
    iget-wide v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->pos:J

    .line 1860
    .local v0, "tempPos":J
    iget-wide v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->limit:J

    sub-long/2addr v2, v0

    const-wide/16 v4, 0x8

    cmp-long v2, v2, v4

    if-ltz v2, :cond_72

    .line 1864
    add-long/2addr v4, v0

    iput-wide v4, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->pos:J

    .line 1865
    invoke-static {v0, v1}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getByte(J)B

    move-result v2

    int-to-long v2, v2

    const-wide/16 v4, 0xff

    and-long/2addr v2, v4

    const-wide/16 v6, 0x1

    add-long/2addr v6, v0

    .line 1866
    invoke-static {v6, v7}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getByte(J)B

    move-result v6

    int-to-long v6, v6

    and-long/2addr v6, v4

    const/16 v8, 0x8

    shl-long/2addr v6, v8

    or-long/2addr v2, v6

    const-wide/16 v6, 0x2

    add-long/2addr v6, v0

    .line 1867
    invoke-static {v6, v7}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getByte(J)B

    move-result v6

    int-to-long v6, v6

    and-long/2addr v6, v4

    const/16 v8, 0x10

    shl-long/2addr v6, v8

    or-long/2addr v2, v6

    const-wide/16 v6, 0x3

    add-long/2addr v6, v0

    .line 1868
    invoke-static {v6, v7}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getByte(J)B

    move-result v6

    int-to-long v6, v6

    and-long/2addr v6, v4

    const/16 v8, 0x18

    shl-long/2addr v6, v8

    or-long/2addr v2, v6

    const-wide/16 v6, 0x4

    add-long/2addr v6, v0

    .line 1869
    invoke-static {v6, v7}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getByte(J)B

    move-result v6

    int-to-long v6, v6

    and-long/2addr v6, v4

    const/16 v8, 0x20

    shl-long/2addr v6, v8

    or-long/2addr v2, v6

    const-wide/16 v6, 0x5

    add-long/2addr v6, v0

    .line 1870
    invoke-static {v6, v7}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getByte(J)B

    move-result v6

    int-to-long v6, v6

    and-long/2addr v6, v4

    const/16 v8, 0x28

    shl-long/2addr v6, v8

    or-long/2addr v2, v6

    const-wide/16 v6, 0x6

    add-long/2addr v6, v0

    .line 1871
    invoke-static {v6, v7}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getByte(J)B

    move-result v6

    int-to-long v6, v6

    and-long/2addr v6, v4

    const/16 v8, 0x30

    shl-long/2addr v6, v8

    or-long/2addr v2, v6

    const-wide/16 v6, 0x7

    add-long/2addr v6, v0

    .line 1872
    invoke-static {v6, v7}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getByte(J)B

    move-result v6

    int-to-long v6, v6

    and-long/2addr v4, v6

    const/16 v6, 0x38

    shl-long/2addr v4, v6

    or-long/2addr v2, v4

    .line 1865
    return-wide v2

    .line 1861
    :cond_72
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->truncatedMessage()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v2

    throw v2
.end method

.method public blacklist readRawVarint32()I
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1693
    iget-wide v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->pos:J

    .line 1695
    .local v0, "tempPos":J
    iget-wide v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->limit:J

    cmp-long v2, v2, v0

    if-nez v2, :cond_a

    .line 1696
    goto/16 :goto_8d

    .line 1700
    :cond_a
    const-wide/16 v2, 0x1

    add-long v4, v0, v2

    .end local v0    # "tempPos":J
    .local v4, "tempPos":J
    invoke-static {v0, v1}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getByte(J)B

    move-result v0

    move v1, v0

    .local v1, "x":I
    if-ltz v0, :cond_18

    .line 1701
    iput-wide v4, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->pos:J

    .line 1702
    return v1

    .line 1703
    :cond_18
    iget-wide v6, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->limit:J

    sub-long/2addr v6, v4

    const-wide/16 v8, 0x9

    cmp-long v0, v6, v8

    if-gez v0, :cond_23

    .line 1704
    goto/16 :goto_8d

    .line 1705
    :cond_23
    add-long v6, v4, v2

    .end local v4    # "tempPos":J
    .local v6, "tempPos":J
    invoke-static {v4, v5}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getByte(J)B

    move-result v0

    shl-int/lit8 v0, v0, 0x7

    xor-int/2addr v0, v1

    move v1, v0

    if-gez v0, :cond_33

    .line 1706
    xor-int/lit8 v0, v1, -0x80

    .end local v1    # "x":I
    .local v0, "x":I
    goto/16 :goto_a1

    .line 1707
    .end local v0    # "x":I
    .restart local v1    # "x":I
    :cond_33
    add-long v4, v6, v2

    .end local v6    # "tempPos":J
    .restart local v4    # "tempPos":J
    invoke-static {v6, v7}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getByte(J)B

    move-result v0

    shl-int/lit8 v0, v0, 0xe

    xor-int/2addr v0, v1

    move v1, v0

    if-ltz v0, :cond_44

    .line 1708
    xor-int/lit16 v0, v1, 0x3f80

    move-wide v6, v4

    .end local v1    # "x":I
    .restart local v0    # "x":I
    goto/16 :goto_a1

    .line 1709
    .end local v0    # "x":I
    .restart local v1    # "x":I
    :cond_44
    add-long v6, v4, v2

    .end local v4    # "tempPos":J
    .restart local v6    # "tempPos":J
    invoke-static {v4, v5}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getByte(J)B

    move-result v0

    shl-int/lit8 v0, v0, 0x15

    xor-int/2addr v0, v1

    move v1, v0

    if-gez v0, :cond_55

    .line 1710
    const v0, -0x1fc080

    xor-int/2addr v0, v1

    .end local v1    # "x":I
    .restart local v0    # "x":I
    goto :goto_a1

    .line 1712
    .end local v0    # "x":I
    .restart local v1    # "x":I
    :cond_55
    add-long v4, v6, v2

    .end local v6    # "tempPos":J
    .restart local v4    # "tempPos":J
    invoke-static {v6, v7}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getByte(J)B

    move-result v0

    .line 1713
    .local v0, "y":I
    shl-int/lit8 v6, v0, 0x1c

    xor-int/2addr v1, v6

    .line 1714
    const v6, 0xfe03f80

    xor-int/2addr v1, v6

    .line 1715
    if-gez v0, :cond_9f

    add-long v6, v4, v2

    .line 1716
    .end local v4    # "tempPos":J
    .restart local v6    # "tempPos":J
    invoke-static {v4, v5}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getByte(J)B

    move-result v4

    if-gez v4, :cond_9d

    add-long v4, v6, v2

    .line 1717
    .end local v6    # "tempPos":J
    .restart local v4    # "tempPos":J
    invoke-static {v6, v7}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getByte(J)B

    move-result v6

    if-gez v6, :cond_9a

    add-long v6, v4, v2

    .line 1718
    .end local v4    # "tempPos":J
    .restart local v6    # "tempPos":J
    invoke-static {v4, v5}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getByte(J)B

    move-result v4

    if-gez v4, :cond_98

    add-long v4, v6, v2

    .line 1719
    .end local v6    # "tempPos":J
    .restart local v4    # "tempPos":J
    invoke-static {v6, v7}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getByte(J)B

    move-result v6

    if-gez v6, :cond_95

    add-long v6, v4, v2

    .line 1720
    .end local v4    # "tempPos":J
    .restart local v6    # "tempPos":J
    invoke-static {v4, v5}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getByte(J)B

    move-result v2

    if-gez v2, :cond_93

    .line 1721
    nop

    .line 1727
    .end local v0    # "y":I
    .end local v1    # "x":I
    .end local v6    # "tempPos":J
    :goto_8d
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->readRawVarint64SlowPath()J

    move-result-wide v0

    long-to-int v0, v0

    return v0

    .line 1720
    .restart local v0    # "y":I
    .restart local v1    # "x":I
    .restart local v6    # "tempPos":J
    :cond_93
    move v0, v1

    goto :goto_a1

    .line 1719
    .end local v6    # "tempPos":J
    .restart local v4    # "tempPos":J
    :cond_95
    move v0, v1

    move-wide v6, v4

    goto :goto_a1

    .line 1718
    .end local v4    # "tempPos":J
    .restart local v6    # "tempPos":J
    :cond_98
    move v0, v1

    goto :goto_a1

    .line 1717
    .end local v6    # "tempPos":J
    .restart local v4    # "tempPos":J
    :cond_9a
    move v0, v1

    move-wide v6, v4

    goto :goto_a1

    .line 1716
    .end local v4    # "tempPos":J
    .restart local v6    # "tempPos":J
    :cond_9d
    move v0, v1

    goto :goto_a1

    .line 1715
    .end local v6    # "tempPos":J
    .restart local v4    # "tempPos":J
    :cond_9f
    move v0, v1

    move-wide v6, v4

    .line 1724
    .end local v1    # "x":I
    .end local v4    # "tempPos":J
    .local v0, "x":I
    .restart local v6    # "tempPos":J
    :goto_a1
    iput-wide v6, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->pos:J

    .line 1725
    return v0
.end method

.method public blacklist readRawVarint64()J
    .registers 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1771
    iget-wide v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->pos:J

    .line 1773
    .local v0, "tempPos":J
    iget-wide v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->limit:J

    cmp-long v2, v2, v0

    if-nez v2, :cond_a

    .line 1774
    goto/16 :goto_dd

    .line 1779
    :cond_a
    const-wide/16 v2, 0x1

    add-long v4, v0, v2

    .end local v0    # "tempPos":J
    .local v4, "tempPos":J
    invoke-static {v0, v1}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getByte(J)B

    move-result v0

    move v1, v0

    .local v1, "y":I
    if-ltz v0, :cond_19

    .line 1780
    iput-wide v4, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->pos:J

    .line 1781
    int-to-long v2, v1

    return-wide v2

    .line 1782
    :cond_19
    iget-wide v6, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->limit:J

    sub-long/2addr v6, v4

    const-wide/16 v8, 0x9

    cmp-long v0, v6, v8

    if-gez v0, :cond_24

    .line 1783
    goto/16 :goto_dd

    .line 1784
    :cond_24
    add-long v6, v4, v2

    .end local v4    # "tempPos":J
    .local v6, "tempPos":J
    invoke-static {v4, v5}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getByte(J)B

    move-result v0

    shl-int/lit8 v0, v0, 0x7

    xor-int/2addr v0, v1

    move v1, v0

    if-gez v0, :cond_35

    .line 1785
    xor-int/lit8 v0, v1, -0x80

    int-to-long v2, v0

    .local v2, "x":J
    goto/16 :goto_e6

    .line 1786
    .end local v2    # "x":J
    :cond_35
    add-long v4, v6, v2

    .end local v6    # "tempPos":J
    .restart local v4    # "tempPos":J
    invoke-static {v6, v7}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getByte(J)B

    move-result v0

    shl-int/lit8 v0, v0, 0xe

    xor-int/2addr v0, v1

    move v1, v0

    if-ltz v0, :cond_47

    .line 1787
    xor-int/lit16 v0, v1, 0x3f80

    int-to-long v2, v0

    move-wide v6, v4

    .restart local v2    # "x":J
    goto/16 :goto_e6

    .line 1788
    .end local v2    # "x":J
    :cond_47
    add-long v6, v4, v2

    .end local v4    # "tempPos":J
    .restart local v6    # "tempPos":J
    invoke-static {v4, v5}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getByte(J)B

    move-result v0

    shl-int/lit8 v0, v0, 0x15

    xor-int/2addr v0, v1

    move v1, v0

    if-gez v0, :cond_5a

    .line 1789
    const v0, -0x1fc080

    xor-int/2addr v0, v1

    int-to-long v2, v0

    .restart local v2    # "x":J
    goto/16 :goto_e6

    .line 1790
    .end local v2    # "x":J
    :cond_5a
    int-to-long v4, v1

    add-long v8, v6, v2

    .end local v6    # "tempPos":J
    .local v8, "tempPos":J
    invoke-static {v6, v7}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getByte(J)B

    move-result v0

    int-to-long v6, v0

    const/16 v0, 0x1c

    shl-long/2addr v6, v0

    xor-long/2addr v4, v6

    move-wide v6, v4

    .local v6, "x":J
    const-wide/16 v10, 0x0

    cmp-long v0, v4, v10

    if-ltz v0, :cond_74

    .line 1791
    const-wide/32 v2, 0xfe03f80

    xor-long/2addr v2, v6

    move-wide v6, v8

    .end local v6    # "x":J
    .restart local v2    # "x":J
    goto/16 :goto_e6

    .line 1792
    .end local v2    # "x":J
    .restart local v6    # "x":J
    :cond_74
    add-long v4, v8, v2

    .end local v8    # "tempPos":J
    .restart local v4    # "tempPos":J
    invoke-static {v8, v9}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getByte(J)B

    move-result v0

    int-to-long v8, v0

    const/16 v0, 0x23

    shl-long/2addr v8, v0

    xor-long/2addr v8, v6

    move-wide v6, v8

    cmp-long v0, v8, v10

    if-gez v0, :cond_8c

    .line 1793
    const-wide v2, -0x7f01fc080L

    xor-long/2addr v2, v6

    move-wide v6, v4

    .end local v6    # "x":J
    .restart local v2    # "x":J
    goto :goto_e6

    .line 1794
    .end local v2    # "x":J
    .restart local v6    # "x":J
    :cond_8c
    add-long v8, v4, v2

    .end local v4    # "tempPos":J
    .restart local v8    # "tempPos":J
    invoke-static {v4, v5}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getByte(J)B

    move-result v0

    int-to-long v4, v0

    const/16 v0, 0x2a

    shl-long/2addr v4, v0

    xor-long/2addr v4, v6

    move-wide v6, v4

    cmp-long v0, v4, v10

    if-ltz v0, :cond_a4

    .line 1795
    const-wide v2, 0x3f80fe03f80L

    xor-long/2addr v2, v6

    move-wide v6, v8

    .end local v6    # "x":J
    .restart local v2    # "x":J
    goto :goto_e6

    .line 1796
    .end local v2    # "x":J
    .restart local v6    # "x":J
    :cond_a4
    add-long v4, v8, v2

    .end local v8    # "tempPos":J
    .restart local v4    # "tempPos":J
    invoke-static {v8, v9}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getByte(J)B

    move-result v0

    int-to-long v8, v0

    const/16 v0, 0x31

    shl-long/2addr v8, v0

    xor-long/2addr v8, v6

    move-wide v6, v8

    cmp-long v0, v8, v10

    if-gez v0, :cond_bc

    .line 1797
    const-wide v2, -0x1fc07f01fc080L

    xor-long/2addr v2, v6

    move-wide v6, v4

    .end local v6    # "x":J
    .restart local v2    # "x":J
    goto :goto_e6

    .line 1806
    .end local v2    # "x":J
    .restart local v6    # "x":J
    :cond_bc
    add-long v8, v4, v2

    .end local v4    # "tempPos":J
    .restart local v8    # "tempPos":J
    invoke-static {v4, v5}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getByte(J)B

    move-result v0

    int-to-long v4, v0

    const/16 v0, 0x38

    shl-long/2addr v4, v0

    xor-long/2addr v4, v6

    .line 1807
    .end local v6    # "x":J
    .local v4, "x":J
    const-wide v6, 0xfe03f80fe03f80L

    xor-long/2addr v4, v6

    .line 1816
    cmp-long v0, v4, v10

    if-gez v0, :cond_e4

    .line 1817
    add-long v6, v8, v2

    .end local v8    # "tempPos":J
    .local v6, "tempPos":J
    invoke-static {v8, v9}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getByte(J)B

    move-result v0

    int-to-long v2, v0

    cmp-long v0, v2, v10

    if-gez v0, :cond_e2

    .line 1818
    nop

    .line 1825
    .end local v1    # "y":I
    .end local v4    # "x":J
    .end local v6    # "tempPos":J
    :goto_dd
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->readRawVarint64SlowPath()J

    move-result-wide v0

    return-wide v0

    .line 1817
    .restart local v1    # "y":I
    .restart local v4    # "x":J
    .restart local v6    # "tempPos":J
    :cond_e2
    move-wide v2, v4

    goto :goto_e6

    .line 1816
    .end local v6    # "tempPos":J
    .restart local v8    # "tempPos":J
    :cond_e4
    move-wide v2, v4

    move-wide v6, v8

    .line 1822
    .end local v4    # "x":J
    .end local v8    # "tempPos":J
    .restart local v2    # "x":J
    .restart local v6    # "tempPos":J
    :goto_e6
    iput-wide v6, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->pos:J

    .line 1823
    return-wide v2
.end method

.method blacklist readRawVarint64SlowPath()J
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1830
    const-wide/16 v0, 0x0

    .line 1831
    .local v0, "result":J
    const/4 v2, 0x0

    .local v2, "shift":I
    :goto_3
    const/16 v3, 0x40

    if-ge v2, v3, :cond_18

    .line 1832
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->readRawByte()B

    move-result v3

    .line 1833
    .local v3, "b":B
    and-int/lit8 v4, v3, 0x7f

    int-to-long v4, v4

    shl-long/2addr v4, v2

    or-long/2addr v0, v4

    .line 1834
    and-int/lit16 v4, v3, 0x80

    if-nez v4, :cond_15

    .line 1835
    return-wide v0

    .line 1831
    .end local v3    # "b":B
    :cond_15
    add-int/lit8 v2, v2, 0x7

    goto :goto_3

    .line 1838
    .end local v2    # "shift":I
    :cond_18
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->malformedVarint()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v2

    throw v2
.end method

.method public blacklist readSFixed32()I
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1668
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->readRawLittleEndian32()I

    move-result v0

    return v0
.end method

.method public blacklist readSFixed64()J
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1673
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->readRawLittleEndian64()J

    move-result-wide v0

    return-wide v0
.end method

.method public blacklist readSInt32()I
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1678
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->readRawVarint32()I

    move-result v0

    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->decodeZigZag32(I)I

    move-result v0

    return v0
.end method

.method public blacklist readSInt64()J
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1683
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->readRawVarint64()J

    move-result-wide v0

    invoke-static {v0, v1}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->decodeZigZag64(J)J

    move-result-wide v0

    return-wide v0
.end method

.method public blacklist readString()Ljava/lang/String;
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1486
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->readRawVarint32()I

    move-result v0

    .line 1487
    .local v0, "size":I
    if-lez v0, :cond_24

    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->remaining()I

    move-result v1

    if-gt v0, v1, :cond_24

    .line 1492
    new-array v4, v0, [B

    .line 1493
    .local v4, "bytes":[B
    iget-wide v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->pos:J

    const-wide/16 v5, 0x0

    int-to-long v7, v0

    invoke-static/range {v2 .. v8}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->copyMemory(J[BJJ)V

    .line 1494
    new-instance v1, Ljava/lang/String;

    sget-object v2, Landroid/net/http/internal/com/google/protobuf/Internal;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v1, v4, v2}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 1495
    .local v1, "result":Ljava/lang/String;
    iget-wide v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->pos:J

    int-to-long v5, v0

    add-long/2addr v2, v5

    iput-wide v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->pos:J

    .line 1496
    return-object v1

    .line 1499
    .end local v1    # "result":Ljava/lang/String;
    .end local v4    # "bytes":[B
    :cond_24
    if-nez v0, :cond_29

    .line 1500
    const-string v1, ""

    return-object v1

    .line 1502
    :cond_29
    if-gez v0, :cond_30

    .line 1503
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->negativeSize()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v1

    throw v1

    .line 1505
    :cond_30
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->truncatedMessage()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v1

    throw v1
.end method

.method public blacklist readStringRequireUtf8()Ljava/lang/String;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1510
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->readRawVarint32()I

    move-result v0

    .line 1511
    .local v0, "size":I
    if-lez v0, :cond_1f

    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->remaining()I

    move-result v1

    if-gt v0, v1, :cond_1f

    .line 1512
    iget-wide v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->pos:J

    invoke-direct {p0, v1, v2}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->bufferPos(J)I

    move-result v1

    .line 1513
    .local v1, "bufferPos":I
    iget-object v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->buffer:Ljava/nio/ByteBuffer;

    invoke-static {v2, v1, v0}, Landroid/net/http/internal/com/google/protobuf/Utf8;->decodeUtf8(Ljava/nio/ByteBuffer;II)Ljava/lang/String;

    move-result-object v2

    .line 1514
    .local v2, "result":Ljava/lang/String;
    iget-wide v3, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->pos:J

    int-to-long v5, v0

    add-long/2addr v3, v5

    iput-wide v3, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->pos:J

    .line 1515
    return-object v2

    .line 1518
    .end local v1    # "bufferPos":I
    .end local v2    # "result":Ljava/lang/String;
    :cond_1f
    if-nez v0, :cond_24

    .line 1519
    const-string v1, ""

    return-object v1

    .line 1521
    :cond_24
    if-gtz v0, :cond_2b

    .line 1522
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->negativeSize()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v1

    throw v1

    .line 1524
    :cond_2b
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->truncatedMessage()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v1

    throw v1
.end method

.method public blacklist readTag()I
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1336
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->isAtEnd()Z

    move-result v0

    if-eqz v0, :cond_a

    .line 1337
    const/4 v0, 0x0

    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->lastTag:I

    .line 1338
    return v0

    .line 1341
    :cond_a
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->readRawVarint32()I

    move-result v0

    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->lastTag:I

    .line 1342
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->lastTag:I

    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/WireFormat;->getTagFieldNumber(I)I

    move-result v0

    if-eqz v0, :cond_1b

    .line 1347
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->lastTag:I

    return v0

    .line 1345
    :cond_1b
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->invalidTag()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    throw v0
.end method

.method public blacklist readUInt32()I
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1658
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->readRawVarint32()I

    move-result v0

    return v0
.end method

.method public blacklist readUInt64()J
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1456
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->readRawVarint64()J

    move-result-wide v0

    return-wide v0
.end method

.method public blacklist readUnknownGroup(ILandroid/net/http/internal/com/google/protobuf/MessageLite$Builder;)V
    .registers 4
    .param p1, "fieldNumber"    # I
    .param p2, "builder"    # Landroid/net/http/internal/com/google/protobuf/MessageLite$Builder;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1558
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;->getEmptyRegistry()Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;

    move-result-object v0

    invoke-virtual {p0, p1, p2, v0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->readGroup(ILandroid/net/http/internal/com/google/protobuf/MessageLite$Builder;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)V

    .line 1559
    return-void
.end method

.method public blacklist resetSizeCounter()V
    .registers 3

    .line 1882
    iget-wide v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->pos:J

    iput-wide v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->startPos:J

    .line 1883
    return-void
.end method

.method public blacklist skipField(I)Z
    .registers 5
    .param p1, "tag"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1364
    invoke-static {p1}, Landroid/net/http/internal/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result v0

    const/4 v1, 0x4

    const/4 v2, 0x1

    packed-switch v0, :pswitch_data_3a

    .line 1386
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->invalidWireType()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    move-result-object v0

    throw v0

    .line 1383
    :pswitch_e
    invoke-virtual {p0, v1}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->skipRawBytes(I)V

    .line 1384
    return v2

    .line 1380
    :pswitch_12
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->checkValidEndTag()V

    .line 1381
    const/4 v0, 0x0

    return v0

    .line 1375
    :pswitch_17
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->skipMessage()V

    .line 1376
    nop

    .line 1377
    invoke-static {p1}, Landroid/net/http/internal/com/google/protobuf/WireFormat;->getTagFieldNumber(I)I

    move-result v0

    invoke-static {v0, v1}, Landroid/net/http/internal/com/google/protobuf/WireFormat;->makeTag(II)I

    move-result v0

    .line 1376
    invoke-virtual {p0, v0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->checkLastTagWas(I)V

    .line 1378
    return v2

    .line 1372
    :pswitch_27
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->readRawVarint32()I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->skipRawBytes(I)V

    .line 1373
    return v2

    .line 1369
    :pswitch_2f
    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->skipRawBytes(I)V

    .line 1370
    return v2

    .line 1366
    :pswitch_35
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->skipRawVarint()V

    .line 1367
    return v2

    nop

    :pswitch_data_3a
    .packed-switch 0x0
        :pswitch_35
        :pswitch_2f
        :pswitch_27
        :pswitch_17
        :pswitch_12
        :pswitch_e
    .end packed-switch
.end method

.method public blacklist skipField(ILandroid/net/http/internal/com/google/protobuf/CodedOutputStream;)Z
    .registers 7
    .param p1, "tag"    # I
    .param p2, "output"    # Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1392
    invoke-static {p1}, Landroid/net/http/internal/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result v0

    const/4 v1, 0x1

    packed-switch v0, :pswitch_data_56

    .line 1438
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->invalidWireType()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    move-result-object v0

    throw v0

    .line 1432
    :pswitch_d
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->readRawLittleEndian32()I

    move-result v0

    .line 1433
    .local v0, "value":I
    invoke-virtual {p2, p1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 1434
    invoke-virtual {p2, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeFixed32NoTag(I)V

    .line 1435
    return v1

    .line 1427
    .end local v0    # "value":I
    :pswitch_18
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->checkValidEndTag()V

    .line 1428
    const/4 v0, 0x0

    return v0

    .line 1416
    :pswitch_1d
    invoke-virtual {p2, p1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 1417
    invoke-virtual {p0, p2}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->skipMessage(Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;)V

    .line 1418
    nop

    .line 1420
    invoke-static {p1}, Landroid/net/http/internal/com/google/protobuf/WireFormat;->getTagFieldNumber(I)I

    move-result v0

    .line 1419
    const/4 v2, 0x4

    invoke-static {v0, v2}, Landroid/net/http/internal/com/google/protobuf/WireFormat;->makeTag(II)I

    move-result v0

    .line 1421
    .local v0, "endtag":I
    invoke-virtual {p0, v0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->checkLastTagWas(I)V

    .line 1422
    invoke-virtual {p2, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 1423
    return v1

    .line 1409
    .end local v0    # "endtag":I
    :pswitch_34
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->readBytes()Landroid/net/http/internal/com/google/protobuf/ByteString;

    move-result-object v0

    .line 1410
    .local v0, "value":Landroid/net/http/internal/com/google/protobuf/ByteString;
    invoke-virtual {p2, p1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 1411
    invoke-virtual {p2, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeBytesNoTag(Landroid/net/http/internal/com/google/protobuf/ByteString;)V

    .line 1412
    return v1

    .line 1402
    .end local v0    # "value":Landroid/net/http/internal/com/google/protobuf/ByteString;
    :pswitch_3f
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->readRawLittleEndian64()J

    move-result-wide v2

    .line 1403
    .local v2, "value":J
    invoke-virtual {p2, p1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 1404
    invoke-virtual {p2, v2, v3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeFixed64NoTag(J)V

    .line 1405
    return v1

    .line 1395
    .end local v2    # "value":J
    :pswitch_4a
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->readInt64()J

    move-result-wide v2

    .line 1396
    .restart local v2    # "value":J
    invoke-virtual {p2, p1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 1397
    invoke-virtual {p2, v2, v3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeUInt64NoTag(J)V

    .line 1398
    return v1

    nop

    :pswitch_data_56
    .packed-switch 0x0
        :pswitch_4a
        :pswitch_3f
        :pswitch_34
        :pswitch_1d
        :pswitch_18
        :pswitch_d
    .end packed-switch
.end method

.method public blacklist skipRawBytes(I)V
    .registers 6
    .param p1, "length"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1957
    if-ltz p1, :cond_f

    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->remaining()I

    move-result v0

    if-gt p1, v0, :cond_f

    .line 1959
    iget-wide v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->pos:J

    int-to-long v2, p1

    add-long/2addr v0, v2

    iput-wide v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->pos:J

    .line 1960
    return-void

    .line 1963
    :cond_f
    if-gez p1, :cond_16

    .line 1964
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->negativeSize()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    throw v0

    .line 1966
    :cond_16
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->truncatedMessage()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    throw v0
.end method
