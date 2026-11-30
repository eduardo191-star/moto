.class public final Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;
.super Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# instance fields
.field public buffer:[B

.field public bufferSize:I

.field public bufferSizeAfterLimit:I

.field public currentLimit:I

.field public input:Ljava/io/InputStream;

.field public lastTag:I

.field public pos:I

.field public totalBytesRetired:I


# virtual methods
.method public final checkLastTagWas(I)V
    .registers 2

    .line 1
    iget p0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->lastTag:I

    .line 2
    .line 3
    if-ne p0, p1, :cond_5

    .line 4
    .line 5
    return-void

    .line 6
    :cond_5
    new-instance p0, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;

    .line 7
    .line 8
    const-string p1, "Protocol message end-group tag did not match expected tag."

    .line 9
    .line 10
    invoke-direct {p0, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;-><init>(Ljava/lang/String;)V

    .line 11
    .line 12
    .line 13
    throw p0
.end method

.method public final getTotalBytesRead()I
    .registers 2

    .line 1
    iget v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->totalBytesRetired:I

    .line 2
    .line 3
    iget p0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->pos:I

    .line 4
    .line 5
    add-int/2addr v0, p0

    .line 6
    return v0
.end method

.method public final isAtEnd()Z
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->pos:I

    .line 2
    .line 3
    iget v1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    .line 4
    .line 5
    if-ne v0, v1, :cond_e

    .line 6
    .line 7
    const/4 v0, 0x1

    .line 8
    invoke-virtual {p0, v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->tryRefillBuffer(I)Z

    .line 9
    .line 10
    .line 11
    move-result p0

    .line 12
    if-nez p0, :cond_e

    .line 13
    .line 14
    return v0

    .line 15
    :cond_e
    const/4 p0, 0x0

    .line 16
    return p0
.end method

.method public final popLimit(I)V
    .registers 2

    .line 1
    iput p1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->currentLimit:I

    .line 2
    .line 3
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->recomputeBufferSizeAfterLimit$1()V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public final pushLimit(I)I
    .registers 4

    .line 1
    if-ltz p1, :cond_21

    .line 2
    .line 3
    iget v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->totalBytesRetired:I

    .line 4
    .line 5
    iget v1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->pos:I

    .line 6
    .line 7
    add-int/2addr v0, v1

    .line 8
    add-int/2addr v0, p1

    .line 9
    if-ltz v0, :cond_19

    .line 10
    .line 11
    iget p1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->currentLimit:I

    .line 12
    .line 13
    if-gt v0, p1, :cond_14

    .line 14
    .line 15
    iput v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->currentLimit:I

    .line 16
    .line 17
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->recomputeBufferSizeAfterLimit$1()V

    .line 18
    .line 19
    .line 20
    return p1

    .line 21
    :cond_14
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->truncatedMessage()Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;

    .line 22
    .line 23
    .line 24
    move-result-object p0

    .line 25
    throw p0

    .line 26
    :cond_19
    new-instance p0, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;

    .line 27
    .line 28
    const-string p1, "Protocol message was too large.  May be malicious.  Use CodedInputStream.setSizeLimit() to increase the size limit. If reading multiple messages, consider resetting the counter between each message using CodedInputStream.resetSizeCounter()."

    .line 29
    .line 30
    invoke-direct {p0, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;-><init>(Ljava/lang/String;)V

    .line 31
    .line 32
    .line 33
    throw p0

    .line 34
    :cond_21
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->negativeSize()Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;

    .line 35
    .line 36
    .line 37
    move-result-object p0

    .line 38
    throw p0
.end method

.method public final readBool()Z
    .registers 5

    .line 1
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->readRawVarint64()J

    .line 2
    .line 3
    .line 4
    move-result-wide v0

    .line 5
    const-wide/16 v2, 0x0

    .line 6
    .line 7
    cmp-long p0, v0, v2

    .line 8
    .line 9
    if-eqz p0, :cond_c

    .line 10
    .line 11
    const/4 p0, 0x1

    .line 12
    return p0

    .line 13
    :cond_c
    const/4 p0, 0x0

    .line 14
    return p0
.end method

.method public final readBytes()Lcom/android/server/healthconnect/jarjar/protobuf/ByteString;
    .registers 8

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->buffer:[B

    .line 2
    .line 3
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->readRawVarint32()I

    .line 4
    .line 5
    .line 6
    move-result v1

    .line 7
    iget v2, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    .line 8
    .line 9
    iget v3, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->pos:I

    .line 10
    .line 11
    sub-int/2addr v2, v3

    .line 12
    if-gt v1, v2, :cond_19

    .line 13
    .line 14
    if-lez v1, :cond_19

    .line 15
    .line 16
    invoke-static {v0, v3, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/ByteString;->copyFrom([BII)Lcom/android/server/healthconnect/jarjar/protobuf/ByteString;

    .line 17
    .line 18
    .line 19
    move-result-object v0

    .line 20
    iget v2, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->pos:I

    .line 21
    .line 22
    add-int/2addr v2, v1

    .line 23
    iput v2, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->pos:I

    .line 24
    .line 25
    return-object v0

    .line 26
    :cond_19
    if-nez v1, :cond_1e

    .line 27
    .line 28
    sget-object p0, Lcom/android/server/healthconnect/jarjar/protobuf/ByteString;->EMPTY:Lcom/android/server/healthconnect/jarjar/protobuf/ByteString;

    .line 29
    .line 30
    return-object p0

    .line 31
    :cond_1e
    if-ltz v1, :cond_66

    .line 32
    .line 33
    invoke-virtual {p0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->readRawBytesSlowPathOneChunk(I)[B

    .line 34
    .line 35
    .line 36
    move-result-object v2

    .line 37
    const/4 v3, 0x0

    .line 38
    if-eqz v2, :cond_2d

    .line 39
    .line 40
    array-length p0, v2

    .line 41
    invoke-static {v2, v3, p0}, Lcom/android/server/healthconnect/jarjar/protobuf/ByteString;->copyFrom([BII)Lcom/android/server/healthconnect/jarjar/protobuf/ByteString;

    .line 42
    .line 43
    .line 44
    move-result-object p0

    .line 45
    goto :goto_65

    .line 46
    :cond_2d
    iget v2, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->pos:I

    .line 47
    .line 48
    iget v4, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    .line 49
    .line 50
    sub-int v5, v4, v2

    .line 51
    .line 52
    iget v6, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->totalBytesRetired:I

    .line 53
    .line 54
    add-int/2addr v6, v4

    .line 55
    iput v6, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->totalBytesRetired:I

    .line 56
    .line 57
    iput v3, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->pos:I

    .line 58
    .line 59
    iput v3, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    .line 60
    .line 61
    sub-int v4, v1, v5

    .line 62
    .line 63
    invoke-virtual {p0, v4}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->readRawBytesSlowPathRemainingChunks(I)Ljava/util/List;

    .line 64
    .line 65
    .line 66
    move-result-object p0

    .line 67
    new-array v1, v1, [B

    .line 68
    .line 69
    invoke-static {v0, v2, v1, v3, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 70
    .line 71
    .line 72
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 73
    .line 74
    .line 75
    move-result-object p0

    .line 76
    :goto_4b
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 77
    .line 78
    .line 79
    move-result v0

    .line 80
    if-eqz v0, :cond_5e

    .line 81
    .line 82
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 83
    .line 84
    .line 85
    move-result-object v0

    .line 86
    check-cast v0, [B

    .line 87
    .line 88
    array-length v2, v0

    .line 89
    invoke-static {v0, v3, v1, v5, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 90
    .line 91
    .line 92
    array-length v0, v0

    .line 93
    add-int/2addr v5, v0

    .line 94
    goto :goto_4b

    .line 95
    :cond_5e
    sget-object p0, Lcom/android/server/healthconnect/jarjar/protobuf/ByteString;->EMPTY:Lcom/android/server/healthconnect/jarjar/protobuf/ByteString;

    .line 96
    .line 97
    new-instance p0, Lcom/android/server/healthconnect/jarjar/protobuf/ByteString$LiteralByteString;

    .line 98
    .line 99
    invoke-direct {p0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/ByteString$LiteralByteString;-><init>([B)V

    .line 100
    .line 101
    .line 102
    :goto_65
    return-object p0

    .line 103
    :cond_66
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->negativeSize()Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;

    .line 104
    .line 105
    .line 106
    move-result-object p0

    .line 107
    throw p0
.end method

.method public final readDouble()D
    .registers 3

    .line 1
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->readRawLittleEndian64()J

    .line 2
    .line 3
    .line 4
    move-result-wide v0

    .line 5
    invoke-static {v0, v1}, Ljava/lang/Double;->longBitsToDouble(J)D

    .line 6
    .line 7
    .line 8
    move-result-wide v0

    .line 9
    return-wide v0
.end method

.method public final readEnum()I
    .registers 1

    .line 1
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->readRawVarint32()I

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    return p0
.end method

.method public final readFixed32()I
    .registers 1

    .line 1
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->readRawLittleEndian32()I

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    return p0
.end method

.method public final readFixed64()J
    .registers 3

    .line 1
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->readRawLittleEndian64()J

    .line 2
    .line 3
    .line 4
    move-result-wide v0

    .line 5
    return-wide v0
.end method

.method public final readFloat()F
    .registers 1

    .line 1
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->readRawLittleEndian32()I

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    invoke-static {p0}, Ljava/lang/Float;->intBitsToFloat(I)F

    .line 6
    .line 7
    .line 8
    move-result p0

    .line 9
    return p0
.end method

.method public final readInt32()I
    .registers 1

    .line 1
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->readRawVarint32()I

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    return p0
.end method

.method public final readInt64()J
    .registers 3

    .line 1
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->readRawVarint64()J

    .line 2
    .line 3
    .line 4
    move-result-wide v0

    .line 5
    return-wide v0
.end method

.method public final readRawBytesSlowPath(I)[B
    .registers 6

    .line 1
    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->readRawBytesSlowPathOneChunk(I)[B

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    if-eqz v0, :cond_7

    .line 6
    .line 7
    return-object v0

    .line 8
    :cond_7
    iget v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->pos:I

    .line 9
    .line 10
    iget v1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    .line 11
    .line 12
    sub-int v2, v1, v0

    .line 13
    .line 14
    iget v3, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->totalBytesRetired:I

    .line 15
    .line 16
    add-int/2addr v3, v1

    .line 17
    iput v3, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->totalBytesRetired:I

    .line 18
    .line 19
    const/4 v1, 0x0

    .line 20
    iput v1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->pos:I

    .line 21
    .line 22
    iput v1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    .line 23
    .line 24
    sub-int v3, p1, v2

    .line 25
    .line 26
    invoke-virtual {p0, v3}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->readRawBytesSlowPathRemainingChunks(I)Ljava/util/List;

    .line 27
    .line 28
    .line 29
    move-result-object v3

    .line 30
    new-array p1, p1, [B

    .line 31
    .line 32
    iget-object p0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->buffer:[B

    .line 33
    .line 34
    invoke-static {p0, v0, p1, v1, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 35
    .line 36
    .line 37
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 38
    .line 39
    .line 40
    move-result-object p0

    .line 41
    :goto_28
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 42
    .line 43
    .line 44
    move-result v0

    .line 45
    if-eqz v0, :cond_3b

    .line 46
    .line 47
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 48
    .line 49
    .line 50
    move-result-object v0

    .line 51
    check-cast v0, [B

    .line 52
    .line 53
    array-length v3, v0

    .line 54
    invoke-static {v0, v1, p1, v2, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 55
    .line 56
    .line 57
    array-length v0, v0

    .line 58
    add-int/2addr v2, v0

    .line 59
    goto :goto_28

    .line 60
    :cond_3b
    return-object p1
.end method

.method public final readRawBytesSlowPathOneChunk(I)[B
    .registers 7

    .line 1
    if-nez p1, :cond_5

    .line 2
    .line 3
    sget-object p0, Lcom/android/server/healthconnect/jarjar/protobuf/Internal;->EMPTY_BYTE_ARRAY:[B

    .line 4
    .line 5
    return-object p0

    .line 6
    :cond_5
    if-ltz p1, :cond_78

    .line 7
    .line 8
    iget v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->totalBytesRetired:I

    .line 9
    .line 10
    iget v1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->pos:I

    .line 11
    .line 12
    add-int v2, v0, v1

    .line 13
    .line 14
    add-int/2addr v2, p1

    .line 15
    const v3, 0x7fffffff

    .line 16
    .line 17
    .line 18
    sub-int v3, v2, v3

    .line 19
    .line 20
    if-gtz v3, :cond_70

    .line 21
    .line 22
    iget v3, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->currentLimit:I

    .line 23
    .line 24
    if-gt v2, v3, :cond_66

    .line 25
    .line 26
    iget v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    .line 27
    .line 28
    sub-int/2addr v0, v1

    .line 29
    sub-int v1, p1, v0

    .line 30
    .line 31
    const/16 v2, 0x1000

    .line 32
    .line 33
    if-lt v1, v2, :cond_32

    .line 34
    .line 35
    iget-object v2, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->input:Ljava/io/InputStream;

    .line 36
    .line 37
    :try_start_24
    invoke-virtual {v2}, Ljava/io/InputStream;->available()I

    .line 38
    .line 39
    .line 40
    move-result v2
    :try_end_28
    .catch Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException; {:try_start_24 .. :try_end_28} :catch_2d

    .line 41
    if-gt v1, v2, :cond_2b

    .line 42
    .line 43
    goto :goto_32

    .line 44
    :cond_2b
    const/4 p0, 0x0

    .line 45
    return-object p0

    .line 46
    :catch_2d
    move-exception p0

    .line 47
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->setThrownFromInputStream()V

    .line 48
    .line 49
    .line 50
    throw p0

    .line 51
    :cond_32
    :goto_32
    new-array v1, p1, [B

    .line 52
    .line 53
    iget-object v2, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->buffer:[B

    .line 54
    .line 55
    iget v3, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->pos:I

    .line 56
    .line 57
    const/4 v4, 0x0

    .line 58
    invoke-static {v2, v3, v1, v4, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 59
    .line 60
    .line 61
    iget v2, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->totalBytesRetired:I

    .line 62
    .line 63
    iget v3, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    .line 64
    .line 65
    add-int/2addr v2, v3

    .line 66
    iput v2, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->totalBytesRetired:I

    .line 67
    .line 68
    iput v4, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->pos:I

    .line 69
    .line 70
    iput v4, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    .line 71
    .line 72
    :goto_47
    if-ge v0, p1, :cond_65

    .line 73
    .line 74
    iget-object v2, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->input:Ljava/io/InputStream;

    .line 75
    .line 76
    sub-int v3, p1, v0

    .line 77
    .line 78
    :try_start_4d
    invoke-virtual {v2, v1, v0, v3}, Ljava/io/InputStream;->read([BII)I

    .line 79
    .line 80
    .line 81
    move-result v2
    :try_end_51
    .catch Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException; {:try_start_4d .. :try_end_51} :catch_60

    .line 82
    const/4 v3, -0x1

    .line 83
    if-eq v2, v3, :cond_5b

    .line 84
    .line 85
    iget v3, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->totalBytesRetired:I

    .line 86
    .line 87
    add-int/2addr v3, v2

    .line 88
    iput v3, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->totalBytesRetired:I

    .line 89
    .line 90
    add-int/2addr v0, v2

    .line 91
    goto :goto_47

    .line 92
    :cond_5b
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->truncatedMessage()Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;

    .line 93
    .line 94
    .line 95
    move-result-object p0

    .line 96
    throw p0

    .line 97
    :catch_60
    move-exception p0

    .line 98
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->setThrownFromInputStream()V

    .line 99
    .line 100
    .line 101
    throw p0

    .line 102
    :cond_65
    return-object v1

    .line 103
    :cond_66
    sub-int/2addr v3, v0

    .line 104
    sub-int/2addr v3, v1

    .line 105
    invoke-virtual {p0, v3}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->skipRawBytes(I)V

    .line 106
    .line 107
    .line 108
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->truncatedMessage()Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;

    .line 109
    .line 110
    .line 111
    move-result-object p0

    .line 112
    throw p0

    .line 113
    :cond_70
    new-instance p0, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;

    .line 114
    .line 115
    const-string p1, "Protocol message was too large.  May be malicious.  Use CodedInputStream.setSizeLimit() to increase the size limit. If reading multiple messages, consider resetting the counter between each message using CodedInputStream.resetSizeCounter()."

    .line 116
    .line 117
    invoke-direct {p0, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;-><init>(Ljava/lang/String;)V

    .line 118
    .line 119
    .line 120
    throw p0

    .line 121
    :cond_78
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->negativeSize()Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;

    .line 122
    .line 123
    .line 124
    move-result-object p0

    .line 125
    throw p0
.end method

.method public final readRawBytesSlowPathRemainingChunks(I)Ljava/util/List;
    .registers 8

    .line 1
    new-instance v0, Ljava/util/ArrayList;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 4
    .line 5
    .line 6
    :goto_5
    if-lez p1, :cond_2e

    .line 7
    .line 8
    const/16 v1, 0x1000

    .line 9
    .line 10
    invoke-static {p1, v1}, Ljava/lang/Math;->min(II)I

    .line 11
    .line 12
    .line 13
    move-result v1

    .line 14
    new-array v2, v1, [B

    .line 15
    .line 16
    const/4 v3, 0x0

    .line 17
    :goto_10
    if-ge v3, v1, :cond_29

    .line 18
    .line 19
    iget-object v4, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->input:Ljava/io/InputStream;

    .line 20
    .line 21
    sub-int v5, v1, v3

    .line 22
    .line 23
    invoke-virtual {v4, v2, v3, v5}, Ljava/io/InputStream;->read([BII)I

    .line 24
    .line 25
    .line 26
    move-result v4

    .line 27
    const/4 v5, -0x1

    .line 28
    if-eq v4, v5, :cond_24

    .line 29
    .line 30
    iget v5, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->totalBytesRetired:I

    .line 31
    .line 32
    add-int/2addr v5, v4

    .line 33
    iput v5, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->totalBytesRetired:I

    .line 34
    .line 35
    add-int/2addr v3, v4

    .line 36
    goto :goto_10

    .line 37
    :cond_24
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->truncatedMessage()Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;

    .line 38
    .line 39
    .line 40
    move-result-object p0

    .line 41
    throw p0

    .line 42
    :cond_29
    sub-int/2addr p1, v1

    .line 43
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 44
    .line 45
    .line 46
    goto :goto_5

    .line 47
    :cond_2e
    return-object v0
.end method

.method public final readRawLittleEndian32()I
    .registers 4

    .line 1
    iget v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->pos:I

    .line 2
    .line 3
    iget v1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    .line 4
    .line 5
    sub-int/2addr v1, v0

    .line 6
    const/4 v2, 0x4

    .line 7
    if-ge v1, v2, :cond_d

    .line 8
    .line 9
    invoke-virtual {p0, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->refillBuffer(I)V

    .line 10
    .line 11
    .line 12
    iget v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->pos:I

    .line 13
    .line 14
    :cond_d
    iget-object v1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->buffer:[B

    .line 15
    .line 16
    add-int/lit8 v2, v0, 0x4

    .line 17
    .line 18
    iput v2, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->pos:I

    .line 19
    .line 20
    aget-byte p0, v1, v0

    .line 21
    .line 22
    and-int/lit16 p0, p0, 0xff

    .line 23
    .line 24
    add-int/lit8 v2, v0, 0x1

    .line 25
    .line 26
    aget-byte v2, v1, v2

    .line 27
    .line 28
    and-int/lit16 v2, v2, 0xff

    .line 29
    .line 30
    shl-int/lit8 v2, v2, 0x8

    .line 31
    .line 32
    or-int/2addr p0, v2

    .line 33
    add-int/lit8 v2, v0, 0x2

    .line 34
    .line 35
    aget-byte v2, v1, v2

    .line 36
    .line 37
    and-int/lit16 v2, v2, 0xff

    .line 38
    .line 39
    shl-int/lit8 v2, v2, 0x10

    .line 40
    .line 41
    or-int/2addr p0, v2

    .line 42
    add-int/lit8 v0, v0, 0x3

    .line 43
    .line 44
    aget-byte v0, v1, v0

    .line 45
    .line 46
    and-int/lit16 v0, v0, 0xff

    .line 47
    .line 48
    shl-int/lit8 v0, v0, 0x18

    .line 49
    .line 50
    or-int/2addr p0, v0

    .line 51
    return p0
.end method

.method public final readRawLittleEndian64()J
    .registers 10

    .line 1
    iget v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->pos:I

    .line 2
    .line 3
    iget v1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    .line 4
    .line 5
    sub-int/2addr v1, v0

    .line 6
    const/16 v2, 0x8

    .line 7
    .line 8
    if-ge v1, v2, :cond_e

    .line 9
    .line 10
    invoke-virtual {p0, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->refillBuffer(I)V

    .line 11
    .line 12
    .line 13
    iget v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->pos:I

    .line 14
    .line 15
    :cond_e
    iget-object v1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->buffer:[B

    .line 16
    .line 17
    add-int/lit8 v3, v0, 0x8

    .line 18
    .line 19
    iput v3, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->pos:I

    .line 20
    .line 21
    aget-byte p0, v1, v0

    .line 22
    .line 23
    int-to-long v3, p0

    .line 24
    const-wide/16 v5, 0xff

    .line 25
    .line 26
    and-long/2addr v3, v5

    .line 27
    add-int/lit8 p0, v0, 0x1

    .line 28
    .line 29
    aget-byte p0, v1, p0

    .line 30
    .line 31
    int-to-long v7, p0

    .line 32
    and-long/2addr v7, v5

    .line 33
    shl-long/2addr v7, v2

    .line 34
    or-long v2, v3, v7

    .line 35
    .line 36
    add-int/lit8 p0, v0, 0x2

    .line 37
    .line 38
    aget-byte p0, v1, p0

    .line 39
    .line 40
    int-to-long v7, p0

    .line 41
    and-long/2addr v7, v5

    .line 42
    const/16 p0, 0x10

    .line 43
    .line 44
    shl-long/2addr v7, p0

    .line 45
    or-long/2addr v2, v7

    .line 46
    add-int/lit8 p0, v0, 0x3

    .line 47
    .line 48
    aget-byte p0, v1, p0

    .line 49
    .line 50
    int-to-long v7, p0

    .line 51
    and-long/2addr v7, v5

    .line 52
    const/16 p0, 0x18

    .line 53
    .line 54
    shl-long/2addr v7, p0

    .line 55
    or-long/2addr v2, v7

    .line 56
    add-int/lit8 p0, v0, 0x4

    .line 57
    .line 58
    aget-byte p0, v1, p0

    .line 59
    .line 60
    int-to-long v7, p0

    .line 61
    and-long/2addr v7, v5

    .line 62
    const/16 p0, 0x20

    .line 63
    .line 64
    shl-long/2addr v7, p0

    .line 65
    or-long/2addr v2, v7

    .line 66
    add-int/lit8 p0, v0, 0x5

    .line 67
    .line 68
    aget-byte p0, v1, p0

    .line 69
    .line 70
    int-to-long v7, p0

    .line 71
    and-long/2addr v7, v5

    .line 72
    const/16 p0, 0x28

    .line 73
    .line 74
    shl-long/2addr v7, p0

    .line 75
    or-long/2addr v2, v7

    .line 76
    add-int/lit8 p0, v0, 0x6

    .line 77
    .line 78
    aget-byte p0, v1, p0

    .line 79
    .line 80
    int-to-long v7, p0

    .line 81
    and-long/2addr v7, v5

    .line 82
    const/16 p0, 0x30

    .line 83
    .line 84
    shl-long/2addr v7, p0

    .line 85
    or-long/2addr v2, v7

    .line 86
    add-int/lit8 v0, v0, 0x7

    .line 87
    .line 88
    aget-byte p0, v1, v0

    .line 89
    .line 90
    int-to-long v0, p0

    .line 91
    and-long/2addr v0, v5

    .line 92
    const/16 p0, 0x38

    .line 93
    .line 94
    shl-long/2addr v0, p0

    .line 95
    or-long/2addr v0, v2

    .line 96
    return-wide v0
.end method

.method public final readRawVarint32()I
    .registers 8

    .line 1
    iget v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->pos:I

    .line 2
    .line 3
    iget v1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    .line 4
    .line 5
    if-ne v1, v0, :cond_7

    .line 6
    .line 7
    goto :goto_6b

    .line 8
    :cond_7
    iget-object v2, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->buffer:[B

    .line 9
    .line 10
    add-int/lit8 v3, v0, 0x1

    .line 11
    .line 12
    aget-byte v4, v2, v0

    .line 13
    .line 14
    if-ltz v4, :cond_12

    .line 15
    .line 16
    iput v3, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->pos:I

    .line 17
    .line 18
    return v4

    .line 19
    :cond_12
    sub-int/2addr v1, v3

    .line 20
    const/16 v5, 0x9

    .line 21
    .line 22
    if-ge v1, v5, :cond_18

    .line 23
    .line 24
    goto :goto_6b

    .line 25
    :cond_18
    add-int/lit8 v1, v0, 0x2

    .line 26
    .line 27
    aget-byte v3, v2, v3

    .line 28
    .line 29
    shl-int/lit8 v3, v3, 0x7

    .line 30
    .line 31
    xor-int/2addr v3, v4

    .line 32
    if-gez v3, :cond_24

    .line 33
    .line 34
    xor-int/lit8 v0, v3, -0x80

    .line 35
    .line 36
    goto :goto_79

    .line 37
    :cond_24
    add-int/lit8 v4, v0, 0x3

    .line 38
    .line 39
    aget-byte v1, v2, v1

    .line 40
    .line 41
    shl-int/lit8 v1, v1, 0xe

    .line 42
    .line 43
    xor-int/2addr v1, v3

    .line 44
    if-ltz v1, :cond_31

    .line 45
    .line 46
    xor-int/lit16 v0, v1, 0x3f80

    .line 47
    .line 48
    :goto_2f
    move v1, v4

    .line 49
    goto :goto_79

    .line 50
    :cond_31
    add-int/lit8 v3, v0, 0x4

    .line 51
    .line 52
    aget-byte v4, v2, v4

    .line 53
    .line 54
    shl-int/lit8 v4, v4, 0x15

    .line 55
    .line 56
    xor-int/2addr v1, v4

    .line 57
    if-gez v1, :cond_40

    .line 58
    .line 59
    const v0, -0x1fc080

    .line 60
    .line 61
    .line 62
    xor-int/2addr v0, v1

    .line 63
    :goto_3e
    move v1, v3

    .line 64
    goto :goto_79

    .line 65
    :cond_40
    add-int/lit8 v4, v0, 0x5

    .line 66
    .line 67
    aget-byte v3, v2, v3

    .line 68
    .line 69
    shl-int/lit8 v5, v3, 0x1c

    .line 70
    .line 71
    xor-int/2addr v1, v5

    .line 72
    const v5, 0xfe03f80

    .line 73
    .line 74
    .line 75
    xor-int/2addr v1, v5

    .line 76
    if-gez v3, :cond_75

    .line 77
    .line 78
    add-int/lit8 v3, v0, 0x6

    .line 79
    .line 80
    aget-byte v4, v2, v4

    .line 81
    .line 82
    if-gez v4, :cond_77

    .line 83
    .line 84
    add-int/lit8 v4, v0, 0x7

    .line 85
    .line 86
    aget-byte v3, v2, v3

    .line 87
    .line 88
    if-gez v3, :cond_75

    .line 89
    .line 90
    add-int/lit8 v3, v0, 0x8

    .line 91
    .line 92
    aget-byte v4, v2, v4

    .line 93
    .line 94
    if-gez v4, :cond_77

    .line 95
    .line 96
    add-int/lit8 v4, v0, 0x9

    .line 97
    .line 98
    aget-byte v3, v2, v3

    .line 99
    .line 100
    if-gez v3, :cond_75

    .line 101
    .line 102
    add-int/lit8 v0, v0, 0xa

    .line 103
    .line 104
    aget-byte v2, v2, v4

    .line 105
    .line 106
    if-gez v2, :cond_71

    .line 107
    .line 108
    :goto_6b
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->readRawVarint64SlowPath()J

    .line 109
    .line 110
    .line 111
    move-result-wide v0

    .line 112
    long-to-int p0, v0

    .line 113
    return p0

    .line 114
    :cond_71
    move v6, v1

    .line 115
    move v1, v0

    .line 116
    move v0, v6

    .line 117
    goto :goto_79

    .line 118
    :cond_75
    move v0, v1

    .line 119
    goto :goto_2f

    .line 120
    :cond_77
    move v0, v1

    .line 121
    goto :goto_3e

    .line 122
    :goto_79
    iput v1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->pos:I

    .line 123
    .line 124
    return v0
.end method

.method public final readRawVarint64()J
    .registers 13

    .line 1
    iget v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->pos:I

    .line 2
    .line 3
    iget v1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    .line 4
    .line 5
    if-ne v1, v0, :cond_8

    .line 6
    .line 7
    goto/16 :goto_ba

    .line 8
    .line 9
    :cond_8
    iget-object v2, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->buffer:[B

    .line 10
    .line 11
    add-int/lit8 v3, v0, 0x1

    .line 12
    .line 13
    aget-byte v4, v2, v0

    .line 14
    .line 15
    if-ltz v4, :cond_14

    .line 16
    .line 17
    iput v3, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->pos:I

    .line 18
    .line 19
    int-to-long v0, v4

    .line 20
    return-wide v0

    .line 21
    :cond_14
    sub-int/2addr v1, v3

    .line 22
    const/16 v5, 0x9

    .line 23
    .line 24
    if-ge v1, v5, :cond_1b

    .line 25
    .line 26
    goto/16 :goto_ba

    .line 27
    .line 28
    :cond_1b
    add-int/lit8 v1, v0, 0x2

    .line 29
    .line 30
    aget-byte v3, v2, v3

    .line 31
    .line 32
    shl-int/lit8 v3, v3, 0x7

    .line 33
    .line 34
    xor-int/2addr v3, v4

    .line 35
    if-gez v3, :cond_29

    .line 36
    .line 37
    xor-int/lit8 v0, v3, -0x80

    .line 38
    .line 39
    int-to-long v2, v0

    .line 40
    goto/16 :goto_c1

    .line 41
    .line 42
    :cond_29
    add-int/lit8 v4, v0, 0x3

    .line 43
    .line 44
    aget-byte v1, v2, v1

    .line 45
    .line 46
    shl-int/lit8 v1, v1, 0xe

    .line 47
    .line 48
    xor-int/2addr v1, v3

    .line 49
    if-ltz v1, :cond_38

    .line 50
    .line 51
    xor-int/lit16 v0, v1, 0x3f80

    .line 52
    .line 53
    int-to-long v2, v0

    .line 54
    move v1, v4

    .line 55
    goto/16 :goto_c1

    .line 56
    .line 57
    :cond_38
    add-int/lit8 v3, v0, 0x4

    .line 58
    .line 59
    aget-byte v4, v2, v4

    .line 60
    .line 61
    shl-int/lit8 v4, v4, 0x15

    .line 62
    .line 63
    xor-int/2addr v1, v4

    .line 64
    if-gez v1, :cond_4b

    .line 65
    .line 66
    const v0, -0x1fc080

    .line 67
    .line 68
    .line 69
    xor-int/2addr v0, v1

    .line 70
    int-to-long v0, v0

    .line 71
    move-wide v10, v0

    .line 72
    move v1, v3

    .line 73
    move-wide v2, v10

    .line 74
    goto/16 :goto_c1

    .line 75
    .line 76
    :cond_4b
    int-to-long v4, v1

    .line 77
    add-int/lit8 v1, v0, 0x5

    .line 78
    .line 79
    aget-byte v3, v2, v3

    .line 80
    .line 81
    int-to-long v6, v3

    .line 82
    const/16 v3, 0x1c

    .line 83
    .line 84
    shl-long/2addr v6, v3

    .line 85
    xor-long v3, v4, v6

    .line 86
    .line 87
    const-wide/16 v5, 0x0

    .line 88
    .line 89
    cmp-long v7, v3, v5

    .line 90
    .line 91
    if-ltz v7, :cond_62

    .line 92
    .line 93
    const-wide/32 v5, 0xfe03f80

    .line 94
    .line 95
    .line 96
    :goto_5f
    xor-long v2, v3, v5

    .line 97
    .line 98
    goto :goto_c1

    .line 99
    :cond_62
    add-int/lit8 v7, v0, 0x6

    .line 100
    .line 101
    aget-byte v1, v2, v1

    .line 102
    .line 103
    int-to-long v8, v1

    .line 104
    const/16 v1, 0x23

    .line 105
    .line 106
    shl-long/2addr v8, v1

    .line 107
    xor-long/2addr v3, v8

    .line 108
    cmp-long v1, v3, v5

    .line 109
    .line 110
    if-gez v1, :cond_78

    .line 111
    .line 112
    const-wide v0, -0x7f01fc080L

    .line 113
    .line 114
    .line 115
    .line 116
    .line 117
    :goto_74
    xor-long v2, v3, v0

    .line 118
    .line 119
    move v1, v7

    .line 120
    goto :goto_c1

    .line 121
    :cond_78
    add-int/lit8 v1, v0, 0x7

    .line 122
    .line 123
    aget-byte v7, v2, v7

    .line 124
    .line 125
    int-to-long v7, v7

    .line 126
    const/16 v9, 0x2a

    .line 127
    .line 128
    shl-long/2addr v7, v9

    .line 129
    xor-long/2addr v3, v7

    .line 130
    cmp-long v7, v3, v5

    .line 131
    .line 132
    if-ltz v7, :cond_8b

    .line 133
    .line 134
    const-wide v5, 0x3f80fe03f80L

    .line 135
    .line 136
    .line 137
    .line 138
    .line 139
    goto :goto_5f

    .line 140
    :cond_8b
    add-int/lit8 v7, v0, 0x8

    .line 141
    .line 142
    aget-byte v1, v2, v1

    .line 143
    .line 144
    int-to-long v8, v1

    .line 145
    const/16 v1, 0x31

    .line 146
    .line 147
    shl-long/2addr v8, v1

    .line 148
    xor-long/2addr v3, v8

    .line 149
    cmp-long v1, v3, v5

    .line 150
    .line 151
    if-gez v1, :cond_9e

    .line 152
    .line 153
    const-wide v0, -0x1fc07f01fc080L

    .line 154
    .line 155
    .line 156
    .line 157
    .line 158
    goto :goto_74

    .line 159
    :cond_9e
    add-int/lit8 v1, v0, 0x9

    .line 160
    .line 161
    aget-byte v7, v2, v7

    .line 162
    .line 163
    int-to-long v7, v7

    .line 164
    const/16 v9, 0x38

    .line 165
    .line 166
    shl-long/2addr v7, v9

    .line 167
    xor-long/2addr v3, v7

    .line 168
    const-wide v7, 0xfe03f80fe03f80L

    .line 169
    .line 170
    .line 171
    .line 172
    .line 173
    xor-long/2addr v3, v7

    .line 174
    cmp-long v7, v3, v5

    .line 175
    .line 176
    if-gez v7, :cond_c0

    .line 177
    .line 178
    add-int/lit8 v0, v0, 0xa

    .line 179
    .line 180
    aget-byte v1, v2, v1

    .line 181
    .line 182
    int-to-long v1, v1

    .line 183
    cmp-long v1, v1, v5

    .line 184
    .line 185
    if-gez v1, :cond_bf

    .line 186
    .line 187
    :goto_ba
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->readRawVarint64SlowPath()J

    .line 188
    .line 189
    .line 190
    move-result-wide v0

    .line 191
    return-wide v0

    .line 192
    :cond_bf
    move v1, v0

    .line 193
    :cond_c0
    move-wide v2, v3

    .line 194
    :goto_c1
    iput v1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->pos:I

    .line 195
    .line 196
    return-wide v2
.end method

.method public final readRawVarint64SlowPath()J
    .registers 7

    .line 1
    const-wide/16 v0, 0x0

    .line 2
    .line 3
    const/4 v2, 0x0

    .line 4
    :goto_3
    const/16 v3, 0x40

    .line 5
    .line 6
    if-ge v2, v3, :cond_28

    .line 7
    .line 8
    iget v3, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->pos:I

    .line 9
    .line 10
    iget v4, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    .line 11
    .line 12
    if-ne v3, v4, :cond_11

    .line 13
    .line 14
    const/4 v3, 0x1

    .line 15
    invoke-virtual {p0, v3}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->refillBuffer(I)V

    .line 16
    .line 17
    .line 18
    :cond_11
    iget-object v3, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->buffer:[B

    .line 19
    .line 20
    iget v4, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->pos:I

    .line 21
    .line 22
    add-int/lit8 v5, v4, 0x1

    .line 23
    .line 24
    iput v5, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->pos:I

    .line 25
    .line 26
    aget-byte v3, v3, v4

    .line 27
    .line 28
    and-int/lit8 v4, v3, 0x7f

    .line 29
    .line 30
    int-to-long v4, v4

    .line 31
    shl-long/2addr v4, v2

    .line 32
    or-long/2addr v0, v4

    .line 33
    and-int/lit16 v3, v3, 0x80

    .line 34
    .line 35
    if-nez v3, :cond_25

    .line 36
    .line 37
    return-wide v0

    .line 38
    :cond_25
    add-int/lit8 v2, v2, 0x7

    .line 39
    .line 40
    goto :goto_3

    .line 41
    :cond_28
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->malformedVarint()Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;

    .line 42
    .line 43
    .line 44
    move-result-object p0

    .line 45
    throw p0
.end method

.method public final readSFixed32()I
    .registers 1

    .line 1
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->readRawLittleEndian32()I

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    return p0
.end method

.method public final readSFixed64()J
    .registers 3

    .line 1
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->readRawLittleEndian64()J

    .line 2
    .line 3
    .line 4
    move-result-wide v0

    .line 5
    return-wide v0
.end method

.method public final readSInt32()I
    .registers 1

    .line 1
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->readRawVarint32()I

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    invoke-static {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->decodeZigZag32(I)I

    .line 6
    .line 7
    .line 8
    move-result p0

    .line 9
    return p0
.end method

.method public final readSInt64()J
    .registers 3

    .line 1
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->readRawVarint64()J

    .line 2
    .line 3
    .line 4
    move-result-wide v0

    .line 5
    invoke-static {v0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->decodeZigZag64(J)J

    .line 6
    .line 7
    .line 8
    move-result-wide v0

    .line 9
    return-wide v0
.end method

.method public final readString()Ljava/lang/String;
    .registers 6

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->buffer:[B

    .line 2
    .line 3
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->readRawVarint32()I

    .line 4
    .line 5
    .line 6
    move-result v1

    .line 7
    if-lez v1, :cond_1c

    .line 8
    .line 9
    iget v2, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    .line 10
    .line 11
    iget v3, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->pos:I

    .line 12
    .line 13
    sub-int/2addr v2, v3

    .line 14
    if-gt v1, v2, :cond_1c

    .line 15
    .line 16
    new-instance v2, Ljava/lang/String;

    .line 17
    .line 18
    sget-object v4, Lcom/android/server/healthconnect/jarjar/protobuf/Internal;->UTF_8:Ljava/nio/charset/Charset;

    .line 19
    .line 20
    invoke-direct {v2, v0, v3, v1, v4}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    .line 21
    .line 22
    .line 23
    iget v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->pos:I

    .line 24
    .line 25
    add-int/2addr v0, v1

    .line 26
    iput v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->pos:I

    .line 27
    .line 28
    return-object v2

    .line 29
    :cond_1c
    if-nez v1, :cond_21

    .line 30
    .line 31
    const-string p0, ""

    .line 32
    .line 33
    return-object p0

    .line 34
    :cond_21
    if-ltz v1, :cond_45

    .line 35
    .line 36
    iget v2, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    .line 37
    .line 38
    if-gt v1, v2, :cond_39

    .line 39
    .line 40
    invoke-virtual {p0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->refillBuffer(I)V

    .line 41
    .line 42
    .line 43
    new-instance v2, Ljava/lang/String;

    .line 44
    .line 45
    iget v3, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->pos:I

    .line 46
    .line 47
    sget-object v4, Lcom/android/server/healthconnect/jarjar/protobuf/Internal;->UTF_8:Ljava/nio/charset/Charset;

    .line 48
    .line 49
    invoke-direct {v2, v0, v3, v1, v4}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    .line 50
    .line 51
    .line 52
    iget v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->pos:I

    .line 53
    .line 54
    add-int/2addr v0, v1

    .line 55
    iput v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->pos:I

    .line 56
    .line 57
    return-object v2

    .line 58
    :cond_39
    new-instance v0, Ljava/lang/String;

    .line 59
    .line 60
    invoke-virtual {p0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->readRawBytesSlowPath(I)[B

    .line 61
    .line 62
    .line 63
    move-result-object p0

    .line 64
    sget-object v1, Lcom/android/server/healthconnect/jarjar/protobuf/Internal;->UTF_8:Ljava/nio/charset/Charset;

    .line 65
    .line 66
    invoke-direct {v0, p0, v1}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 67
    .line 68
    .line 69
    return-object v0

    .line 70
    :cond_45
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->negativeSize()Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;

    .line 71
    .line 72
    .line 73
    move-result-object p0

    .line 74
    throw p0
.end method

.method public final readStringRequireUtf8()Ljava/lang/String;
    .registers 6

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->buffer:[B

    .line 2
    .line 3
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->readRawVarint32()I

    .line 4
    .line 5
    .line 6
    move-result v1

    .line 7
    iget v2, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->pos:I

    .line 8
    .line 9
    iget v3, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    .line 10
    .line 11
    sub-int v4, v3, v2

    .line 12
    .line 13
    if-gt v1, v4, :cond_15

    .line 14
    .line 15
    if-lez v1, :cond_15

    .line 16
    .line 17
    add-int v3, v2, v1

    .line 18
    .line 19
    iput v3, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->pos:I

    .line 20
    .line 21
    goto :goto_29

    .line 22
    :cond_15
    if-nez v1, :cond_1a

    .line 23
    .line 24
    const-string p0, ""

    .line 25
    .line 26
    return-object p0

    .line 27
    :cond_1a
    if-ltz v1, :cond_30

    .line 28
    .line 29
    const/4 v2, 0x0

    .line 30
    if-gt v1, v3, :cond_25

    .line 31
    .line 32
    invoke-virtual {p0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->refillBuffer(I)V

    .line 33
    .line 34
    .line 35
    iput v1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->pos:I

    .line 36
    .line 37
    goto :goto_29

    .line 38
    :cond_25
    invoke-virtual {p0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->readRawBytesSlowPath(I)[B

    .line 39
    .line 40
    .line 41
    move-result-object v0

    .line 42
    :goto_29
    sget-object p0, Lcom/android/server/healthconnect/jarjar/protobuf/Utf8;->processor:Lcom/android/server/healthconnect/jarjar/protobuf/Utf8$SafeProcessor;

    .line 43
    .line 44
    invoke-virtual {p0, v0, v2, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/Utf8$SafeProcessor;->decodeUtf8([BII)Ljava/lang/String;

    .line 45
    .line 46
    .line 47
    move-result-object p0

    .line 48
    return-object p0

    .line 49
    :cond_30
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->negativeSize()Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;

    .line 50
    .line 51
    .line 52
    move-result-object p0

    .line 53
    throw p0
.end method

.method public final readTag()I
    .registers 2

    .line 1
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->isAtEnd()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-eqz v0, :cond_a

    .line 6
    .line 7
    const/4 v0, 0x0

    .line 8
    iput v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->lastTag:I

    .line 9
    .line 10
    return v0

    .line 11
    :cond_a
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->readRawVarint32()I

    .line 12
    .line 13
    .line 14
    move-result v0

    .line 15
    iput v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->lastTag:I

    .line 16
    .line 17
    ushr-int/lit8 p0, v0, 0x3

    .line 18
    .line 19
    if-eqz p0, :cond_15

    .line 20
    .line 21
    return v0

    .line 22
    :cond_15
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->invalidTag()Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;

    .line 23
    .line 24
    .line 25
    move-result-object p0

    .line 26
    throw p0
.end method

.method public final readUInt32()I
    .registers 1

    .line 1
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->readRawVarint32()I

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    return p0
.end method

.method public final readUInt64()J
    .registers 3

    .line 1
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->readRawVarint64()J

    .line 2
    .line 3
    .line 4
    move-result-wide v0

    .line 5
    return-wide v0
.end method

.method public final recomputeBufferSizeAfterLimit$1()V
    .registers 4

    .line 1
    iget v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    .line 2
    .line 3
    iget v1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->bufferSizeAfterLimit:I

    .line 4
    .line 5
    add-int/2addr v0, v1

    .line 6
    iput v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    .line 7
    .line 8
    iget v1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->totalBytesRetired:I

    .line 9
    .line 10
    add-int/2addr v1, v0

    .line 11
    iget v2, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->currentLimit:I

    .line 12
    .line 13
    if-le v1, v2, :cond_15

    .line 14
    .line 15
    sub-int/2addr v1, v2

    .line 16
    iput v1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->bufferSizeAfterLimit:I

    .line 17
    .line 18
    sub-int/2addr v0, v1

    .line 19
    iput v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    .line 20
    .line 21
    return-void

    .line 22
    :cond_15
    const/4 v0, 0x0

    .line 23
    iput v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->bufferSizeAfterLimit:I

    .line 24
    .line 25
    return-void
.end method

.method public final refillBuffer(I)V
    .registers 4

    .line 1
    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->tryRefillBuffer(I)Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-nez v0, :cond_1e

    .line 6
    .line 7
    const v0, 0x7fffffff

    .line 8
    .line 9
    .line 10
    iget v1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->totalBytesRetired:I

    .line 11
    .line 12
    sub-int/2addr v0, v1

    .line 13
    iget p0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->pos:I

    .line 14
    .line 15
    sub-int/2addr v0, p0

    .line 16
    if-le p1, v0, :cond_19

    .line 17
    .line 18
    new-instance p0, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;

    .line 19
    .line 20
    const-string p1, "Protocol message was too large.  May be malicious.  Use CodedInputStream.setSizeLimit() to increase the size limit. If reading multiple messages, consider resetting the counter between each message using CodedInputStream.resetSizeCounter()."

    .line 21
    .line 22
    invoke-direct {p0, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;-><init>(Ljava/lang/String;)V

    .line 23
    .line 24
    .line 25
    throw p0

    .line 26
    :cond_19
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->truncatedMessage()Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;

    .line 27
    .line 28
    .line 29
    move-result-object p0

    .line 30
    throw p0

    .line 31
    :cond_1e
    return-void
.end method

.method public final skipField(I)Z
    .registers 7

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->buffer:[B

    .line 2
    .line 3
    and-int/lit8 v1, p1, 0x7

    .line 4
    .line 5
    const/4 v2, 0x0

    .line 6
    const/4 v3, 0x1

    .line 7
    if-eqz v1, :cond_3f

    .line 8
    .line 9
    if-eq v1, v3, :cond_39

    .line 10
    .line 11
    const/4 v0, 0x2

    .line 12
    if-eq v1, v0, :cond_31

    .line 13
    .line 14
    const/4 v0, 0x4

    .line 15
    const/4 v4, 0x3

    .line 16
    if-eq v1, v4, :cond_27

    .line 17
    .line 18
    if-eq v1, v0, :cond_1f

    .line 19
    .line 20
    const/4 p1, 0x5

    .line 21
    if-ne v1, p1, :cond_1a

    .line 22
    .line 23
    invoke-virtual {p0, v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->skipRawBytes(I)V

    .line 24
    .line 25
    .line 26
    return v3

    .line 27
    :cond_1a
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->invalidWireType()Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    .line 28
    .line 29
    .line 30
    move-result-object p0

    .line 31
    throw p0

    .line 32
    :cond_1f
    iget p1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->groupDepth:I

    .line 33
    .line 34
    if-nez p1, :cond_26

    .line 35
    .line 36
    invoke-virtual {p0, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->checkLastTagWas(I)V

    .line 37
    .line 38
    .line 39
    :cond_26
    return v2

    .line 40
    :cond_27
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->skipMessage()V

    .line 41
    .line 42
    .line 43
    ushr-int/2addr p1, v4

    .line 44
    shl-int/2addr p1, v4

    .line 45
    or-int/2addr p1, v0

    .line 46
    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->checkLastTagWas(I)V

    .line 47
    .line 48
    .line 49
    return v3

    .line 50
    :cond_31
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->readRawVarint32()I

    .line 51
    .line 52
    .line 53
    move-result p1

    .line 54
    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->skipRawBytes(I)V

    .line 55
    .line 56
    .line 57
    return v3

    .line 58
    :cond_39
    const/16 p1, 0x8

    .line 59
    .line 60
    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->skipRawBytes(I)V

    .line 61
    .line 62
    .line 63
    return v3

    .line 64
    :cond_3f
    iget p1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    .line 65
    .line 66
    iget v1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->pos:I

    .line 67
    .line 68
    sub-int/2addr p1, v1

    .line 69
    const/16 v1, 0xa

    .line 70
    .line 71
    if-lt p1, v1, :cond_5d

    .line 72
    .line 73
    :goto_48
    if-ge v2, v1, :cond_58

    .line 74
    .line 75
    iget p1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->pos:I

    .line 76
    .line 77
    add-int/lit8 v4, p1, 0x1

    .line 78
    .line 79
    iput v4, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->pos:I

    .line 80
    .line 81
    aget-byte p1, v0, p1

    .line 82
    .line 83
    if-ltz p1, :cond_55

    .line 84
    .line 85
    goto :goto_72

    .line 86
    :cond_55
    add-int/lit8 v2, v2, 0x1

    .line 87
    .line 88
    goto :goto_48

    .line 89
    :cond_58
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->malformedVarint()Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;

    .line 90
    .line 91
    .line 92
    move-result-object p0

    .line 93
    throw p0

    .line 94
    :cond_5d
    :goto_5d
    if-ge v2, v1, :cond_76

    .line 95
    .line 96
    iget p1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->pos:I

    .line 97
    .line 98
    iget v4, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    .line 99
    .line 100
    if-ne p1, v4, :cond_68

    .line 101
    .line 102
    invoke-virtual {p0, v3}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->refillBuffer(I)V

    .line 103
    .line 104
    .line 105
    :cond_68
    iget p1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->pos:I

    .line 106
    .line 107
    add-int/lit8 v4, p1, 0x1

    .line 108
    .line 109
    iput v4, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->pos:I

    .line 110
    .line 111
    aget-byte p1, v0, p1

    .line 112
    .line 113
    if-ltz p1, :cond_73

    .line 114
    .line 115
    :goto_72
    return v3

    .line 116
    :cond_73
    add-int/lit8 v2, v2, 0x1

    .line 117
    .line 118
    goto :goto_5d

    .line 119
    :cond_76
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->malformedVarint()Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;

    .line 120
    .line 121
    .line 122
    move-result-object p0

    .line 123
    throw p0
.end method

.method public final skipRawBytes(I)V
    .registers 9

    .line 1
    iget v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    .line 2
    .line 3
    iget v1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->pos:I

    .line 4
    .line 5
    sub-int v2, v0, v1

    .line 6
    .line 7
    if-gt p1, v2, :cond_e

    .line 8
    .line 9
    if-ltz p1, :cond_e

    .line 10
    .line 11
    add-int/2addr v1, p1

    .line 12
    iput v1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->pos:I

    .line 13
    .line 14
    return-void

    .line 15
    :cond_e
    if-ltz p1, :cond_a2

    .line 16
    .line 17
    iget v2, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->totalBytesRetired:I

    .line 18
    .line 19
    add-int v3, v2, v1

    .line 20
    .line 21
    add-int v4, v3, p1

    .line 22
    .line 23
    iget v5, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->currentLimit:I

    .line 24
    .line 25
    if-gt v4, v5, :cond_98

    .line 26
    .line 27
    iput v3, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->totalBytesRetired:I

    .line 28
    .line 29
    sub-int/2addr v0, v1

    .line 30
    const/4 v1, 0x0

    .line 31
    iput v1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    .line 32
    .line 33
    iput v1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->pos:I

    .line 34
    .line 35
    :goto_22
    if-ge v0, p1, :cond_72

    .line 36
    .line 37
    sub-int v1, p1, v0

    .line 38
    .line 39
    :try_start_26
    iget-object v2, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->input:Ljava/io/InputStream;
    :try_end_28
    .catchall {:try_start_26 .. :try_end_28} :catchall_62

    .line 40
    .line 41
    int-to-long v3, v1

    .line 42
    :try_start_29
    invoke-virtual {v2, v3, v4}, Ljava/io/InputStream;->skip(J)J

    .line 43
    .line 44
    .line 45
    move-result-wide v1
    :try_end_2d
    .catch Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException; {:try_start_29 .. :try_end_2d} :catch_64
    .catchall {:try_start_29 .. :try_end_2d} :catchall_62

    .line 46
    const-wide/16 v5, 0x0

    .line 47
    .line 48
    cmp-long v5, v1, v5

    .line 49
    .line 50
    if-ltz v5, :cond_3d

    .line 51
    .line 52
    cmp-long v3, v1, v3

    .line 53
    .line 54
    if-gtz v3, :cond_3d

    .line 55
    .line 56
    if-nez v5, :cond_3a

    .line 57
    .line 58
    goto :goto_72

    .line 59
    :cond_3a
    long-to-int v1, v1

    .line 60
    add-int/2addr v0, v1

    .line 61
    goto :goto_22

    .line 62
    :cond_3d
    :try_start_3d
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 63
    .line 64
    new-instance v3, Ljava/lang/StringBuilder;

    .line 65
    .line 66
    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 67
    .line 68
    .line 69
    iget-object v4, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->input:Ljava/io/InputStream;

    .line 70
    .line 71
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 72
    .line 73
    .line 74
    move-result-object v4

    .line 75
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 76
    .line 77
    .line 78
    const-string v4, "#skip returned invalid result: "

    .line 79
    .line 80
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 81
    .line 82
    .line 83
    invoke-virtual {v3, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 84
    .line 85
    .line 86
    const-string v1, "\nThe InputStream implementation is buggy."

    .line 87
    .line 88
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 89
    .line 90
    .line 91
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 92
    .line 93
    .line 94
    move-result-object v1

    .line 95
    invoke-direct {p1, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 96
    .line 97
    .line 98
    throw p1

    .line 99
    :catchall_62
    move-exception p1

    .line 100
    goto :goto_69

    .line 101
    :catch_64
    move-exception p1

    .line 102
    invoke-virtual {p1}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->setThrownFromInputStream()V

    .line 103
    .line 104
    .line 105
    throw p1
    :try_end_69
    .catchall {:try_start_3d .. :try_end_69} :catchall_62

    .line 106
    :goto_69
    iget v1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->totalBytesRetired:I

    .line 107
    .line 108
    add-int/2addr v1, v0

    .line 109
    iput v1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->totalBytesRetired:I

    .line 110
    .line 111
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->recomputeBufferSizeAfterLimit$1()V

    .line 112
    .line 113
    .line 114
    throw p1

    .line 115
    :cond_72
    :goto_72
    iget v1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->totalBytesRetired:I

    .line 116
    .line 117
    add-int/2addr v1, v0

    .line 118
    iput v1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->totalBytesRetired:I

    .line 119
    .line 120
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->recomputeBufferSizeAfterLimit$1()V

    .line 121
    .line 122
    .line 123
    if-ge v0, p1, :cond_97

    .line 124
    .line 125
    iget v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    .line 126
    .line 127
    iget v1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->pos:I

    .line 128
    .line 129
    sub-int v1, v0, v1

    .line 130
    .line 131
    iput v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->pos:I

    .line 132
    .line 133
    const/4 v0, 0x1

    .line 134
    invoke-virtual {p0, v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->refillBuffer(I)V

    .line 135
    .line 136
    .line 137
    :goto_88
    sub-int v2, p1, v1

    .line 138
    .line 139
    iget v3, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    .line 140
    .line 141
    if-le v2, v3, :cond_95

    .line 142
    .line 143
    add-int/2addr v1, v3

    .line 144
    iput v3, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->pos:I

    .line 145
    .line 146
    invoke-virtual {p0, v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->refillBuffer(I)V

    .line 147
    .line 148
    .line 149
    goto :goto_88

    .line 150
    :cond_95
    iput v2, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->pos:I

    .line 151
    .line 152
    :cond_97
    return-void

    .line 153
    :cond_98
    sub-int/2addr v5, v2

    .line 154
    sub-int/2addr v5, v1

    .line 155
    invoke-virtual {p0, v5}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->skipRawBytes(I)V

    .line 156
    .line 157
    .line 158
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->truncatedMessage()Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;

    .line 159
    .line 160
    .line 161
    move-result-object p0

    .line 162
    throw p0

    .line 163
    :cond_a2
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->negativeSize()Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;

    .line 164
    .line 165
    .line 166
    move-result-object p0

    .line 167
    throw p0
.end method

.method public final tryRefillBuffer(I)Z
    .registers 9

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->buffer:[B

    .line 2
    .line 3
    iget v1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->pos:I

    .line 4
    .line 5
    add-int v2, v1, p1

    .line 6
    .line 7
    iget v3, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    .line 8
    .line 9
    if-le v2, v3, :cond_8c

    .line 10
    .line 11
    iget v2, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->totalBytesRetired:I

    .line 12
    .line 13
    const v4, 0x7fffffff

    .line 14
    .line 15
    .line 16
    sub-int v5, v4, v2

    .line 17
    .line 18
    sub-int/2addr v5, v1

    .line 19
    const/4 v6, 0x0

    .line 20
    if-le p1, v5, :cond_16

    .line 21
    .line 22
    goto :goto_61

    .line 23
    :cond_16
    add-int/2addr v2, v1

    .line 24
    add-int/2addr v2, p1

    .line 25
    iget v5, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->currentLimit:I

    .line 26
    .line 27
    if-le v2, v5, :cond_1d

    .line 28
    .line 29
    goto :goto_61

    .line 30
    :cond_1d
    if-lez v1, :cond_31

    .line 31
    .line 32
    if-le v3, v1, :cond_25

    .line 33
    .line 34
    sub-int/2addr v3, v1

    .line 35
    invoke-static {v0, v1, v0, v6, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 36
    .line 37
    .line 38
    :cond_25
    iget v2, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->totalBytesRetired:I

    .line 39
    .line 40
    add-int/2addr v2, v1

    .line 41
    iput v2, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->totalBytesRetired:I

    .line 42
    .line 43
    iget v2, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    .line 44
    .line 45
    sub-int/2addr v2, v1

    .line 46
    iput v2, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    .line 47
    .line 48
    iput v6, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->pos:I

    .line 49
    .line 50
    :cond_31
    iget-object v1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->input:Ljava/io/InputStream;

    .line 51
    .line 52
    iget v2, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    .line 53
    .line 54
    array-length v3, v0

    .line 55
    sub-int/2addr v3, v2

    .line 56
    iget v5, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->totalBytesRetired:I

    .line 57
    .line 58
    sub-int/2addr v4, v5

    .line 59
    sub-int/2addr v4, v2

    .line 60
    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    .line 61
    .line 62
    .line 63
    move-result v3

    .line 64
    :try_start_3f
    invoke-virtual {v1, v0, v2, v3}, Ljava/io/InputStream;->read([BII)I

    .line 65
    .line 66
    .line 67
    move-result v1
    :try_end_43
    .catch Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException; {:try_start_3f .. :try_end_43} :catch_87

    .line 68
    if-eqz v1, :cond_62

    .line 69
    .line 70
    const/4 v2, -0x1

    .line 71
    if-lt v1, v2, :cond_62

    .line 72
    .line 73
    array-length v0, v0

    .line 74
    if-gt v1, v0, :cond_62

    .line 75
    .line 76
    if-lez v1, :cond_61

    .line 77
    .line 78
    iget v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    .line 79
    .line 80
    add-int/2addr v0, v1

    .line 81
    iput v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    .line 82
    .line 83
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->recomputeBufferSizeAfterLimit$1()V

    .line 84
    .line 85
    .line 86
    iget v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->bufferSize:I

    .line 87
    .line 88
    if-ge v0, p1, :cond_5f

    .line 89
    .line 90
    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->tryRefillBuffer(I)Z

    .line 91
    .line 92
    .line 93
    move-result p0

    .line 94
    if-eqz p0, :cond_61

    .line 95
    .line 96
    :cond_5f
    const/4 p0, 0x1

    .line 97
    return p0

    .line 98
    :cond_61
    :goto_61
    return v6

    .line 99
    :cond_62
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 100
    .line 101
    iget-object p0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream$StreamDecoder;->input:Ljava/io/InputStream;

    .line 102
    .line 103
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 104
    .line 105
    .line 106
    move-result-object p0

    .line 107
    new-instance v0, Ljava/lang/StringBuilder;

    .line 108
    .line 109
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 110
    .line 111
    .line 112
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 113
    .line 114
    .line 115
    const-string p0, "#read(byte[]) returned invalid result: "

    .line 116
    .line 117
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 118
    .line 119
    .line 120
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 121
    .line 122
    .line 123
    const-string p0, "\nThe InputStream implementation is buggy."

    .line 124
    .line 125
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 126
    .line 127
    .line 128
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 129
    .line 130
    .line 131
    move-result-object p0

    .line 132
    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 133
    .line 134
    .line 135
    throw p1

    .line 136
    :catch_87
    move-exception p0

    .line 137
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->setThrownFromInputStream()V

    .line 138
    .line 139
    .line 140
    throw p0

    .line 141
    :cond_8c
    new-instance p0, Ljava/lang/IllegalStateException;

    .line 142
    .line 143
    new-instance v0, Ljava/lang/StringBuilder;

    .line 144
    .line 145
    const-string v1, "refillBuffer() called when "

    .line 146
    .line 147
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 148
    .line 149
    .line 150
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 151
    .line 152
    .line 153
    const-string p1, " bytes were already available in buffer"

    .line 154
    .line 155
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 156
    .line 157
    .line 158
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 159
    .line 160
    .line 161
    move-result-object p1

    .line 162
    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 163
    .line 164
    .line 165
    throw p0
.end method
