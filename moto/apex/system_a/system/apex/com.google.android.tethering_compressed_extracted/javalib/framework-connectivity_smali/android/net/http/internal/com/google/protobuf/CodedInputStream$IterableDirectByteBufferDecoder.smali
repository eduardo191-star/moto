.class final Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;
.super Landroid/net/http/internal/com/google/protobuf/CodedInputStream;
.source "CodedInputStream.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/http/internal/com/google/protobuf/CodedInputStream;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "IterableDirectByteBufferDecoder"
.end annotation


# instance fields
.field private blacklist bufferSizeAfterCurrentLimit:I

.field private blacklist currentAddress:J

.field private blacklist currentByteBuffer:Ljava/nio/ByteBuffer;

.field private blacklist currentByteBufferLimit:J

.field private blacklist currentByteBufferPos:J

.field private blacklist currentByteBufferStartPos:J

.field private blacklist currentLimit:I

.field private blacklist enableAliasing:Z

.field private final blacklist immutable:Z

.field private final blacklist input:Ljava/lang/Iterable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Iterable<",
            "Ljava/nio/ByteBuffer;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist iterator:Ljava/util/Iterator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Iterator<",
            "Ljava/nio/ByteBuffer;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist lastTag:I

.field private blacklist startOffset:I

.field private blacklist totalBufferSize:I

.field private blacklist totalBytesRead:I


# direct methods
.method private constructor blacklist <init>(Ljava/lang/Iterable;IZ)V
    .registers 6
    .param p2, "size"    # I
    .param p3, "immutableFlag"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Iterable<",
            "Ljava/nio/ByteBuffer;",
            ">;IZ)V"
        }
    .end annotation

    .line 3175
    .local p1, "inputBufs":Ljava/lang/Iterable;, "Ljava/lang/Iterable<Ljava/nio/ByteBuffer;>;"
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream;-><init>(Landroid/net/http/internal/com/google/protobuf/CodedInputStream-IA;)V

    .line 3142
    const v0, 0x7fffffff

    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentLimit:I

    .line 3176
    iput p2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->totalBufferSize:I

    .line 3177
    iput-object p1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->input:Ljava/lang/Iterable;

    .line 3178
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->input:Ljava/lang/Iterable;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    iput-object v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->iterator:Ljava/util/Iterator;

    .line 3179
    iput-boolean p3, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->immutable:Z

    .line 3180
    const/4 v0, 0x0

    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->totalBytesRead:I

    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->startOffset:I

    .line 3181
    if-nez p2, :cond_2d

    .line 3182
    sget-object v0, Landroid/net/http/internal/com/google/protobuf/Internal;->EMPTY_BYTE_BUFFER:Ljava/nio/ByteBuffer;

    iput-object v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentByteBuffer:Ljava/nio/ByteBuffer;

    .line 3183
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentByteBufferPos:J

    .line 3184
    iput-wide v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentByteBufferStartPos:J

    .line 3185
    iput-wide v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentByteBufferLimit:J

    .line 3186
    iput-wide v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentAddress:J

    goto :goto_30

    .line 3188
    :cond_2d
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->tryGetNextByteBuffer()V

    .line 3190
    :goto_30
    return-void
.end method

.method synthetic constructor blacklist <init>(Ljava/lang/Iterable;IZLandroid/net/http/internal/com/google/protobuf/CodedInputStream-IA;)V
    .registers 5

    invoke-direct {p0, p1, p2, p3}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;-><init>(Ljava/lang/Iterable;IZ)V

    return-void
.end method

.method private blacklist currentRemaining()J
    .registers 5

    .line 3927
    iget-wide v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentByteBufferLimit:J

    iget-wide v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentByteBufferPos:J

    sub-long/2addr v0, v2

    return-wide v0
.end method

.method private blacklist getNextByteBuffer()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 3194
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->iterator:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_c

    .line 3197
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->tryGetNextByteBuffer()V

    .line 3198
    return-void

    .line 3195
    :cond_c
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->truncatedMessage()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    throw v0
.end method

.method private blacklist readRawBytesTo([BII)V
    .registers 13
    .param p1, "bytes"    # [B
    .param p2, "offset"    # I
    .param p3, "length"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 3850
    if-ltz p3, :cond_35

    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->remaining()I

    move-result v0

    if-gt p3, v0, :cond_35

    .line 3851
    move v0, p3

    .line 3852
    .local v0, "l":I
    :goto_9
    if-lez v0, :cond_34

    .line 3853
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentRemaining()J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-nez v1, :cond_18

    .line 3854
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->getNextByteBuffer()V

    .line 3856
    :cond_18
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentRemaining()J

    move-result-wide v1

    long-to-int v1, v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 3857
    .local v1, "bytesToCopy":I
    iget-wide v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentByteBufferPos:J

    sub-int v4, p3, v0

    add-int/2addr v4, p2

    int-to-long v5, v4

    int-to-long v7, v1

    move-object v4, p1

    .end local p1    # "bytes":[B
    .local v4, "bytes":[B
    invoke-static/range {v2 .. v8}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->copyMemory(J[BJJ)V

    .line 3858
    sub-int/2addr v0, v1

    .line 3859
    iget-wide v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentByteBufferPos:J

    int-to-long v5, v1

    add-long/2addr v2, v5

    iput-wide v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentByteBufferPos:J

    .line 3860
    .end local v1    # "bytesToCopy":I
    goto :goto_9

    .line 3861
    .end local v4    # "bytes":[B
    .restart local p1    # "bytes":[B
    :cond_34
    return-void

    .line 3850
    .end local v0    # "l":I
    :cond_35
    move-object v4, p1

    .line 3864
    .end local p1    # "bytes":[B
    .restart local v4    # "bytes":[B
    if-gtz p3, :cond_40

    .line 3865
    if-nez p3, :cond_3b

    .line 3866
    return-void

    .line 3868
    :cond_3b
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->negativeSize()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p1

    throw p1

    .line 3871
    :cond_40
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->truncatedMessage()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p1

    throw p1
.end method

.method private blacklist recomputeBufferSizeAfterLimit()V
    .registers 4

    .line 3774
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->totalBufferSize:I

    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->bufferSizeAfterCurrentLimit:I

    add-int/2addr v0, v1

    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->totalBufferSize:I

    .line 3775
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->totalBufferSize:I

    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->startOffset:I

    sub-int/2addr v0, v1

    .line 3776
    .local v0, "bufferEnd":I
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentLimit:I

    if-le v0, v1, :cond_1e

    .line 3778
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentLimit:I

    sub-int v1, v0, v1

    iput v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->bufferSizeAfterCurrentLimit:I

    .line 3779
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->totalBufferSize:I

    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->bufferSizeAfterCurrentLimit:I

    sub-int/2addr v1, v2

    iput v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->totalBufferSize:I

    goto :goto_21

    .line 3781
    :cond_1e
    const/4 v1, 0x0

    iput v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->bufferSizeAfterCurrentLimit:I

    .line 3783
    :goto_21
    return-void
.end method

.method private blacklist remaining()I
    .registers 5

    .line 3917
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->totalBufferSize:I

    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->totalBytesRead:I

    sub-int/2addr v0, v1

    int-to-long v0, v0

    iget-wide v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentByteBufferPos:J

    sub-long/2addr v0, v2

    iget-wide v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentByteBufferStartPos:J

    add-long/2addr v0, v2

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

    .line 3903
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1
    const/16 v1, 0xa

    if-ge v0, v1, :cond_f

    .line 3904
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->readRawByte()B

    move-result v1

    if-ltz v1, :cond_c

    .line 3905
    return-void

    .line 3903
    :cond_c
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 3908
    .end local v0    # "i":I
    :cond_f
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->malformedVarint()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    throw v0
.end method

.method private blacklist slice(II)Ljava/nio/ByteBuffer;
    .registers 8
    .param p1, "begin"    # I
    .param p2, "end"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 3931
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentByteBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    .line 3932
    .local v0, "prevPos":I
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentByteBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->limit()I

    move-result v1

    .line 3935
    .local v1, "prevLimit":I
    iget-object v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentByteBuffer:Ljava/nio/ByteBuffer;

    .line 3937
    .local v2, "asBuffer":Ljava/nio/Buffer;
    :try_start_e
    invoke-virtual {v2, p1}, Ljava/nio/Buffer;->position(I)Ljava/nio/Buffer;

    .line 3938
    invoke-virtual {v2, p2}, Ljava/nio/Buffer;->limit(I)Ljava/nio/Buffer;

    .line 3939
    iget-object v3, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentByteBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->slice()Ljava/nio/ByteBuffer;

    move-result-object v3
    :try_end_1a
    .catch Ljava/lang/IllegalArgumentException; {:try_start_e .. :try_end_1a} :catch_23
    .catchall {:try_start_e .. :try_end_1a} :catchall_21

    .line 3943
    invoke-virtual {v2, v0}, Ljava/nio/Buffer;->position(I)Ljava/nio/Buffer;

    .line 3944
    invoke-virtual {v2, v1}, Ljava/nio/Buffer;->limit(I)Ljava/nio/Buffer;

    .line 3939
    return-object v3

    .line 3943
    :catchall_21
    move-exception v3

    goto :goto_29

    .line 3940
    :catch_23
    move-exception v3

    .line 3941
    .local v3, "e":Ljava/lang/IllegalArgumentException;
    :try_start_24
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->truncatedMessage()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v4

    .end local v0    # "prevPos":I
    .end local v1    # "prevLimit":I
    .end local v2    # "asBuffer":Ljava/nio/Buffer;
    .end local p0    # "this":Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;
    .end local p1    # "begin":I
    .end local p2    # "end":I
    throw v4
    :try_end_29
    .catchall {:try_start_24 .. :try_end_29} :catchall_21

    .line 3943
    .end local v3    # "e":Ljava/lang/IllegalArgumentException;
    .restart local v0    # "prevPos":I
    .restart local v1    # "prevLimit":I
    .restart local v2    # "asBuffer":Ljava/nio/Buffer;
    .restart local p0    # "this":Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;
    .restart local p1    # "begin":I
    .restart local p2    # "end":I
    :goto_29
    invoke-virtual {v2, v0}, Ljava/nio/Buffer;->position(I)Ljava/nio/Buffer;

    .line 3944
    invoke-virtual {v2, v1}, Ljava/nio/Buffer;->limit(I)Ljava/nio/Buffer;

    .line 3945
    throw v3
.end method

.method private blacklist tryGetNextByteBuffer()V
    .registers 6

    .line 3201
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->iterator:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/nio/ByteBuffer;

    iput-object v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentByteBuffer:Ljava/nio/ByteBuffer;

    .line 3202
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->totalBytesRead:I

    iget-wide v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentByteBufferPos:J

    iget-wide v3, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentByteBufferStartPos:J

    sub-long/2addr v1, v3

    long-to-int v1, v1

    add-int/2addr v0, v1

    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->totalBytesRead:I

    .line 3203
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentByteBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    int-to-long v0, v0

    iput-wide v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentByteBufferPos:J

    .line 3204
    iget-wide v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentByteBufferPos:J

    iput-wide v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentByteBufferStartPos:J

    .line 3205
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentByteBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->limit()I

    move-result v0

    int-to-long v0, v0

    iput-wide v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentByteBufferLimit:J

    .line 3206
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentByteBuffer:Ljava/nio/ByteBuffer;

    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->addressOffset(Ljava/nio/ByteBuffer;)J

    move-result-wide v0

    iput-wide v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentAddress:J

    .line 3207
    iget-wide v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentByteBufferPos:J

    iget-wide v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentAddress:J

    add-long/2addr v0, v2

    iput-wide v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentByteBufferPos:J

    .line 3208
    iget-wide v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentByteBufferStartPos:J

    iget-wide v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentAddress:J

    add-long/2addr v0, v2

    iput-wide v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentByteBufferStartPos:J

    .line 3209
    iget-wide v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentByteBufferLimit:J

    iget-wide v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentAddress:J

    add-long/2addr v0, v2

    iput-wide v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentByteBufferLimit:J

    .line 3210
    return-void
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

    .line 3230
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->lastTag:I

    if-ne v0, p1, :cond_5

    .line 3233
    return-void

    .line 3231
    :cond_5
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->invalidEndTag()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    throw v0
.end method

.method public blacklist enableAliasing(Z)V
    .registers 2
    .param p1, "enabled"    # Z

    .line 3748
    iput-boolean p1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->enableAliasing:Z

    .line 3749
    return-void
.end method

.method public blacklist getBytesUntilLimit()I
    .registers 3

    .line 3793
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentLimit:I

    const v1, 0x7fffffff

    if-ne v0, v1, :cond_9

    .line 3794
    const/4 v0, -0x1

    return v0

    .line 3797
    :cond_9
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentLimit:I

    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->getTotalBytesRead()I

    move-result v1

    sub-int/2addr v0, v1

    return v0
.end method

.method public blacklist getLastTag()I
    .registers 2

    .line 3237
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->lastTag:I

    return v0
.end method

.method public blacklist getTotalBytesRead()I
    .registers 5

    .line 3807
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->totalBytesRead:I

    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->startOffset:I

    sub-int/2addr v0, v1

    int-to-long v0, v0

    iget-wide v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentByteBufferPos:J

    add-long/2addr v0, v2

    iget-wide v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentByteBufferStartPos:J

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

    .line 3802
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->totalBytesRead:I

    int-to-long v0, v0

    iget-wide v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentByteBufferPos:J

    add-long/2addr v0, v2

    iget-wide v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentByteBufferStartPos:J

    sub-long/2addr v0, v2

    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->totalBufferSize:I

    int-to-long v2, v2

    cmp-long v0, v0, v2

    if-nez v0, :cond_12

    const/4 v0, 0x1

    goto :goto_13

    :cond_12
    const/4 v0, 0x0

    :goto_13
    return v0
.end method

.method public blacklist popLimit(I)V
    .registers 2
    .param p1, "oldLimit"    # I

    .line 3787
    iput p1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentLimit:I

    .line 3788
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->recomputeBufferSizeAfterLimit()V

    .line 3789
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

    .line 3758
    if-ltz p1, :cond_16

    .line 3761
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->getTotalBytesRead()I

    move-result v0

    add-int/2addr p1, v0

    .line 3762
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentLimit:I

    .line 3763
    .local v0, "oldLimit":I
    if-gt p1, v0, :cond_11

    .line 3766
    iput p1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentLimit:I

    .line 3768
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->recomputeBufferSizeAfterLimit()V

    .line 3770
    return v0

    .line 3764
    :cond_11
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->truncatedMessage()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v1

    throw v1

    .line 3759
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

    .line 3359
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->readRawVarint64()J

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

    .line 3528
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->readRawVarint32()I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->readRawBytes(I)[B

    move-result-object v0

    return-object v0
.end method

.method public blacklist readByteBuffer()Ljava/nio/ByteBuffer;
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 3533
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->readRawVarint32()I

    move-result v0

    .line 3534
    .local v0, "size":I
    if-lez v0, :cond_45

    int-to-long v1, v0

    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentRemaining()J

    move-result-wide v3

    cmp-long v1, v1, v3

    if-gtz v1, :cond_45

    .line 3535
    iget-boolean v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->immutable:Z

    if-nez v1, :cond_30

    iget-boolean v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->enableAliasing:Z

    if-eqz v1, :cond_30

    .line 3536
    iget-wide v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentByteBufferPos:J

    int-to-long v3, v0

    add-long/2addr v1, v3

    iput-wide v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentByteBufferPos:J

    .line 3537
    iget-wide v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentByteBufferPos:J

    iget-wide v3, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentAddress:J

    sub-long/2addr v1, v3

    int-to-long v3, v0

    sub-long/2addr v1, v3

    long-to-int v1, v1

    iget-wide v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentByteBufferPos:J

    iget-wide v4, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentAddress:J

    sub-long/2addr v2, v4

    long-to-int v2, v2

    invoke-direct {p0, v1, v2}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->slice(II)Ljava/nio/ByteBuffer;

    move-result-object v1

    return-object v1

    .line 3541
    :cond_30
    new-array v4, v0, [B

    .line 3542
    .local v4, "bytes":[B
    iget-wide v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentByteBufferPos:J

    const-wide/16 v5, 0x0

    int-to-long v7, v0

    invoke-static/range {v2 .. v8}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->copyMemory(J[BJJ)V

    .line 3543
    iget-wide v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentByteBufferPos:J

    int-to-long v5, v0

    add-long/2addr v1, v5

    iput-wide v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentByteBufferPos:J

    .line 3544
    invoke-static {v4}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v1

    return-object v1

    .line 3546
    .end local v4    # "bytes":[B
    :cond_45
    if-lez v0, :cond_58

    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->remaining()I

    move-result v1

    if-gt v0, v1, :cond_58

    .line 3547
    new-array v1, v0, [B

    .line 3548
    .local v1, "temp":[B
    const/4 v2, 0x0

    invoke-direct {p0, v1, v2, v0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->readRawBytesTo([BII)V

    .line 3549
    invoke-static {v1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v2

    return-object v2

    .line 3552
    .end local v1    # "temp":[B
    :cond_58
    if-nez v0, :cond_5d

    .line 3553
    sget-object v1, Landroid/net/http/internal/com/google/protobuf/Internal;->EMPTY_BYTE_BUFFER:Ljava/nio/ByteBuffer;

    return-object v1

    .line 3555
    :cond_5d
    if-gez v0, :cond_64

    .line 3556
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->negativeSize()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v1

    throw v1

    .line 3558
    :cond_64
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->truncatedMessage()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v1

    throw v1
.end method

.method public blacklist readBytes()Landroid/net/http/internal/com/google/protobuf/ByteString;
    .registers 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 3482
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->readRawVarint32()I

    move-result v0

    .line 3483
    .local v0, "size":I
    if-lez v0, :cond_44

    int-to-long v1, v0

    iget-wide v3, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentByteBufferLimit:J

    iget-wide v5, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentByteBufferPos:J

    sub-long/2addr v3, v5

    cmp-long v1, v1, v3

    if-gtz v1, :cond_44

    .line 3484
    iget-boolean v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->immutable:Z

    if-eqz v1, :cond_2f

    iget-boolean v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->enableAliasing:Z

    if-eqz v1, :cond_2f

    .line 3485
    iget-wide v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentByteBufferPos:J

    iget-wide v3, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentAddress:J

    sub-long/2addr v1, v3

    long-to-int v1, v1

    .line 3486
    .local v1, "idx":I
    add-int v2, v1, v0

    invoke-direct {p0, v1, v2}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->slice(II)Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-static {v2}, Landroid/net/http/internal/com/google/protobuf/ByteString;->wrap(Ljava/nio/ByteBuffer;)Landroid/net/http/internal/com/google/protobuf/ByteString;

    move-result-object v2

    .line 3487
    .local v2, "result":Landroid/net/http/internal/com/google/protobuf/ByteString;
    iget-wide v3, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentByteBufferPos:J

    int-to-long v5, v0

    add-long/2addr v3, v5

    iput-wide v3, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentByteBufferPos:J

    .line 3488
    return-object v2

    .line 3490
    .end local v1    # "idx":I
    .end local v2    # "result":Landroid/net/http/internal/com/google/protobuf/ByteString;
    :cond_2f
    new-array v7, v0, [B

    .line 3491
    .local v7, "bytes":[B
    iget-wide v5, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentByteBufferPos:J

    const-wide/16 v8, 0x0

    int-to-long v10, v0

    invoke-static/range {v5 .. v11}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->copyMemory(J[BJJ)V

    .line 3492
    iget-wide v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentByteBufferPos:J

    int-to-long v3, v0

    add-long/2addr v1, v3

    iput-wide v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentByteBufferPos:J

    .line 3493
    invoke-static {v7}, Landroid/net/http/internal/com/google/protobuf/ByteString;->wrap([B)Landroid/net/http/internal/com/google/protobuf/ByteString;

    move-result-object v1

    return-object v1

    .line 3495
    .end local v7    # "bytes":[B
    :cond_44
    if-lez v0, :cond_9d

    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->remaining()I

    move-result v1

    if-gt v0, v1, :cond_9d

    .line 3496
    iget-boolean v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->immutable:Z

    if-eqz v1, :cond_92

    iget-boolean v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->enableAliasing:Z

    if-eqz v1, :cond_92

    .line 3497
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 3498
    .local v1, "byteStrings":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/net/http/internal/com/google/protobuf/ByteString;>;"
    move v2, v0

    .line 3499
    .local v2, "l":I
    :goto_5a
    if-lez v2, :cond_8d

    .line 3500
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentRemaining()J

    move-result-wide v3

    const-wide/16 v5, 0x0

    cmp-long v3, v3, v5

    if-nez v3, :cond_69

    .line 3501
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->getNextByteBuffer()V

    .line 3503
    :cond_69
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentRemaining()J

    move-result-wide v3

    long-to-int v3, v3

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 3504
    .local v3, "bytesToCopy":I
    iget-wide v4, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentByteBufferPos:J

    iget-wide v6, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentAddress:J

    sub-long/2addr v4, v6

    long-to-int v4, v4

    .line 3505
    .local v4, "idx":I
    add-int v5, v4, v3

    invoke-direct {p0, v4, v5}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->slice(II)Ljava/nio/ByteBuffer;

    move-result-object v5

    invoke-static {v5}, Landroid/net/http/internal/com/google/protobuf/ByteString;->wrap(Ljava/nio/ByteBuffer;)Landroid/net/http/internal/com/google/protobuf/ByteString;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 3506
    sub-int/2addr v2, v3

    .line 3507
    iget-wide v5, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentByteBufferPos:J

    int-to-long v7, v3

    add-long/2addr v5, v7

    iput-wide v5, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentByteBufferPos:J

    .line 3508
    .end local v3    # "bytesToCopy":I
    .end local v4    # "idx":I
    goto :goto_5a

    .line 3509
    :cond_8d
    invoke-static {v1}, Landroid/net/http/internal/com/google/protobuf/ByteString;->copyFrom(Ljava/lang/Iterable;)Landroid/net/http/internal/com/google/protobuf/ByteString;

    move-result-object v3

    return-object v3

    .line 3511
    .end local v1    # "byteStrings":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/net/http/internal/com/google/protobuf/ByteString;>;"
    .end local v2    # "l":I
    :cond_92
    new-array v1, v0, [B

    .line 3512
    .local v1, "temp":[B
    const/4 v2, 0x0

    invoke-direct {p0, v1, v2, v0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->readRawBytesTo([BII)V

    .line 3513
    invoke-static {v1}, Landroid/net/http/internal/com/google/protobuf/ByteString;->wrap([B)Landroid/net/http/internal/com/google/protobuf/ByteString;

    move-result-object v2

    return-object v2

    .line 3517
    .end local v1    # "temp":[B
    :cond_9d
    if-nez v0, :cond_a2

    .line 3518
    sget-object v1, Landroid/net/http/internal/com/google/protobuf/ByteString;->EMPTY:Landroid/net/http/internal/com/google/protobuf/ByteString;

    return-object v1

    .line 3520
    :cond_a2
    if-gez v0, :cond_a9

    .line 3521
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->negativeSize()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v1

    throw v1

    .line 3523
    :cond_a9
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

    .line 3324
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->readRawLittleEndian64()J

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

    .line 3568
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->readRawVarint32()I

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

    .line 3354
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->readRawLittleEndian32()I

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

    .line 3349
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->readRawLittleEndian64()J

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

    .line 3329
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->readRawLittleEndian32()I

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

    .line 3431
    .local p2, "parser":Landroid/net/http/internal/com/google/protobuf/Parser;, "Landroid/net/http/internal/com/google/protobuf/Parser<TT;>;"
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->checkRecursionLimit()V

    .line 3432
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->groupDepth:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->groupDepth:I

    .line 3433
    invoke-interface {p2, p0, p3}, Landroid/net/http/internal/com/google/protobuf/Parser;->parsePartialFrom(Landroid/net/http/internal/com/google/protobuf/CodedInputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/MessageLite;

    .line 3434
    .local v0, "result":Landroid/net/http/internal/com/google/protobuf/MessageLite;, "TT;"
    const/4 v1, 0x4

    invoke-static {p1, v1}, Landroid/net/http/internal/com/google/protobuf/WireFormat;->makeTag(II)I

    move-result v1

    invoke-virtual {p0, v1}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->checkLastTagWas(I)V

    .line 3435
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->groupDepth:I

    add-int/lit8 v1, v1, -0x1

    iput v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->groupDepth:I

    .line 3436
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

    .line 3418
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->checkRecursionLimit()V

    .line 3419
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->groupDepth:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->groupDepth:I

    .line 3420
    invoke-interface {p2, p0, p3}, Landroid/net/http/internal/com/google/protobuf/MessageLite$Builder;->mergeFrom(Landroid/net/http/internal/com/google/protobuf/CodedInputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/MessageLite$Builder;

    .line 3421
    const/4 v0, 0x4

    invoke-static {p1, v0}, Landroid/net/http/internal/com/google/protobuf/WireFormat;->makeTag(II)I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->checkLastTagWas(I)V

    .line 3422
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->groupDepth:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->groupDepth:I

    .line 3423
    return-void
.end method

.method public blacklist readInt32()I
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 3344
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->readRawVarint32()I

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

    .line 3339
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->readRawVarint64()J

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

    .line 3466
    .local p1, "parser":Landroid/net/http/internal/com/google/protobuf/Parser;, "Landroid/net/http/internal/com/google/protobuf/Parser<TT;>;"
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->readRawVarint32()I

    move-result v0

    .line 3467
    .local v0, "length":I
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->checkRecursionLimit()V

    .line 3468
    invoke-virtual {p0, v0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->pushLimit(I)I

    move-result v1

    .line 3469
    .local v1, "oldLimit":I
    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->messageDepth:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->messageDepth:I

    .line 3470
    invoke-interface {p1, p0, p2}, Landroid/net/http/internal/com/google/protobuf/Parser;->parsePartialFrom(Landroid/net/http/internal/com/google/protobuf/CodedInputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/http/internal/com/google/protobuf/MessageLite;

    .line 3471
    .local v2, "result":Landroid/net/http/internal/com/google/protobuf/MessageLite;, "TT;"
    const/4 v3, 0x0

    invoke-virtual {p0, v3}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->checkLastTagWas(I)V

    .line 3472
    iget v3, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->messageDepth:I

    add-int/lit8 v3, v3, -0x1

    iput v3, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->messageDepth:I

    .line 3473
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->getBytesUntilLimit()I

    move-result v3

    if-nez v3, :cond_2b

    .line 3476
    invoke-virtual {p0, v1}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->popLimit(I)V

    .line 3477
    return-object v2

    .line 3474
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

    .line 3450
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->readRawVarint32()I

    move-result v0

    .line 3451
    .local v0, "length":I
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->checkRecursionLimit()V

    .line 3452
    invoke-virtual {p0, v0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->pushLimit(I)I

    move-result v1

    .line 3453
    .local v1, "oldLimit":I
    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->messageDepth:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->messageDepth:I

    .line 3454
    invoke-interface {p1, p0, p2}, Landroid/net/http/internal/com/google/protobuf/MessageLite$Builder;->mergeFrom(Landroid/net/http/internal/com/google/protobuf/CodedInputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/MessageLite$Builder;

    .line 3455
    const/4 v2, 0x0

    invoke-virtual {p0, v2}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->checkLastTagWas(I)V

    .line 3456
    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->messageDepth:I

    add-int/lit8 v2, v2, -0x1

    iput v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->messageDepth:I

    .line 3457
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->getBytesUntilLimit()I

    move-result v2

    if-nez v2, :cond_28

    .line 3460
    invoke-virtual {p0, v1}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->popLimit(I)V

    .line 3461
    return-void

    .line 3458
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

    .line 3813
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentRemaining()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_d

    .line 3814
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->getNextByteBuffer()V

    .line 3816
    :cond_d
    iget-wide v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentByteBufferPos:J

    const-wide/16 v2, 0x1

    add-long/2addr v2, v0

    iput-wide v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentByteBufferPos:J

    invoke-static {v0, v1}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getByte(J)B

    move-result v0

    return v0
.end method

.method public blacklist readRawBytes(I)[B
    .registers 10
    .param p1, "length"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 3821
    if-ltz p1, :cond_1c

    int-to-long v0, p1

    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentRemaining()J

    move-result-wide v2

    cmp-long v0, v0, v2

    if-gtz v0, :cond_1c

    .line 3822
    new-array v3, p1, [B

    .line 3823
    .local v3, "bytes":[B
    iget-wide v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentByteBufferPos:J

    const-wide/16 v4, 0x0

    int-to-long v6, p1

    invoke-static/range {v1 .. v7}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->copyMemory(J[BJJ)V

    .line 3824
    iget-wide v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentByteBufferPos:J

    int-to-long v4, p1

    add-long/2addr v0, v4

    iput-wide v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentByteBufferPos:J

    .line 3825
    return-object v3

    .line 3827
    .end local v3    # "bytes":[B
    :cond_1c
    if-ltz p1, :cond_2b

    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->remaining()I

    move-result v0

    if-gt p1, v0, :cond_2b

    .line 3828
    new-array v0, p1, [B

    .line 3829
    .local v0, "bytes":[B
    const/4 v1, 0x0

    invoke-direct {p0, v0, v1, p1}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->readRawBytesTo([BII)V

    .line 3830
    return-object v0

    .line 3833
    .end local v0    # "bytes":[B
    :cond_2b
    if-gtz p1, :cond_37

    .line 3834
    if-nez p1, :cond_32

    .line 3835
    sget-object v0, Landroid/net/http/internal/com/google/protobuf/Internal;->EMPTY_BYTE_ARRAY:[B

    return-object v0

    .line 3837
    :cond_32
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->negativeSize()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    throw v0

    .line 3841
    :cond_37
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

    .line 3708
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentRemaining()J

    move-result-wide v0

    const-wide/16 v2, 0x4

    cmp-long v0, v0, v2

    if-ltz v0, :cond_3c

    .line 3709
    iget-wide v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentByteBufferPos:J

    .line 3710
    .local v0, "tempPos":J
    iget-wide v4, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentByteBufferPos:J

    add-long/2addr v4, v2

    iput-wide v4, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentByteBufferPos:J

    .line 3711
    invoke-static {v0, v1}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getByte(J)B

    move-result v2

    and-int/lit16 v2, v2, 0xff

    const-wide/16 v3, 0x1

    add-long/2addr v3, v0

    .line 3712
    invoke-static {v3, v4}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getByte(J)B

    move-result v3

    and-int/lit16 v3, v3, 0xff

    shl-int/lit8 v3, v3, 0x8

    or-int/2addr v2, v3

    const-wide/16 v3, 0x2

    add-long/2addr v3, v0

    .line 3713
    invoke-static {v3, v4}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getByte(J)B

    move-result v3

    and-int/lit16 v3, v3, 0xff

    shl-int/lit8 v3, v3, 0x10

    or-int/2addr v2, v3

    const-wide/16 v3, 0x3

    add-long/2addr v3, v0

    .line 3714
    invoke-static {v3, v4}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getByte(J)B

    move-result v3

    and-int/lit16 v3, v3, 0xff

    shl-int/lit8 v3, v3, 0x18

    or-int/2addr v2, v3

    .line 3711
    return v2

    .line 3716
    .end local v0    # "tempPos":J
    :cond_3c
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->readRawByte()B

    move-result v0

    and-int/lit16 v0, v0, 0xff

    .line 3717
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->readRawByte()B

    move-result v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    .line 3718
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->readRawByte()B

    move-result v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x10

    or-int/2addr v0, v1

    .line 3719
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->readRawByte()B

    move-result v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x18

    or-int/2addr v0, v1

    .line 3716
    return v0
.end method

.method public blacklist readRawLittleEndian64()J
    .registers 19
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 3724
    move-object/from16 v0, p0

    invoke-direct {v0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentRemaining()J

    move-result-wide v1

    const-wide/16 v3, 0x8

    cmp-long v1, v1, v3

    const/16 v5, 0x30

    const/16 v6, 0x28

    const/16 v7, 0x20

    const/16 v8, 0x18

    const/16 v9, 0x10

    const/16 v10, 0x8

    const-wide/16 v11, 0xff

    if-ltz v1, :cond_7c

    .line 3725
    iget-wide v13, v0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentByteBufferPos:J

    .line 3726
    .local v13, "tempPos":J
    move-wide v15, v3

    const/16 v1, 0x38

    iget-wide v2, v0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentByteBufferPos:J

    add-long/2addr v2, v15

    iput-wide v2, v0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentByteBufferPos:J

    .line 3727
    invoke-static {v13, v14}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getByte(J)B

    move-result v2

    int-to-long v2, v2

    and-long/2addr v2, v11

    const-wide/16 v15, 0x1

    add-long/2addr v15, v13

    .line 3728
    invoke-static/range {v15 .. v16}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getByte(J)B

    move-result v4

    move v15, v1

    move-wide/from16 v16, v2

    int-to-long v1, v4

    and-long/2addr v1, v11

    shl-long/2addr v1, v10

    or-long v1, v16, v1

    const-wide/16 v3, 0x2

    add-long/2addr v3, v13

    .line 3729
    invoke-static {v3, v4}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getByte(J)B

    move-result v3

    int-to-long v3, v3

    and-long/2addr v3, v11

    shl-long/2addr v3, v9

    or-long/2addr v1, v3

    const-wide/16 v3, 0x3

    add-long/2addr v3, v13

    .line 3730
    invoke-static {v3, v4}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getByte(J)B

    move-result v3

    int-to-long v3, v3

    and-long/2addr v3, v11

    shl-long/2addr v3, v8

    or-long/2addr v1, v3

    const-wide/16 v3, 0x4

    add-long/2addr v3, v13

    .line 3731
    invoke-static {v3, v4}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getByte(J)B

    move-result v3

    int-to-long v3, v3

    and-long/2addr v3, v11

    shl-long/2addr v3, v7

    or-long/2addr v1, v3

    const-wide/16 v3, 0x5

    add-long/2addr v3, v13

    .line 3732
    invoke-static {v3, v4}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getByte(J)B

    move-result v3

    int-to-long v3, v3

    and-long/2addr v3, v11

    shl-long/2addr v3, v6

    or-long/2addr v1, v3

    const-wide/16 v3, 0x6

    add-long/2addr v3, v13

    .line 3733
    invoke-static {v3, v4}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getByte(J)B

    move-result v3

    int-to-long v3, v3

    and-long/2addr v3, v11

    shl-long/2addr v3, v5

    or-long/2addr v1, v3

    const-wide/16 v3, 0x7

    add-long/2addr v3, v13

    .line 3734
    invoke-static {v3, v4}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getByte(J)B

    move-result v3

    int-to-long v3, v3

    and-long/2addr v3, v11

    shl-long/2addr v3, v15

    or-long/2addr v1, v3

    .line 3727
    return-wide v1

    .line 3736
    .end local v13    # "tempPos":J
    :cond_7c
    const/16 v15, 0x38

    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->readRawByte()B

    move-result v1

    int-to-long v1, v1

    and-long/2addr v1, v11

    .line 3737
    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->readRawByte()B

    move-result v3

    int-to-long v3, v3

    and-long/2addr v3, v11

    shl-long/2addr v3, v10

    or-long/2addr v1, v3

    .line 3738
    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->readRawByte()B

    move-result v3

    int-to-long v3, v3

    and-long/2addr v3, v11

    shl-long/2addr v3, v9

    or-long/2addr v1, v3

    .line 3739
    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->readRawByte()B

    move-result v3

    int-to-long v3, v3

    and-long/2addr v3, v11

    shl-long/2addr v3, v8

    or-long/2addr v1, v3

    .line 3740
    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->readRawByte()B

    move-result v3

    int-to-long v3, v3

    and-long/2addr v3, v11

    shl-long/2addr v3, v7

    or-long/2addr v1, v3

    .line 3741
    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->readRawByte()B

    move-result v3

    int-to-long v3, v3

    and-long/2addr v3, v11

    shl-long/2addr v3, v6

    or-long/2addr v1, v3

    .line 3742
    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->readRawByte()B

    move-result v3

    int-to-long v3, v3

    and-long/2addr v3, v11

    shl-long/2addr v3, v5

    or-long/2addr v1, v3

    .line 3743
    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->readRawByte()B

    move-result v3

    int-to-long v3, v3

    and-long/2addr v3, v11

    shl-long/2addr v3, v15

    or-long/2addr v1, v3

    .line 3736
    return-wide v1
.end method

.method public blacklist readRawVarint32()I
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 3595
    iget-wide v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentByteBufferPos:J

    .line 3597
    .local v0, "tempPos":J
    iget-wide v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentByteBufferLimit:J

    iget-wide v4, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentByteBufferPos:J

    cmp-long v2, v2, v4

    if-nez v2, :cond_c

    .line 3598
    goto/16 :goto_94

    .line 3602
    :cond_c
    const-wide/16 v2, 0x1

    add-long v4, v0, v2

    .end local v0    # "tempPos":J
    .local v4, "tempPos":J
    invoke-static {v0, v1}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getByte(J)B

    move-result v0

    move v1, v0

    .local v1, "x":I
    if-ltz v0, :cond_1d

    .line 3603
    iget-wide v6, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentByteBufferPos:J

    add-long/2addr v6, v2

    iput-wide v6, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentByteBufferPos:J

    .line 3604
    return v1

    .line 3605
    :cond_1d
    iget-wide v6, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentByteBufferLimit:J

    iget-wide v8, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentByteBufferPos:J

    sub-long/2addr v6, v8

    const-wide/16 v8, 0xa

    cmp-long v0, v6, v8

    if-gez v0, :cond_2a

    .line 3606
    goto/16 :goto_94

    .line 3607
    :cond_2a
    add-long v6, v4, v2

    .end local v4    # "tempPos":J
    .local v6, "tempPos":J
    invoke-static {v4, v5}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getByte(J)B

    move-result v0

    shl-int/lit8 v0, v0, 0x7

    xor-int/2addr v0, v1

    move v1, v0

    if-gez v0, :cond_3a

    .line 3608
    xor-int/lit8 v0, v1, -0x80

    .end local v1    # "x":I
    .local v0, "x":I
    goto/16 :goto_a8

    .line 3609
    .end local v0    # "x":I
    .restart local v1    # "x":I
    :cond_3a
    add-long v4, v6, v2

    .end local v6    # "tempPos":J
    .restart local v4    # "tempPos":J
    invoke-static {v6, v7}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getByte(J)B

    move-result v0

    shl-int/lit8 v0, v0, 0xe

    xor-int/2addr v0, v1

    move v1, v0

    if-ltz v0, :cond_4b

    .line 3610
    xor-int/lit16 v0, v1, 0x3f80

    move-wide v6, v4

    .end local v1    # "x":I
    .restart local v0    # "x":I
    goto/16 :goto_a8

    .line 3611
    .end local v0    # "x":I
    .restart local v1    # "x":I
    :cond_4b
    add-long v6, v4, v2

    .end local v4    # "tempPos":J
    .restart local v6    # "tempPos":J
    invoke-static {v4, v5}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getByte(J)B

    move-result v0

    shl-int/lit8 v0, v0, 0x15

    xor-int/2addr v0, v1

    move v1, v0

    if-gez v0, :cond_5c

    .line 3612
    const v0, -0x1fc080

    xor-int/2addr v0, v1

    .end local v1    # "x":I
    .restart local v0    # "x":I
    goto :goto_a8

    .line 3614
    .end local v0    # "x":I
    .restart local v1    # "x":I
    :cond_5c
    add-long v4, v6, v2

    .end local v6    # "tempPos":J
    .restart local v4    # "tempPos":J
    invoke-static {v6, v7}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getByte(J)B

    move-result v0

    .line 3615
    .local v0, "y":I
    shl-int/lit8 v6, v0, 0x1c

    xor-int/2addr v1, v6

    .line 3616
    const v6, 0xfe03f80

    xor-int/2addr v1, v6

    .line 3617
    if-gez v0, :cond_a6

    add-long v6, v4, v2

    .line 3618
    .end local v4    # "tempPos":J
    .restart local v6    # "tempPos":J
    invoke-static {v4, v5}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getByte(J)B

    move-result v4

    if-gez v4, :cond_a4

    add-long v4, v6, v2

    .line 3619
    .end local v6    # "tempPos":J
    .restart local v4    # "tempPos":J
    invoke-static {v6, v7}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getByte(J)B

    move-result v6

    if-gez v6, :cond_a1

    add-long v6, v4, v2

    .line 3620
    .end local v4    # "tempPos":J
    .restart local v6    # "tempPos":J
    invoke-static {v4, v5}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getByte(J)B

    move-result v4

    if-gez v4, :cond_9f

    add-long v4, v6, v2

    .line 3621
    .end local v6    # "tempPos":J
    .restart local v4    # "tempPos":J
    invoke-static {v6, v7}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getByte(J)B

    move-result v6

    if-gez v6, :cond_9c

    add-long v6, v4, v2

    .line 3622
    .end local v4    # "tempPos":J
    .restart local v6    # "tempPos":J
    invoke-static {v4, v5}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getByte(J)B

    move-result v2

    if-gez v2, :cond_9a

    .line 3623
    nop

    .line 3629
    .end local v0    # "y":I
    .end local v1    # "x":I
    .end local v6    # "tempPos":J
    :goto_94
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->readRawVarint64SlowPath()J

    move-result-wide v0

    long-to-int v0, v0

    return v0

    .line 3622
    .restart local v0    # "y":I
    .restart local v1    # "x":I
    .restart local v6    # "tempPos":J
    :cond_9a
    move v0, v1

    goto :goto_a8

    .line 3621
    .end local v6    # "tempPos":J
    .restart local v4    # "tempPos":J
    :cond_9c
    move v0, v1

    move-wide v6, v4

    goto :goto_a8

    .line 3620
    .end local v4    # "tempPos":J
    .restart local v6    # "tempPos":J
    :cond_9f
    move v0, v1

    goto :goto_a8

    .line 3619
    .end local v6    # "tempPos":J
    .restart local v4    # "tempPos":J
    :cond_a1
    move v0, v1

    move-wide v6, v4

    goto :goto_a8

    .line 3618
    .end local v4    # "tempPos":J
    .restart local v6    # "tempPos":J
    :cond_a4
    move v0, v1

    goto :goto_a8

    .line 3617
    .end local v6    # "tempPos":J
    .restart local v4    # "tempPos":J
    :cond_a6
    move v0, v1

    move-wide v6, v4

    .line 3626
    .end local v1    # "x":I
    .end local v4    # "tempPos":J
    .local v0, "x":I
    .restart local v6    # "tempPos":J
    :goto_a8
    iput-wide v6, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentByteBufferPos:J

    .line 3627
    return v0
.end method

.method public blacklist readRawVarint64()J
    .registers 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 3636
    iget-wide v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentByteBufferPos:J

    .line 3638
    .local v0, "tempPos":J
    iget-wide v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentByteBufferLimit:J

    iget-wide v4, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentByteBufferPos:J

    cmp-long v2, v2, v4

    if-nez v2, :cond_c

    .line 3639
    goto/16 :goto_e4

    .line 3644
    :cond_c
    const-wide/16 v2, 0x1

    add-long v4, v0, v2

    .end local v0    # "tempPos":J
    .local v4, "tempPos":J
    invoke-static {v0, v1}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getByte(J)B

    move-result v0

    move v1, v0

    .local v1, "y":I
    if-ltz v0, :cond_1e

    .line 3645
    iget-wide v6, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentByteBufferPos:J

    add-long/2addr v6, v2

    iput-wide v6, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentByteBufferPos:J

    .line 3646
    int-to-long v2, v1

    return-wide v2

    .line 3647
    :cond_1e
    iget-wide v6, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentByteBufferLimit:J

    iget-wide v8, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentByteBufferPos:J

    sub-long/2addr v6, v8

    const-wide/16 v8, 0xa

    cmp-long v0, v6, v8

    if-gez v0, :cond_2b

    .line 3648
    goto/16 :goto_e4

    .line 3649
    :cond_2b
    add-long v6, v4, v2

    .end local v4    # "tempPos":J
    .local v6, "tempPos":J
    invoke-static {v4, v5}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getByte(J)B

    move-result v0

    shl-int/lit8 v0, v0, 0x7

    xor-int/2addr v0, v1

    move v1, v0

    if-gez v0, :cond_3c

    .line 3650
    xor-int/lit8 v0, v1, -0x80

    int-to-long v2, v0

    .local v2, "x":J
    goto/16 :goto_ed

    .line 3651
    .end local v2    # "x":J
    :cond_3c
    add-long v4, v6, v2

    .end local v6    # "tempPos":J
    .restart local v4    # "tempPos":J
    invoke-static {v6, v7}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getByte(J)B

    move-result v0

    shl-int/lit8 v0, v0, 0xe

    xor-int/2addr v0, v1

    move v1, v0

    if-ltz v0, :cond_4e

    .line 3652
    xor-int/lit16 v0, v1, 0x3f80

    int-to-long v2, v0

    move-wide v6, v4

    .restart local v2    # "x":J
    goto/16 :goto_ed

    .line 3653
    .end local v2    # "x":J
    :cond_4e
    add-long v6, v4, v2

    .end local v4    # "tempPos":J
    .restart local v6    # "tempPos":J
    invoke-static {v4, v5}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getByte(J)B

    move-result v0

    shl-int/lit8 v0, v0, 0x15

    xor-int/2addr v0, v1

    move v1, v0

    if-gez v0, :cond_61

    .line 3654
    const v0, -0x1fc080

    xor-int/2addr v0, v1

    int-to-long v2, v0

    .restart local v2    # "x":J
    goto/16 :goto_ed

    .line 3655
    .end local v2    # "x":J
    :cond_61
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

    if-ltz v0, :cond_7b

    .line 3656
    const-wide/32 v2, 0xfe03f80

    xor-long/2addr v2, v6

    move-wide v6, v8

    .end local v6    # "x":J
    .restart local v2    # "x":J
    goto/16 :goto_ed

    .line 3657
    .end local v2    # "x":J
    .restart local v6    # "x":J
    :cond_7b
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

    if-gez v0, :cond_93

    .line 3658
    const-wide v2, -0x7f01fc080L

    xor-long/2addr v2, v6

    move-wide v6, v4

    .end local v6    # "x":J
    .restart local v2    # "x":J
    goto :goto_ed

    .line 3659
    .end local v2    # "x":J
    .restart local v6    # "x":J
    :cond_93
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

    if-ltz v0, :cond_ab

    .line 3660
    const-wide v2, 0x3f80fe03f80L

    xor-long/2addr v2, v6

    move-wide v6, v8

    .end local v6    # "x":J
    .restart local v2    # "x":J
    goto :goto_ed

    .line 3661
    .end local v2    # "x":J
    .restart local v6    # "x":J
    :cond_ab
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

    if-gez v0, :cond_c3

    .line 3662
    const-wide v2, -0x1fc07f01fc080L

    xor-long/2addr v2, v6

    move-wide v6, v4

    .end local v6    # "x":J
    .restart local v2    # "x":J
    goto :goto_ed

    .line 3671
    .end local v2    # "x":J
    .restart local v6    # "x":J
    :cond_c3
    add-long v8, v4, v2

    .end local v4    # "tempPos":J
    .restart local v8    # "tempPos":J
    invoke-static {v4, v5}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getByte(J)B

    move-result v0

    int-to-long v4, v0

    const/16 v0, 0x38

    shl-long/2addr v4, v0

    xor-long/2addr v4, v6

    .line 3672
    .end local v6    # "x":J
    .local v4, "x":J
    const-wide v6, 0xfe03f80fe03f80L

    xor-long/2addr v4, v6

    .line 3681
    cmp-long v0, v4, v10

    if-gez v0, :cond_eb

    .line 3682
    add-long v6, v8, v2

    .end local v8    # "tempPos":J
    .local v6, "tempPos":J
    invoke-static {v8, v9}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->getByte(J)B

    move-result v0

    int-to-long v2, v0

    cmp-long v0, v2, v10

    if-gez v0, :cond_e9

    .line 3683
    nop

    .line 3690
    .end local v1    # "y":I
    .end local v4    # "x":J
    .end local v6    # "tempPos":J
    :goto_e4
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->readRawVarint64SlowPath()J

    move-result-wide v0

    return-wide v0

    .line 3682
    .restart local v1    # "y":I
    .restart local v4    # "x":J
    .restart local v6    # "tempPos":J
    :cond_e9
    move-wide v2, v4

    goto :goto_ed

    .line 3681
    .end local v6    # "tempPos":J
    .restart local v8    # "tempPos":J
    :cond_eb
    move-wide v2, v4

    move-wide v6, v8

    .line 3687
    .end local v4    # "x":J
    .end local v8    # "tempPos":J
    .restart local v2    # "x":J
    .restart local v6    # "tempPos":J
    :goto_ed
    iput-wide v6, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentByteBufferPos:J

    .line 3688
    return-wide v2
.end method

.method blacklist readRawVarint64SlowPath()J
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 3695
    const-wide/16 v0, 0x0

    .line 3696
    .local v0, "result":J
    const/4 v2, 0x0

    .local v2, "shift":I
    :goto_3
    const/16 v3, 0x40

    if-ge v2, v3, :cond_18

    .line 3697
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->readRawByte()B

    move-result v3

    .line 3698
    .local v3, "b":B
    and-int/lit8 v4, v3, 0x7f

    int-to-long v4, v4

    shl-long/2addr v4, v2

    or-long/2addr v0, v4

    .line 3699
    and-int/lit16 v4, v3, 0x80

    if-nez v4, :cond_15

    .line 3700
    return-wide v0

    .line 3696
    .end local v3    # "b":B
    :cond_15
    add-int/lit8 v2, v2, 0x7

    goto :goto_3

    .line 3703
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

    .line 3573
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->readRawLittleEndian32()I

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

    .line 3578
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->readRawLittleEndian64()J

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

    .line 3583
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->readRawVarint32()I

    move-result v0

    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->decodeZigZag32(I)I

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

    .line 3588
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->readRawVarint64()J

    move-result-wide v0

    invoke-static {v0, v1}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->decodeZigZag64(J)J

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

    .line 3364
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->readRawVarint32()I

    move-result v0

    .line 3365
    .local v0, "size":I
    if-lez v0, :cond_28

    int-to-long v1, v0

    iget-wide v3, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentByteBufferLimit:J

    iget-wide v5, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentByteBufferPos:J

    sub-long/2addr v3, v5

    cmp-long v1, v1, v3

    if-gtz v1, :cond_28

    .line 3366
    new-array v4, v0, [B

    .line 3367
    .local v4, "bytes":[B
    iget-wide v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentByteBufferPos:J

    const-wide/16 v5, 0x0

    int-to-long v7, v0

    invoke-static/range {v2 .. v8}, Landroid/net/http/internal/com/google/protobuf/UnsafeUtil;->copyMemory(J[BJJ)V

    .line 3368
    new-instance v1, Ljava/lang/String;

    sget-object v2, Landroid/net/http/internal/com/google/protobuf/Internal;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v1, v4, v2}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 3369
    .local v1, "result":Ljava/lang/String;
    iget-wide v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentByteBufferPos:J

    int-to-long v5, v0

    add-long/2addr v2, v5

    iput-wide v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentByteBufferPos:J

    .line 3370
    return-object v1

    .line 3371
    .end local v1    # "result":Ljava/lang/String;
    .end local v4    # "bytes":[B
    :cond_28
    if-lez v0, :cond_3e

    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->remaining()I

    move-result v1

    if-gt v0, v1, :cond_3e

    .line 3373
    new-array v1, v0, [B

    .line 3374
    .local v1, "bytes":[B
    const/4 v2, 0x0

    invoke-direct {p0, v1, v2, v0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->readRawBytesTo([BII)V

    .line 3375
    new-instance v2, Ljava/lang/String;

    sget-object v3, Landroid/net/http/internal/com/google/protobuf/Internal;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v2, v1, v3}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 3376
    .local v2, "result":Ljava/lang/String;
    return-object v2

    .line 3379
    .end local v1    # "bytes":[B
    .end local v2    # "result":Ljava/lang/String;
    :cond_3e
    if-nez v0, :cond_43

    .line 3380
    const-string v1, ""

    return-object v1

    .line 3382
    :cond_43
    if-gez v0, :cond_4a

    .line 3383
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->negativeSize()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v1

    throw v1

    .line 3385
    :cond_4a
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

    .line 3390
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->readRawVarint32()I

    move-result v0

    .line 3391
    .local v0, "size":I
    if-lez v0, :cond_23

    int-to-long v1, v0

    iget-wide v3, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentByteBufferLimit:J

    iget-wide v5, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentByteBufferPos:J

    sub-long/2addr v3, v5

    cmp-long v1, v1, v3

    if-gtz v1, :cond_23

    .line 3392
    iget-wide v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentByteBufferPos:J

    iget-wide v3, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentByteBufferStartPos:J

    sub-long/2addr v1, v3

    long-to-int v1, v1

    .line 3393
    .local v1, "bufferPos":I
    iget-object v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentByteBuffer:Ljava/nio/ByteBuffer;

    invoke-static {v2, v1, v0}, Landroid/net/http/internal/com/google/protobuf/Utf8;->decodeUtf8(Ljava/nio/ByteBuffer;II)Ljava/lang/String;

    move-result-object v2

    .line 3394
    .local v2, "result":Ljava/lang/String;
    iget-wide v3, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentByteBufferPos:J

    int-to-long v5, v0

    add-long/2addr v3, v5

    iput-wide v3, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentByteBufferPos:J

    .line 3395
    return-object v2

    .line 3397
    .end local v1    # "bufferPos":I
    .end local v2    # "result":Ljava/lang/String;
    :cond_23
    if-ltz v0, :cond_36

    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->remaining()I

    move-result v1

    if-gt v0, v1, :cond_36

    .line 3398
    new-array v1, v0, [B

    .line 3399
    .local v1, "bytes":[B
    const/4 v2, 0x0

    invoke-direct {p0, v1, v2, v0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->readRawBytesTo([BII)V

    .line 3400
    invoke-static {v1, v2, v0}, Landroid/net/http/internal/com/google/protobuf/Utf8;->decodeUtf8([BII)Ljava/lang/String;

    move-result-object v2

    return-object v2

    .line 3403
    .end local v1    # "bytes":[B
    :cond_36
    if-nez v0, :cond_3b

    .line 3404
    const-string v1, ""

    return-object v1

    .line 3406
    :cond_3b
    if-gtz v0, :cond_42

    .line 3407
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->negativeSize()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v1

    throw v1

    .line 3409
    :cond_42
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

    .line 3214
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->isAtEnd()Z

    move-result v0

    if-eqz v0, :cond_a

    .line 3215
    const/4 v0, 0x0

    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->lastTag:I

    .line 3216
    return v0

    .line 3219
    :cond_a
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->readRawVarint32()I

    move-result v0

    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->lastTag:I

    .line 3220
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->lastTag:I

    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/WireFormat;->getTagFieldNumber(I)I

    move-result v0

    if-eqz v0, :cond_1b

    .line 3225
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->lastTag:I

    return v0

    .line 3223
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

    .line 3563
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->readRawVarint32()I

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

    .line 3334
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->readRawVarint64()J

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

    .line 3443
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;->getEmptyRegistry()Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;

    move-result-object v0

    invoke-virtual {p0, p1, p2, v0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->readGroup(ILandroid/net/http/internal/com/google/protobuf/MessageLite$Builder;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)V

    .line 3444
    return-void
.end method

.method public blacklist resetSizeCounter()V
    .registers 5

    .line 3753
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->totalBytesRead:I

    int-to-long v0, v0

    iget-wide v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentByteBufferPos:J

    add-long/2addr v0, v2

    iget-wide v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentByteBufferStartPos:J

    sub-long/2addr v0, v2

    long-to-int v0, v0

    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->startOffset:I

    .line 3754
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

    .line 3242
    invoke-static {p1}, Landroid/net/http/internal/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result v0

    const/4 v1, 0x4

    const/4 v2, 0x1

    packed-switch v0, :pswitch_data_3a

    .line 3264
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->invalidWireType()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    move-result-object v0

    throw v0

    .line 3261
    :pswitch_e
    invoke-virtual {p0, v1}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->skipRawBytes(I)V

    .line 3262
    return v2

    .line 3258
    :pswitch_12
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->checkValidEndTag()V

    .line 3259
    const/4 v0, 0x0

    return v0

    .line 3253
    :pswitch_17
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->skipMessage()V

    .line 3254
    nop

    .line 3255
    invoke-static {p1}, Landroid/net/http/internal/com/google/protobuf/WireFormat;->getTagFieldNumber(I)I

    move-result v0

    invoke-static {v0, v1}, Landroid/net/http/internal/com/google/protobuf/WireFormat;->makeTag(II)I

    move-result v0

    .line 3254
    invoke-virtual {p0, v0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->checkLastTagWas(I)V

    .line 3256
    return v2

    .line 3250
    :pswitch_27
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->readRawVarint32()I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->skipRawBytes(I)V

    .line 3251
    return v2

    .line 3247
    :pswitch_2f
    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->skipRawBytes(I)V

    .line 3248
    return v2

    .line 3244
    :pswitch_35
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->skipRawVarint()V

    .line 3245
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

    .line 3270
    invoke-static {p1}, Landroid/net/http/internal/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result v0

    const/4 v1, 0x1

    packed-switch v0, :pswitch_data_56

    .line 3316
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->invalidWireType()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    move-result-object v0

    throw v0

    .line 3310
    :pswitch_d
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->readRawLittleEndian32()I

    move-result v0

    .line 3311
    .local v0, "value":I
    invoke-virtual {p2, p1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 3312
    invoke-virtual {p2, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeFixed32NoTag(I)V

    .line 3313
    return v1

    .line 3305
    .end local v0    # "value":I
    :pswitch_18
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->checkValidEndTag()V

    .line 3306
    const/4 v0, 0x0

    return v0

    .line 3294
    :pswitch_1d
    invoke-virtual {p2, p1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 3295
    invoke-virtual {p0, p2}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->skipMessage(Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;)V

    .line 3296
    nop

    .line 3298
    invoke-static {p1}, Landroid/net/http/internal/com/google/protobuf/WireFormat;->getTagFieldNumber(I)I

    move-result v0

    .line 3297
    const/4 v2, 0x4

    invoke-static {v0, v2}, Landroid/net/http/internal/com/google/protobuf/WireFormat;->makeTag(II)I

    move-result v0

    .line 3299
    .local v0, "endtag":I
    invoke-virtual {p0, v0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->checkLastTagWas(I)V

    .line 3300
    invoke-virtual {p2, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 3301
    return v1

    .line 3287
    .end local v0    # "endtag":I
    :pswitch_34
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->readBytes()Landroid/net/http/internal/com/google/protobuf/ByteString;

    move-result-object v0

    .line 3288
    .local v0, "value":Landroid/net/http/internal/com/google/protobuf/ByteString;
    invoke-virtual {p2, p1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 3289
    invoke-virtual {p2, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeBytesNoTag(Landroid/net/http/internal/com/google/protobuf/ByteString;)V

    .line 3290
    return v1

    .line 3280
    .end local v0    # "value":Landroid/net/http/internal/com/google/protobuf/ByteString;
    :pswitch_3f
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->readRawLittleEndian64()J

    move-result-wide v2

    .line 3281
    .local v2, "value":J
    invoke-virtual {p2, p1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 3282
    invoke-virtual {p2, v2, v3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeFixed64NoTag(J)V

    .line 3283
    return v1

    .line 3273
    .end local v2    # "value":J
    :pswitch_4a
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->readInt64()J

    move-result-wide v2

    .line 3274
    .restart local v2    # "value":J
    invoke-virtual {p2, p1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 3275
    invoke-virtual {p2, v2, v3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeUInt64NoTag(J)V

    .line 3276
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
    .registers 8
    .param p1, "length"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 3876
    if-ltz p1, :cond_35

    int-to-long v0, p1

    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->totalBufferSize:I

    iget v3, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->totalBytesRead:I

    sub-int/2addr v2, v3

    int-to-long v2, v2

    iget-wide v4, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentByteBufferPos:J

    sub-long/2addr v2, v4

    iget-wide v4, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentByteBufferStartPos:J

    add-long/2addr v2, v4

    cmp-long v0, v0, v2

    if-gtz v0, :cond_35

    .line 3883
    move v0, p1

    .line 3884
    .local v0, "l":I
    :goto_14
    if-lez v0, :cond_34

    .line 3885
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentRemaining()J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-nez v1, :cond_23

    .line 3886
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->getNextByteBuffer()V

    .line 3888
    :cond_23
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentRemaining()J

    move-result-wide v1

    long-to-int v1, v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 3889
    .local v1, "rl":I
    sub-int/2addr v0, v1

    .line 3890
    iget-wide v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentByteBufferPos:J

    int-to-long v4, v1

    add-long/2addr v2, v4

    iput-wide v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;->currentByteBufferPos:J

    .line 3891
    .end local v1    # "rl":I
    goto :goto_14

    .line 3892
    :cond_34
    return-void

    .line 3895
    .end local v0    # "l":I
    :cond_35
    if-gez p1, :cond_3c

    .line 3896
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->negativeSize()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    throw v0

    .line 3898
    :cond_3c
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->truncatedMessage()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    throw v0
.end method
