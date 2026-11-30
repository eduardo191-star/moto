.class public final Lcom/android/server/appsearch/protobuf/CodedOutputStream$OutputStreamEncoder;
.super Lcom/android/server/appsearch/protobuf/CodedOutputStream;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# instance fields
.field public buffer:[B

.field public limit:I

.field public out:Ljava/io/OutputStream;

.field public position:I


# virtual methods
.method public final bufferFixed32NoTag(I)V
    .registers 7

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/protobuf/CodedOutputStream$OutputStreamEncoder;->position:I

    .line 2
    .line 3
    iget-object v1, p0, Lcom/android/server/appsearch/protobuf/CodedOutputStream$OutputStreamEncoder;->buffer:[B

    .line 4
    .line 5
    add-int/lit8 v2, v0, 0x1

    .line 6
    .line 7
    int-to-byte v3, p1

    .line 8
    aput-byte v3, v1, v0

    .line 9
    .line 10
    add-int/lit8 v3, v0, 0x2

    .line 11
    .line 12
    shr-int/lit8 v4, p1, 0x8

    .line 13
    .line 14
    int-to-byte v4, v4

    .line 15
    aput-byte v4, v1, v2

    .line 16
    .line 17
    add-int/lit8 v2, v0, 0x3

    .line 18
    .line 19
    shr-int/lit8 v4, p1, 0x10

    .line 20
    .line 21
    int-to-byte v4, v4

    .line 22
    aput-byte v4, v1, v3

    .line 23
    .line 24
    add-int/lit8 v0, v0, 0x4

    .line 25
    .line 26
    shr-int/lit8 p1, p1, 0x18

    .line 27
    .line 28
    int-to-byte p1, p1

    .line 29
    aput-byte p1, v1, v2

    .line 30
    .line 31
    iput v0, p0, Lcom/android/server/appsearch/protobuf/CodedOutputStream$OutputStreamEncoder;->position:I

    .line 32
    .line 33
    return-void
.end method

.method public final bufferFixed64NoTag(J)V
    .registers 10

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/protobuf/CodedOutputStream$OutputStreamEncoder;->position:I

    .line 2
    .line 3
    iget-object v1, p0, Lcom/android/server/appsearch/protobuf/CodedOutputStream$OutputStreamEncoder;->buffer:[B

    .line 4
    .line 5
    add-int/lit8 v2, v0, 0x1

    .line 6
    .line 7
    long-to-int v3, p1

    .line 8
    int-to-byte v3, v3

    .line 9
    aput-byte v3, v1, v0

    .line 10
    .line 11
    add-int/lit8 v3, v0, 0x2

    .line 12
    .line 13
    const/16 v4, 0x8

    .line 14
    .line 15
    shr-long v5, p1, v4

    .line 16
    .line 17
    long-to-int v5, v5

    .line 18
    int-to-byte v5, v5

    .line 19
    aput-byte v5, v1, v2

    .line 20
    .line 21
    add-int/lit8 v2, v0, 0x3

    .line 22
    .line 23
    const/16 v5, 0x10

    .line 24
    .line 25
    shr-long v5, p1, v5

    .line 26
    .line 27
    long-to-int v5, v5

    .line 28
    int-to-byte v5, v5

    .line 29
    aput-byte v5, v1, v3

    .line 30
    .line 31
    add-int/lit8 v3, v0, 0x4

    .line 32
    .line 33
    const/16 v5, 0x18

    .line 34
    .line 35
    shr-long v5, p1, v5

    .line 36
    .line 37
    long-to-int v5, v5

    .line 38
    int-to-byte v5, v5

    .line 39
    aput-byte v5, v1, v2

    .line 40
    .line 41
    add-int/lit8 v2, v0, 0x5

    .line 42
    .line 43
    const/16 v5, 0x20

    .line 44
    .line 45
    shr-long v5, p1, v5

    .line 46
    .line 47
    long-to-int v5, v5

    .line 48
    int-to-byte v5, v5

    .line 49
    aput-byte v5, v1, v3

    .line 50
    .line 51
    add-int/lit8 v3, v0, 0x6

    .line 52
    .line 53
    const/16 v5, 0x28

    .line 54
    .line 55
    shr-long v5, p1, v5

    .line 56
    .line 57
    long-to-int v5, v5

    .line 58
    int-to-byte v5, v5

    .line 59
    aput-byte v5, v1, v2

    .line 60
    .line 61
    add-int/lit8 v2, v0, 0x7

    .line 62
    .line 63
    const/16 v5, 0x30

    .line 64
    .line 65
    shr-long v5, p1, v5

    .line 66
    .line 67
    long-to-int v5, v5

    .line 68
    int-to-byte v5, v5

    .line 69
    aput-byte v5, v1, v3

    .line 70
    .line 71
    add-int/2addr v0, v4

    .line 72
    const/16 v3, 0x38

    .line 73
    .line 74
    shr-long/2addr p1, v3

    .line 75
    long-to-int p1, p1

    .line 76
    int-to-byte p1, p1

    .line 77
    aput-byte p1, v1, v2

    .line 78
    .line 79
    iput v0, p0, Lcom/android/server/appsearch/protobuf/CodedOutputStream$OutputStreamEncoder;->position:I

    .line 80
    .line 81
    return-void
.end method

.method public final bufferTag(II)V
    .registers 3

    .line 1
    shl-int/lit8 p1, p1, 0x3

    .line 2
    .line 3
    or-int/2addr p1, p2

    .line 4
    invoke-virtual {p0, p1}, Lcom/android/server/appsearch/protobuf/CodedOutputStream$OutputStreamEncoder;->bufferUInt32NoTag(I)V

    .line 5
    .line 6
    .line 7
    return-void
.end method

.method public final bufferUInt32NoTag(I)V
    .registers 6

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/protobuf/CodedOutputStream$OutputStreamEncoder;->buffer:[B

    .line 2
    .line 3
    sget-boolean v1, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->HAS_UNSAFE_ARRAY_OPERATIONS:Z

    .line 4
    .line 5
    if-eqz v1, :cond_24

    .line 6
    .line 7
    :goto_6
    and-int/lit8 v1, p1, -0x80

    .line 8
    .line 9
    iget v2, p0, Lcom/android/server/appsearch/protobuf/CodedOutputStream$OutputStreamEncoder;->position:I

    .line 10
    .line 11
    if-nez v1, :cond_16

    .line 12
    .line 13
    add-int/lit8 v1, v2, 0x1

    .line 14
    .line 15
    iput v1, p0, Lcom/android/server/appsearch/protobuf/CodedOutputStream$OutputStreamEncoder;->position:I

    .line 16
    .line 17
    int-to-long v1, v2

    .line 18
    int-to-byte p0, p1

    .line 19
    invoke-static {v0, v1, v2, p0}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->putByte([BJB)V

    .line 20
    .line 21
    .line 22
    return-void

    .line 23
    :cond_16
    add-int/lit8 v1, v2, 0x1

    .line 24
    .line 25
    iput v1, p0, Lcom/android/server/appsearch/protobuf/CodedOutputStream$OutputStreamEncoder;->position:I

    .line 26
    .line 27
    int-to-long v1, v2

    .line 28
    or-int/lit16 v3, p1, 0x80

    .line 29
    .line 30
    int-to-byte v3, v3

    .line 31
    invoke-static {v0, v1, v2, v3}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->putByte([BJB)V

    .line 32
    .line 33
    .line 34
    ushr-int/lit8 p1, p1, 0x7

    .line 35
    .line 36
    goto :goto_6

    .line 37
    :cond_24
    :goto_24
    and-int/lit8 v1, p1, -0x80

    .line 38
    .line 39
    iget v2, p0, Lcom/android/server/appsearch/protobuf/CodedOutputStream$OutputStreamEncoder;->position:I

    .line 40
    .line 41
    if-nez v1, :cond_32

    .line 42
    .line 43
    add-int/lit8 v1, v2, 0x1

    .line 44
    .line 45
    iput v1, p0, Lcom/android/server/appsearch/protobuf/CodedOutputStream$OutputStreamEncoder;->position:I

    .line 46
    .line 47
    int-to-byte p0, p1

    .line 48
    aput-byte p0, v0, v2

    .line 49
    .line 50
    return-void

    .line 51
    :cond_32
    add-int/lit8 v1, v2, 0x1

    .line 52
    .line 53
    iput v1, p0, Lcom/android/server/appsearch/protobuf/CodedOutputStream$OutputStreamEncoder;->position:I

    .line 54
    .line 55
    or-int/lit16 v1, p1, 0x80

    .line 56
    .line 57
    int-to-byte v1, v1

    .line 58
    aput-byte v1, v0, v2

    .line 59
    .line 60
    ushr-int/lit8 p1, p1, 0x7

    .line 61
    .line 62
    goto :goto_24
.end method

.method public final bufferUInt64NoTag(J)V
    .registers 12

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/protobuf/CodedOutputStream$OutputStreamEncoder;->buffer:[B

    .line 2
    .line 3
    sget-boolean v1, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->HAS_UNSAFE_ARRAY_OPERATIONS:Z

    .line 4
    .line 5
    const/4 v2, 0x7

    .line 6
    const-wide/16 v3, 0x0

    .line 7
    .line 8
    const-wide/16 v5, -0x80

    .line 9
    .line 10
    if-eqz v1, :cond_2c

    .line 11
    .line 12
    :goto_b
    and-long v7, p1, v5

    .line 13
    .line 14
    cmp-long v1, v7, v3

    .line 15
    .line 16
    iget v7, p0, Lcom/android/server/appsearch/protobuf/CodedOutputStream$OutputStreamEncoder;->position:I

    .line 17
    .line 18
    if-nez v1, :cond_1e

    .line 19
    .line 20
    add-int/lit8 v1, v7, 0x1

    .line 21
    .line 22
    iput v1, p0, Lcom/android/server/appsearch/protobuf/CodedOutputStream$OutputStreamEncoder;->position:I

    .line 23
    .line 24
    int-to-long v1, v7

    .line 25
    long-to-int p0, p1

    .line 26
    int-to-byte p0, p0

    .line 27
    invoke-static {v0, v1, v2, p0}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->putByte([BJB)V

    .line 28
    .line 29
    .line 30
    return-void

    .line 31
    :cond_1e
    add-int/lit8 v1, v7, 0x1

    .line 32
    .line 33
    iput v1, p0, Lcom/android/server/appsearch/protobuf/CodedOutputStream$OutputStreamEncoder;->position:I

    .line 34
    .line 35
    int-to-long v7, v7

    .line 36
    long-to-int v1, p1

    .line 37
    or-int/lit16 v1, v1, 0x80

    .line 38
    .line 39
    int-to-byte v1, v1

    .line 40
    invoke-static {v0, v7, v8, v1}, Lcom/android/server/appsearch/protobuf/UnsafeUtil;->putByte([BJB)V

    .line 41
    .line 42
    .line 43
    ushr-long/2addr p1, v2

    .line 44
    goto :goto_b

    .line 45
    :cond_2c
    :goto_2c
    and-long v7, p1, v5

    .line 46
    .line 47
    cmp-long v1, v7, v3

    .line 48
    .line 49
    iget v7, p0, Lcom/android/server/appsearch/protobuf/CodedOutputStream$OutputStreamEncoder;->position:I

    .line 50
    .line 51
    if-nez v1, :cond_3d

    .line 52
    .line 53
    add-int/lit8 v1, v7, 0x1

    .line 54
    .line 55
    iput v1, p0, Lcom/android/server/appsearch/protobuf/CodedOutputStream$OutputStreamEncoder;->position:I

    .line 56
    .line 57
    long-to-int p0, p1

    .line 58
    int-to-byte p0, p0

    .line 59
    aput-byte p0, v0, v7

    .line 60
    .line 61
    return-void

    .line 62
    :cond_3d
    add-int/lit8 v1, v7, 0x1

    .line 63
    .line 64
    iput v1, p0, Lcom/android/server/appsearch/protobuf/CodedOutputStream$OutputStreamEncoder;->position:I

    .line 65
    .line 66
    long-to-int v1, p1

    .line 67
    or-int/lit16 v1, v1, 0x80

    .line 68
    .line 69
    int-to-byte v1, v1

    .line 70
    aput-byte v1, v0, v7

    .line 71
    .line 72
    ushr-long/2addr p1, v2

    .line 73
    goto :goto_2c
.end method

.method public final doFlush()V
    .registers 5

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/protobuf/CodedOutputStream$OutputStreamEncoder;->out:Ljava/io/OutputStream;

    .line 2
    .line 3
    iget-object v1, p0, Lcom/android/server/appsearch/protobuf/CodedOutputStream$OutputStreamEncoder;->buffer:[B

    .line 4
    .line 5
    iget v2, p0, Lcom/android/server/appsearch/protobuf/CodedOutputStream$OutputStreamEncoder;->position:I

    .line 6
    .line 7
    const/4 v3, 0x0

    .line 8
    invoke-virtual {v0, v1, v3, v2}, Ljava/io/OutputStream;->write([BII)V

    .line 9
    .line 10
    .line 11
    iput v3, p0, Lcom/android/server/appsearch/protobuf/CodedOutputStream$OutputStreamEncoder;->position:I

    .line 12
    .line 13
    return-void
.end method

.method public final flushIfNotAvailable(I)V
    .registers 4

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/protobuf/CodedOutputStream$OutputStreamEncoder;->limit:I

    .line 2
    .line 3
    iget v1, p0, Lcom/android/server/appsearch/protobuf/CodedOutputStream$OutputStreamEncoder;->position:I

    .line 4
    .line 5
    sub-int/2addr v0, v1

    .line 6
    if-ge v0, p1, :cond_a

    .line 7
    .line 8
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/CodedOutputStream$OutputStreamEncoder;->doFlush()V

    .line 9
    .line 10
    .line 11
    :cond_a
    return-void
.end method

.method public final write(B)V
    .registers 4

    .line 45
    iget v0, p0, Lcom/android/server/appsearch/protobuf/CodedOutputStream$OutputStreamEncoder;->position:I

    iget v1, p0, Lcom/android/server/appsearch/protobuf/CodedOutputStream$OutputStreamEncoder;->limit:I

    if-ne v0, v1, :cond_9

    .line 46
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/CodedOutputStream$OutputStreamEncoder;->doFlush()V

    .line 47
    :cond_9
    iget v0, p0, Lcom/android/server/appsearch/protobuf/CodedOutputStream$OutputStreamEncoder;->position:I

    .line 48
    iget-object v1, p0, Lcom/android/server/appsearch/protobuf/CodedOutputStream$OutputStreamEncoder;->buffer:[B

    aput-byte p1, v1, v0

    add-int/lit8 v0, v0, 0x1

    .line 49
    iput v0, p0, Lcom/android/server/appsearch/protobuf/CodedOutputStream$OutputStreamEncoder;->position:I

    return-void
.end method

.method public final write([BII)V
    .registers 8

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/protobuf/CodedOutputStream$OutputStreamEncoder;->limit:I

    .line 2
    .line 3
    iget v1, p0, Lcom/android/server/appsearch/protobuf/CodedOutputStream$OutputStreamEncoder;->position:I

    .line 4
    .line 5
    sub-int v2, v0, v1

    .line 6
    .line 7
    iget-object v3, p0, Lcom/android/server/appsearch/protobuf/CodedOutputStream$OutputStreamEncoder;->buffer:[B

    .line 8
    .line 9
    if-lt v2, p3, :cond_13

    .line 10
    .line 11
    invoke-static {p1, p2, v3, v1, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 12
    .line 13
    .line 14
    iget p1, p0, Lcom/android/server/appsearch/protobuf/CodedOutputStream$OutputStreamEncoder;->position:I

    .line 15
    .line 16
    add-int/2addr p1, p3

    .line 17
    iput p1, p0, Lcom/android/server/appsearch/protobuf/CodedOutputStream$OutputStreamEncoder;->position:I

    .line 18
    .line 19
    return-void

    .line 20
    :cond_13
    invoke-static {p1, p2, v3, v1, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 21
    .line 22
    .line 23
    add-int/2addr p2, v2

    .line 24
    sub-int/2addr p3, v2

    .line 25
    iput v0, p0, Lcom/android/server/appsearch/protobuf/CodedOutputStream$OutputStreamEncoder;->position:I

    .line 26
    .line 27
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/CodedOutputStream$OutputStreamEncoder;->doFlush()V

    .line 28
    .line 29
    .line 30
    if-gt p3, v0, :cond_26

    .line 31
    .line 32
    const/4 v0, 0x0

    .line 33
    invoke-static {p1, p2, v3, v0, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 34
    .line 35
    .line 36
    iput p3, p0, Lcom/android/server/appsearch/protobuf/CodedOutputStream$OutputStreamEncoder;->position:I

    .line 37
    .line 38
    goto :goto_2b

    .line 39
    :cond_26
    iget-object p0, p0, Lcom/android/server/appsearch/protobuf/CodedOutputStream$OutputStreamEncoder;->out:Ljava/io/OutputStream;

    .line 40
    .line 41
    invoke-virtual {p0, p1, p2, p3}, Ljava/io/OutputStream;->write([BII)V

    .line 42
    .line 43
    .line 44
    :goto_2b
    return-void
.end method

.method public final writeBool(IZ)V
    .registers 4

    .line 1
    const/16 v0, 0xb

    .line 2
    .line 3
    invoke-virtual {p0, v0}, Lcom/android/server/appsearch/protobuf/CodedOutputStream$OutputStreamEncoder;->flushIfNotAvailable(I)V

    .line 4
    .line 5
    .line 6
    const/4 v0, 0x0

    .line 7
    invoke-virtual {p0, p1, v0}, Lcom/android/server/appsearch/protobuf/CodedOutputStream$OutputStreamEncoder;->bufferTag(II)V

    .line 8
    .line 9
    .line 10
    int-to-byte p1, p2

    .line 11
    iget p2, p0, Lcom/android/server/appsearch/protobuf/CodedOutputStream$OutputStreamEncoder;->position:I

    .line 12
    .line 13
    iget-object v0, p0, Lcom/android/server/appsearch/protobuf/CodedOutputStream$OutputStreamEncoder;->buffer:[B

    .line 14
    .line 15
    aput-byte p1, v0, p2

    .line 16
    .line 17
    add-int/lit8 p2, p2, 0x1

    .line 18
    .line 19
    iput p2, p0, Lcom/android/server/appsearch/protobuf/CodedOutputStream$OutputStreamEncoder;->position:I

    .line 20
    .line 21
    return-void
.end method

.method public final writeBytes(ILcom/android/server/appsearch/protobuf/ByteString;)V
    .registers 4

    .line 1
    const/4 v0, 0x2

    .line 2
    invoke-virtual {p0, p1, v0}, Lcom/android/server/appsearch/protobuf/CodedOutputStream$OutputStreamEncoder;->writeTag(II)V

    .line 3
    .line 4
    .line 5
    invoke-virtual {p2}, Lcom/android/server/appsearch/protobuf/ByteString;->size()I

    .line 6
    .line 7
    .line 8
    move-result p1

    .line 9
    invoke-virtual {p0, p1}, Lcom/android/server/appsearch/protobuf/CodedOutputStream$OutputStreamEncoder;->writeUInt32NoTag(I)V

    .line 10
    .line 11
    .line 12
    check-cast p2, Lcom/android/server/appsearch/protobuf/ByteString$LiteralByteString;

    .line 13
    .line 14
    iget-object p1, p2, Lcom/android/server/appsearch/protobuf/ByteString$LiteralByteString;->bytes:[B

    .line 15
    .line 16
    invoke-virtual {p2}, Lcom/android/server/appsearch/protobuf/ByteString$LiteralByteString;->getOffsetIntoBytes()I

    .line 17
    .line 18
    .line 19
    move-result v0

    .line 20
    invoke-virtual {p2}, Lcom/android/server/appsearch/protobuf/ByteString$LiteralByteString;->size()I

    .line 21
    .line 22
    .line 23
    move-result p2

    .line 24
    invoke-virtual {p0, p1, v0, p2}, Lcom/android/server/appsearch/protobuf/CodedOutputStream$OutputStreamEncoder;->writeLazy([BII)V

    .line 25
    .line 26
    .line 27
    return-void
.end method

.method public final writeFixed32(II)V
    .registers 4

    .line 1
    const/16 v0, 0xe

    .line 2
    .line 3
    invoke-virtual {p0, v0}, Lcom/android/server/appsearch/protobuf/CodedOutputStream$OutputStreamEncoder;->flushIfNotAvailable(I)V

    .line 4
    .line 5
    .line 6
    const/4 v0, 0x5

    .line 7
    invoke-virtual {p0, p1, v0}, Lcom/android/server/appsearch/protobuf/CodedOutputStream$OutputStreamEncoder;->bufferTag(II)V

    .line 8
    .line 9
    .line 10
    invoke-virtual {p0, p2}, Lcom/android/server/appsearch/protobuf/CodedOutputStream$OutputStreamEncoder;->bufferFixed32NoTag(I)V

    .line 11
    .line 12
    .line 13
    return-void
.end method

.method public final writeFixed32NoTag(I)V
    .registers 3

    .line 1
    const/4 v0, 0x4

    .line 2
    invoke-virtual {p0, v0}, Lcom/android/server/appsearch/protobuf/CodedOutputStream$OutputStreamEncoder;->flushIfNotAvailable(I)V

    .line 3
    .line 4
    .line 5
    invoke-virtual {p0, p1}, Lcom/android/server/appsearch/protobuf/CodedOutputStream$OutputStreamEncoder;->bufferFixed32NoTag(I)V

    .line 6
    .line 7
    .line 8
    return-void
.end method

.method public final writeFixed64(IJ)V
    .registers 5

    .line 1
    const/16 v0, 0x12

    .line 2
    .line 3
    invoke-virtual {p0, v0}, Lcom/android/server/appsearch/protobuf/CodedOutputStream$OutputStreamEncoder;->flushIfNotAvailable(I)V

    .line 4
    .line 5
    .line 6
    const/4 v0, 0x1

    .line 7
    invoke-virtual {p0, p1, v0}, Lcom/android/server/appsearch/protobuf/CodedOutputStream$OutputStreamEncoder;->bufferTag(II)V

    .line 8
    .line 9
    .line 10
    invoke-virtual {p0, p2, p3}, Lcom/android/server/appsearch/protobuf/CodedOutputStream$OutputStreamEncoder;->bufferFixed64NoTag(J)V

    .line 11
    .line 12
    .line 13
    return-void
.end method

.method public final writeFixed64NoTag(J)V
    .registers 4

    .line 1
    const/16 v0, 0x8

    .line 2
    .line 3
    invoke-virtual {p0, v0}, Lcom/android/server/appsearch/protobuf/CodedOutputStream$OutputStreamEncoder;->flushIfNotAvailable(I)V

    .line 4
    .line 5
    .line 6
    invoke-virtual {p0, p1, p2}, Lcom/android/server/appsearch/protobuf/CodedOutputStream$OutputStreamEncoder;->bufferFixed64NoTag(J)V

    .line 7
    .line 8
    .line 9
    return-void
.end method

.method public final writeInt32(II)V
    .registers 4

    .line 1
    const/16 v0, 0x14

    .line 2
    .line 3
    invoke-virtual {p0, v0}, Lcom/android/server/appsearch/protobuf/CodedOutputStream$OutputStreamEncoder;->flushIfNotAvailable(I)V

    .line 4
    .line 5
    .line 6
    const/4 v0, 0x0

    .line 7
    invoke-virtual {p0, p1, v0}, Lcom/android/server/appsearch/protobuf/CodedOutputStream$OutputStreamEncoder;->bufferTag(II)V

    .line 8
    .line 9
    .line 10
    if-ltz p2, :cond_f

    .line 11
    .line 12
    invoke-virtual {p0, p2}, Lcom/android/server/appsearch/protobuf/CodedOutputStream$OutputStreamEncoder;->bufferUInt32NoTag(I)V

    .line 13
    .line 14
    .line 15
    return-void

    .line 16
    :cond_f
    int-to-long p1, p2

    .line 17
    invoke-virtual {p0, p1, p2}, Lcom/android/server/appsearch/protobuf/CodedOutputStream$OutputStreamEncoder;->bufferUInt64NoTag(J)V

    .line 18
    .line 19
    .line 20
    return-void
.end method

.method public final writeInt32NoTag(I)V
    .registers 4

    .line 1
    if-ltz p1, :cond_6

    .line 2
    .line 3
    invoke-virtual {p0, p1}, Lcom/android/server/appsearch/protobuf/CodedOutputStream$OutputStreamEncoder;->writeUInt32NoTag(I)V

    .line 4
    .line 5
    .line 6
    return-void

    .line 7
    :cond_6
    int-to-long v0, p1

    .line 8
    invoke-virtual {p0, v0, v1}, Lcom/android/server/appsearch/protobuf/CodedOutputStream$OutputStreamEncoder;->writeUInt64NoTag(J)V

    .line 9
    .line 10
    .line 11
    return-void
.end method

.method public final writeLazy([BII)V
    .registers 4

    .line 1
    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/appsearch/protobuf/CodedOutputStream$OutputStreamEncoder;->write([BII)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public final writeString(Ljava/lang/String;I)V
    .registers 8

    .line 1
    const/4 v0, 0x2

    .line 2
    invoke-virtual {p0, p2, v0}, Lcom/android/server/appsearch/protobuf/CodedOutputStream$OutputStreamEncoder;->writeTag(II)V

    .line 3
    .line 4
    .line 5
    iget-object p2, p0, Lcom/android/server/appsearch/protobuf/CodedOutputStream$OutputStreamEncoder;->buffer:[B

    .line 6
    .line 7
    iget v0, p0, Lcom/android/server/appsearch/protobuf/CodedOutputStream$OutputStreamEncoder;->limit:I

    .line 8
    .line 9
    :try_start_8
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    .line 10
    .line 11
    .line 12
    move-result v1

    .line 13
    mul-int/lit8 v1, v1, 0x3

    .line 14
    .line 15
    invoke-static {v1}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    .line 16
    .line 17
    .line 18
    move-result v2

    .line 19
    add-int v3, v2, v1

    .line 20
    .line 21
    if-le v3, v0, :cond_28

    .line 22
    .line 23
    new-array p2, v1, [B

    .line 24
    .line 25
    sget-object v0, Lcom/android/server/appsearch/protobuf/Utf8;->processor:Lcom/android/server/appsearch/protobuf/Utf8$SafeProcessor;

    .line 26
    .line 27
    const/4 v2, 0x0

    .line 28
    invoke-virtual {v0, p1, p2, v2, v1}, Lcom/android/server/appsearch/protobuf/Utf8$SafeProcessor;->encodeUtf8(Ljava/lang/String;[BII)I

    .line 29
    .line 30
    .line 31
    move-result v0

    .line 32
    invoke-virtual {p0, v0}, Lcom/android/server/appsearch/protobuf/CodedOutputStream$OutputStreamEncoder;->writeUInt32NoTag(I)V

    .line 33
    .line 34
    .line 35
    invoke-virtual {p0, p2, v2, v0}, Lcom/android/server/appsearch/protobuf/CodedOutputStream$OutputStreamEncoder;->write([BII)V

    .line 36
    .line 37
    .line 38
    return-void

    .line 39
    :catch_26
    move-exception p2

    .line 40
    goto :goto_72

    .line 41
    :cond_28
    iget v1, p0, Lcom/android/server/appsearch/protobuf/CodedOutputStream$OutputStreamEncoder;->position:I

    .line 42
    .line 43
    sub-int v1, v0, v1

    .line 44
    .line 45
    if-le v3, v1, :cond_31

    .line 46
    .line 47
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/CodedOutputStream$OutputStreamEncoder;->doFlush()V

    .line 48
    .line 49
    .line 50
    :cond_31
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    .line 51
    .line 52
    .line 53
    move-result v1

    .line 54
    invoke-static {v1}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    .line 55
    .line 56
    .line 57
    move-result v1

    .line 58
    iget v3, p0, Lcom/android/server/appsearch/protobuf/CodedOutputStream$OutputStreamEncoder;->position:I
    :try_end_3b
    .catch Lcom/android/server/appsearch/protobuf/Utf8$UnpairedSurrogateException; {:try_start_8 .. :try_end_3b} :catch_26

    .line 59
    .line 60
    if-ne v1, v2, :cond_57

    .line 61
    .line 62
    add-int v2, v3, v1

    .line 63
    .line 64
    :try_start_3f
    iput v2, p0, Lcom/android/server/appsearch/protobuf/CodedOutputStream$OutputStreamEncoder;->position:I

    .line 65
    .line 66
    sub-int/2addr v0, v2

    .line 67
    sget-object v4, Lcom/android/server/appsearch/protobuf/Utf8;->processor:Lcom/android/server/appsearch/protobuf/Utf8$SafeProcessor;

    .line 68
    .line 69
    invoke-virtual {v4, p1, p2, v2, v0}, Lcom/android/server/appsearch/protobuf/Utf8$SafeProcessor;->encodeUtf8(Ljava/lang/String;[BII)I

    .line 70
    .line 71
    .line 72
    move-result p2

    .line 73
    iput v3, p0, Lcom/android/server/appsearch/protobuf/CodedOutputStream$OutputStreamEncoder;->position:I

    .line 74
    .line 75
    sub-int v0, p2, v3

    .line 76
    .line 77
    sub-int/2addr v0, v1

    .line 78
    invoke-virtual {p0, v0}, Lcom/android/server/appsearch/protobuf/CodedOutputStream$OutputStreamEncoder;->bufferUInt32NoTag(I)V

    .line 79
    .line 80
    .line 81
    iput p2, p0, Lcom/android/server/appsearch/protobuf/CodedOutputStream$OutputStreamEncoder;->position:I

    .line 82
    .line 83
    return-void

    .line 84
    :catch_53
    move-exception p2

    .line 85
    goto :goto_69

    .line 86
    :catch_55
    move-exception p2

    .line 87
    goto :goto_6f

    .line 88
    :cond_57
    invoke-static {p1}, Lcom/android/server/appsearch/protobuf/Utf8;->encodedLength(Ljava/lang/String;)I

    .line 89
    .line 90
    .line 91
    move-result v0

    .line 92
    invoke-virtual {p0, v0}, Lcom/android/server/appsearch/protobuf/CodedOutputStream$OutputStreamEncoder;->bufferUInt32NoTag(I)V

    .line 93
    .line 94
    .line 95
    iget v1, p0, Lcom/android/server/appsearch/protobuf/CodedOutputStream$OutputStreamEncoder;->position:I

    .line 96
    .line 97
    sget-object v2, Lcom/android/server/appsearch/protobuf/Utf8;->processor:Lcom/android/server/appsearch/protobuf/Utf8$SafeProcessor;

    .line 98
    .line 99
    invoke-virtual {v2, p1, p2, v1, v0}, Lcom/android/server/appsearch/protobuf/Utf8$SafeProcessor;->encodeUtf8(Ljava/lang/String;[BII)I

    .line 100
    .line 101
    .line 102
    move-result p2

    .line 103
    iput p2, p0, Lcom/android/server/appsearch/protobuf/CodedOutputStream$OutputStreamEncoder;->position:I
    :try_end_68
    .catch Lcom/android/server/appsearch/protobuf/Utf8$UnpairedSurrogateException; {:try_start_3f .. :try_end_68} :catch_55
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_3f .. :try_end_68} :catch_53

    .line 104
    .line 105
    return-void

    .line 106
    :goto_69
    :try_start_69
    new-instance v0, Lcom/android/server/appsearch/protobuf/CodedOutputStream$OutOfSpaceException;

    .line 107
    .line 108
    invoke-direct {v0, p2}, Lcom/android/server/appsearch/protobuf/CodedOutputStream$OutOfSpaceException;-><init>(Ljava/lang/Throwable;)V

    .line 109
    .line 110
    .line 111
    throw v0

    .line 112
    :goto_6f
    iput v3, p0, Lcom/android/server/appsearch/protobuf/CodedOutputStream$OutputStreamEncoder;->position:I

    .line 113
    .line 114
    throw p2
    :try_end_72
    .catch Lcom/android/server/appsearch/protobuf/Utf8$UnpairedSurrogateException; {:try_start_69 .. :try_end_72} :catch_26

    .line 115
    :goto_72
    invoke-virtual {p0, p1, p2}, Lcom/android/server/appsearch/protobuf/CodedOutputStream;->inefficientWriteStringNoTag(Ljava/lang/String;Lcom/android/server/appsearch/protobuf/Utf8$UnpairedSurrogateException;)V

    .line 116
    .line 117
    .line 118
    return-void
.end method

.method public final writeTag(II)V
    .registers 3

    .line 1
    shl-int/lit8 p1, p1, 0x3

    .line 2
    .line 3
    or-int/2addr p1, p2

    .line 4
    invoke-virtual {p0, p1}, Lcom/android/server/appsearch/protobuf/CodedOutputStream$OutputStreamEncoder;->writeUInt32NoTag(I)V

    .line 5
    .line 6
    .line 7
    return-void
.end method

.method public final writeUInt32(II)V
    .registers 4

    .line 1
    const/16 v0, 0x14

    .line 2
    .line 3
    invoke-virtual {p0, v0}, Lcom/android/server/appsearch/protobuf/CodedOutputStream$OutputStreamEncoder;->flushIfNotAvailable(I)V

    .line 4
    .line 5
    .line 6
    const/4 v0, 0x0

    .line 7
    invoke-virtual {p0, p1, v0}, Lcom/android/server/appsearch/protobuf/CodedOutputStream$OutputStreamEncoder;->bufferTag(II)V

    .line 8
    .line 9
    .line 10
    invoke-virtual {p0, p2}, Lcom/android/server/appsearch/protobuf/CodedOutputStream$OutputStreamEncoder;->bufferUInt32NoTag(I)V

    .line 11
    .line 12
    .line 13
    return-void
.end method

.method public final writeUInt32NoTag(I)V
    .registers 3

    .line 1
    const/4 v0, 0x5

    .line 2
    invoke-virtual {p0, v0}, Lcom/android/server/appsearch/protobuf/CodedOutputStream$OutputStreamEncoder;->flushIfNotAvailable(I)V

    .line 3
    .line 4
    .line 5
    invoke-virtual {p0, p1}, Lcom/android/server/appsearch/protobuf/CodedOutputStream$OutputStreamEncoder;->bufferUInt32NoTag(I)V

    .line 6
    .line 7
    .line 8
    return-void
.end method

.method public final writeUInt64(IJ)V
    .registers 5

    .line 1
    const/16 v0, 0x14

    .line 2
    .line 3
    invoke-virtual {p0, v0}, Lcom/android/server/appsearch/protobuf/CodedOutputStream$OutputStreamEncoder;->flushIfNotAvailable(I)V

    .line 4
    .line 5
    .line 6
    const/4 v0, 0x0

    .line 7
    invoke-virtual {p0, p1, v0}, Lcom/android/server/appsearch/protobuf/CodedOutputStream$OutputStreamEncoder;->bufferTag(II)V

    .line 8
    .line 9
    .line 10
    invoke-virtual {p0, p2, p3}, Lcom/android/server/appsearch/protobuf/CodedOutputStream$OutputStreamEncoder;->bufferUInt64NoTag(J)V

    .line 11
    .line 12
    .line 13
    return-void
.end method

.method public final writeUInt64NoTag(J)V
    .registers 4

    .line 1
    const/16 v0, 0xa

    .line 2
    .line 3
    invoke-virtual {p0, v0}, Lcom/android/server/appsearch/protobuf/CodedOutputStream$OutputStreamEncoder;->flushIfNotAvailable(I)V

    .line 4
    .line 5
    .line 6
    invoke-virtual {p0, p1, p2}, Lcom/android/server/appsearch/protobuf/CodedOutputStream$OutputStreamEncoder;->bufferUInt64NoTag(J)V

    .line 7
    .line 8
    .line 9
    return-void
.end method
