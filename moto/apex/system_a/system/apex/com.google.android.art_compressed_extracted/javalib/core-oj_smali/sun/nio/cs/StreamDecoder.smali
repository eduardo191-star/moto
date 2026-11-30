.class public Lsun/nio/cs/StreamDecoder;
.super Ljava/io/Reader;
.source "StreamDecoder.java"


# static fields
.field static final synthetic blacklist $assertionsDisabled:Z = false

.field private static final blacklist DEFAULT_BYTE_BUFFER_SIZE:I = 0x2000

.field private static final blacklist MIN_BYTE_BUFFER_SIZE:I = 0x20

.field private static volatile blacklist channelsAvailable:Z


# instance fields
.field private blacklist bb:Ljava/nio/ByteBuffer;

.field private blacklist ch:Ljava/nio/channels/ReadableByteChannel;

.field private blacklist cs:Ljava/nio/charset/Charset;

.field private blacklist decoder:Ljava/nio/charset/CharsetDecoder;

.field private blacklist haveLeftoverChar:Z

.field private blacklist in:Ljava/io/InputStream;

.field private volatile blacklist isOpen:Z

.field private blacklist leftoverChar:C

.field private blacklist needsFlush:Z


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 38
    nop

    .line 230
    const/4 v0, 0x1

    sput-boolean v0, Lsun/nio/cs/StreamDecoder;->channelsAvailable:Z

    return-void
.end method

.method constructor blacklist <init>(Ljava/io/InputStream;Ljava/lang/Object;Ljava/nio/charset/Charset;)V
    .registers 6
    .param p1, "in"    # Ljava/io/InputStream;
    .param p2, "lock"    # Ljava/lang/Object;
    .param p3, "cs"    # Ljava/nio/charset/Charset;

    .line 252
    nop

    .line 253
    invoke-virtual {p3}, Ljava/nio/charset/Charset;->newDecoder()Ljava/nio/charset/CharsetDecoder;

    move-result-object v0

    sget-object v1, Ljava/nio/charset/CodingErrorAction;->REPLACE:Ljava/nio/charset/CodingErrorAction;

    .line 254
    invoke-virtual {v0, v1}, Ljava/nio/charset/CharsetDecoder;->onMalformedInput(Ljava/nio/charset/CodingErrorAction;)Ljava/nio/charset/CharsetDecoder;

    move-result-object v0

    sget-object v1, Ljava/nio/charset/CodingErrorAction;->REPLACE:Ljava/nio/charset/CodingErrorAction;

    .line 255
    invoke-virtual {v0, v1}, Ljava/nio/charset/CharsetDecoder;->onUnmappableCharacter(Ljava/nio/charset/CodingErrorAction;)Ljava/nio/charset/CharsetDecoder;

    move-result-object v0

    .line 252
    invoke-direct {p0, p1, p2, v0}, Lsun/nio/cs/StreamDecoder;-><init>(Ljava/io/InputStream;Ljava/lang/Object;Ljava/nio/charset/CharsetDecoder;)V

    .line 256
    return-void
.end method

.method constructor blacklist <init>(Ljava/io/InputStream;Ljava/lang/Object;Ljava/nio/charset/CharsetDecoder;)V
    .registers 5
    .param p1, "in"    # Ljava/io/InputStream;
    .param p2, "lock"    # Ljava/lang/Object;
    .param p3, "dec"    # Ljava/nio/charset/CharsetDecoder;

    .line 259
    invoke-direct {p0, p2}, Ljava/io/Reader;-><init>(Ljava/lang/Object;)V

    .line 44
    const/4 v0, 0x1

    iput-boolean v0, p0, Lsun/nio/cs/StreamDecoder;->isOpen:Z

    .line 55
    const/4 v0, 0x0

    iput-boolean v0, p0, Lsun/nio/cs/StreamDecoder;->haveLeftoverChar:Z

    .line 59
    iput-boolean v0, p0, Lsun/nio/cs/StreamDecoder;->needsFlush:Z

    .line 260
    invoke-virtual {p3}, Ljava/nio/charset/CharsetDecoder;->charset()Ljava/nio/charset/Charset;

    move-result-object v0

    iput-object v0, p0, Lsun/nio/cs/StreamDecoder;->cs:Ljava/nio/charset/Charset;

    .line 261
    iput-object p3, p0, Lsun/nio/cs/StreamDecoder;->decoder:Ljava/nio/charset/CharsetDecoder;

    .line 269
    iget-object v0, p0, Lsun/nio/cs/StreamDecoder;->ch:Ljava/nio/channels/ReadableByteChannel;

    if-nez v0, :cond_24

    .line 270
    iput-object p1, p0, Lsun/nio/cs/StreamDecoder;->in:Ljava/io/InputStream;

    .line 271
    const/4 v0, 0x0

    iput-object v0, p0, Lsun/nio/cs/StreamDecoder;->ch:Ljava/nio/channels/ReadableByteChannel;

    .line 272
    const/16 v0, 0x2000

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    iput-object v0, p0, Lsun/nio/cs/StreamDecoder;->bb:Ljava/nio/ByteBuffer;

    .line 274
    :cond_24
    iget-object v0, p0, Lsun/nio/cs/StreamDecoder;->bb:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    .line 275
    return-void
.end method

.method constructor blacklist <init>(Ljava/nio/channels/ReadableByteChannel;Ljava/nio/charset/CharsetDecoder;I)V
    .registers 5
    .param p1, "ch"    # Ljava/nio/channels/ReadableByteChannel;
    .param p2, "dec"    # Ljava/nio/charset/CharsetDecoder;
    .param p3, "mbc"    # I

    .line 277
    invoke-direct {p0}, Ljava/io/Reader;-><init>()V

    .line 44
    const/4 v0, 0x1

    iput-boolean v0, p0, Lsun/nio/cs/StreamDecoder;->isOpen:Z

    .line 55
    const/4 v0, 0x0

    iput-boolean v0, p0, Lsun/nio/cs/StreamDecoder;->haveLeftoverChar:Z

    .line 59
    iput-boolean v0, p0, Lsun/nio/cs/StreamDecoder;->needsFlush:Z

    .line 278
    const/4 v0, 0x0

    iput-object v0, p0, Lsun/nio/cs/StreamDecoder;->in:Ljava/io/InputStream;

    .line 279
    iput-object p1, p0, Lsun/nio/cs/StreamDecoder;->ch:Ljava/nio/channels/ReadableByteChannel;

    .line 280
    iput-object p2, p0, Lsun/nio/cs/StreamDecoder;->decoder:Ljava/nio/charset/CharsetDecoder;

    .line 281
    invoke-virtual {p2}, Ljava/nio/charset/CharsetDecoder;->charset()Ljava/nio/charset/Charset;

    move-result-object v0

    iput-object v0, p0, Lsun/nio/cs/StreamDecoder;->cs:Ljava/nio/charset/Charset;

    .line 282
    if-gez p3, :cond_1d

    .line 283
    const/16 v0, 0x2000

    goto :goto_23

    .line 284
    :cond_1d
    const/16 v0, 0x20

    if-ge p3, v0, :cond_22

    .line 285
    goto :goto_23

    .line 286
    :cond_22
    move v0, p3

    .line 282
    :goto_23
    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    iput-object v0, p0, Lsun/nio/cs/StreamDecoder;->bb:Ljava/nio/ByteBuffer;

    .line 287
    iget-object v0, p0, Lsun/nio/cs/StreamDecoder;->bb:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    .line 288
    return-void
.end method

.method private blacklist ensureOpen()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 47
    iget-boolean v0, p0, Lsun/nio/cs/StreamDecoder;->isOpen:Z

    if-eqz v0, :cond_5

    .line 49
    return-void

    .line 48
    :cond_5
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Stream closed"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static blacklist forDecoder(Ljava/nio/channels/ReadableByteChannel;Ljava/nio/charset/CharsetDecoder;I)Lsun/nio/cs/StreamDecoder;
    .registers 4
    .param p0, "ch"    # Ljava/nio/channels/ReadableByteChannel;
    .param p1, "dec"    # Ljava/nio/charset/CharsetDecoder;
    .param p2, "minBufferCap"    # I

    .line 99
    new-instance v0, Lsun/nio/cs/StreamDecoder;

    invoke-direct {v0, p0, p1, p2}, Lsun/nio/cs/StreamDecoder;-><init>(Ljava/nio/channels/ReadableByteChannel;Ljava/nio/charset/CharsetDecoder;I)V

    return-object v0
.end method

.method public static blacklist forInputStreamReader(Ljava/io/InputStream;Ljava/lang/Object;Ljava/lang/String;)Lsun/nio/cs/StreamDecoder;
    .registers 6
    .param p0, "in"    # Ljava/io/InputStream;
    .param p1, "lock"    # Ljava/lang/Object;
    .param p2, "charsetName"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/UnsupportedEncodingException;
        }
    .end annotation

    .line 68
    move-object v0, p2

    .line 69
    .local v0, "csn":Ljava/lang/String;
    if-nez v0, :cond_b

    .line 70
    invoke-static {}, Ljava/nio/charset/Charset;->defaultCharset()Ljava/nio/charset/Charset;

    move-result-object v1

    invoke-virtual {v1}, Ljava/nio/charset/Charset;->name()Ljava/lang/String;

    move-result-object v0

    .line 72
    :cond_b
    :try_start_b
    invoke-static {v0}, Ljava/nio/charset/Charset;->isSupported(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1c

    .line 73
    new-instance v1, Lsun/nio/cs/StreamDecoder;

    invoke-static {v0}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v2

    invoke-direct {v1, p0, p1, v2}, Lsun/nio/cs/StreamDecoder;-><init>(Ljava/io/InputStream;Ljava/lang/Object;Ljava/nio/charset/Charset;)V
    :try_end_1a
    .catch Ljava/nio/charset/IllegalCharsetNameException; {:try_start_b .. :try_end_1a} :catch_1b

    return-object v1

    .line 74
    :catch_1b
    move-exception v1

    :cond_1c
    nop

    .line 75
    new-instance v1, Ljava/io/UnsupportedEncodingException;

    invoke-direct {v1, v0}, Ljava/io/UnsupportedEncodingException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public static blacklist forInputStreamReader(Ljava/io/InputStream;Ljava/lang/Object;Ljava/nio/charset/Charset;)Lsun/nio/cs/StreamDecoder;
    .registers 4
    .param p0, "in"    # Ljava/io/InputStream;
    .param p1, "lock"    # Ljava/lang/Object;
    .param p2, "cs"    # Ljava/nio/charset/Charset;

    .line 82
    new-instance v0, Lsun/nio/cs/StreamDecoder;

    invoke-direct {v0, p0, p1, p2}, Lsun/nio/cs/StreamDecoder;-><init>(Ljava/io/InputStream;Ljava/lang/Object;Ljava/nio/charset/Charset;)V

    return-object v0
.end method

.method public static blacklist forInputStreamReader(Ljava/io/InputStream;Ljava/lang/Object;Ljava/nio/charset/CharsetDecoder;)Lsun/nio/cs/StreamDecoder;
    .registers 4
    .param p0, "in"    # Ljava/io/InputStream;
    .param p1, "lock"    # Ljava/lang/Object;
    .param p2, "dec"    # Ljava/nio/charset/CharsetDecoder;

    .line 89
    new-instance v0, Lsun/nio/cs/StreamDecoder;

    invoke-direct {v0, p0, p1, p2}, Lsun/nio/cs/StreamDecoder;-><init>(Ljava/io/InputStream;Ljava/lang/Object;Ljava/nio/charset/CharsetDecoder;)V

    return-object v0
.end method

.method private static blacklist getChannel(Ljava/io/FileInputStream;)Ljava/nio/channels/FileChannel;
    .registers 4
    .param p0, "in"    # Ljava/io/FileInputStream;

    .line 233
    sget-boolean v0, Lsun/nio/cs/StreamDecoder;->channelsAvailable:Z

    const/4 v1, 0x0

    if-nez v0, :cond_6

    .line 234
    return-object v1

    .line 236
    :cond_6
    :try_start_6
    invoke-virtual {p0}, Ljava/io/FileInputStream;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object v0
    :try_end_a
    .catch Ljava/lang/UnsatisfiedLinkError; {:try_start_6 .. :try_end_a} :catch_b

    return-object v0

    .line 237
    :catch_b
    move-exception v0

    .line 238
    .local v0, "x":Ljava/lang/UnsatisfiedLinkError;
    const/4 v2, 0x0

    sput-boolean v2, Lsun/nio/cs/StreamDecoder;->channelsAvailable:Z

    .line 239
    return-object v1
.end method

.method private blacklist inReady()Z
    .registers 3

    .line 426
    const/4 v0, 0x0

    :try_start_1
    iget-object v1, p0, Lsun/nio/cs/StreamDecoder;->in:Ljava/io/InputStream;

    if-eqz v1, :cond_d

    iget-object v1, p0, Lsun/nio/cs/StreamDecoder;->in:Ljava/io/InputStream;

    invoke-virtual {v1}, Ljava/io/InputStream;->available()I

    move-result v1

    if-gtz v1, :cond_16

    :cond_d
    goto :goto_10

    .line 428
    :catch_e
    move-exception v1

    goto :goto_18

    .line 426
    :goto_10
    iget-object v1, p0, Lsun/nio/cs/StreamDecoder;->ch:Ljava/nio/channels/ReadableByteChannel;

    instance-of v1, v1, Ljava/nio/channels/FileChannel;
    :try_end_14
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_14} :catch_e

    if-eqz v1, :cond_17

    :cond_16
    const/4 v0, 0x1

    :cond_17
    return v0

    .line 428
    :goto_18
    nop

    .line 429
    .local v1, "x":Ljava/io/IOException;
    return v0
.end method

.method private blacklist isOpen()Z
    .registers 2

    .line 209
    iget-boolean v0, p0, Lsun/nio/cs/StreamDecoder;->isOpen:Z

    return v0
.end method

.method private blacklist lockedFillZeroToPosition()V
    .registers 5

    .line 221
    iget-object v0, p0, Lsun/nio/cs/StreamDecoder;->bb:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v0

    iget-object v1, p0, Lsun/nio/cs/StreamDecoder;->bb:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->arrayOffset()I

    move-result v1

    iget-object v2, p0, Lsun/nio/cs/StreamDecoder;->bb:Ljava/nio/ByteBuffer;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->arrayOffset()I

    move-result v2

    iget-object v3, p0, Lsun/nio/cs/StreamDecoder;->bb:Ljava/nio/ByteBuffer;

    invoke-virtual {v3}, Ljava/nio/Buffer;->position()I

    move-result v3

    add-int/2addr v2, v3

    const/4 v3, 0x0

    invoke-static {v0, v1, v2, v3}, Ljava/util/Arrays;->fill([BIIB)V

    .line 222
    return-void
.end method

.method private blacklist read0()I
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 121
    iget-object v0, p0, Ljava/io/Reader;->lock:Ljava/lang/Object;

    monitor-enter v0

    .line 124
    :try_start_3
    iget-boolean v1, p0, Lsun/nio/cs/StreamDecoder;->haveLeftoverChar:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_10

    .line 125
    iput-boolean v2, p0, Lsun/nio/cs/StreamDecoder;->haveLeftoverChar:Z

    .line 126
    iget-char v1, p0, Lsun/nio/cs/StreamDecoder;->leftoverChar:C

    monitor-exit v0

    return v1

    .line 145
    :catchall_e
    move-exception v1

    goto :goto_2b

    .line 130
    :cond_10
    const/4 v1, 0x2

    new-array v3, v1, [C

    .line 131
    .local v3, "cb":[C
    invoke-virtual {p0, v3, v2, v1}, Lsun/nio/cs/StreamDecoder;->read([CII)I

    move-result v1

    .line 132
    .local v1, "n":I
    const/4 v4, -0x1

    packed-switch v1, :pswitch_data_2e

    .line 142
    :pswitch_1b
    nop

    .line 143
    monitor-exit v0

    return v4

    .line 136
    :pswitch_1e
    const/4 v4, 0x1

    aget-char v5, v3, v4

    iput-char v5, p0, Lsun/nio/cs/StreamDecoder;->leftoverChar:C

    .line 137
    iput-boolean v4, p0, Lsun/nio/cs/StreamDecoder;->haveLeftoverChar:Z

    .line 140
    :pswitch_25
    aget-char v2, v3, v2

    monitor-exit v0

    return v2

    .line 134
    :pswitch_29
    monitor-exit v0

    return v4

    .line 145
    .end local v1    # "n":I
    .end local v3    # "cb":[C
    :goto_2b
    monitor-exit v0
    :try_end_2c
    .catchall {:try_start_3 .. :try_end_2c} :catchall_e

    throw v1

    nop

    :pswitch_data_2e
    .packed-switch -0x1
        :pswitch_29
        :pswitch_1b
        :pswitch_25
        :pswitch_1e
    .end packed-switch
.end method

.method private blacklist readBytes()I
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 291
    iget-object v0, p0, Lsun/nio/cs/StreamDecoder;->bb:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->compact()Ljava/nio/ByteBuffer;

    .line 293
    :try_start_5
    iget-object v0, p0, Lsun/nio/cs/StreamDecoder;->ch:Ljava/nio/channels/ReadableByteChannel;

    if-eqz v0, :cond_1f

    .line 299
    iget-object v0, p0, Lsun/nio/cs/StreamDecoder;->ch:Ljava/nio/channels/ReadableByteChannel;

    iget-object v1, p0, Lsun/nio/cs/StreamDecoder;->bb:Ljava/nio/ByteBuffer;

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Lsun/nio/ch/ChannelInputStream;->read(Ljava/nio/channels/ReadableByteChannel;Ljava/nio/ByteBuffer;Z)I

    move-result v0
    :try_end_12
    .catchall {:try_start_5 .. :try_end_12} :catchall_1d

    .line 300
    .local v0, "n":I
    if-gez v0, :cond_1b

    .line 301
    nop

    .line 320
    iget-object v1, p0, Lsun/nio/cs/StreamDecoder;->bb:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    .line 301
    return v0

    .line 300
    :cond_1b
    nop

    .line 302
    .end local v0    # "n":I
    goto :goto_59

    .line 320
    :catchall_1d
    move-exception v0

    goto :goto_6f

    .line 304
    :cond_1f
    :try_start_1f
    iget-object v0, p0, Lsun/nio/cs/StreamDecoder;->bb:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/Buffer;->limit()I

    move-result v0

    .line 305
    .local v0, "lim":I
    iget-object v1, p0, Lsun/nio/cs/StreamDecoder;->bb:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/Buffer;->position()I

    move-result v1

    .line 306
    .local v1, "pos":I
    nop

    .line 307
    if-gt v1, v0, :cond_31

    sub-int v2, v0, v1

    goto :goto_32

    :cond_31
    const/4 v2, 0x0

    .line 308
    .local v2, "rem":I
    :goto_32
    nop

    .line 309
    iget-object v3, p0, Lsun/nio/cs/StreamDecoder;->in:Ljava/io/InputStream;

    iget-object v4, p0, Lsun/nio/cs/StreamDecoder;->bb:Ljava/nio/ByteBuffer;

    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v4

    iget-object v5, p0, Lsun/nio/cs/StreamDecoder;->bb:Ljava/nio/ByteBuffer;

    invoke-virtual {v5}, Ljava/nio/ByteBuffer;->arrayOffset()I

    move-result v5

    add-int/2addr v5, v1

    invoke-virtual {v3, v4, v5, v2}, Ljava/io/InputStream;->read([BII)I

    move-result v3
    :try_end_46
    .catchall {:try_start_1f .. :try_end_46} :catchall_1d

    .line 310
    .local v3, "n":I
    if-gez v3, :cond_4f

    .line 311
    nop

    .line 320
    iget-object v4, p0, Lsun/nio/cs/StreamDecoder;->bb:Ljava/nio/ByteBuffer;

    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    .line 311
    return v3

    .line 312
    :cond_4f
    if-eqz v3, :cond_67

    .line 314
    nop

    .line 315
    :try_start_52
    iget-object v4, p0, Lsun/nio/cs/StreamDecoder;->bb:Ljava/nio/ByteBuffer;

    add-int v5, v1, v3

    invoke-virtual {v4, v5}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;
    :try_end_59
    .catchall {:try_start_52 .. :try_end_59} :catchall_1d

    .line 320
    .end local v0    # "lim":I
    .end local v1    # "pos":I
    .end local v2    # "rem":I
    .end local v3    # "n":I
    :goto_59
    iget-object v0, p0, Lsun/nio/cs/StreamDecoder;->bb:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    .line 321
    nop

    .line 323
    iget-object v0, p0, Lsun/nio/cs/StreamDecoder;->bb:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/Buffer;->remaining()I

    move-result v0

    .line 324
    .local v0, "rem":I
    nop

    .line 325
    return v0

    .line 313
    .local v0, "lim":I
    .restart local v1    # "pos":I
    .restart local v2    # "rem":I
    .restart local v3    # "n":I
    :cond_67
    :try_start_67
    new-instance v4, Ljava/io/IOException;

    const-string v5, "Underlying input stream returned zero bytes"

    invoke-direct {v4, v5}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Lsun/nio/cs/StreamDecoder;
    throw v4
    :try_end_6f
    .catchall {:try_start_67 .. :try_end_6f} :catchall_1d

    .line 320
    .end local v0    # "lim":I
    .end local v1    # "pos":I
    .end local v2    # "rem":I
    .end local v3    # "n":I
    .restart local p0    # "this":Lsun/nio/cs/StreamDecoder;
    :goto_6f
    iget-object v1, p0, Lsun/nio/cs/StreamDecoder;->bb:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    .line 321
    throw v0
.end method


# virtual methods
.method public whitelist test-api close()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 200
    iget-object v0, p0, Ljava/io/Reader;->lock:Ljava/lang/Object;

    monitor-enter v0

    .line 201
    :try_start_3
    iget-boolean v1, p0, Lsun/nio/cs/StreamDecoder;->isOpen:Z

    if-nez v1, :cond_b

    .line 202
    monitor-exit v0

    return-void

    .line 205
    :catchall_9
    move-exception v1

    goto :goto_13

    .line 203
    :cond_b
    invoke-virtual {p0}, Lsun/nio/cs/StreamDecoder;->implClose()V

    .line 204
    const/4 v1, 0x0

    iput-boolean v1, p0, Lsun/nio/cs/StreamDecoder;->isOpen:Z

    .line 205
    monitor-exit v0

    .line 206
    return-void

    .line 205
    :goto_13
    monitor-exit v0
    :try_end_14
    .catchall {:try_start_3 .. :try_end_14} :catchall_9

    throw v1
.end method

.method blacklist encodingName()Ljava/lang/String;
    .registers 2

    .line 419
    iget-object v0, p0, Lsun/nio/cs/StreamDecoder;->cs:Ljava/nio/charset/Charset;

    instance-of v0, v0, Lsun/nio/cs/HistoricallyNamedCharset;

    if-eqz v0, :cond_f

    .line 420
    iget-object v0, p0, Lsun/nio/cs/StreamDecoder;->cs:Ljava/nio/charset/Charset;

    check-cast v0, Lsun/nio/cs/HistoricallyNamedCharset;

    invoke-interface {v0}, Lsun/nio/cs/HistoricallyNamedCharset;->historicalName()Ljava/lang/String;

    move-result-object v0

    goto :goto_15

    .line 421
    :cond_f
    iget-object v0, p0, Lsun/nio/cs/StreamDecoder;->cs:Ljava/nio/charset/Charset;

    invoke-virtual {v0}, Ljava/nio/charset/Charset;->name()Ljava/lang/String;

    move-result-object v0

    .line 419
    :goto_15
    return-object v0
.end method

.method public blacklist fillZeroToPosition()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 214
    iget-object v0, p0, Ljava/io/Reader;->lock:Ljava/lang/Object;

    .line 215
    .local v0, "lock":Ljava/lang/Object;
    monitor-enter v0

    .line 216
    :try_start_3
    invoke-direct {p0}, Lsun/nio/cs/StreamDecoder;->lockedFillZeroToPosition()V

    .line 217
    monitor-exit v0

    .line 218
    return-void

    .line 217
    :catchall_8
    move-exception v1

    monitor-exit v0
    :try_end_a
    .catchall {:try_start_3 .. :try_end_a} :catchall_8

    throw v1
.end method

.method public blacklist getEncoding()Ljava/lang/String;
    .registers 2

    .line 110
    invoke-direct {p0}, Lsun/nio/cs/StreamDecoder;->isOpen()Z

    move-result v0

    if-eqz v0, :cond_b

    .line 111
    invoke-virtual {p0}, Lsun/nio/cs/StreamDecoder;->encodingName()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 112
    :cond_b
    const/4 v0, 0x0

    return-object v0
.end method

.method blacklist implClose()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 438
    iget-object v0, p0, Lsun/nio/cs/StreamDecoder;->ch:Ljava/nio/channels/ReadableByteChannel;

    if-eqz v0, :cond_a

    .line 439
    iget-object v0, p0, Lsun/nio/cs/StreamDecoder;->ch:Ljava/nio/channels/ReadableByteChannel;

    invoke-interface {v0}, Ljava/nio/channels/Channel;->close()V

    goto :goto_f

    .line 441
    :cond_a
    iget-object v0, p0, Lsun/nio/cs/StreamDecoder;->in:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 442
    :goto_f
    return-void
.end method

.method blacklist implRead([CII)I
    .registers 9
    .param p1, "cbuf"    # [C
    .param p2, "off"    # I
    .param p3, "end"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 334
    nop

    .line 336
    sub-int v0, p3, p2

    invoke-static {p1, p2, v0}, Ljava/nio/CharBuffer;->wrap([CII)Ljava/nio/CharBuffer;

    move-result-object v0

    .line 337
    .local v0, "cb":Ljava/nio/CharBuffer;
    invoke-virtual {v0}, Ljava/nio/Buffer;->position()I

    move-result v1

    if-eqz v1, :cond_11

    .line 339
    invoke-virtual {v0}, Ljava/nio/CharBuffer;->slice()Ljava/nio/CharBuffer;

    move-result-object v0

    .line 342
    :cond_11
    iget-boolean v1, p0, Lsun/nio/cs/StreamDecoder;->needsFlush:Z

    const/4 v2, -0x1

    if-eqz v1, :cond_3c

    .line 343
    iget-object v1, p0, Lsun/nio/cs/StreamDecoder;->decoder:Ljava/nio/charset/CharsetDecoder;

    invoke-virtual {v1, v0}, Ljava/nio/charset/CharsetDecoder;->flush(Ljava/nio/CharBuffer;)Ljava/nio/charset/CoderResult;

    move-result-object v1

    .line 344
    .local v1, "cr":Ljava/nio/charset/CoderResult;
    invoke-virtual {v1}, Ljava/nio/charset/CoderResult;->isOverflow()Z

    move-result v3

    if-eqz v3, :cond_27

    .line 346
    invoke-virtual {v0}, Ljava/nio/Buffer;->position()I

    move-result v2

    return v2

    .line 350
    :cond_27
    invoke-virtual {v1}, Ljava/nio/charset/CoderResult;->isUnderflow()Z

    move-result v3

    if-eqz v3, :cond_39

    .line 351
    invoke-virtual {v0}, Ljava/nio/Buffer;->position()I

    move-result v3

    if-nez v3, :cond_34

    .line 352
    return v2

    .line 355
    :cond_34
    invoke-virtual {v0}, Ljava/nio/Buffer;->position()I

    move-result v2

    return v2

    .line 358
    :cond_39
    invoke-virtual {v1}, Ljava/nio/charset/CoderResult;->throwException()V

    .line 363
    .end local v1    # "cr":Ljava/nio/charset/CoderResult;
    :cond_3c
    const/4 v1, 0x0

    .line 365
    .local v1, "eof":Z
    :cond_3d
    :goto_3d
    iget-object v3, p0, Lsun/nio/cs/StreamDecoder;->decoder:Ljava/nio/charset/CharsetDecoder;

    iget-object v4, p0, Lsun/nio/cs/StreamDecoder;->bb:Ljava/nio/ByteBuffer;

    invoke-virtual {v3, v4, v0, v1}, Ljava/nio/charset/CharsetDecoder;->decode(Ljava/nio/ByteBuffer;Ljava/nio/CharBuffer;Z)Ljava/nio/charset/CoderResult;

    move-result-object v3

    .line 366
    .local v3, "cr":Ljava/nio/charset/CoderResult;
    invoke-virtual {v3}, Ljava/nio/charset/CoderResult;->isUnderflow()Z

    move-result v4

    if-eqz v4, :cond_6a

    .line 367
    if-eqz v1, :cond_4e

    .line 368
    goto :goto_71

    .line 369
    :cond_4e
    invoke-virtual {v0}, Ljava/nio/Buffer;->hasRemaining()Z

    move-result v4

    if-nez v4, :cond_55

    .line 370
    goto :goto_71

    .line 371
    :cond_55
    invoke-virtual {v0}, Ljava/nio/Buffer;->position()I

    move-result v4

    if-lez v4, :cond_62

    invoke-direct {p0}, Lsun/nio/cs/StreamDecoder;->inReady()Z

    move-result v4

    if-nez v4, :cond_62

    .line 372
    goto :goto_71

    .line 373
    :cond_62
    invoke-direct {p0}, Lsun/nio/cs/StreamDecoder;->readBytes()I

    move-result v4

    .line 374
    .local v4, "n":I
    if-gez v4, :cond_3d

    .line 375
    const/4 v1, 0x1

    goto :goto_3d

    .line 386
    .end local v4    # "n":I
    :cond_6a
    invoke-virtual {v3}, Ljava/nio/charset/CoderResult;->isOverflow()Z

    move-result v4

    if-eqz v4, :cond_a4

    .line 387
    nop

    .line 393
    .end local v3    # "cr":Ljava/nio/charset/CoderResult;
    :goto_71
    if-eqz v1, :cond_95

    .line 397
    iget-object v3, p0, Lsun/nio/cs/StreamDecoder;->decoder:Ljava/nio/charset/CharsetDecoder;

    invoke-virtual {v3, v0}, Ljava/nio/charset/CharsetDecoder;->flush(Ljava/nio/CharBuffer;)Ljava/nio/charset/CoderResult;

    move-result-object v3

    .line 398
    .restart local v3    # "cr":Ljava/nio/charset/CoderResult;
    invoke-virtual {v3}, Ljava/nio/charset/CoderResult;->isOverflow()Z

    move-result v4

    if-eqz v4, :cond_87

    .line 399
    const/4 v2, 0x1

    iput-boolean v2, p0, Lsun/nio/cs/StreamDecoder;->needsFlush:Z

    .line 400
    invoke-virtual {v0}, Ljava/nio/Buffer;->position()I

    move-result v2

    return v2

    .line 403
    :cond_87
    iget-object v4, p0, Lsun/nio/cs/StreamDecoder;->decoder:Ljava/nio/charset/CharsetDecoder;

    invoke-virtual {v4}, Ljava/nio/charset/CharsetDecoder;->reset()Ljava/nio/charset/CharsetDecoder;

    .line 404
    invoke-virtual {v3}, Ljava/nio/charset/CoderResult;->isUnderflow()Z

    move-result v4

    if-nez v4, :cond_95

    .line 405
    invoke-virtual {v3}, Ljava/nio/charset/CoderResult;->throwException()V

    .line 410
    .end local v3    # "cr":Ljava/nio/charset/CoderResult;
    :cond_95
    invoke-virtual {v0}, Ljava/nio/Buffer;->position()I

    move-result v3

    if-nez v3, :cond_9f

    .line 411
    if-eqz v1, :cond_9e

    .line 412
    return v2

    .line 413
    :cond_9e
    nop

    .line 415
    :cond_9f
    invoke-virtual {v0}, Ljava/nio/Buffer;->position()I

    move-result v2

    return v2

    .line 390
    .restart local v3    # "cr":Ljava/nio/charset/CoderResult;
    :cond_a4
    invoke-virtual {v3}, Ljava/nio/charset/CoderResult;->throwException()V

    .line 391
    .end local v3    # "cr":Ljava/nio/charset/CoderResult;
    goto :goto_3d
.end method

.method blacklist implReady()Z
    .registers 2

    .line 434
    iget-object v0, p0, Lsun/nio/cs/StreamDecoder;->bb:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/Buffer;->hasRemaining()Z

    move-result v0

    if-nez v0, :cond_e

    invoke-direct {p0}, Lsun/nio/cs/StreamDecoder;->inReady()Z

    move-result v0

    if-eqz v0, :cond_f

    :cond_e
    goto :goto_11

    :cond_f
    const/4 v0, 0x0

    goto :goto_12

    :goto_11
    const/4 v0, 0x1

    :goto_12
    return v0
.end method

.method public whitelist test-api read()I
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 116
    invoke-direct {p0}, Lsun/nio/cs/StreamDecoder;->read0()I

    move-result v0

    return v0
.end method

.method public whitelist test-api read([CII)I
    .registers 10
    .param p1, "cbuf"    # [C
    .param p2, "offset"    # I
    .param p3, "length"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 149
    move v0, p2

    .line 150
    .local v0, "off":I
    move v1, p3

    .line 151
    .local v1, "len":I
    iget-object v2, p0, Ljava/io/Reader;->lock:Ljava/lang/Object;

    monitor-enter v2

    .line 152
    :try_start_5
    invoke-direct {p0}, Lsun/nio/cs/StreamDecoder;->ensureOpen()V

    .line 153
    if-ltz v0, :cond_62

    array-length v3, p1

    if-gt v0, v3, :cond_62

    if-ltz v1, :cond_62

    add-int v3, v0, v1

    array-length v4, p1

    if-gt v3, v4, :cond_62

    add-int v3, v0, v1

    if-ltz v3, :cond_62

    .line 157
    const/4 v3, 0x0

    if-nez v1, :cond_1f

    .line 158
    monitor-exit v2

    return v3

    .line 189
    :catchall_1d
    move-exception v3

    goto :goto_68

    .line 160
    :cond_1f
    const/4 v4, 0x0

    .line 162
    .local v4, "n":I
    iget-boolean v5, p0, Lsun/nio/cs/StreamDecoder;->haveLeftoverChar:Z

    if-eqz v5, :cond_39

    .line 164
    iget-char v5, p0, Lsun/nio/cs/StreamDecoder;->leftoverChar:C

    aput-char v5, p1, v0

    .line 165
    add-int/lit8 v0, v0, 0x1

    add-int/lit8 v1, v1, -0x1

    .line 166
    iput-boolean v3, p0, Lsun/nio/cs/StreamDecoder;->haveLeftoverChar:Z

    .line 167
    const/4 v4, 0x1

    .line 168
    if-eqz v1, :cond_37

    invoke-virtual {p0}, Lsun/nio/cs/StreamDecoder;->implReady()Z

    move-result v3

    if-nez v3, :cond_39

    .line 170
    :cond_37
    monitor-exit v2

    return v4

    .line 173
    :cond_39
    const/4 v3, 0x1

    if-ne v1, v3, :cond_50

    .line 175
    invoke-direct {p0}, Lsun/nio/cs/StreamDecoder;->read0()I

    move-result v3

    .line 176
    .local v3, "c":I
    const/4 v5, -0x1

    if-ne v3, v5, :cond_49

    .line 177
    if-nez v4, :cond_46

    goto :goto_47

    :cond_46
    move v5, v4

    :goto_47
    monitor-exit v2

    return v5

    .line 178
    :cond_49
    int-to-char v5, v3

    aput-char v5, p1, v0

    .line 179
    add-int/lit8 v5, v4, 0x1

    monitor-exit v2

    return v5

    .line 183
    .end local v3    # "c":I
    :cond_50
    add-int v5, v0, v1

    invoke-virtual {p0, p1, v0, v5}, Lsun/nio/cs/StreamDecoder;->implRead([CII)I

    move-result v5

    .line 188
    .local v5, "nr":I
    if-gez v5, :cond_5d

    if-ne v4, v3, :cond_5b

    :goto_5a
    goto :goto_60

    :cond_5b
    move v3, v5

    goto :goto_60

    :cond_5d
    add-int v3, v4, v5

    goto :goto_5a

    :goto_60
    monitor-exit v2

    return v3

    .line 155
    .end local v4    # "n":I
    .end local v5    # "nr":I
    :cond_62
    new-instance v3, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {v3}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    .end local v0    # "off":I
    .end local v1    # "len":I
    .end local p0    # "this":Lsun/nio/cs/StreamDecoder;
    .end local p1    # "cbuf":[C
    .end local p2    # "offset":I
    .end local p3    # "length":I
    throw v3

    .line 189
    .restart local v0    # "off":I
    .restart local v1    # "len":I
    .restart local p0    # "this":Lsun/nio/cs/StreamDecoder;
    .restart local p1    # "cbuf":[C
    .restart local p2    # "offset":I
    .restart local p3    # "length":I
    :goto_68
    monitor-exit v2
    :try_end_69
    .catchall {:try_start_5 .. :try_end_69} :catchall_1d

    throw v3
.end method

.method public whitelist test-api ready()Z
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 193
    iget-object v0, p0, Ljava/io/Reader;->lock:Ljava/lang/Object;

    monitor-enter v0

    .line 194
    :try_start_3
    invoke-direct {p0}, Lsun/nio/cs/StreamDecoder;->ensureOpen()V

    .line 195
    iget-boolean v1, p0, Lsun/nio/cs/StreamDecoder;->haveLeftoverChar:Z

    if-nez v1, :cond_10

    invoke-virtual {p0}, Lsun/nio/cs/StreamDecoder;->implReady()Z

    move-result v1

    if-eqz v1, :cond_11

    :cond_10
    goto :goto_15

    :cond_11
    const/4 v1, 0x0

    goto :goto_16

    .line 196
    :catchall_13
    move-exception v1

    goto :goto_18

    .line 195
    :goto_15
    const/4 v1, 0x1

    :goto_16
    monitor-exit v0

    return v1

    .line 196
    :goto_18
    monitor-exit v0
    :try_end_19
    .catchall {:try_start_3 .. :try_end_19} :catchall_13

    throw v1
.end method
