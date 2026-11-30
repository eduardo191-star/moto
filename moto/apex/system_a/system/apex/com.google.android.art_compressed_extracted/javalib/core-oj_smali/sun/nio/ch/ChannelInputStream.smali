.class public Lsun/nio/ch/ChannelInputStream;
.super Ljava/io/InputStream;
.source "ChannelInputStream.java"


# instance fields
.field private blacklist b1:[B

.field private blacklist bb:Ljava/nio/ByteBuffer;

.field private blacklist bs:[B

.field protected final blacklist ch:Ljava/nio/channels/ReadableByteChannel;


# direct methods
.method public constructor blacklist <init>(Ljava/nio/channels/ReadableByteChannel;)V
    .registers 3
    .param p1, "ch"    # Ljava/nio/channels/ReadableByteChannel;

    .line 75
    invoke-direct {p0}, Ljava/io/InputStream;-><init>()V

    .line 71
    const/4 v0, 0x0

    iput-object v0, p0, Lsun/nio/ch/ChannelInputStream;->bb:Ljava/nio/ByteBuffer;

    .line 72
    iput-object v0, p0, Lsun/nio/ch/ChannelInputStream;->bs:[B

    .line 73
    iput-object v0, p0, Lsun/nio/ch/ChannelInputStream;->b1:[B

    .line 76
    iput-object p1, p0, Lsun/nio/ch/ChannelInputStream;->ch:Ljava/nio/channels/ReadableByteChannel;

    .line 77
    return-void
.end method

.method public static blacklist read(Ljava/nio/channels/ReadableByteChannel;Ljava/nio/ByteBuffer;Z)I
    .registers 7
    .param p0, "ch"    # Ljava/nio/channels/ReadableByteChannel;
    .param p1, "bb"    # Ljava/nio/ByteBuffer;
    .param p2, "block"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 52
    instance-of v0, p0, Ljava/nio/channels/SelectableChannel;

    if-eqz v0, :cond_2d

    .line 53
    move-object v0, p0

    check-cast v0, Ljava/nio/channels/SelectableChannel;

    .line 54
    .local v0, "sc":Ljava/nio/channels/SelectableChannel;
    invoke-virtual {v0}, Ljava/nio/channels/SelectableChannel;->blockingLock()Ljava/lang/Object;

    move-result-object v1

    monitor-enter v1

    .line 55
    :try_start_c
    invoke-virtual {v0}, Ljava/nio/channels/SelectableChannel;->isBlocking()Z

    move-result v2

    .line 56
    .local v2, "bm":Z
    if-eqz v2, :cond_25

    .line 58
    if-eq v2, p2, :cond_1a

    .line 59
    invoke-virtual {v0, p2}, Ljava/nio/channels/SelectableChannel;->configureBlocking(Z)Ljava/nio/channels/SelectableChannel;

    goto :goto_1a

    .line 64
    .end local v2    # "bm":Z
    :catchall_18
    move-exception v2

    goto :goto_2b

    .line 60
    .restart local v2    # "bm":Z
    :cond_1a
    :goto_1a
    invoke-interface {p0, p1}, Ljava/nio/channels/ReadableByteChannel;->read(Ljava/nio/ByteBuffer;)I

    move-result v3

    .line 61
    .local v3, "n":I
    if-eq v2, p2, :cond_23

    .line 62
    invoke-virtual {v0, v2}, Ljava/nio/channels/SelectableChannel;->configureBlocking(Z)Ljava/nio/channels/SelectableChannel;

    .line 63
    :cond_23
    monitor-exit v1

    return v3

    .line 57
    .end local v3    # "n":I
    :cond_25
    new-instance v3, Ljava/nio/channels/IllegalBlockingModeException;

    invoke-direct {v3}, Ljava/nio/channels/IllegalBlockingModeException;-><init>()V

    .end local v0    # "sc":Ljava/nio/channels/SelectableChannel;
    .end local p0    # "ch":Ljava/nio/channels/ReadableByteChannel;
    .end local p1    # "bb":Ljava/nio/ByteBuffer;
    .end local p2    # "block":Z
    throw v3

    .line 64
    .end local v2    # "bm":Z
    .restart local v0    # "sc":Ljava/nio/channels/SelectableChannel;
    .restart local p0    # "ch":Ljava/nio/channels/ReadableByteChannel;
    .restart local p1    # "bb":Ljava/nio/ByteBuffer;
    .restart local p2    # "block":Z
    :goto_2b
    monitor-exit v1
    :try_end_2c
    .catchall {:try_start_c .. :try_end_2c} :catchall_18

    throw v2

    .line 66
    .end local v0    # "sc":Ljava/nio/channels/SelectableChannel;
    :cond_2d
    invoke-interface {p0, p1}, Ljava/nio/channels/ReadableByteChannel;->read(Ljava/nio/ByteBuffer;)I

    move-result v0

    return v0
.end method


# virtual methods
.method public whitelist test-api available()I
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 113
    iget-object v0, p0, Lsun/nio/ch/ChannelInputStream;->ch:Ljava/nio/channels/ReadableByteChannel;

    instance-of v0, v0, Ljava/nio/channels/SeekableByteChannel;

    if-eqz v0, :cond_26

    .line 114
    iget-object v0, p0, Lsun/nio/ch/ChannelInputStream;->ch:Ljava/nio/channels/ReadableByteChannel;

    check-cast v0, Ljava/nio/channels/SeekableByteChannel;

    .line 115
    .local v0, "sbc":Ljava/nio/channels/SeekableByteChannel;
    invoke-interface {v0}, Ljava/nio/channels/SeekableByteChannel;->size()J

    move-result-wide v1

    invoke-interface {v0}, Ljava/nio/channels/SeekableByteChannel;->position()J

    move-result-wide v3

    sub-long/2addr v1, v3

    const-wide/16 v3, 0x0

    invoke-static {v3, v4, v1, v2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v1

    .line 116
    .local v1, "rem":J
    const-wide/32 v3, 0x7fffffff

    cmp-long v3, v1, v3

    if-lez v3, :cond_24

    const v3, 0x7fffffff

    goto :goto_25

    :cond_24
    long-to-int v3, v1

    :goto_25
    return v3

    .line 118
    .end local v0    # "sbc":Ljava/nio/channels/SeekableByteChannel;
    .end local v1    # "rem":J
    :cond_26
    const/4 v0, 0x0

    return v0
.end method

.method public whitelist test-api close()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 143
    iget-object v0, p0, Lsun/nio/ch/ChannelInputStream;->ch:Ljava/nio/channels/ReadableByteChannel;

    invoke-interface {v0}, Ljava/nio/channels/Channel;->close()V

    .line 144
    return-void
.end method

.method public declared-synchronized whitelist test-api read()I
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    monitor-enter p0

    .line 80
    :try_start_1
    iget-object v0, p0, Lsun/nio/ch/ChannelInputStream;->b1:[B

    const/4 v1, 0x1

    if-nez v0, :cond_d

    .line 81
    new-array v0, v1, [B

    iput-object v0, p0, Lsun/nio/ch/ChannelInputStream;->b1:[B

    goto :goto_d

    .line 79
    .end local p0    # "this":Lsun/nio/ch/ChannelInputStream;
    :catchall_b
    move-exception v0

    goto :goto_21

    .line 82
    :cond_d
    :goto_d
    iget-object v0, p0, Lsun/nio/ch/ChannelInputStream;->b1:[B

    invoke-virtual {p0, v0}, Ljava/io/InputStream;->read([B)I

    move-result v0

    .line 83
    .local v0, "n":I
    if-ne v0, v1, :cond_1e

    .line 84
    iget-object v1, p0, Lsun/nio/ch/ChannelInputStream;->b1:[B

    const/4 v2, 0x0

    aget-byte v1, v1, v2
    :try_end_1a
    .catchall {:try_start_1 .. :try_end_1a} :catchall_b

    and-int/lit16 v1, v1, 0xff

    monitor-exit p0

    return v1

    .line 85
    :cond_1e
    monitor-exit p0

    const/4 v1, -0x1

    return v1

    .line 79
    .end local v0    # "n":I
    :goto_21
    :try_start_21
    monitor-exit p0
    :try_end_22
    .catchall {:try_start_21 .. :try_end_22} :catchall_b

    throw v0
.end method

.method protected blacklist read(Ljava/nio/ByteBuffer;)I
    .registers 4
    .param p1, "bb"    # Ljava/nio/ByteBuffer;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 108
    iget-object v0, p0, Lsun/nio/ch/ChannelInputStream;->ch:Ljava/nio/channels/ReadableByteChannel;

    const/4 v1, 0x1

    invoke-static {v0, p1, v1}, Lsun/nio/ch/ChannelInputStream;->read(Ljava/nio/channels/ReadableByteChannel;Ljava/nio/ByteBuffer;Z)I

    move-result v0

    return v0
.end method

.method public declared-synchronized whitelist test-api read([BII)I
    .registers 7
    .param p1, "bs"    # [B
    .param p2, "off"    # I
    .param p3, "len"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    monitor-enter p0

    .line 91
    :try_start_1
    array-length v0, p1

    invoke-static {p2, p3, v0}, Ljava/util/Objects;->checkFromIndexSize(III)I
    :try_end_5
    .catchall {:try_start_1 .. :try_end_5} :catchall_11

    .line 92
    if-nez p3, :cond_a

    .line 93
    monitor-exit p0

    const/4 v0, 0x0

    return v0

    .line 95
    :cond_a
    :try_start_a
    iget-object v0, p0, Lsun/nio/ch/ChannelInputStream;->bs:[B

    if-ne v0, p1, :cond_13

    .line 96
    iget-object v0, p0, Lsun/nio/ch/ChannelInputStream;->bb:Ljava/nio/ByteBuffer;

    goto :goto_17

    .line 90
    .end local p0    # "this":Lsun/nio/ch/ChannelInputStream;
    .end local p1    # "bs":[B
    .end local p2    # "off":I
    .end local p3    # "len":I
    :catchall_11
    move-exception p1

    goto :goto_32

    .line 97
    .restart local p1    # "bs":[B
    .restart local p2    # "off":I
    .restart local p3    # "len":I
    :cond_13
    invoke-static {p1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v0

    :goto_17
    nop

    .line 98
    .local v0, "bb":Ljava/nio/ByteBuffer;
    add-int v1, p2, p3

    invoke-virtual {v0}, Ljava/nio/Buffer;->capacity()I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    .line 99
    invoke-virtual {v0, p2}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 100
    iput-object v0, p0, Lsun/nio/ch/ChannelInputStream;->bb:Ljava/nio/ByteBuffer;

    .line 101
    iput-object p1, p0, Lsun/nio/ch/ChannelInputStream;->bs:[B

    .line 102
    invoke-virtual {p0, v0}, Lsun/nio/ch/ChannelInputStream;->read(Ljava/nio/ByteBuffer;)I

    move-result v1
    :try_end_30
    .catchall {:try_start_a .. :try_end_30} :catchall_11

    monitor-exit p0

    return v1

    .line 90
    .end local v0    # "bb":Ljava/nio/ByteBuffer;
    .end local p1    # "bs":[B
    .end local p2    # "off":I
    .end local p3    # "len":I
    :goto_32
    :try_start_32
    monitor-exit p0
    :try_end_33
    .catchall {:try_start_32 .. :try_end_33} :catchall_11

    throw p1
.end method

.method public declared-synchronized whitelist test-api skip(J)J
    .registers 12
    .param p1, "n"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    monitor-enter p0

    .line 123
    :try_start_1
    iget-object v0, p0, Lsun/nio/ch/ChannelInputStream;->ch:Ljava/nio/channels/ReadableByteChannel;

    instance-of v0, v0, Ljava/nio/channels/SeekableByteChannel;

    if-eqz v0, :cond_35

    .line 124
    iget-object v0, p0, Lsun/nio/ch/ChannelInputStream;->ch:Ljava/nio/channels/ReadableByteChannel;

    check-cast v0, Ljava/nio/channels/SeekableByteChannel;

    .line 125
    .local v0, "sbc":Ljava/nio/channels/SeekableByteChannel;
    invoke-interface {v0}, Ljava/nio/channels/SeekableByteChannel;->position()J

    move-result-wide v1

    .line 127
    .local v1, "pos":J
    const-wide/16 v3, 0x0

    cmp-long v5, p1, v3

    if-lez v5, :cond_27

    .line 128
    add-long v5, v1, p1

    .line 129
    .local v5, "newPos":J
    invoke-interface {v0}, Ljava/nio/channels/SeekableByteChannel;->size()J

    move-result-wide v7

    .line 130
    .local v7, "size":J
    cmp-long v3, v5, v3

    if-ltz v3, :cond_23

    cmp-long v3, v5, v7

    if-lez v3, :cond_24

    .line 131
    :cond_23
    move-wide v5, v7

    .line 133
    .end local v7    # "size":J
    :cond_24
    goto :goto_2e

    .line 122
    .end local v0    # "sbc":Ljava/nio/channels/SeekableByteChannel;
    .end local v1    # "pos":J
    .end local v5    # "newPos":J
    .end local p0    # "this":Lsun/nio/ch/ChannelInputStream;
    .end local p1    # "n":J
    :catchall_25
    move-exception p1

    goto :goto_3b

    .line 134
    .restart local v0    # "sbc":Ljava/nio/channels/SeekableByteChannel;
    .restart local v1    # "pos":J
    .restart local p1    # "n":J
    :cond_27
    add-long v5, v1, p1

    invoke-static {v5, v6, v3, v4}, Ljava/lang/Long;->max(JJ)J

    move-result-wide v3

    move-wide v5, v3

    .line 136
    .restart local v5    # "newPos":J
    :goto_2e
    invoke-interface {v0, v5, v6}, Ljava/nio/channels/SeekableByteChannel;->position(J)Ljava/nio/channels/SeekableByteChannel;
    :try_end_31
    .catchall {:try_start_1 .. :try_end_31} :catchall_25

    .line 137
    sub-long v3, v5, v1

    monitor-exit p0

    return-wide v3

    .line 139
    .end local v0    # "sbc":Ljava/nio/channels/SeekableByteChannel;
    .end local v1    # "pos":J
    .end local v5    # "newPos":J
    :cond_35
    :try_start_35
    invoke-super {p0, p1, p2}, Ljava/io/InputStream;->skip(J)J

    move-result-wide v0
    :try_end_39
    .catchall {:try_start_35 .. :try_end_39} :catchall_25

    monitor-exit p0

    return-wide v0

    .line 122
    .end local p1    # "n":J
    :goto_3b
    :try_start_3b
    monitor-exit p0
    :try_end_3c
    .catchall {:try_start_3b .. :try_end_3c} :catchall_25

    throw p1
.end method
