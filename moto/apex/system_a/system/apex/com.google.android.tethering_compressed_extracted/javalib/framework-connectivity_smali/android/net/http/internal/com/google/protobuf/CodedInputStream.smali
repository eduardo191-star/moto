.class public abstract Landroid/net/http/internal/com/google/protobuf/CodedInputStream;
.super Ljava/lang/Object;
.source "CodedInputStream.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;,
        Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;,
        Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;,
        Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;
    }
.end annotation


# static fields
.field private static final blacklist DEFAULT_BUFFER_SIZE:I = 0x1000

.field private static final blacklist DEFAULT_SIZE_LIMIT:I = 0x7fffffff

.field private static volatile blacklist defaultRecursionLimit:I


# instance fields
.field blacklist groupDepth:I

.field blacklist messageDepth:I

.field blacklist recursionLimit:I

.field private blacklist shouldDiscardUnknownFields:Z

.field blacklist sizeLimit:I

.field blacklist wrapper:Landroid/net/http/internal/com/google/protobuf/CodedInputStreamReader;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 43
    const/16 v0, 0x64

    sput v0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream;->defaultRecursionLimit:I

    return-void
.end method

.method private constructor blacklist <init>()V
    .registers 2

    .line 195
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 50
    sget v0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream;->defaultRecursionLimit:I

    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream;->recursionLimit:I

    .line 53
    const v0, 0x7fffffff

    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream;->sizeLimit:I

    .line 441
    const/4 v0, 0x0

    iput-boolean v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream;->shouldDiscardUnknownFields:Z

    .line 195
    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/net/http/internal/com/google/protobuf/CodedInputStream-IA;)V
    .registers 2

    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream;-><init>()V

    return-void
.end method

.method public static blacklist decodeZigZag32(I)I
    .registers 3
    .param p0, "n"    # I

    .line 551
    ushr-int/lit8 v0, p0, 0x1

    and-int/lit8 v1, p0, 0x1

    neg-int v1, v1

    xor-int/2addr v0, v1

    return v0
.end method

.method public static blacklist decodeZigZag64(J)J
    .registers 6
    .param p0, "n"    # J

    .line 564
    const/4 v0, 0x1

    ushr-long v0, p0, v0

    const-wide/16 v2, 0x1

    and-long/2addr v2, p0

    neg-long v2, v2

    xor-long/2addr v0, v2

    return-wide v0
.end method

.method public static blacklist newInstance(Ljava/io/InputStream;)Landroid/net/http/internal/com/google/protobuf/CodedInputStream;
    .registers 2
    .param p0, "input"    # Ljava/io/InputStream;

    .line 60
    const/16 v0, 0x1000

    invoke-static {p0, v0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream;->newInstance(Ljava/io/InputStream;I)Landroid/net/http/internal/com/google/protobuf/CodedInputStream;

    move-result-object v0

    return-object v0
.end method

.method public static blacklist newInstance(Ljava/io/InputStream;I)Landroid/net/http/internal/com/google/protobuf/CodedInputStream;
    .registers 4
    .param p0, "input"    # Ljava/io/InputStream;
    .param p1, "bufferSize"    # I

    .line 65
    if-lez p1, :cond_12

    .line 68
    if-nez p0, :cond_b

    .line 70
    sget-object v0, Landroid/net/http/internal/com/google/protobuf/Internal;->EMPTY_BYTE_ARRAY:[B

    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream;->newInstance([B)Landroid/net/http/internal/com/google/protobuf/CodedInputStream;

    move-result-object v0

    return-object v0

    .line 72
    :cond_b
    new-instance v0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p1, v1}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$StreamDecoder;-><init>(Ljava/io/InputStream;ILandroid/net/http/internal/com/google/protobuf/CodedInputStream-IA;)V

    return-object v0

    .line 66
    :cond_12
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "bufferSize must be > 0"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static blacklist newInstance(Ljava/lang/Iterable;)Landroid/net/http/internal/com/google/protobuf/CodedInputStream;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Iterable<",
            "Ljava/nio/ByteBuffer;",
            ">;)",
            "Landroid/net/http/internal/com/google/protobuf/CodedInputStream;"
        }
    .end annotation

    .line 77
    .local p0, "input":Ljava/lang/Iterable;, "Ljava/lang/Iterable<Ljava/nio/ByteBuffer;>;"
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->isSupported()Z

    move-result v0

    if-nez v0, :cond_10

    .line 78
    new-instance v0, Landroid/net/http/internal/com/google/protobuf/IterableByteBufferInputStream;

    invoke-direct {v0, p0}, Landroid/net/http/internal/com/google/protobuf/IterableByteBufferInputStream;-><init>(Ljava/lang/Iterable;)V

    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream;->newInstance(Ljava/io/InputStream;)Landroid/net/http/internal/com/google/protobuf/CodedInputStream;

    move-result-object v0

    return-object v0

    .line 80
    :cond_10
    const/4 v0, 0x0

    invoke-static {p0, v0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream;->newInstance(Ljava/lang/Iterable;Z)Landroid/net/http/internal/com/google/protobuf/CodedInputStream;

    move-result-object v0

    return-object v0
.end method

.method static blacklist newInstance(Ljava/lang/Iterable;Z)Landroid/net/http/internal/com/google/protobuf/CodedInputStream;
    .registers 7
    .param p1, "bufferIsImmutable"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Iterable<",
            "Ljava/nio/ByteBuffer;",
            ">;Z)",
            "Landroid/net/http/internal/com/google/protobuf/CodedInputStream;"
        }
    .end annotation

    .line 91
    .local p0, "bufs":Ljava/lang/Iterable;, "Ljava/lang/Iterable<Ljava/nio/ByteBuffer;>;"
    const/4 v0, 0x0

    .line 93
    .local v0, "flag":I
    const/4 v1, 0x0

    .line 94
    .local v1, "totalSize":I
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_6
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2c

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/nio/ByteBuffer;

    .line 95
    .local v3, "buf":Ljava/nio/ByteBuffer;
    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v4

    add-int/2addr v1, v4

    .line 96
    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->hasArray()Z

    move-result v4

    if-eqz v4, :cond_20

    .line 97
    or-int/lit8 v0, v0, 0x1

    goto :goto_2b

    .line 98
    :cond_20
    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->isDirect()Z

    move-result v4

    if-eqz v4, :cond_29

    .line 99
    or-int/lit8 v0, v0, 0x2

    goto :goto_2b

    .line 101
    :cond_29
    or-int/lit8 v0, v0, 0x4

    .line 103
    .end local v3    # "buf":Ljava/nio/ByteBuffer;
    :goto_2b
    goto :goto_6

    .line 104
    :cond_2c
    const/4 v2, 0x2

    if-ne v0, v2, :cond_36

    .line 105
    new-instance v2, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;

    const/4 v3, 0x0

    invoke-direct {v2, p0, v1, p1, v3}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$IterableDirectByteBufferDecoder;-><init>(Ljava/lang/Iterable;IZLandroid/net/http/internal/com/google/protobuf/CodedInputStream-IA;)V

    return-object v2

    .line 108
    :cond_36
    new-instance v2, Landroid/net/http/internal/com/google/protobuf/IterableByteBufferInputStream;

    invoke-direct {v2, p0}, Landroid/net/http/internal/com/google/protobuf/IterableByteBufferInputStream;-><init>(Ljava/lang/Iterable;)V

    invoke-static {v2}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream;->newInstance(Ljava/io/InputStream;)Landroid/net/http/internal/com/google/protobuf/CodedInputStream;

    move-result-object v2

    return-object v2
.end method

.method public static blacklist newInstance(Ljava/nio/ByteBuffer;)Landroid/net/http/internal/com/google/protobuf/CodedInputStream;
    .registers 2
    .param p0, "buf"    # Ljava/nio/ByteBuffer;

    .line 155
    const/4 v0, 0x0

    invoke-static {p0, v0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream;->newInstance(Ljava/nio/ByteBuffer;Z)Landroid/net/http/internal/com/google/protobuf/CodedInputStream;

    move-result-object v0

    return-object v0
.end method

.method static blacklist newInstance(Ljava/nio/ByteBuffer;Z)Landroid/net/http/internal/com/google/protobuf/CodedInputStream;
    .registers 6
    .param p0, "buf"    # Ljava/nio/ByteBuffer;
    .param p1, "bufferIsImmutable"    # Z

    .line 160
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->hasArray()Z

    move-result v0

    if-eqz v0, :cond_1d

    .line 161
    nop

    .line 162
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v0

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->arrayOffset()I

    move-result v1

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->position()I

    move-result v2

    add-int/2addr v1, v2

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v2

    .line 161
    invoke-static {v0, v1, v2, p1}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream;->newInstance([BIIZ)Landroid/net/http/internal/com/google/protobuf/CodedInputStream;

    move-result-object v0

    return-object v0

    .line 165
    :cond_1d
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->isDirect()Z

    move-result v0

    if-eqz v0, :cond_30

    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;->isSupported()Z

    move-result v0

    if-eqz v0, :cond_30

    .line 166
    new-instance v0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p1, v1}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$UnsafeDirectNioDecoder;-><init>(Ljava/nio/ByteBuffer;ZLandroid/net/http/internal/com/google/protobuf/CodedInputStream-IA;)V

    return-object v0

    .line 172
    :cond_30
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    new-array v0, v0, [B

    .line 173
    .local v0, "buffer":[B
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 174
    array-length v1, v0

    const/4 v2, 0x1

    const/4 v3, 0x0

    invoke-static {v0, v3, v1, v2}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream;->newInstance([BIIZ)Landroid/net/http/internal/com/google/protobuf/CodedInputStream;

    move-result-object v1

    return-object v1
.end method

.method public static blacklist newInstance([B)Landroid/net/http/internal/com/google/protobuf/CodedInputStream;
    .registers 3
    .param p0, "buf"    # [B

    .line 114
    const/4 v0, 0x0

    array-length v1, p0

    invoke-static {p0, v0, v1}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream;->newInstance([BII)Landroid/net/http/internal/com/google/protobuf/CodedInputStream;

    move-result-object v0

    return-object v0
.end method

.method public static blacklist newInstance([BII)Landroid/net/http/internal/com/google/protobuf/CodedInputStream;
    .registers 4
    .param p0, "buf"    # [B
    .param p1, "off"    # I
    .param p2, "len"    # I

    .line 119
    const/4 v0, 0x0

    invoke-static {p0, p1, p2, v0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream;->newInstance([BIIZ)Landroid/net/http/internal/com/google/protobuf/CodedInputStream;

    move-result-object v0

    return-object v0
.end method

.method static blacklist newInstance([BIIZ)Landroid/net/http/internal/com/google/protobuf/CodedInputStream;
    .registers 10
    .param p0, "buf"    # [B
    .param p1, "off"    # I
    .param p2, "len"    # I
    .param p3, "bufferIsImmutable"    # Z

    .line 125
    new-instance v0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;

    const/4 v5, 0x0

    move-object v1, p0

    move v2, p1

    move v3, p2

    move v4, p3

    .end local p0    # "buf":[B
    .end local p1    # "off":I
    .end local p2    # "len":I
    .end local p3    # "bufferIsImmutable":Z
    .local v1, "buf":[B
    .local v2, "off":I
    .local v3, "len":I
    .local v4, "bufferIsImmutable":Z
    invoke-direct/range {v0 .. v5}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;-><init>([BIIZLandroid/net/http/internal/com/google/protobuf/CodedInputStream-IA;)V

    move-object p0, v0

    .line 132
    .local p0, "result":Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;
    :try_start_b
    invoke-virtual {p0, v3}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream$ArrayDecoder;->pushLimit(I)I
    :try_end_e
    .catch Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException; {:try_start_b .. :try_end_e} :catch_10

    .line 142
    nop

    .line 143
    return-object p0

    .line 133
    :catch_10
    move-exception v0

    move-object p1, v0

    .line 141
    .local p1, "ex":Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
    new-instance p2, Ljava/lang/IllegalArgumentException;

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/Throwable;)V

    throw p2
.end method

.method public static blacklist readRawVarint32(ILjava/io/InputStream;)I
    .registers 7
    .param p0, "firstByte"    # I
    .param p1, "input"    # Ljava/io/InputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 573
    and-int/lit16 v0, p0, 0x80

    if-nez v0, :cond_5

    .line 574
    return p0

    .line 577
    :cond_5
    and-int/lit8 v0, p0, 0x7f

    .line 578
    .local v0, "result":I
    const/4 v1, 0x7

    .line 579
    .local v1, "offset":I
    :goto_8
    const/16 v2, 0x20

    const/4 v3, -0x1

    if-ge v1, v2, :cond_24

    .line 580
    invoke-virtual {p1}, Ljava/io/InputStream;->read()I

    move-result v2

    .line 581
    .local v2, "b":I
    if-eq v2, v3, :cond_1f

    .line 584
    and-int/lit8 v3, v2, 0x7f

    shl-int/2addr v3, v1

    or-int/2addr v0, v3

    .line 585
    and-int/lit16 v3, v2, 0x80

    if-nez v3, :cond_1c

    .line 586
    return v0

    .line 579
    .end local v2    # "b":I
    :cond_1c
    add-int/lit8 v1, v1, 0x7

    goto :goto_8

    .line 582
    .restart local v2    # "b":I
    :cond_1f
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->truncatedMessage()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v3

    throw v3

    .line 590
    .end local v2    # "b":I
    :cond_24
    :goto_24
    const/16 v2, 0x40

    if-ge v1, v2, :cond_3b

    .line 591
    invoke-virtual {p1}, Ljava/io/InputStream;->read()I

    move-result v2

    .line 592
    .restart local v2    # "b":I
    if-eq v2, v3, :cond_36

    .line 595
    and-int/lit16 v4, v2, 0x80

    if-nez v4, :cond_33

    .line 596
    return v0

    .line 590
    .end local v2    # "b":I
    :cond_33
    add-int/lit8 v1, v1, 0x7

    goto :goto_24

    .line 593
    .restart local v2    # "b":I
    :cond_36
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->truncatedMessage()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v3

    throw v3

    .line 599
    .end local v2    # "b":I
    :cond_3b
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->malformedVarint()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v2

    throw v2
.end method

.method static blacklist readRawVarint32(Ljava/io/InputStream;)I
    .registers 3
    .param p0, "input"    # Ljava/io/InputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 609
    invoke-virtual {p0}, Ljava/io/InputStream;->read()I

    move-result v0

    .line 610
    .local v0, "firstByte":I
    const/4 v1, -0x1

    if-eq v0, v1, :cond_c

    .line 613
    invoke-static {v0, p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream;->readRawVarint32(ILjava/io/InputStream;)I

    move-result v1

    return v1

    .line 611
    :cond_c
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->truncatedMessage()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v1

    throw v1
.end method


# virtual methods
.method public abstract blacklist checkLastTagWas(I)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation
.end method

.method public blacklist checkRecursionLimit()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 178
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream;->messageDepth:I

    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream;->groupDepth:I

    add-int/2addr v0, v1

    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream;->recursionLimit:I

    if-ge v0, v1, :cond_a

    .line 181
    return-void

    .line 179
    :cond_a
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;->recursionLimitExceeded()Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object v0

    throw v0
.end method

.method public blacklist checkValidEndTag()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 189
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream;->groupDepth:I

    if-nez v0, :cond_8

    .line 190
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream;->checkLastTagWas(I)V

    .line 192
    :cond_8
    return-void
.end method

.method final blacklist discardUnknownFields()V
    .registers 2

    .line 452
    const/4 v0, 0x1

    iput-boolean v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream;->shouldDiscardUnknownFields:Z

    .line 453
    return-void
.end method

.method public abstract blacklist enableAliasing(Z)V
.end method

.method public abstract blacklist getBytesUntilLimit()I
.end method

.method public abstract blacklist getLastTag()I
.end method

.method public abstract blacklist getTotalBytesRead()I
.end method

.method public abstract blacklist isAtEnd()Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract blacklist popLimit(I)V
.end method

.method public abstract blacklist pushLimit(I)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation
.end method

.method public abstract blacklist readBool()Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract blacklist readByteArray()[B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract blacklist readByteBuffer()Ljava/nio/ByteBuffer;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract blacklist readBytes()Landroid/net/http/internal/com/google/protobuf/ByteString;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract blacklist readDouble()D
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract blacklist readEnum()I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract blacklist readFixed32()I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract blacklist readFixed64()J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract blacklist readFloat()F
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract blacklist readGroup(ILandroid/net/http/internal/com/google/protobuf/Parser;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/MessageLite;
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
.end method

.method public abstract blacklist readGroup(ILandroid/net/http/internal/com/google/protobuf/MessageLite$Builder;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract blacklist readInt32()I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract blacklist readInt64()J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract blacklist readMessage(Landroid/net/http/internal/com/google/protobuf/Parser;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/MessageLite;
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
.end method

.method public abstract blacklist readMessage(Landroid/net/http/internal/com/google/protobuf/MessageLite$Builder;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract blacklist readRawByte()B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract blacklist readRawBytes(I)[B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract blacklist readRawLittleEndian32()I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract blacklist readRawLittleEndian64()J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract blacklist readRawVarint32()I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract blacklist readRawVarint64()J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method abstract blacklist readRawVarint64SlowPath()J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract blacklist readSFixed32()I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract blacklist readSFixed64()J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract blacklist readSInt32()I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract blacklist readSInt64()J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract blacklist readString()Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract blacklist readStringRequireUtf8()Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract blacklist readTag()I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract blacklist readUInt32()I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract blacklist readUInt64()J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract blacklist readUnknownGroup(ILandroid/net/http/internal/com/google/protobuf/MessageLite$Builder;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end method

.method public abstract blacklist resetSizeCounter()V
.end method

.method public final blacklist setRecursionLimit(I)I
    .registers 5
    .param p1, "limit"    # I

    .line 410
    if-ltz p1, :cond_7

    .line 413
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream;->recursionLimit:I

    .line 414
    .local v0, "oldLimit":I
    iput p1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream;->recursionLimit:I

    .line 415
    return v0

    .line 411
    .end local v0    # "oldLimit":I
    :cond_7
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Recursion limit cannot be negative: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final blacklist setSizeLimit(I)I
    .registers 5
    .param p1, "limit"    # I

    .line 433
    if-ltz p1, :cond_7

    .line 436
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream;->sizeLimit:I

    .line 437
    .local v0, "oldLimit":I
    iput p1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream;->sizeLimit:I

    .line 438
    return v0

    .line 434
    .end local v0    # "oldLimit":I
    :cond_7
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Size limit cannot be negative: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method final blacklist shouldDiscardUnknownFields()Z
    .registers 2

    .line 468
    iget-boolean v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream;->shouldDiscardUnknownFields:Z

    return v0
.end method

.method public abstract blacklist skipField(I)Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract blacklist skipField(ILandroid/net/http/internal/com/google/protobuf/CodedOutputStream;)Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end method

.method public blacklist skipMessage()V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 242
    nop

    :goto_1
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream;->readTag()I

    move-result v0

    .line 243
    .local v0, "tag":I
    if-nez v0, :cond_8

    .line 244
    return-void

    .line 246
    :cond_8
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream;->checkRecursionLimit()V

    .line 247
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream;->groupDepth:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream;->groupDepth:I

    .line 248
    invoke-virtual {p0, v0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream;->skipField(I)Z

    move-result v1

    .line 249
    .local v1, "fieldSkipped":Z
    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream;->groupDepth:I

    add-int/lit8 v2, v2, -0x1

    iput v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream;->groupDepth:I

    .line 250
    if-nez v1, :cond_1e

    .line 251
    return-void

    .line 253
    .end local v0    # "tag":I
    .end local v1    # "fieldSkipped":Z
    :cond_1e
    goto :goto_1
.end method

.method public blacklist skipMessage(Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;)V
    .registers 5
    .param p1, "output"    # Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 262
    nop

    :goto_1
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream;->readTag()I

    move-result v0

    .line 263
    .local v0, "tag":I
    if-nez v0, :cond_8

    .line 264
    return-void

    .line 266
    :cond_8
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream;->checkRecursionLimit()V

    .line 267
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream;->groupDepth:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream;->groupDepth:I

    .line 268
    invoke-virtual {p0, v0, p1}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream;->skipField(ILandroid/net/http/internal/com/google/protobuf/CodedOutputStream;)Z

    move-result v1

    .line 269
    .local v1, "fieldSkipped":Z
    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream;->groupDepth:I

    add-int/lit8 v2, v2, -0x1

    iput v2, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream;->groupDepth:I

    .line 270
    if-nez v1, :cond_1e

    .line 271
    return-void

    .line 273
    .end local v0    # "tag":I
    .end local v1    # "fieldSkipped":Z
    :cond_1e
    goto :goto_1
.end method

.method public abstract blacklist skipRawBytes(I)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method final blacklist unsetDiscardUnknownFields()V
    .registers 2

    .line 460
    const/4 v0, 0x0

    iput-boolean v0, p0, Landroid/net/http/internal/com/google/protobuf/CodedInputStream;->shouldDiscardUnknownFields:Z

    .line 461
    return-void
.end method
