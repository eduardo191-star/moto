.class public Ljava/io/BufferedReader;
.super Ljava/io/Reader;
.source "BufferedReader.java"


# static fields
.field private static final greylist-max-o INVALIDATED:I = -0x2

.field private static final greylist-max-o UNMARKED:I = -0x1

.field private static greylist-max-o defaultCharBufferSize:I

.field private static greylist-max-o defaultExpectedLineLength:I


# instance fields
.field private greylist-max-o cb:[C

.field private greylist-max-o in:Ljava/io/Reader;

.field private greylist-max-o markedChar:I

.field private greylist-max-o markedSkipLF:Z

.field private greylist-max-o nChars:I

.field private greylist-max-o nextChar:I

.field private greylist-max-o readAheadLimit:I

.field private greylist-max-o skipLF:Z


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 89
    const/16 v0, 0x2000

    sput v0, Ljava/io/BufferedReader;->defaultCharBufferSize:I

    .line 90
    const/16 v0, 0x50

    sput v0, Ljava/io/BufferedReader;->defaultExpectedLineLength:I

    return-void
.end method

.method public constructor whitelist test-api <init>(Ljava/io/Reader;)V
    .registers 3
    .param p1, "in"    # Ljava/io/Reader;

    .line 117
    sget v0, Ljava/io/BufferedReader;->defaultCharBufferSize:I

    invoke-direct {p0, p1, v0}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V

    .line 118
    return-void
.end method

.method public constructor whitelist test-api <init>(Ljava/io/Reader;I)V
    .registers 5
    .param p1, "in"    # Ljava/io/Reader;
    .param p2, "sz"    # I

    .line 102
    invoke-direct {p0, p1}, Ljava/io/Reader;-><init>(Ljava/lang/Object;)V

    .line 80
    const/4 v0, -0x1

    iput v0, p0, Ljava/io/BufferedReader;->markedChar:I

    .line 81
    const/4 v0, 0x0

    iput v0, p0, Ljava/io/BufferedReader;->readAheadLimit:I

    .line 84
    iput-boolean v0, p0, Ljava/io/BufferedReader;->skipLF:Z

    .line 87
    iput-boolean v0, p0, Ljava/io/BufferedReader;->markedSkipLF:Z

    .line 103
    if-lez p2, :cond_1a

    .line 105
    iput-object p1, p0, Ljava/io/BufferedReader;->in:Ljava/io/Reader;

    .line 106
    new-array v1, p2, [C

    iput-object v1, p0, Ljava/io/BufferedReader;->cb:[C

    .line 107
    iput v0, p0, Ljava/io/BufferedReader;->nChars:I

    iput v0, p0, Ljava/io/BufferedReader;->nextChar:I

    .line 108
    return-void

    .line 104
    :cond_1a
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Buffer size <= 0"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private greylist-max-o ensureOpen()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 122
    iget-object v0, p0, Ljava/io/BufferedReader;->in:Ljava/io/Reader;

    if-eqz v0, :cond_5

    .line 124
    return-void

    .line 123
    :cond_5
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Stream closed"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private greylist-max-o fill()V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 131
    iget v0, p0, Ljava/io/BufferedReader;->markedChar:I

    const/4 v1, -0x1

    if-gt v0, v1, :cond_7

    .line 133
    const/4 v0, 0x0

    .local v0, "dst":I
    goto :goto_4c

    .line 136
    .end local v0    # "dst":I
    :cond_7
    iget v0, p0, Ljava/io/BufferedReader;->nextChar:I

    iget v1, p0, Ljava/io/BufferedReader;->markedChar:I

    sub-int/2addr v0, v1

    .line 137
    .local v0, "delta":I
    iget v1, p0, Ljava/io/BufferedReader;->readAheadLimit:I

    const/4 v2, 0x0

    if-lt v0, v1, :cond_19

    .line 139
    const/4 v1, -0x2

    iput v1, p0, Ljava/io/BufferedReader;->markedChar:I

    .line 140
    iput v2, p0, Ljava/io/BufferedReader;->readAheadLimit:I

    .line 141
    const/4 v1, 0x0

    move v0, v1

    .local v1, "dst":I
    goto :goto_4c

    .line 143
    .end local v1    # "dst":I
    :cond_19
    iget v1, p0, Ljava/io/BufferedReader;->readAheadLimit:I

    iget-object v3, p0, Ljava/io/BufferedReader;->cb:[C

    array-length v3, v3

    if-gt v1, v3, :cond_2d

    .line 145
    iget-object v1, p0, Ljava/io/BufferedReader;->cb:[C

    iget v3, p0, Ljava/io/BufferedReader;->markedChar:I

    iget-object v4, p0, Ljava/io/BufferedReader;->cb:[C

    invoke-static {v1, v3, v4, v2, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 146
    iput v2, p0, Ljava/io/BufferedReader;->markedChar:I

    .line 147
    move v1, v0

    .restart local v1    # "dst":I
    goto :goto_47

    .line 156
    .end local v1    # "dst":I
    :cond_2d
    iget-object v1, p0, Ljava/io/BufferedReader;->cb:[C

    array-length v1, v1

    mul-int/lit8 v1, v1, 0x2

    .line 157
    .local v1, "nlength":I
    iget v3, p0, Ljava/io/BufferedReader;->readAheadLimit:I

    if-le v1, v3, :cond_38

    .line 158
    iget v1, p0, Ljava/io/BufferedReader;->readAheadLimit:I

    .line 160
    :cond_38
    new-array v3, v1, [C

    .line 161
    .local v3, "ncb":[C
    iget-object v4, p0, Ljava/io/BufferedReader;->cb:[C

    iget v5, p0, Ljava/io/BufferedReader;->markedChar:I

    invoke-static {v4, v5, v3, v2, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 162
    iput-object v3, p0, Ljava/io/BufferedReader;->cb:[C

    .line 163
    iput v2, p0, Ljava/io/BufferedReader;->markedChar:I

    .line 164
    move v2, v0

    move v1, v2

    .line 166
    .end local v3    # "ncb":[C
    .local v1, "dst":I
    :goto_47
    iput v0, p0, Ljava/io/BufferedReader;->nChars:I

    iput v0, p0, Ljava/io/BufferedReader;->nextChar:I

    move v0, v1

    .line 172
    .end local v1    # "dst":I
    .local v0, "dst":I
    :cond_4c
    :goto_4c
    iget-object v1, p0, Ljava/io/BufferedReader;->in:Ljava/io/Reader;

    iget-object v2, p0, Ljava/io/BufferedReader;->cb:[C

    iget-object v3, p0, Ljava/io/BufferedReader;->cb:[C

    array-length v3, v3

    sub-int/2addr v3, v0

    invoke-virtual {v1, v2, v0, v3}, Ljava/io/Reader;->read([CII)I

    move-result v1

    .line 173
    .local v1, "n":I
    if-eqz v1, :cond_4c

    .line 174
    if-lez v1, :cond_62

    .line 175
    add-int v2, v0, v1

    iput v2, p0, Ljava/io/BufferedReader;->nChars:I

    .line 176
    iput v0, p0, Ljava/io/BufferedReader;->nextChar:I

    .line 178
    :cond_62
    return-void
.end method

.method private greylist-max-o read1([CII)I
    .registers 7
    .param p1, "cbuf"    # [C
    .param p2, "off"    # I
    .param p3, "len"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 214
    iget v0, p0, Ljava/io/BufferedReader;->nextChar:I

    iget v1, p0, Ljava/io/BufferedReader;->nChars:I

    const/4 v2, -0x1

    if-lt v0, v1, :cond_1e

    .line 220
    iget-object v0, p0, Ljava/io/BufferedReader;->cb:[C

    array-length v0, v0

    if-lt p3, v0, :cond_1b

    iget v0, p0, Ljava/io/BufferedReader;->markedChar:I

    if-gt v0, v2, :cond_1b

    iget-boolean v0, p0, Ljava/io/BufferedReader;->skipLF:Z

    if-nez v0, :cond_1b

    .line 221
    iget-object v0, p0, Ljava/io/BufferedReader;->in:Ljava/io/Reader;

    invoke-virtual {v0, p1, p2, p3}, Ljava/io/Reader;->read([CII)I

    move-result v0

    return v0

    .line 223
    :cond_1b
    invoke-direct {p0}, Ljava/io/BufferedReader;->fill()V

    .line 225
    :cond_1e
    iget v0, p0, Ljava/io/BufferedReader;->nextChar:I

    iget v1, p0, Ljava/io/BufferedReader;->nChars:I

    if-lt v0, v1, :cond_25

    return v2

    .line 226
    :cond_25
    iget-boolean v0, p0, Ljava/io/BufferedReader;->skipLF:Z

    if-eqz v0, :cond_4c

    .line 227
    const/4 v0, 0x0

    iput-boolean v0, p0, Ljava/io/BufferedReader;->skipLF:Z

    .line 228
    iget-object v0, p0, Ljava/io/BufferedReader;->cb:[C

    iget v1, p0, Ljava/io/BufferedReader;->nextChar:I

    aget-char v0, v0, v1

    const/16 v1, 0xa

    if-ne v0, v1, :cond_4c

    .line 229
    iget v0, p0, Ljava/io/BufferedReader;->nextChar:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Ljava/io/BufferedReader;->nextChar:I

    .line 230
    iget v0, p0, Ljava/io/BufferedReader;->nextChar:I

    iget v1, p0, Ljava/io/BufferedReader;->nChars:I

    if-lt v0, v1, :cond_45

    .line 231
    invoke-direct {p0}, Ljava/io/BufferedReader;->fill()V

    .line 232
    :cond_45
    iget v0, p0, Ljava/io/BufferedReader;->nextChar:I

    iget v1, p0, Ljava/io/BufferedReader;->nChars:I

    if-lt v0, v1, :cond_4c

    .line 233
    return v2

    .line 236
    :cond_4c
    iget v0, p0, Ljava/io/BufferedReader;->nChars:I

    iget v1, p0, Ljava/io/BufferedReader;->nextChar:I

    sub-int/2addr v0, v1

    invoke-static {p3, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 237
    .local v0, "n":I
    iget-object v1, p0, Ljava/io/BufferedReader;->cb:[C

    iget v2, p0, Ljava/io/BufferedReader;->nextChar:I

    invoke-static {v1, v2, p1, p2, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 238
    iget v1, p0, Ljava/io/BufferedReader;->nextChar:I

    add-int/2addr v1, v0

    iput v1, p0, Ljava/io/BufferedReader;->nextChar:I

    .line 239
    return v0
.end method


# virtual methods
.method public whitelist test-api close()V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 535
    iget-object v0, p0, Ljava/io/Reader;->lock:Ljava/lang/Object;

    monitor-enter v0

    .line 536
    :try_start_3
    iget-object v1, p0, Ljava/io/BufferedReader;->in:Ljava/io/Reader;

    if-nez v1, :cond_b

    .line 537
    monitor-exit v0
    :try_end_8
    .catchall {:try_start_3 .. :try_end_8} :catchall_9

    return-void

    .line 544
    :catchall_9
    move-exception v1

    goto :goto_1f

    .line 539
    :cond_b
    const/4 v1, 0x0

    :try_start_c
    iget-object v2, p0, Ljava/io/BufferedReader;->in:Ljava/io/Reader;

    invoke-virtual {v2}, Ljava/io/Reader;->close()V
    :try_end_11
    .catchall {:try_start_c .. :try_end_11} :catchall_18

    .line 541
    :try_start_11
    iput-object v1, p0, Ljava/io/BufferedReader;->in:Ljava/io/Reader;

    .line 542
    iput-object v1, p0, Ljava/io/BufferedReader;->cb:[C

    .line 543
    nop

    .line 544
    monitor-exit v0

    .line 545
    return-void

    .line 541
    :catchall_18
    move-exception v2

    iput-object v1, p0, Ljava/io/BufferedReader;->in:Ljava/io/Reader;

    .line 542
    iput-object v1, p0, Ljava/io/BufferedReader;->cb:[C

    .line 543
    nop

    .end local p0    # "this":Ljava/io/BufferedReader;
    throw v2

    .line 544
    .restart local p0    # "this":Ljava/io/BufferedReader;
    :goto_1f
    monitor-exit v0
    :try_end_20
    .catchall {:try_start_11 .. :try_end_20} :catchall_9

    throw v1
.end method

.method public whitelist test-api lines()Ljava/util/stream/Stream;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/stream/Stream<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 576
    new-instance v0, Ljava/io/BufferedReader$1;

    invoke-direct {v0, p0}, Ljava/io/BufferedReader$1;-><init>(Ljava/io/BufferedReader;)V

    .line 604
    .local v0, "iter":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/lang/String;>;"
    const/16 v1, 0x110

    invoke-static {v0, v1}, Ljava/util/Spliterators;->spliteratorUnknownSize(Ljava/util/Iterator;I)Ljava/util/Spliterator;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v1, v2}, Ljava/util/stream/StreamSupport;->stream(Ljava/util/Spliterator;Z)Ljava/util/stream/Stream;

    move-result-object v1

    return-object v1
.end method

.method public whitelist test-api mark(I)V
    .registers 4
    .param p1, "readAheadLimit"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 505
    if-ltz p1, :cond_17

    .line 508
    iget-object v0, p0, Ljava/io/Reader;->lock:Ljava/lang/Object;

    monitor-enter v0

    .line 509
    :try_start_5
    invoke-direct {p0}, Ljava/io/BufferedReader;->ensureOpen()V

    .line 510
    iput p1, p0, Ljava/io/BufferedReader;->readAheadLimit:I

    .line 511
    iget v1, p0, Ljava/io/BufferedReader;->nextChar:I

    iput v1, p0, Ljava/io/BufferedReader;->markedChar:I

    .line 512
    iget-boolean v1, p0, Ljava/io/BufferedReader;->skipLF:Z

    iput-boolean v1, p0, Ljava/io/BufferedReader;->markedSkipLF:Z

    .line 513
    monitor-exit v0

    .line 514
    return-void

    .line 513
    :catchall_14
    move-exception v1

    monitor-exit v0
    :try_end_16
    .catchall {:try_start_5 .. :try_end_16} :catchall_14

    throw v1

    .line 506
    :cond_17
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Read-ahead limit < 0"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist test-api markSupported()Z
    .registers 2

    .line 485
    const/4 v0, 0x1

    return v0
.end method

.method public whitelist test-api read()I
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 189
    iget-object v0, p0, Ljava/io/Reader;->lock:Ljava/lang/Object;

    monitor-enter v0

    .line 190
    :try_start_3
    invoke-direct {p0}, Ljava/io/BufferedReader;->ensureOpen()V

    .line 192
    :goto_6
    iget v1, p0, Ljava/io/BufferedReader;->nextChar:I

    iget v2, p0, Ljava/io/BufferedReader;->nChars:I

    if-lt v1, v2, :cond_1a

    .line 193
    invoke-direct {p0}, Ljava/io/BufferedReader;->fill()V

    .line 194
    iget v1, p0, Ljava/io/BufferedReader;->nextChar:I

    iget v2, p0, Ljava/io/BufferedReader;->nChars:I

    if-lt v1, v2, :cond_1a

    .line 195
    monitor-exit v0

    const/4 v0, -0x1

    return v0

    .line 206
    :catchall_18
    move-exception v1

    goto :goto_3e

    .line 197
    :cond_1a
    iget-boolean v1, p0, Ljava/io/BufferedReader;->skipLF:Z

    if-eqz v1, :cond_32

    .line 198
    const/4 v1, 0x0

    iput-boolean v1, p0, Ljava/io/BufferedReader;->skipLF:Z

    .line 199
    iget-object v1, p0, Ljava/io/BufferedReader;->cb:[C

    iget v2, p0, Ljava/io/BufferedReader;->nextChar:I

    aget-char v1, v1, v2

    const/16 v2, 0xa

    if-ne v1, v2, :cond_32

    .line 200
    iget v1, p0, Ljava/io/BufferedReader;->nextChar:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Ljava/io/BufferedReader;->nextChar:I

    .line 201
    goto :goto_6

    .line 204
    :cond_32
    iget-object v1, p0, Ljava/io/BufferedReader;->cb:[C

    iget v2, p0, Ljava/io/BufferedReader;->nextChar:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Ljava/io/BufferedReader;->nextChar:I

    aget-char v1, v1, v2

    monitor-exit v0

    return v1

    .line 206
    :goto_3e
    monitor-exit v0
    :try_end_3f
    .catchall {:try_start_3 .. :try_end_3f} :catchall_18

    throw v1
.end method

.method public whitelist test-api read([CII)I
    .registers 8
    .param p1, "cbuf"    # [C
    .param p2, "off"    # I
    .param p3, "len"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 289
    iget-object v0, p0, Ljava/io/Reader;->lock:Ljava/lang/Object;

    monitor-enter v0

    .line 290
    :try_start_3
    invoke-direct {p0}, Ljava/io/BufferedReader;->ensureOpen()V

    .line 291
    if-ltz p2, :cond_3e

    array-length v1, p1

    if-gt p2, v1, :cond_3e

    if-ltz p3, :cond_3e

    add-int v1, p2, p3

    array-length v2, p1

    if-gt v1, v2, :cond_3e

    add-int v1, p2, p3

    if-ltz v1, :cond_3e

    .line 294
    if-nez p3, :cond_1d

    .line 295
    monitor-exit v0

    const/4 v0, 0x0

    return v0

    .line 306
    :catchall_1b
    move-exception v1

    goto :goto_44

    .line 298
    :cond_1d
    invoke-direct {p0, p1, p2, p3}, Ljava/io/BufferedReader;->read1([CII)I

    move-result v1

    .line 299
    .local v1, "n":I
    if-gtz v1, :cond_25

    monitor-exit v0

    return v1

    .line 300
    :cond_25
    :goto_25
    if-ge v1, p3, :cond_3c

    iget-object v2, p0, Ljava/io/BufferedReader;->in:Ljava/io/Reader;

    invoke-virtual {v2}, Ljava/io/Reader;->ready()Z

    move-result v2

    if-eqz v2, :cond_3c

    .line 301
    add-int v2, p2, v1

    sub-int v3, p3, v1

    invoke-direct {p0, p1, v2, v3}, Ljava/io/BufferedReader;->read1([CII)I

    move-result v2

    .line 302
    .local v2, "n1":I
    if-gtz v2, :cond_3a

    goto :goto_3c

    .line 303
    :cond_3a
    add-int/2addr v1, v2

    .line 304
    .end local v2    # "n1":I
    goto :goto_25

    .line 305
    :cond_3c
    :goto_3c
    monitor-exit v0

    return v1

    .line 293
    .end local v1    # "n":I
    :cond_3e
    new-instance v1, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {v1}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    .end local p0    # "this":Ljava/io/BufferedReader;
    .end local p1    # "cbuf":[C
    .end local p2    # "off":I
    .end local p3    # "len":I
    throw v1

    .line 306
    .restart local p0    # "this":Ljava/io/BufferedReader;
    .restart local p1    # "cbuf":[C
    .restart local p2    # "off":I
    .restart local p3    # "len":I
    :goto_44
    monitor-exit v0
    :try_end_45
    .catchall {:try_start_3 .. :try_end_45} :catchall_1b

    throw v1
.end method

.method public whitelist test-api readLine()Ljava/lang/String;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 403
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Ljava/io/BufferedReader;->readLine(Z)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method greylist-max-o readLine(Z)Ljava/lang/String;
    .registers 14
    .param p1, "ignoreLF"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 326
    const/4 v0, 0x0

    .line 329
    .local v0, "s":Ljava/lang/StringBuilder;
    iget-object v1, p0, Ljava/io/Reader;->lock:Ljava/lang/Object;

    monitor-enter v1

    .line 330
    :try_start_4
    invoke-direct {p0}, Ljava/io/BufferedReader;->ensureOpen()V

    .line 331
    const/4 v2, 0x0

    const/4 v3, 0x1

    if-nez p1, :cond_f

    iget-boolean v4, p0, Ljava/io/BufferedReader;->skipLF:Z

    if-eqz v4, :cond_10

    :cond_f
    goto :goto_15

    :cond_10
    move v4, v2

    goto :goto_16

    .line 385
    :catchall_12
    move-exception v2

    goto/16 :goto_a0

    .line 331
    :goto_15
    move v4, v3

    :goto_16
    nop

    .line 336
    .local v4, "omitLF":Z
    :goto_17
    iget v5, p0, Ljava/io/BufferedReader;->nextChar:I

    iget v6, p0, Ljava/io/BufferedReader;->nChars:I

    if-lt v5, v6, :cond_20

    .line 337
    invoke-direct {p0}, Ljava/io/BufferedReader;->fill()V

    .line 338
    :cond_20
    iget v5, p0, Ljava/io/BufferedReader;->nextChar:I

    iget v6, p0, Ljava/io/BufferedReader;->nChars:I

    if-lt v5, v6, :cond_37

    .line 339
    if-eqz v0, :cond_34

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    if-lez v2, :cond_34

    .line 340
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    monitor-exit v1

    return-object v2

    .line 342
    :cond_34
    monitor-exit v1

    const/4 v1, 0x0

    return-object v1

    .line 344
    :cond_37
    const/4 v5, 0x0

    .line 345
    .local v5, "eol":Z
    const/4 v6, 0x0

    .line 349
    .local v6, "c":C
    const/16 v7, 0xa

    if-eqz v4, :cond_4a

    iget-object v8, p0, Ljava/io/BufferedReader;->cb:[C

    iget v9, p0, Ljava/io/BufferedReader;->nextChar:I

    aget-char v8, v8, v9

    if-ne v8, v7, :cond_4a

    .line 350
    iget v8, p0, Ljava/io/BufferedReader;->nextChar:I

    add-int/2addr v8, v3

    iput v8, p0, Ljava/io/BufferedReader;->nextChar:I

    .line 351
    :cond_4a
    iput-boolean v2, p0, Ljava/io/BufferedReader;->skipLF:Z

    .line 352
    const/4 v4, 0x0

    .line 355
    iget v8, p0, Ljava/io/BufferedReader;->nextChar:I

    .local v8, "i":I
    :goto_4f
    iget v9, p0, Ljava/io/BufferedReader;->nChars:I

    const/16 v10, 0xd

    if-ge v8, v9, :cond_64

    .line 356
    iget-object v9, p0, Ljava/io/BufferedReader;->cb:[C

    aget-char v9, v9, v8

    move v6, v9

    .line 357
    if-eq v6, v7, :cond_5e

    if-ne v6, v10, :cond_5f

    :cond_5e
    goto :goto_62

    .line 355
    :cond_5f
    add-int/lit8 v8, v8, 0x1

    goto :goto_4f

    .line 358
    :goto_62
    const/4 v5, 0x1

    .line 359
    nop

    .line 363
    :cond_64
    iget v7, p0, Ljava/io/BufferedReader;->nextChar:I

    .line 364
    .local v7, "startChar":I
    iput v8, p0, Ljava/io/BufferedReader;->nextChar:I

    .line 366
    if-eqz v5, :cond_8c

    .line 368
    if-nez v0, :cond_76

    .line 369
    new-instance v2, Ljava/lang/String;

    iget-object v9, p0, Ljava/io/BufferedReader;->cb:[C

    sub-int v11, v8, v7

    invoke-direct {v2, v9, v7, v11}, Ljava/lang/String;-><init>([CII)V

    .local v2, "str":Ljava/lang/String;
    goto :goto_81

    .line 371
    .end local v2    # "str":Ljava/lang/String;
    :cond_76
    iget-object v2, p0, Ljava/io/BufferedReader;->cb:[C

    sub-int v9, v8, v7

    invoke-virtual {v0, v2, v7, v9}, Ljava/lang/StringBuilder;->append([CII)Ljava/lang/StringBuilder;

    .line 372
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 374
    .restart local v2    # "str":Ljava/lang/String;
    :goto_81
    iget v9, p0, Ljava/io/BufferedReader;->nextChar:I

    add-int/2addr v9, v3

    iput v9, p0, Ljava/io/BufferedReader;->nextChar:I

    .line 375
    if-ne v6, v10, :cond_8a

    .line 376
    iput-boolean v3, p0, Ljava/io/BufferedReader;->skipLF:Z

    .line 378
    :cond_8a
    monitor-exit v1

    return-object v2

    .line 381
    .end local v2    # "str":Ljava/lang/String;
    :cond_8c
    if-nez v0, :cond_96

    .line 382
    new-instance v9, Ljava/lang/StringBuilder;

    sget v10, Ljava/io/BufferedReader;->defaultExpectedLineLength:I

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(I)V

    move-object v0, v9

    .line 383
    :cond_96
    iget-object v9, p0, Ljava/io/BufferedReader;->cb:[C

    sub-int v10, v8, v7

    invoke-virtual {v0, v9, v7, v10}, Ljava/lang/StringBuilder;->append([CII)Ljava/lang/StringBuilder;

    .line 384
    nop

    .end local v5    # "eol":Z
    .end local v6    # "c":C
    .end local v8    # "i":I
    goto/16 :goto_17

    .line 385
    .end local v4    # "omitLF":Z
    .end local v7    # "startChar":I
    :goto_a0
    monitor-exit v1
    :try_end_a1
    .catchall {:try_start_4 .. :try_end_a1} :catchall_12

    throw v2
.end method

.method public whitelist test-api ready()Z
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 457
    iget-object v0, p0, Ljava/io/Reader;->lock:Ljava/lang/Object;

    monitor-enter v0

    .line 458
    :try_start_3
    invoke-direct {p0}, Ljava/io/BufferedReader;->ensureOpen()V

    .line 464
    iget-boolean v1, p0, Ljava/io/BufferedReader;->skipLF:Z

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_37

    .line 468
    iget v1, p0, Ljava/io/BufferedReader;->nextChar:I

    iget v4, p0, Ljava/io/BufferedReader;->nChars:I

    if-lt v1, v4, :cond_20

    iget-object v1, p0, Ljava/io/BufferedReader;->in:Ljava/io/Reader;

    invoke-virtual {v1}, Ljava/io/Reader;->ready()Z

    move-result v1

    if-eqz v1, :cond_20

    .line 469
    invoke-direct {p0}, Ljava/io/BufferedReader;->fill()V

    goto :goto_20

    .line 478
    :catchall_1e
    move-exception v1

    goto :goto_48

    .line 471
    :cond_20
    :goto_20
    iget v1, p0, Ljava/io/BufferedReader;->nextChar:I

    iget v4, p0, Ljava/io/BufferedReader;->nChars:I

    if-ge v1, v4, :cond_37

    .line 472
    iget-object v1, p0, Ljava/io/BufferedReader;->cb:[C

    iget v4, p0, Ljava/io/BufferedReader;->nextChar:I

    aget-char v1, v1, v4

    const/16 v4, 0xa

    if-ne v1, v4, :cond_35

    .line 473
    iget v1, p0, Ljava/io/BufferedReader;->nextChar:I

    add-int/2addr v1, v3

    iput v1, p0, Ljava/io/BufferedReader;->nextChar:I

    .line 474
    :cond_35
    iput-boolean v2, p0, Ljava/io/BufferedReader;->skipLF:Z

    .line 477
    :cond_37
    iget v1, p0, Ljava/io/BufferedReader;->nextChar:I

    iget v4, p0, Ljava/io/BufferedReader;->nChars:I

    if-lt v1, v4, :cond_45

    iget-object v1, p0, Ljava/io/BufferedReader;->in:Ljava/io/Reader;

    invoke-virtual {v1}, Ljava/io/Reader;->ready()Z

    move-result v1

    if-eqz v1, :cond_46

    :cond_45
    move v2, v3

    :cond_46
    monitor-exit v0

    return v2

    .line 478
    :goto_48
    monitor-exit v0
    :try_end_49
    .catchall {:try_start_3 .. :try_end_49} :catchall_1e

    throw v1
.end method

.method public whitelist test-api reset()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 523
    iget-object v0, p0, Ljava/io/Reader;->lock:Ljava/lang/Object;

    monitor-enter v0

    .line 524
    :try_start_3
    invoke-direct {p0}, Ljava/io/BufferedReader;->ensureOpen()V

    .line 525
    iget v1, p0, Ljava/io/BufferedReader;->markedChar:I

    if-gez v1, :cond_1c

    .line 526
    new-instance v1, Ljava/io/IOException;

    iget v2, p0, Ljava/io/BufferedReader;->markedChar:I

    const/4 v3, -0x2

    if-ne v2, v3, :cond_16

    .line 527
    const-string v2, "Mark invalid"

    goto :goto_18

    .line 531
    :catchall_14
    move-exception v1

    goto :goto_26

    .line 528
    :cond_16
    const-string v2, "Stream not marked"

    :goto_18
    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Ljava/io/BufferedReader;
    throw v1

    .line 529
    .restart local p0    # "this":Ljava/io/BufferedReader;
    :cond_1c
    iget v1, p0, Ljava/io/BufferedReader;->markedChar:I

    iput v1, p0, Ljava/io/BufferedReader;->nextChar:I

    .line 530
    iget-boolean v1, p0, Ljava/io/BufferedReader;->markedSkipLF:Z

    iput-boolean v1, p0, Ljava/io/BufferedReader;->skipLF:Z

    .line 531
    monitor-exit v0

    .line 532
    return-void

    .line 531
    :goto_26
    monitor-exit v0
    :try_end_27
    .catchall {:try_start_3 .. :try_end_27} :catchall_14

    throw v1
.end method

.method public whitelist test-api skip(J)J
    .registers 11
    .param p1, "n"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 417
    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-ltz v2, :cond_5b

    .line 420
    iget-object v2, p0, Ljava/io/Reader;->lock:Ljava/lang/Object;

    monitor-enter v2

    .line 421
    :try_start_9
    invoke-direct {p0}, Ljava/io/BufferedReader;->ensureOpen()V

    .line 422
    move-wide v3, p1

    .line 423
    .local v3, "r":J
    :goto_d
    cmp-long v5, v3, v0

    if-lez v5, :cond_55

    .line 424
    iget v5, p0, Ljava/io/BufferedReader;->nextChar:I

    iget v6, p0, Ljava/io/BufferedReader;->nChars:I

    if-lt v5, v6, :cond_1d

    .line 425
    invoke-direct {p0}, Ljava/io/BufferedReader;->fill()V

    goto :goto_1d

    .line 446
    .end local v3    # "r":J
    :catchall_1b
    move-exception v0

    goto :goto_59

    .line 426
    .restart local v3    # "r":J
    :cond_1d
    :goto_1d
    iget v5, p0, Ljava/io/BufferedReader;->nextChar:I

    iget v6, p0, Ljava/io/BufferedReader;->nChars:I

    if-lt v5, v6, :cond_24

    .line 427
    goto :goto_55

    .line 428
    :cond_24
    iget-boolean v5, p0, Ljava/io/BufferedReader;->skipLF:Z

    if-eqz v5, :cond_3b

    .line 429
    const/4 v5, 0x0

    iput-boolean v5, p0, Ljava/io/BufferedReader;->skipLF:Z

    .line 430
    iget-object v5, p0, Ljava/io/BufferedReader;->cb:[C

    iget v6, p0, Ljava/io/BufferedReader;->nextChar:I

    aget-char v5, v5, v6

    const/16 v6, 0xa

    if-ne v5, v6, :cond_3b

    .line 431
    iget v5, p0, Ljava/io/BufferedReader;->nextChar:I

    add-int/lit8 v5, v5, 0x1

    iput v5, p0, Ljava/io/BufferedReader;->nextChar:I

    .line 434
    :cond_3b
    iget v5, p0, Ljava/io/BufferedReader;->nChars:I

    iget v6, p0, Ljava/io/BufferedReader;->nextChar:I

    sub-int/2addr v5, v6

    int-to-long v5, v5

    .line 435
    .local v5, "d":J
    cmp-long v7, v3, v5

    if-gtz v7, :cond_4f

    .line 436
    iget v0, p0, Ljava/io/BufferedReader;->nextChar:I

    int-to-long v0, v0

    add-long/2addr v0, v3

    long-to-int v0, v0

    iput v0, p0, Ljava/io/BufferedReader;->nextChar:I

    .line 437
    const-wide/16 v3, 0x0

    .line 438
    goto :goto_55

    .line 441
    :cond_4f
    sub-long/2addr v3, v5

    .line 442
    iget v7, p0, Ljava/io/BufferedReader;->nChars:I

    iput v7, p0, Ljava/io/BufferedReader;->nextChar:I

    .line 444
    .end local v5    # "d":J
    goto :goto_d

    .line 445
    :cond_55
    :goto_55
    sub-long v0, p1, v3

    monitor-exit v2

    return-wide v0

    .line 446
    .end local v3    # "r":J
    :goto_59
    monitor-exit v2
    :try_end_5a
    .catchall {:try_start_9 .. :try_end_5a} :catchall_1b

    throw v0

    .line 418
    :cond_5b
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "skip value is negative"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
