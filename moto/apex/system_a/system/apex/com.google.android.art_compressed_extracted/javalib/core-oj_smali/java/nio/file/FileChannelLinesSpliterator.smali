.class final Ljava/nio/file/FileChannelLinesSpliterator;
.super Ljava/lang/Object;
.source "FileChannelLinesSpliterator.java"

# interfaces
.implements Ljava/util/Spliterator;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Spliterator<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# static fields
.field static final blacklist SUPPORTED_CHARSET_NAMES:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private blacklist buffer:Ljava/nio/ByteBuffer;

.field private final blacklist cs:Ljava/nio/charset/Charset;

.field private final blacklist fc:Ljava/nio/channels/FileChannel;

.field private final blacklist fence:I

.field private blacklist index:I

.field private blacklist reader:Ljava/io/BufferedReader;


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetfc(Ljava/nio/file/FileChannelLinesSpliterator;)Ljava/nio/channels/FileChannel;
    .registers 1

    .line 0
    iget-object p0, p0, Ljava/nio/file/FileChannelLinesSpliterator;->fc:Ljava/nio/channels/FileChannel;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetfence(Ljava/nio/file/FileChannelLinesSpliterator;)I
    .registers 1

    .line 0
    iget p0, p0, Ljava/nio/file/FileChannelLinesSpliterator;->fence:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetindex(Ljava/nio/file/FileChannelLinesSpliterator;)I
    .registers 1

    .line 0
    iget p0, p0, Ljava/nio/file/FileChannelLinesSpliterator;->index:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fputindex(Ljava/nio/file/FileChannelLinesSpliterator;I)V
    .registers 2

    .line 0
    iput p1, p0, Ljava/nio/file/FileChannelLinesSpliterator;->index:I

    return-void
.end method

.method static constructor blacklist <clinit>()V
    .registers 2

    .line 68
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Ljava/nio/file/FileChannelLinesSpliterator;->SUPPORTED_CHARSET_NAMES:Ljava/util/Set;

    .line 73
    sget-object v0, Ljava/nio/file/FileChannelLinesSpliterator;->SUPPORTED_CHARSET_NAMES:Ljava/util/Set;

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v1}, Ljava/nio/charset/Charset;->name()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 74
    sget-object v0, Ljava/nio/file/FileChannelLinesSpliterator;->SUPPORTED_CHARSET_NAMES:Ljava/util/Set;

    sget-object v1, Ljava/nio/charset/StandardCharsets;->ISO_8859_1:Ljava/nio/charset/Charset;

    invoke-virtual {v1}, Ljava/nio/charset/Charset;->name()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 75
    sget-object v0, Ljava/nio/file/FileChannelLinesSpliterator;->SUPPORTED_CHARSET_NAMES:Ljava/util/Set;

    sget-object v1, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-virtual {v1}, Ljava/nio/charset/Charset;->name()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 76
    return-void
.end method

.method constructor blacklist <init>(Ljava/nio/channels/FileChannel;Ljava/nio/charset/Charset;II)V
    .registers 5
    .param p1, "fc"    # Ljava/nio/channels/FileChannel;
    .param p2, "cs"    # Ljava/nio/charset/Charset;
    .param p3, "index"    # I
    .param p4, "fence"    # I

    .line 88
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 89
    iput-object p1, p0, Ljava/nio/file/FileChannelLinesSpliterator;->fc:Ljava/nio/channels/FileChannel;

    .line 90
    iput-object p2, p0, Ljava/nio/file/FileChannelLinesSpliterator;->cs:Ljava/nio/charset/Charset;

    .line 91
    iput p3, p0, Ljava/nio/file/FileChannelLinesSpliterator;->index:I

    .line 92
    iput p4, p0, Ljava/nio/file/FileChannelLinesSpliterator;->fence:I

    .line 93
    return-void
.end method

.method private constructor blacklist <init>(Ljava/nio/channels/FileChannel;Ljava/nio/charset/Charset;IILjava/nio/ByteBuffer;)V
    .registers 6
    .param p1, "fc"    # Ljava/nio/channels/FileChannel;
    .param p2, "cs"    # Ljava/nio/charset/Charset;
    .param p3, "index"    # I
    .param p4, "fence"    # I
    .param p5, "buffer"    # Ljava/nio/ByteBuffer;

    .line 95
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 96
    iput-object p1, p0, Ljava/nio/file/FileChannelLinesSpliterator;->fc:Ljava/nio/channels/FileChannel;

    .line 97
    iput-object p5, p0, Ljava/nio/file/FileChannelLinesSpliterator;->buffer:Ljava/nio/ByteBuffer;

    .line 98
    iput-object p2, p0, Ljava/nio/file/FileChannelLinesSpliterator;->cs:Ljava/nio/charset/Charset;

    .line 99
    iput p3, p0, Ljava/nio/file/FileChannelLinesSpliterator;->index:I

    .line 100
    iput p4, p0, Ljava/nio/file/FileChannelLinesSpliterator;->fence:I

    .line 101
    return-void
.end method

.method private blacklist getBufferedReader()Ljava/io/BufferedReader;
    .registers 5

    .line 127
    new-instance v0, Ljava/nio/file/FileChannelLinesSpliterator$1;

    invoke-direct {v0, p0}, Ljava/nio/file/FileChannelLinesSpliterator$1;-><init>(Ljava/nio/file/FileChannelLinesSpliterator;)V

    .line 165
    .local v0, "rrbc":Ljava/nio/channels/ReadableByteChannel;
    new-instance v1, Ljava/io/BufferedReader;

    iget-object v2, p0, Ljava/nio/file/FileChannelLinesSpliterator;->cs:Ljava/nio/charset/Charset;

    invoke-virtual {v2}, Ljava/nio/charset/Charset;->newDecoder()Ljava/nio/charset/CharsetDecoder;

    move-result-object v2

    const/4 v3, -0x1

    invoke-static {v0, v2, v3}, Ljava/nio/channels/Channels;->newReader(Ljava/nio/channels/ReadableByteChannel;Ljava/nio/charset/CharsetDecoder;I)Ljava/io/Reader;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    return-object v1
.end method

.method private blacklist getMappedByteBuffer()Ljava/nio/ByteBuffer;
    .registers 7

    .line 190
    :try_start_0
    iget-object v0, p0, Ljava/nio/file/FileChannelLinesSpliterator;->fc:Ljava/nio/channels/FileChannel;

    sget-object v1, Ljava/nio/channels/FileChannel$MapMode;->READ_ONLY:Ljava/nio/channels/FileChannel$MapMode;

    iget v2, p0, Ljava/nio/file/FileChannelLinesSpliterator;->fence:I

    int-to-long v4, v2

    const-wide/16 v2, 0x0

    invoke-virtual/range {v0 .. v5}, Ljava/nio/channels/FileChannel;->map(Ljava/nio/channels/FileChannel$MapMode;JJ)Ljava/nio/MappedByteBuffer;

    move-result-object v0
    :try_end_d
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_d} :catch_e

    return-object v0

    .line 191
    :catch_e
    move-exception v0

    .line 192
    .local v0, "e":Ljava/io/IOException;
    new-instance v1, Ljava/io/UncheckedIOException;

    invoke-direct {v1, v0}, Ljava/io/UncheckedIOException;-><init>(Ljava/io/IOException;)V

    throw v1
.end method

.method private blacklist readLine()Ljava/lang/String;
    .registers 3

    .line 169
    iget-object v0, p0, Ljava/nio/file/FileChannelLinesSpliterator;->reader:Ljava/io/BufferedReader;

    if-nez v0, :cond_d

    .line 170
    invoke-direct {p0}, Ljava/nio/file/FileChannelLinesSpliterator;->getBufferedReader()Ljava/io/BufferedReader;

    move-result-object v0

    iput-object v0, p0, Ljava/nio/file/FileChannelLinesSpliterator;->reader:Ljava/io/BufferedReader;

    .line 171
    const/4 v0, 0x0

    iput-object v0, p0, Ljava/nio/file/FileChannelLinesSpliterator;->buffer:Ljava/nio/ByteBuffer;

    .line 175
    :cond_d
    :try_start_d
    iget-object v0, p0, Ljava/nio/file/FileChannelLinesSpliterator;->reader:Ljava/io/BufferedReader;

    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v0
    :try_end_13
    .catch Ljava/io/IOException; {:try_start_d .. :try_end_13} :catch_14

    return-object v0

    .line 176
    :catch_14
    move-exception v0

    .line 177
    .local v0, "e":Ljava/io/IOException;
    new-instance v1, Ljava/io/UncheckedIOException;

    invoke-direct {v1, v0}, Ljava/io/UncheckedIOException;-><init>(Ljava/io/IOException;)V

    throw v1
.end method


# virtual methods
.method public whitelist test-api characteristics()I
    .registers 2

    .line 269
    const/16 v0, 0x110

    return v0
.end method

.method public whitelist test-api estimateSize()J
    .registers 3

    .line 259
    iget v0, p0, Ljava/nio/file/FileChannelLinesSpliterator;->fence:I

    iget v1, p0, Ljava/nio/file/FileChannelLinesSpliterator;->index:I

    sub-int/2addr v0, v1

    int-to-long v0, v0

    return-wide v0
.end method

.method public whitelist test-api forEachRemaining(Ljava/util/function/Consumer;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Consumer<",
            "-",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 117
    .local p1, "action":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<-Ljava/lang/String;>;"
    nop

    :goto_1
    invoke-direct {p0}, Ljava/nio/file/FileChannelLinesSpliterator;->readLine()Ljava/lang/String;

    move-result-object v0

    move-object v1, v0

    .local v1, "line":Ljava/lang/String;
    if-eqz v0, :cond_c

    .line 118
    invoke-interface {p1, v1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    goto :goto_1

    .line 120
    :cond_c
    return-void
.end method

.method public whitelist test-api getExactSizeIfKnown()J
    .registers 3

    .line 264
    const-wide/16 v0, -0x1

    return-wide v0
.end method

.method public whitelist test-api tryAdvance(Ljava/util/function/Consumer;)Z
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Consumer<",
            "-",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation

    .line 105
    .local p1, "action":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<-Ljava/lang/String;>;"
    invoke-direct {p0}, Ljava/nio/file/FileChannelLinesSpliterator;->readLine()Ljava/lang/String;

    move-result-object v0

    .line 106
    .local v0, "line":Ljava/lang/String;
    if-eqz v0, :cond_b

    .line 107
    invoke-interface {p1, v0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 108
    const/4 v1, 0x1

    return v1

    .line 110
    :cond_b
    const/4 v1, 0x0

    return v1
.end method

.method public whitelist test-api trySplit()Ljava/util/Spliterator;
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Spliterator<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 199
    iget-object v0, p0, Ljava/nio/file/FileChannelLinesSpliterator;->reader:Ljava/io/BufferedReader;

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    .line 200
    return-object v1

    .line 203
    :cond_6
    iget-object v0, p0, Ljava/nio/file/FileChannelLinesSpliterator;->buffer:Ljava/nio/ByteBuffer;

    move-object v2, v0

    .local v2, "b":Ljava/nio/ByteBuffer;
    if-nez v0, :cond_14

    .line 204
    invoke-direct {p0}, Ljava/nio/file/FileChannelLinesSpliterator;->getMappedByteBuffer()Ljava/nio/ByteBuffer;

    move-result-object v0

    iput-object v0, p0, Ljava/nio/file/FileChannelLinesSpliterator;->buffer:Ljava/nio/ByteBuffer;

    move-object v2, v0

    move-object v8, v2

    goto :goto_15

    .line 203
    :cond_14
    move-object v8, v2

    .line 207
    .end local v2    # "b":Ljava/nio/ByteBuffer;
    .local v8, "b":Ljava/nio/ByteBuffer;
    :goto_15
    iget v0, p0, Ljava/nio/file/FileChannelLinesSpliterator;->fence:I

    .local v0, "hi":I
    iget v6, p0, Ljava/nio/file/FileChannelLinesSpliterator;->index:I

    .line 210
    .local v6, "lo":I
    add-int v2, v6, v0

    ushr-int/lit8 v2, v2, 0x1

    .line 211
    .local v2, "mid":I
    invoke-virtual {v8, v2}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v3

    .line 212
    .local v3, "c":I
    const/16 v4, 0xa

    if-ne v3, v4, :cond_2a

    .line 213
    add-int/lit8 v2, v2, 0x1

    move v7, v2

    move v2, v3

    goto :goto_76

    .line 214
    :cond_2a
    const/16 v5, 0xd

    if-ne v3, v5, :cond_40

    .line 216
    add-int/lit8 v2, v2, 0x1

    if-ge v2, v0, :cond_3d

    invoke-virtual {v8, v2}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v5

    if-ne v5, v4, :cond_3d

    .line 217
    add-int/lit8 v2, v2, 0x1

    move v7, v2

    move v2, v3

    goto :goto_76

    .line 249
    :cond_3d
    move v7, v2

    move v2, v3

    goto :goto_76

    .line 222
    :cond_40
    add-int/lit8 v7, v2, -0x1

    .line 223
    .local v7, "midL":I
    add-int/lit8 v9, v2, 0x1

    .line 224
    .local v9, "midR":I
    const/4 v2, 0x0

    .line 225
    :goto_45
    if-le v7, v6, :cond_3d

    if-ge v9, v0, :cond_3d

    .line 227
    add-int/lit8 v10, v7, -0x1

    .end local v7    # "midL":I
    .local v10, "midL":I
    invoke-virtual {v8, v7}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v3

    .line 228
    if-eq v3, v4, :cond_53

    if-ne v3, v5, :cond_54

    :cond_53
    goto :goto_72

    .line 236
    :cond_54
    add-int/lit8 v7, v9, 0x1

    .end local v9    # "midR":I
    .local v7, "midR":I
    invoke-virtual {v8, v9}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v3

    .line 237
    if-eq v3, v4, :cond_5e

    if-ne v3, v5, :cond_5f

    :cond_5e
    goto :goto_62

    :cond_5f
    move v9, v7

    move v7, v10

    goto :goto_45

    .line 238
    :goto_62
    move v2, v7

    .line 240
    if-ne v3, v5, :cond_3d

    if-ge v2, v0, :cond_3d

    invoke-virtual {v8, v2}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v5

    if-ne v5, v4, :cond_3d

    .line 241
    add-int/lit8 v2, v2, 0x1

    move v7, v2

    move v2, v3

    goto :goto_76

    .line 231
    .end local v7    # "midR":I
    .restart local v9    # "midR":I
    :goto_72
    add-int/lit8 v2, v10, 0x2

    .line 232
    move v7, v2

    move v2, v3

    .line 249
    .end local v3    # "c":I
    .end local v9    # "midR":I
    .end local v10    # "midL":I
    .local v2, "c":I
    .local v7, "mid":I
    :goto_76
    if-le v7, v6, :cond_87

    if-ge v7, v0, :cond_87

    .line 250
    new-instance v3, Ljava/nio/file/FileChannelLinesSpliterator;

    iget-object v4, p0, Ljava/nio/file/FileChannelLinesSpliterator;->fc:Ljava/nio/channels/FileChannel;

    iget-object v5, p0, Ljava/nio/file/FileChannelLinesSpliterator;->cs:Ljava/nio/charset/Charset;

    iput v7, p0, Ljava/nio/file/FileChannelLinesSpliterator;->index:I

    invoke-direct/range {v3 .. v8}, Ljava/nio/file/FileChannelLinesSpliterator;-><init>(Ljava/nio/channels/FileChannel;Ljava/nio/charset/Charset;IILjava/nio/ByteBuffer;)V

    move-object v1, v3

    goto :goto_88

    .line 251
    :cond_87
    nop

    .line 249
    :goto_88
    return-object v1
.end method
