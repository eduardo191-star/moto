.class final Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;
.super Landroid/net/http/internal/com/google/protobuf/CodedInputStream;
.source "CodedInputStream.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/http/internal/com/google/protobuf/CodedInputStream;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ArrayDecoder"
.end annotation


# instance fields
.field private final blacklist buffer:[B

.field private blacklist bufferSizeAfterLimit:I

.field private blacklist currentLimit:I

.field private blacklist enableAliasing:Z

.field private final blacklist immutable:Z

.field private blacklist lastTag:I

.field private blacklist limit:I

.field private blacklist pos:I

.field private blacklist startPos:I


# direct methods
.method private constructor blacklist <init>([BIIZ)V
    .registers 6
    .param p1, "buffer"    # [B
    .param p2, "offset"    # I
    .param p3, "len"    # I
    .param p4, "immutable"    # Z

    .line 630
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream;-><init>(Landroid/net/http/internal/com/google/protobuf/CodedInputStream-IA;)V

    .line 628
    const v0, 0x7fffffff

    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->currentLimit:I

    .line 631
    iput-object p1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->buffer:[B

    .line 632
    add-int v0, p2, p3

    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->limit:I

    .line 633
    iput p2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->pos:I

    .line 634
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->pos:I

    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->startPos:I

    .line 635
    iput-boolean p4, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->immutable:Z

    .line 636
    return-void
.end method

.method synthetic constructor blacklist <init>([BIIZLandroid/net/http/internal/com/google/protobuf/CodedInputStream-IA;)V
    .registers 6

    invoke-direct {p0, p1, p2, p3, p4}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;-><init>([BIIZ)V

    return-void
.end method

.method private blacklist recomputeBufferSizeAfterLimit()V
    .registers 4

    .line 1202
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->limit:I

    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->bufferSizeAfterLimit:I

    add-int/2addr v0, v1

    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->limit:I

    .line 1203
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->limit:I

    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->startPos:I

    sub-int/2addr v0, v1

    .line 1204
    .local v0, "bufferEnd":I
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->currentLimit:I

    if-le v0, v1, :cond_1e

    .line 1206
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->currentLimit:I

    sub-int v1, v0, v1

    iput v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->bufferSizeAfterLimit:I

    .line 1207
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->limit:I

    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->bufferSizeAfterLimit:I

    sub-int/2addr v1, v2

    iput v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->limit:I

    goto :goto_21

    .line 1209
    :cond_1e
    const/4 v1, 0x0

    iput v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->bufferSizeAfterLimit:I

    .line 1211
    :goto_21
    return-void
.end method

.method private blacklist skipRawVarint()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1023
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->limit:I

    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->pos:I

    sub-int/2addr v0, v1

    const/16 v1, 0xa

    if-lt v0, v1, :cond_d

    .line 1024
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->skipRawVarintFastPath()V

    goto :goto_10

    .line 1026
    :cond_d
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->skipRawVarintSlowPath()V

    .line 1028
    :goto_10
    return-void
.end method

.method private blacklist skipRawVarintFastPath()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1031
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1
    const/16 v1, 0xa

    if-ge v0, v1, :cond_15

    .line 1032
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->buffer:[B

    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->pos:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->pos:I

    aget-byte v1, v1, v2

    if-ltz v1, :cond_12

    .line 1033
    return-void

    .line 1031
    :cond_12
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 1036
    .end local v0    # "i":I
    :cond_15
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

    .line 1040
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1
    const/16 v1, 0xa

    if-ge v0, v1, :cond_f

    .line 1041
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->readRawByte()B

    move-result v1

    if-ltz v1, :cond_c

    .line 1042
    return-void

    .line 1040
    :cond_c
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 1045
    .end local v0    # "i":I
    :cond_f
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->malformedVarint()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    throw v0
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

    .line 656
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->lastTag:I

    if-ne v0, p1, :cond_5

    .line 659
    return-void

    .line 657
    :cond_5
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->invalidEndTag()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    throw v0
.end method

.method public blacklist enableAliasing(Z)V
    .registers 2
    .param p1, "enabled"    # Z

    .line 1172
    iput-boolean p1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->enableAliasing:Z

    .line 1173
    return-void
.end method

.method public blacklist getBytesUntilLimit()I
    .registers 3

    .line 1221
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->currentLimit:I

    const v1, 0x7fffffff

    if-ne v0, v1, :cond_9

    .line 1222
    const/4 v0, -0x1

    return v0

    .line 1225
    :cond_9
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->currentLimit:I

    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->getTotalBytesRead()I

    move-result v1

    sub-int/2addr v0, v1

    return v0
.end method

.method public blacklist getLastTag()I
    .registers 2

    .line 663
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->lastTag:I

    return v0
.end method

.method public blacklist getTotalBytesRead()I
    .registers 3

    .line 1235
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->pos:I

    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->startPos:I

    sub-int/2addr v0, v1

    return v0
.end method

.method public blacklist isAtEnd()Z
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1230
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->pos:I

    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->limit:I

    if-ne v0, v1, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    return v0
.end method

.method public blacklist popLimit(I)V
    .registers 2
    .param p1, "oldLimit"    # I

    .line 1215
    iput p1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->currentLimit:I

    .line 1216
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->recomputeBufferSizeAfterLimit()V

    .line 1217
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

    .line 1182
    if-ltz p1, :cond_1d

    .line 1185
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->getTotalBytesRead()I

    move-result v0

    add-int/2addr p1, v0

    .line 1186
    if-ltz p1, :cond_18

    .line 1190
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->currentLimit:I

    .line 1191
    .local v0, "oldLimit":I
    if-gt p1, v0, :cond_13

    .line 1194
    iput p1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->currentLimit:I

    .line 1196
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->recomputeBufferSizeAfterLimit()V

    .line 1198
    return v0

    .line 1192
    :cond_13
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->truncatedMessage()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v1

    throw v1

    .line 1188
    .end local v0    # "oldLimit":I
    :cond_18
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->sizeLimitExceeded()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    throw v0

    .line 1183
    :cond_1d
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

    .line 785
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->readRawVarint64()J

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
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 916
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->readRawVarint32()I

    move-result v0

    .line 917
    .local v0, "size":I
    invoke-virtual {p0, v0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->readRawBytes(I)[B

    move-result-object v1

    return-object v1
.end method

.method public blacklist readByteBuffer()Ljava/nio/ByteBuffer;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 922
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->readRawVarint32()I

    move-result v0

    .line 923
    .local v0, "size":I
    if-lez v0, :cond_38

    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->limit:I

    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->pos:I

    sub-int/2addr v1, v2

    if-gt v0, v1, :cond_38

    .line 930
    iget-boolean v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->immutable:Z

    if-nez v1, :cond_22

    iget-boolean v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->enableAliasing:Z

    if-eqz v1, :cond_22

    .line 931
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->buffer:[B

    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->pos:I

    invoke-static {v1, v2, v0}, Ljava/nio/ByteBuffer;->wrap([BII)Ljava/nio/ByteBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->slice()Ljava/nio/ByteBuffer;

    move-result-object v1

    goto :goto_31

    .line 932
    :cond_22
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->buffer:[B

    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->pos:I

    iget v3, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->pos:I

    add-int/2addr v3, v0

    invoke-static {v1, v2, v3}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v1

    invoke-static {v1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v1

    :goto_31
    nop

    .line 933
    .local v1, "result":Ljava/nio/ByteBuffer;
    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->pos:I

    add-int/2addr v2, v0

    iput v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->pos:I

    .line 935
    return-object v1

    .line 938
    .end local v1    # "result":Ljava/nio/ByteBuffer;
    :cond_38
    if-nez v0, :cond_3d

    .line 939
    sget-object v1, Landroid/net/http/internal/com/google/protobuf/Internal;->EMPTY_BYTE_BUFFER:Ljava/nio/ByteBuffer;

    return-object v1

    .line 941
    :cond_3d
    if-gez v0, :cond_44

    .line 942
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->negativeSize()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v1

    throw v1

    .line 944
    :cond_44
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->truncatedMessage()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v1

    throw v1
.end method

.method public blacklist readBytes()Landroid/net/http/internal/com/google/protobuf/ByteString;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 896
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->readRawVarint32()I

    move-result v0

    .line 897
    .local v0, "size":I
    if-lez v0, :cond_2d

    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->limit:I

    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->pos:I

    sub-int/2addr v1, v2

    if-gt v0, v1, :cond_2d

    .line 901
    iget-boolean v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->immutable:Z

    if-eqz v1, :cond_1e

    iget-boolean v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->enableAliasing:Z

    if-eqz v1, :cond_1e

    .line 902
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->buffer:[B

    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->pos:I

    invoke-static {v1, v2, v0}, Landroid/net/http/internal/com/google/protobuf/ByteString;->wrap([BII)Landroid/net/http/internal/com/google/protobuf/ByteString;

    move-result-object v1

    goto :goto_26

    .line 903
    :cond_1e
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->buffer:[B

    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->pos:I

    invoke-static {v1, v2, v0}, Landroid/net/http/internal/com/google/protobuf/ByteString;->copyFrom([BII)Landroid/net/http/internal/com/google/protobuf/ByteString;

    move-result-object v1

    :goto_26
    nop

    .line 904
    .local v1, "result":Landroid/net/http/internal/com/google/protobuf/ByteString;
    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->pos:I

    add-int/2addr v2, v0

    iput v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->pos:I

    .line 905
    return-object v1

    .line 907
    .end local v1    # "result":Landroid/net/http/internal/com/google/protobuf/ByteString;
    :cond_2d
    if-nez v0, :cond_32

    .line 908
    sget-object v1, Landroid/net/http/internal/com/google/protobuf/ByteString;->EMPTY:Landroid/net/http/internal/com/google/protobuf/ByteString;

    return-object v1

    .line 911
    :cond_32
    invoke-virtual {p0, v0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->readRawBytes(I)[B

    move-result-object v1

    invoke-static {v1}, Landroid/net/http/internal/com/google/protobuf/ByteString;->wrap([B)Landroid/net/http/internal/com/google/protobuf/ByteString;

    move-result-object v1

    return-object v1
.end method

.method public blacklist readDouble()D
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 750
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->readRawLittleEndian64()J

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

    .line 954
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->readRawVarint32()I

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

    .line 780
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->readRawLittleEndian32()I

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

    .line 775
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->readRawLittleEndian64()J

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

    .line 755
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->readRawLittleEndian32()I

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

    .line 845
    .local p2, "parser":Landroid/net/http/internal/com/google/protobuf/Parser;, "Landroid/net/http/internal/com/google/protobuf/Parser<TT;>;"
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->checkRecursionLimit()V

    .line 846
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->groupDepth:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->groupDepth:I

    .line 847
    invoke-interface {p2, p0, p3}, Landroid/net/http/internal/com/google/protobuf/Parser;->parsePartialFrom(Landroid/net/http/internal/com/google/protobuf/CodedInputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/MessageLite;

    .line 848
    .local v0, "result":Landroid/net/http/internal/com/google/protobuf/MessageLite;, "TT;"
    const/4 v1, 0x4

    invoke-static {p1, v1}, Landroid/net/http/internal/com/google/protobuf/WireFormat;->makeTag(II)I

    move-result v1

    invoke-virtual {p0, v1}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->checkLastTagWas(I)V

    .line 849
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->groupDepth:I

    add-int/lit8 v1, v1, -0x1

    iput v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->groupDepth:I

    .line 850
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

    .line 832
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->checkRecursionLimit()V

    .line 833
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->groupDepth:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->groupDepth:I

    .line 834
    invoke-interface {p2, p0, p3}, Landroid/net/http/internal/com/google/protobuf/MessageLite$Builder;->mergeFrom(Landroid/net/http/internal/com/google/protobuf/CodedInputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/MessageLite$Builder;

    .line 835
    const/4 v0, 0x4

    invoke-static {p1, v0}, Landroid/net/http/internal/com/google/protobuf/WireFormat;->makeTag(II)I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->checkLastTagWas(I)V

    .line 836
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->groupDepth:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->groupDepth:I

    .line 837
    return-void
.end method

.method public blacklist readInt32()I
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 770
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->readRawVarint32()I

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

    .line 765
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->readRawVarint64()J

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

    .line 880
    .local p1, "parser":Landroid/net/http/internal/com/google/protobuf/Parser;, "Landroid/net/http/internal/com/google/protobuf/Parser<TT;>;"
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->readRawVarint32()I

    move-result v0

    .line 881
    .local v0, "length":I
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->checkRecursionLimit()V

    .line 882
    invoke-virtual {p0, v0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->pushLimit(I)I

    move-result v1

    .line 883
    .local v1, "oldLimit":I
    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->messageDepth:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->messageDepth:I

    .line 884
    invoke-interface {p1, p0, p2}, Landroid/net/http/internal/com/google/protobuf/Parser;->parsePartialFrom(Landroid/net/http/internal/com/google/protobuf/CodedInputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/http/internal/com/google/protobuf/MessageLite;

    .line 885
    .local v2, "result":Landroid/net/http/internal/com/google/protobuf/MessageLite;, "TT;"
    const/4 v3, 0x0

    invoke-virtual {p0, v3}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->checkLastTagWas(I)V

    .line 886
    iget v3, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->messageDepth:I

    add-int/lit8 v3, v3, -0x1

    iput v3, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->messageDepth:I

    .line 887
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->getBytesUntilLimit()I

    move-result v3

    if-nez v3, :cond_2b

    .line 890
    invoke-virtual {p0, v1}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->popLimit(I)V

    .line 891
    return-object v2

    .line 888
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

    .line 864
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->readRawVarint32()I

    move-result v0

    .line 865
    .local v0, "length":I
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->checkRecursionLimit()V

    .line 866
    invoke-virtual {p0, v0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->pushLimit(I)I

    move-result v1

    .line 867
    .local v1, "oldLimit":I
    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->messageDepth:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->messageDepth:I

    .line 868
    invoke-interface {p1, p0, p2}, Landroid/net/http/internal/com/google/protobuf/MessageLite$Builder;->mergeFrom(Landroid/net/http/internal/com/google/protobuf/CodedInputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/MessageLite$Builder;

    .line 869
    const/4 v2, 0x0

    invoke-virtual {p0, v2}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->checkLastTagWas(I)V

    .line 870
    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->messageDepth:I

    add-int/lit8 v2, v2, -0x1

    iput v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->messageDepth:I

    .line 871
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->getBytesUntilLimit()I

    move-result v2

    if-nez v2, :cond_28

    .line 874
    invoke-virtual {p0, v1}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->popLimit(I)V

    .line 875
    return-void

    .line 872
    :cond_28
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->truncatedMessage()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v2

    throw v2
.end method

.method public blacklist readRawByte()B
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1240
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->pos:I

    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->limit:I

    if-eq v0, v1, :cond_11

    .line 1243
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->buffer:[B

    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->pos:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->pos:I

    aget-byte v0, v0, v1

    return v0

    .line 1241
    :cond_11
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->truncatedMessage()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    throw v0
.end method

.method public blacklist readRawBytes(I)[B
    .registers 5
    .param p1, "length"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1248
    if-lez p1, :cond_19

    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->limit:I

    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->pos:I

    sub-int/2addr v0, v1

    if-gt p1, v0, :cond_19

    .line 1249
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->pos:I

    .line 1250
    .local v0, "tempPos":I
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->pos:I

    add-int/2addr v1, p1

    iput v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->pos:I

    .line 1251
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->buffer:[B

    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->pos:I

    invoke-static {v1, v0, v2}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v1

    return-object v1

    .line 1254
    .end local v0    # "tempPos":I
    :cond_19
    if-gtz p1, :cond_25

    .line 1255
    if-nez p1, :cond_20

    .line 1256
    sget-object v0, Landroid/net/http/internal/com/google/protobuf/Internal;->EMPTY_BYTE_ARRAY:[B

    return-object v0

    .line 1258
    :cond_20
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->negativeSize()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    throw v0

    .line 1261
    :cond_25
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->truncatedMessage()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    throw v0
.end method

.method public blacklist readRawLittleEndian32()I
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1136
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->pos:I

    .line 1138
    .local v0, "tempPos":I
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->limit:I

    sub-int/2addr v1, v0

    const/4 v2, 0x4

    if-lt v1, v2, :cond_2e

    .line 1142
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->buffer:[B

    .line 1143
    .local v1, "buffer":[B
    add-int/lit8 v2, v0, 0x4

    iput v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->pos:I

    .line 1144
    aget-byte v2, v1, v0

    and-int/lit16 v2, v2, 0xff

    add-int/lit8 v3, v0, 0x1

    aget-byte v3, v1, v3

    and-int/lit16 v3, v3, 0xff

    shl-int/lit8 v3, v3, 0x8

    or-int/2addr v2, v3

    add-int/lit8 v3, v0, 0x2

    aget-byte v3, v1, v3

    and-int/lit16 v3, v3, 0xff

    shl-int/lit8 v3, v3, 0x10

    or-int/2addr v2, v3

    add-int/lit8 v3, v0, 0x3

    aget-byte v3, v1, v3

    and-int/lit16 v3, v3, 0xff

    shl-int/lit8 v3, v3, 0x18

    or-int/2addr v2, v3

    return v2

    .line 1139
    .end local v1    # "buffer":[B
    :cond_2e
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->truncatedMessage()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v1

    throw v1
.end method

.method public blacklist readRawLittleEndian64()J
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1152
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->pos:I

    .line 1154
    .local v0, "tempPos":I
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->limit:I

    sub-int/2addr v1, v0

    const/16 v2, 0x8

    if-lt v1, v2, :cond_5c

    .line 1158
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->buffer:[B

    .line 1159
    .local v1, "buffer":[B
    add-int/lit8 v3, v0, 0x8

    iput v3, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->pos:I

    .line 1160
    aget-byte v3, v1, v0

    int-to-long v3, v3

    const-wide/16 v5, 0xff

    and-long/2addr v3, v5

    add-int/lit8 v7, v0, 0x1

    aget-byte v7, v1, v7

    int-to-long v7, v7

    and-long/2addr v7, v5

    shl-long/2addr v7, v2

    or-long v2, v3, v7

    add-int/lit8 v4, v0, 0x2

    aget-byte v4, v1, v4

    int-to-long v7, v4

    and-long/2addr v7, v5

    const/16 v4, 0x10

    shl-long/2addr v7, v4

    or-long/2addr v2, v7

    add-int/lit8 v4, v0, 0x3

    aget-byte v4, v1, v4

    int-to-long v7, v4

    and-long/2addr v7, v5

    const/16 v4, 0x18

    shl-long/2addr v7, v4

    or-long/2addr v2, v7

    add-int/lit8 v4, v0, 0x4

    aget-byte v4, v1, v4

    int-to-long v7, v4

    and-long/2addr v7, v5

    const/16 v4, 0x20

    shl-long/2addr v7, v4

    or-long/2addr v2, v7

    add-int/lit8 v4, v0, 0x5

    aget-byte v4, v1, v4

    int-to-long v7, v4

    and-long/2addr v7, v5

    const/16 v4, 0x28

    shl-long/2addr v7, v4

    or-long/2addr v2, v7

    add-int/lit8 v4, v0, 0x6

    aget-byte v4, v1, v4

    int-to-long v7, v4

    and-long/2addr v7, v5

    const/16 v4, 0x30

    shl-long/2addr v7, v4

    or-long/2addr v2, v7

    add-int/lit8 v4, v0, 0x7

    aget-byte v4, v1, v4

    int-to-long v7, v4

    and-long v4, v7, v5

    const/16 v6, 0x38

    shl-long/2addr v4, v6

    or-long/2addr v2, v4

    return-wide v2

    .line 1155
    .end local v1    # "buffer":[B
    :cond_5c
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->truncatedMessage()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v1

    throw v1
.end method

.method public blacklist readRawVarint32()I
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 984
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->pos:I

    .line 986
    .local v0, "tempPos":I
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->limit:I

    if-ne v1, v0, :cond_8

    .line 987
    goto/16 :goto_74

    .line 990
    :cond_8
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->buffer:[B

    .line 992
    .local v1, "buffer":[B
    add-int/lit8 v2, v0, 0x1

    .end local v0    # "tempPos":I
    .local v2, "tempPos":I
    aget-byte v0, v1, v0

    move v3, v0

    .local v3, "x":I
    if-ltz v0, :cond_14

    .line 993
    iput v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->pos:I

    .line 994
    return v3

    .line 995
    :cond_14
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->limit:I

    sub-int/2addr v0, v2

    const/16 v4, 0x9

    if-ge v0, v4, :cond_1c

    .line 996
    goto :goto_74

    .line 997
    :cond_1c
    add-int/lit8 v0, v2, 0x1

    .end local v2    # "tempPos":I
    .restart local v0    # "tempPos":I
    aget-byte v2, v1, v2

    shl-int/lit8 v2, v2, 0x7

    xor-int/2addr v2, v3

    move v3, v2

    if-gez v2, :cond_29

    .line 998
    xor-int/lit8 v2, v3, -0x80

    .end local v3    # "x":I
    .local v2, "x":I
    goto :goto_7f

    .line 999
    .end local v2    # "x":I
    .restart local v3    # "x":I
    :cond_29
    add-int/lit8 v2, v0, 0x1

    .end local v0    # "tempPos":I
    .local v2, "tempPos":I
    aget-byte v0, v1, v0

    shl-int/lit8 v0, v0, 0xe

    xor-int/2addr v0, v3

    move v3, v0

    if-ltz v0, :cond_39

    .line 1000
    xor-int/lit16 v0, v3, 0x3f80

    move v5, v2

    move v2, v0

    move v0, v5

    .end local v3    # "x":I
    .local v0, "x":I
    goto :goto_7f

    .line 1001
    .end local v0    # "x":I
    .restart local v3    # "x":I
    :cond_39
    add-int/lit8 v0, v2, 0x1

    .end local v2    # "tempPos":I
    .local v0, "tempPos":I
    aget-byte v2, v1, v2

    shl-int/lit8 v2, v2, 0x15

    xor-int/2addr v2, v3

    move v3, v2

    if-gez v2, :cond_48

    .line 1002
    const v2, -0x1fc080

    xor-int/2addr v2, v3

    .end local v3    # "x":I
    .local v2, "x":I
    goto :goto_7f

    .line 1004
    .end local v2    # "x":I
    .restart local v3    # "x":I
    :cond_48
    add-int/lit8 v2, v0, 0x1

    .end local v0    # "tempPos":I
    .local v2, "tempPos":I
    aget-byte v0, v1, v0

    .line 1005
    .local v0, "y":I
    shl-int/lit8 v4, v0, 0x1c

    xor-int/2addr v3, v4

    .line 1006
    const v4, 0xfe03f80

    xor-int/2addr v3, v4

    .line 1007
    if-gez v0, :cond_7d

    add-int/lit8 v4, v2, 0x1

    .end local v2    # "tempPos":I
    .local v4, "tempPos":I
    aget-byte v2, v1, v2

    if-gez v2, :cond_7a

    add-int/lit8 v2, v4, 0x1

    .end local v4    # "tempPos":I
    .restart local v2    # "tempPos":I
    aget-byte v4, v1, v4

    if-gez v4, :cond_7d

    add-int/lit8 v4, v2, 0x1

    .end local v2    # "tempPos":I
    .restart local v4    # "tempPos":I
    aget-byte v2, v1, v2

    if-gez v2, :cond_7a

    add-int/lit8 v2, v4, 0x1

    .end local v4    # "tempPos":I
    .restart local v2    # "tempPos":I
    aget-byte v4, v1, v4

    if-gez v4, :cond_7d

    add-int/lit8 v4, v2, 0x1

    .end local v2    # "tempPos":I
    .restart local v4    # "tempPos":I
    aget-byte v2, v1, v2

    if-gez v2, :cond_7a

    .line 1013
    nop

    .line 1019
    .end local v0    # "y":I
    .end local v1    # "buffer":[B
    .end local v3    # "x":I
    .end local v4    # "tempPos":I
    :goto_74
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->readRawVarint64SlowPath()J

    move-result-wide v0

    long-to-int v0, v0

    return v0

    .line 1007
    .restart local v0    # "y":I
    .restart local v1    # "buffer":[B
    .restart local v3    # "x":I
    .restart local v4    # "tempPos":I
    :cond_7a
    move v2, v3

    move v0, v4

    goto :goto_7f

    .end local v4    # "tempPos":I
    .restart local v2    # "tempPos":I
    :cond_7d
    move v0, v2

    move v2, v3

    .line 1016
    .end local v3    # "x":I
    .local v0, "tempPos":I
    .local v2, "x":I
    :goto_7f
    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->pos:I

    .line 1017
    return v2
.end method

.method public blacklist readRawVarint64()J
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1063
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->pos:I

    .line 1065
    .local v0, "tempPos":I
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->limit:I

    if-ne v1, v0, :cond_8

    .line 1066
    goto/16 :goto_c2

    .line 1069
    :cond_8
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->buffer:[B

    .line 1072
    .local v1, "buffer":[B
    add-int/lit8 v2, v0, 0x1

    .end local v0    # "tempPos":I
    .local v2, "tempPos":I
    aget-byte v0, v1, v0

    move v3, v0

    .local v3, "y":I
    if-ltz v0, :cond_15

    .line 1073
    iput v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->pos:I

    .line 1074
    int-to-long v4, v3

    return-wide v4

    .line 1075
    :cond_15
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->limit:I

    sub-int/2addr v0, v2

    const/16 v4, 0x9

    if-ge v0, v4, :cond_1e

    .line 1076
    goto/16 :goto_c2

    .line 1077
    :cond_1e
    add-int/lit8 v0, v2, 0x1

    .end local v2    # "tempPos":I
    .restart local v0    # "tempPos":I
    aget-byte v2, v1, v2

    shl-int/lit8 v2, v2, 0x7

    xor-int/2addr v2, v3

    move v3, v2

    if-gez v2, :cond_2d

    .line 1078
    xor-int/lit8 v2, v3, -0x80

    int-to-long v4, v2

    .local v4, "x":J
    goto/16 :goto_c8

    .line 1079
    .end local v4    # "x":J
    :cond_2d
    add-int/lit8 v2, v0, 0x1

    .end local v0    # "tempPos":I
    .restart local v2    # "tempPos":I
    aget-byte v0, v1, v0

    shl-int/lit8 v0, v0, 0xe

    xor-int/2addr v0, v3

    move v3, v0

    if-ltz v0, :cond_3d

    .line 1080
    xor-int/lit16 v0, v3, 0x3f80

    int-to-long v4, v0

    move v0, v2

    .restart local v4    # "x":J
    goto/16 :goto_c8

    .line 1081
    .end local v4    # "x":J
    :cond_3d
    add-int/lit8 v0, v2, 0x1

    .end local v2    # "tempPos":I
    .restart local v0    # "tempPos":I
    aget-byte v2, v1, v2

    shl-int/lit8 v2, v2, 0x15

    xor-int/2addr v2, v3

    move v3, v2

    if-gez v2, :cond_4e

    .line 1082
    const v2, -0x1fc080

    xor-int/2addr v2, v3

    int-to-long v4, v2

    .restart local v4    # "x":J
    goto/16 :goto_c8

    .line 1083
    .end local v4    # "x":J
    :cond_4e
    int-to-long v4, v3

    add-int/lit8 v2, v0, 0x1

    .end local v0    # "tempPos":I
    .restart local v2    # "tempPos":I
    aget-byte v0, v1, v0

    int-to-long v6, v0

    const/16 v0, 0x1c

    shl-long/2addr v6, v0

    xor-long/2addr v4, v6

    move-wide v6, v4

    .local v6, "x":J
    const-wide/16 v8, 0x0

    cmp-long v0, v4, v8

    if-ltz v0, :cond_65

    .line 1084
    const-wide/32 v4, 0xfe03f80

    xor-long/2addr v4, v6

    move v0, v2

    .end local v6    # "x":J
    .restart local v4    # "x":J
    goto :goto_c8

    .line 1085
    .end local v4    # "x":J
    .restart local v6    # "x":J
    :cond_65
    add-int/lit8 v0, v2, 0x1

    .end local v2    # "tempPos":I
    .restart local v0    # "tempPos":I
    aget-byte v2, v1, v2

    int-to-long v4, v2

    const/16 v2, 0x23

    shl-long/2addr v4, v2

    xor-long/2addr v4, v6

    move-wide v6, v4

    cmp-long v2, v4, v8

    if-gez v2, :cond_7a

    .line 1086
    const-wide v4, -0x7f01fc080L

    xor-long/2addr v4, v6

    .end local v6    # "x":J
    .restart local v4    # "x":J
    goto :goto_c8

    .line 1087
    .end local v4    # "x":J
    .restart local v6    # "x":J
    :cond_7a
    add-int/lit8 v2, v0, 0x1

    .end local v0    # "tempPos":I
    .restart local v2    # "tempPos":I
    aget-byte v0, v1, v0

    int-to-long v4, v0

    const/16 v0, 0x2a

    shl-long/2addr v4, v0

    xor-long/2addr v4, v6

    move-wide v6, v4

    cmp-long v0, v4, v8

    if-ltz v0, :cond_90

    .line 1088
    const-wide v4, 0x3f80fe03f80L

    xor-long/2addr v4, v6

    move v0, v2

    .end local v6    # "x":J
    .restart local v4    # "x":J
    goto :goto_c8

    .line 1089
    .end local v4    # "x":J
    .restart local v6    # "x":J
    :cond_90
    add-int/lit8 v0, v2, 0x1

    .end local v2    # "tempPos":I
    .restart local v0    # "tempPos":I
    aget-byte v2, v1, v2

    int-to-long v4, v2

    const/16 v2, 0x31

    shl-long/2addr v4, v2

    xor-long/2addr v4, v6

    move-wide v6, v4

    cmp-long v2, v4, v8

    if-gez v2, :cond_a5

    .line 1090
    const-wide v4, -0x1fc07f01fc080L

    xor-long/2addr v4, v6

    .end local v6    # "x":J
    .restart local v4    # "x":J
    goto :goto_c8

    .line 1099
    .end local v4    # "x":J
    .restart local v6    # "x":J
    :cond_a5
    add-int/lit8 v2, v0, 0x1

    .end local v0    # "tempPos":I
    .restart local v2    # "tempPos":I
    aget-byte v0, v1, v0

    int-to-long v4, v0

    const/16 v0, 0x38

    shl-long/2addr v4, v0

    xor-long/2addr v4, v6

    .line 1100
    .end local v6    # "x":J
    .restart local v4    # "x":J
    const-wide v6, 0xfe03f80fe03f80L

    xor-long/2addr v4, v6

    .line 1109
    cmp-long v0, v4, v8

    if-gez v0, :cond_c7

    .line 1110
    add-int/lit8 v0, v2, 0x1

    .end local v2    # "tempPos":I
    .restart local v0    # "tempPos":I
    aget-byte v2, v1, v2

    int-to-long v6, v2

    cmp-long v2, v6, v8

    if-gez v2, :cond_c8

    .line 1111
    nop

    .line 1118
    .end local v0    # "tempPos":I
    .end local v1    # "buffer":[B
    .end local v3    # "y":I
    .end local v4    # "x":J
    :goto_c2
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->readRawVarint64SlowPath()J

    move-result-wide v0

    return-wide v0

    .line 1109
    .restart local v1    # "buffer":[B
    .restart local v2    # "tempPos":I
    .restart local v3    # "y":I
    .restart local v4    # "x":J
    :cond_c7
    move v0, v2

    .line 1115
    .end local v2    # "tempPos":I
    .restart local v0    # "tempPos":I
    :cond_c8
    :goto_c8
    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->pos:I

    .line 1116
    return-wide v4
.end method

.method blacklist readRawVarint64SlowPath()J
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1123
    const-wide/16 v0, 0x0

    .line 1124
    .local v0, "result":J
    const/4 v2, 0x0

    .local v2, "shift":I
    :goto_3
    const/16 v3, 0x40

    if-ge v2, v3, :cond_18

    .line 1125
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->readRawByte()B

    move-result v3

    .line 1126
    .local v3, "b":B
    and-int/lit8 v4, v3, 0x7f

    int-to-long v4, v4

    shl-long/2addr v4, v2

    or-long/2addr v0, v4

    .line 1127
    and-int/lit16 v4, v3, 0x80

    if-nez v4, :cond_15

    .line 1128
    return-wide v0

    .line 1124
    .end local v3    # "b":B
    :cond_15
    add-int/lit8 v2, v2, 0x7

    goto :goto_3

    .line 1131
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

    .line 959
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->readRawLittleEndian32()I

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

    .line 964
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->readRawLittleEndian64()J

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

    .line 969
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->readRawVarint32()I

    move-result v0

    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->decodeZigZag32(I)I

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

    .line 974
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->readRawVarint64()J

    move-result-wide v0

    invoke-static {v0, v1}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->decodeZigZag64(J)J

    move-result-wide v0

    return-wide v0
.end method

.method public blacklist readString()Ljava/lang/String;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 790
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->readRawVarint32()I

    move-result v0

    .line 791
    .local v0, "size":I
    if-lez v0, :cond_1e

    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->limit:I

    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->pos:I

    sub-int/2addr v1, v2

    if-gt v0, v1, :cond_1e

    .line 794
    new-instance v1, Ljava/lang/String;

    iget-object v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->buffer:[B

    iget v3, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->pos:I

    sget-object v4, Landroid/net/http/internal/com/google/protobuf/Internal;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v1, v2, v3, v0, v4}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    .line 795
    .local v1, "result":Ljava/lang/String;
    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->pos:I

    add-int/2addr v2, v0

    iput v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->pos:I

    .line 796
    return-object v1

    .line 799
    .end local v1    # "result":Ljava/lang/String;
    :cond_1e
    if-nez v0, :cond_23

    .line 800
    const-string v1, ""

    return-object v1

    .line 802
    :cond_23
    if-gez v0, :cond_2a

    .line 803
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->negativeSize()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v1

    throw v1

    .line 805
    :cond_2a
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->truncatedMessage()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v1

    throw v1
.end method

.method public blacklist readStringRequireUtf8()Ljava/lang/String;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 810
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->readRawVarint32()I

    move-result v0

    .line 811
    .local v0, "size":I
    if-lez v0, :cond_1b

    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->limit:I

    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->pos:I

    sub-int/2addr v1, v2

    if-gt v0, v1, :cond_1b

    .line 812
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->buffer:[B

    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->pos:I

    invoke-static {v1, v2, v0}, Landroid/net/http/internal/com/google/protobuf/Utf8;->decodeUtf8([BII)Ljava/lang/String;

    move-result-object v1

    .line 813
    .local v1, "result":Ljava/lang/String;
    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->pos:I

    add-int/2addr v2, v0

    iput v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->pos:I

    .line 814
    return-object v1

    .line 817
    .end local v1    # "result":Ljava/lang/String;
    :cond_1b
    if-nez v0, :cond_20

    .line 818
    const-string v1, ""

    return-object v1

    .line 820
    :cond_20
    if-gtz v0, :cond_27

    .line 821
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->negativeSize()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v1

    throw v1

    .line 823
    :cond_27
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

    .line 640
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->isAtEnd()Z

    move-result v0

    if-eqz v0, :cond_a

    .line 641
    const/4 v0, 0x0

    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->lastTag:I

    .line 642
    return v0

    .line 645
    :cond_a
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->readRawVarint32()I

    move-result v0

    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->lastTag:I

    .line 646
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->lastTag:I

    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/WireFormat;->getTagFieldNumber(I)I

    move-result v0

    if-eqz v0, :cond_1b

    .line 651
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->lastTag:I

    return v0

    .line 649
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

    .line 949
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->readRawVarint32()I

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

    .line 760
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->readRawVarint64()J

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

    .line 857
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;->getEmptyRegistry()Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;

    move-result-object v0

    invoke-virtual {p0, p1, p2, v0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->readGroup(ILandroid/net/http/internal/com/google/protobuf/MessageLite$Builder;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)V

    .line 858
    return-void
.end method

.method public blacklist resetSizeCounter()V
    .registers 2

    .line 1177
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->pos:I

    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->startPos:I

    .line 1178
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

    .line 668
    invoke-static {p1}, Landroid/net/http/internal/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result v0

    const/4 v1, 0x4

    const/4 v2, 0x1

    packed-switch v0, :pswitch_data_3a

    .line 690
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->invalidWireType()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    move-result-object v0

    throw v0

    .line 687
    :pswitch_e
    invoke-virtual {p0, v1}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->skipRawBytes(I)V

    .line 688
    return v2

    .line 684
    :pswitch_12
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->checkValidEndTag()V

    .line 685
    const/4 v0, 0x0

    return v0

    .line 679
    :pswitch_17
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->skipMessage()V

    .line 680
    nop

    .line 681
    invoke-static {p1}, Landroid/net/http/internal/com/google/protobuf/WireFormat;->getTagFieldNumber(I)I

    move-result v0

    invoke-static {v0, v1}, Landroid/net/http/internal/com/google/protobuf/WireFormat;->makeTag(II)I

    move-result v0

    .line 680
    invoke-virtual {p0, v0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->checkLastTagWas(I)V

    .line 682
    return v2

    .line 676
    :pswitch_27
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->readRawVarint32()I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->skipRawBytes(I)V

    .line 677
    return v2

    .line 673
    :pswitch_2f
    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->skipRawBytes(I)V

    .line 674
    return v2

    .line 670
    :pswitch_35
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->skipRawVarint()V

    .line 671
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

    .line 696
    invoke-static {p1}, Landroid/net/http/internal/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result v0

    const/4 v1, 0x1

    packed-switch v0, :pswitch_data_56

    .line 742
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->invalidWireType()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    move-result-object v0

    throw v0

    .line 736
    :pswitch_d
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->readRawLittleEndian32()I

    move-result v0

    .line 737
    .local v0, "value":I
    invoke-virtual {p2, p1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 738
    invoke-virtual {p2, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeFixed32NoTag(I)V

    .line 739
    return v1

    .line 731
    .end local v0    # "value":I
    :pswitch_18
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->checkValidEndTag()V

    .line 732
    const/4 v0, 0x0

    return v0

    .line 720
    :pswitch_1d
    invoke-virtual {p2, p1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 721
    invoke-virtual {p0, p2}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->skipMessage(Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;)V

    .line 722
    nop

    .line 724
    invoke-static {p1}, Landroid/net/http/internal/com/google/protobuf/WireFormat;->getTagFieldNumber(I)I

    move-result v0

    .line 723
    const/4 v2, 0x4

    invoke-static {v0, v2}, Landroid/net/http/internal/com/google/protobuf/WireFormat;->makeTag(II)I

    move-result v0

    .line 725
    .local v0, "endtag":I
    invoke-virtual {p0, v0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->checkLastTagWas(I)V

    .line 726
    invoke-virtual {p2, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 727
    return v1

    .line 713
    .end local v0    # "endtag":I
    :pswitch_34
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->readBytes()Landroid/net/http/internal/com/google/protobuf/ByteString;

    move-result-object v0

    .line 714
    .local v0, "value":Landroid/net/http/internal/com/google/protobuf/ByteString;
    invoke-virtual {p2, p1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 715
    invoke-virtual {p2, v0}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeBytesNoTag(Landroid/net/http/internal/com/google/protobuf/ByteString;)V

    .line 716
    return v1

    .line 706
    .end local v0    # "value":Landroid/net/http/internal/com/google/protobuf/ByteString;
    :pswitch_3f
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->readRawLittleEndian64()J

    move-result-wide v2

    .line 707
    .local v2, "value":J
    invoke-virtual {p2, p1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 708
    invoke-virtual {p2, v2, v3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeFixed64NoTag(J)V

    .line 709
    return v1

    .line 699
    .end local v2    # "value":J
    :pswitch_4a
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->readInt64()J

    move-result-wide v2

    .line 700
    .restart local v2    # "value":J
    invoke-virtual {p2, p1}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeUInt32NoTag(I)V

    .line 701
    invoke-virtual {p2, v2, v3}, Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;->writeUInt64NoTag(J)V

    .line 702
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
    .registers 4
    .param p1, "length"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1266
    if-ltz p1, :cond_f

    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->limit:I

    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->pos:I

    sub-int/2addr v0, v1

    if-gt p1, v0, :cond_f

    .line 1268
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->pos:I

    add-int/2addr v0, p1

    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->pos:I

    .line 1269
    return-void

    .line 1272
    :cond_f
    if-gez p1, :cond_16

    .line 1273
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->negativeSize()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    throw v0

    .line 1275
    :cond_16
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->truncatedMessage()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    throw v0
.end method
