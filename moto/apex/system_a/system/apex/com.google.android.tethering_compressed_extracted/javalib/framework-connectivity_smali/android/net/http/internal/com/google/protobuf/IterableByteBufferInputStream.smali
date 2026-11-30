.class final Landroid/net/http/internal/com/google/protobuf/IterableByteBufferInputStream;
.super Ljava/io/InputStream;
.source "IterableByteBufferInputStream.java"


# instance fields
.field private blacklist currentAddress:J

.field private blacklist currentArray:[B

.field private blacklist currentArrayOffset:I

.field private blacklist currentByteBuffer:Ljava/nio/ByteBuffer;

.field private blacklist currentByteBufferPos:I

.field private blacklist currentIndex:I

.field private blacklist dataSize:I

.field private blacklist hasArray:Z

.field private blacklist iterator:Ljava/util/Iterator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Iterator<",
            "Ljava/nio/ByteBuffer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor blacklist <init>(Ljava/lang/Iterable;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Iterable<",
            "Ljava/nio/ByteBuffer;",
            ">;)V"
        }
    .end annotation

    .line 55
    .local p1, "data":Ljava/lang/Iterable;, "Ljava/lang/Iterable<Ljava/nio/ByteBuffer;>;"
    invoke-direct {p0}, Ljava/io/InputStream;-><init>()V

    .line 56
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    iput-object v0, p0, Landroid/net/http/internal/com/google/protobuf/IterableByteBufferInputStream;->iterator:Ljava/util/Iterator;

    .line 57
    const/4 v0, 0x0

    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/IterableByteBufferInputStream;->dataSize:I

    .line 58
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_10
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_23

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/nio/ByteBuffer;

    .line 59
    .local v2, "unused":Ljava/nio/ByteBuffer;
    iget v3, p0, Landroid/net/http/internal/com/google/protobuf/IterableByteBufferInputStream;->dataSize:I

    add-int/lit8 v3, v3, 0x1

    iput v3, p0, Landroid/net/http/internal/com/google/protobuf/IterableByteBufferInputStream;->dataSize:I

    .line 60
    .end local v2    # "unused":Ljava/nio/ByteBuffer;
    goto :goto_10

    .line 61
    :cond_23
    const/4 v1, -0x1

    iput v1, p0, Landroid/net/http/internal/com/google/protobuf/IterableByteBufferInputStream;->currentIndex:I

    .line 63
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/IterableByteBufferInputStream;->getNextByteBuffer()Z

    move-result v1

    if-nez v1, :cond_38

    .line 64
    sget-object v1, Landroid/net/http/internal/com/google/protobuf/Internal;->EMPTY_BYTE_BUFFER:Ljava/nio/ByteBuffer;

    iput-object v1, p0, Landroid/net/http/internal/com/google/protobuf/IterableByteBufferInputStream;->currentByteBuffer:Ljava/nio/ByteBuffer;

    .line 65
    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/IterableByteBufferInputStream;->currentIndex:I

    .line 66
    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/IterableByteBufferInputStream;->currentByteBufferPos:I

    .line 67
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Landroid/net/http/internal/com/google/protobuf/IterableByteBufferInputStream;->currentAddress:J

    .line 69
    :cond_38
    return-void
.end method

.method private blacklist getNextByteBuffer()Z
    .registers 5

    .line 75
    nop

    :cond_1
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/IterableByteBufferInputStream;->currentIndex:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/IterableByteBufferInputStream;->currentIndex:I

    .line 76
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/IterableByteBufferInputStream;->iterator:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    const/4 v2, 0x0

    if-nez v0, :cond_11

    .line 77
    return v2

    .line 79
    :cond_11
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/IterableByteBufferInputStream;->iterator:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/nio/ByteBuffer;

    iput-object v0, p0, Landroid/net/http/internal/com/google/protobuf/IterableByteBufferInputStream;->currentByteBuffer:Ljava/nio/ByteBuffer;

    .line 80
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/IterableByteBufferInputStream;->currentByteBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 81
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/IterableByteBufferInputStream;->currentByteBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/IterableByteBufferInputStream;->currentByteBufferPos:I

    .line 82
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/IterableByteBufferInputStream;->currentByteBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->hasArray()Z

    move-result v0

    if-eqz v0, :cond_46

    .line 83
    iput-boolean v1, p0, Landroid/net/http/internal/com/google/protobuf/IterableByteBufferInputStream;->hasArray:Z

    .line 84
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/IterableByteBufferInputStream;->currentByteBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v0

    iput-object v0, p0, Landroid/net/http/internal/com/google/protobuf/IterableByteBufferInputStream;->currentArray:[B

    .line 85
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/IterableByteBufferInputStream;->currentByteBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->arrayOffset()I

    move-result v0

    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/IterableByteBufferInputStream;->currentArrayOffset:I

    goto :goto_53

    .line 87
    :cond_46
    iput-boolean v2, p0, Landroid/net/http/internal/com/google/protobuf/IterableByteBufferInputStream;->hasArray:Z

    .line 88
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/IterableByteBufferInputStream;->currentByteBuffer:Ljava/nio/ByteBuffer;

    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->addressOffset(Ljava/nio/ByteBuffer;)J

    move-result-wide v2

    iput-wide v2, p0, Landroid/net/http/internal/com/google/protobuf/IterableByteBufferInputStream;->currentAddress:J

    .line 89
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/net/http/internal/com/google/protobuf/IterableByteBufferInputStream;->currentArray:[B

    .line 91
    :goto_53
    return v1
.end method

.method private blacklist updateCurrentByteBufferPos(I)V
    .registers 4
    .param p1, "numberOfBytesRead"    # I

    .line 95
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/IterableByteBufferInputStream;->currentByteBufferPos:I

    add-int/2addr v0, p1

    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/IterableByteBufferInputStream;->currentByteBufferPos:I

    .line 96
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/IterableByteBufferInputStream;->currentByteBufferPos:I

    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/IterableByteBufferInputStream;->currentByteBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->limit()I

    move-result v1

    if-ne v0, v1, :cond_12

    .line 97
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/IterableByteBufferInputStream;->getNextByteBuffer()Z

    .line 99
    :cond_12
    return-void
.end method


# virtual methods
.method public whitelist test-api read()I
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 103
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/IterableByteBufferInputStream;->currentIndex:I

    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/IterableByteBufferInputStream;->dataSize:I

    if-ne v0, v1, :cond_8

    .line 104
    const/4 v0, -0x1

    return v0

    .line 106
    :cond_8
    iget-boolean v0, p0, Landroid/net/http/internal/com/google/protobuf/IterableByteBufferInputStream;->hasArray:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_1c

    .line 107
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/IterableByteBufferInputStream;->currentArray:[B

    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/IterableByteBufferInputStream;->currentByteBufferPos:I

    iget v3, p0, Landroid/net/http/internal/com/google/protobuf/IterableByteBufferInputStream;->currentArrayOffset:I

    add-int/2addr v2, v3

    aget-byte v0, v0, v2

    and-int/lit16 v0, v0, 0xff

    .line 108
    .local v0, "result":I
    invoke-direct {p0, v1}, Landroid/net/http/internal/com/google/protobuf/IterableByteBufferInputStream;->updateCurrentByteBufferPos(I)V

    .line 109
    return v0

    .line 111
    .end local v0    # "result":I
    :cond_1c
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/IterableByteBufferInputStream;->currentByteBufferPos:I

    int-to-long v2, v0

    iget-wide v4, p0, Landroid/net/http/internal/com/google/protobuf/IterableByteBufferInputStream;->currentAddress:J

    add-long/2addr v2, v4

    invoke-static {v2, v3}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getByte(J)B

    move-result v0

    and-int/lit16 v0, v0, 0xff

    .line 112
    .restart local v0    # "result":I
    invoke-direct {p0, v1}, Landroid/net/http/internal/com/google/protobuf/IterableByteBufferInputStream;->updateCurrentByteBufferPos(I)V

    .line 113
    return v0
.end method

.method public whitelist test-api read([BII)I
    .registers 8
    .param p1, "output"    # [B
    .param p2, "offset"    # I
    .param p3, "length"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 119
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/IterableByteBufferInputStream;->currentIndex:I

    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/IterableByteBufferInputStream;->dataSize:I

    if-ne v0, v1, :cond_8

    .line 120
    const/4 v0, -0x1

    return v0

    .line 122
    :cond_8
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/IterableByteBufferInputStream;->currentByteBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->limit()I

    move-result v0

    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/IterableByteBufferInputStream;->currentByteBufferPos:I

    sub-int/2addr v0, v1

    .line 123
    .local v0, "remaining":I
    if-le p3, v0, :cond_14

    .line 124
    move p3, v0

    .line 126
    :cond_14
    iget-boolean v1, p0, Landroid/net/http/internal/com/google/protobuf/IterableByteBufferInputStream;->hasArray:Z

    if-eqz v1, :cond_26

    .line 127
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/IterableByteBufferInputStream;->currentArray:[B

    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/IterableByteBufferInputStream;->currentByteBufferPos:I

    iget v3, p0, Landroid/net/http/internal/com/google/protobuf/IterableByteBufferInputStream;->currentArrayOffset:I

    add-int/2addr v2, v3

    invoke-static {v1, v2, p1, p2, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 129
    invoke-direct {p0, p3}, Landroid/net/http/internal/com/google/protobuf/IterableByteBufferInputStream;->updateCurrentByteBufferPos(I)V

    goto :goto_40

    .line 131
    :cond_26
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/IterableByteBufferInputStream;->currentByteBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->position()I

    move-result v1

    .line 132
    .local v1, "prevPos":I
    iget-object v2, p0, Landroid/net/http/internal/com/google/protobuf/IterableByteBufferInputStream;->currentByteBuffer:Ljava/nio/ByteBuffer;

    iget v3, p0, Landroid/net/http/internal/com/google/protobuf/IterableByteBufferInputStream;->currentByteBufferPos:I

    invoke-static {v2, v3}, Landroid/net/http/internal/com/google/protobuf/Java8Compatibility;->position(Ljava/nio/Buffer;I)V

    .line 133
    iget-object v2, p0, Landroid/net/http/internal/com/google/protobuf/IterableByteBufferInputStream;->currentByteBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v2, p1, p2, p3}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    .line 134
    iget-object v2, p0, Landroid/net/http/internal/com/google/protobuf/IterableByteBufferInputStream;->currentByteBuffer:Ljava/nio/ByteBuffer;

    invoke-static {v2, v1}, Landroid/net/http/internal/com/google/protobuf/Java8Compatibility;->position(Ljava/nio/Buffer;I)V

    .line 135
    invoke-direct {p0, p3}, Landroid/net/http/internal/com/google/protobuf/IterableByteBufferInputStream;->updateCurrentByteBufferPos(I)V

    .line 137
    .end local v1    # "prevPos":I
    :goto_40
    return p3
.end method
