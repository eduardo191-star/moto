.class Ljava/nio/channels/Channels$3;
.super Ljava/io/OutputStream;
.source "Channels.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljava/nio/channels/Channels;->newOutputStream(Ljava/nio/channels/AsynchronousByteChannel;)Ljava/io/OutputStream;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private blacklist b1:[B

.field private blacklist bb:Ljava/nio/ByteBuffer;

.field private blacklist bs:[B

.field final synthetic blacklist val$ch:Ljava/nio/channels/AsynchronousByteChannel;


# direct methods
.method constructor blacklist <init>(Ljava/nio/channels/AsynchronousByteChannel;)V
    .registers 2

    .line 276
    iput-object p1, p0, Ljava/nio/channels/Channels$3;->val$ch:Ljava/nio/channels/AsynchronousByteChannel;

    invoke-direct {p0}, Ljava/io/OutputStream;-><init>()V

    return-void
.end method


# virtual methods
.method public whitelist test-api close()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 327
    iget-object v0, p0, Ljava/nio/channels/Channels$3;->val$ch:Ljava/nio/channels/AsynchronousByteChannel;

    invoke-interface {v0}, Ljava/nio/channels/AsynchronousChannel;->close()V

    .line 328
    return-void
.end method

.method public declared-synchronized whitelist test-api write(I)V
    .registers 5
    .param p1, "b"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    monitor-enter p0

    .line 284
    :try_start_1
    iget-object v0, p0, Ljava/nio/channels/Channels$3;->b1:[B

    if-nez v0, :cond_d

    .line 285
    const/4 v0, 0x1

    new-array v0, v0, [B

    iput-object v0, p0, Ljava/nio/channels/Channels$3;->b1:[B

    goto :goto_d

    .line 283
    .end local p0    # "this":Ljava/nio/channels/Channels$3;
    .end local p1    # "b":I
    :catchall_b
    move-exception p1

    goto :goto_1a

    .line 286
    .restart local p1    # "b":I
    :cond_d
    :goto_d
    iget-object v0, p0, Ljava/nio/channels/Channels$3;->b1:[B

    const/4 v1, 0x0

    int-to-byte v2, p1

    aput-byte v2, v0, v1

    .line 287
    iget-object v0, p0, Ljava/nio/channels/Channels$3;->b1:[B

    invoke-virtual {p0, v0}, Ljava/io/OutputStream;->write([B)V
    :try_end_18
    .catchall {:try_start_1 .. :try_end_18} :catchall_b

    .line 288
    monitor-exit p0

    return-void

    .line 283
    .end local p1    # "b":I
    :goto_1a
    :try_start_1a
    monitor-exit p0
    :try_end_1b
    .catchall {:try_start_1a .. :try_end_1b} :catchall_b

    throw p1
.end method

.method public declared-synchronized whitelist test-api write([BII)V
    .registers 9
    .param p1, "bs"    # [B
    .param p2, "off"    # I
    .param p3, "len"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    monitor-enter p0

    .line 294
    if-ltz p2, :cond_73

    :try_start_3
    array-length v0, p1

    if-gt p2, v0, :cond_73

    if-ltz p3, :cond_73

    add-int v0, p2, p3

    array-length v1, p1
    :try_end_b
    .catchall {:try_start_3 .. :try_end_b} :catchall_1c

    if-gt v0, v1, :cond_73

    add-int v0, p2, p3

    if-ltz v0, :cond_73

    .line 297
    if-nez p3, :cond_15

    .line 298
    monitor-exit p0

    return-void

    .line 300
    :cond_15
    :try_start_15
    iget-object v0, p0, Ljava/nio/channels/Channels$3;->bs:[B

    if-ne v0, p1, :cond_1e

    .line 301
    iget-object v0, p0, Ljava/nio/channels/Channels$3;->bb:Ljava/nio/ByteBuffer;

    goto :goto_22

    .line 293
    .end local p0    # "this":Ljava/nio/channels/Channels$3;
    .end local p1    # "bs":[B
    .end local p2    # "off":I
    .end local p3    # "len":I
    :catchall_1c
    move-exception p1

    goto :goto_79

    .line 302
    .restart local p1    # "bs":[B
    .restart local p2    # "off":I
    .restart local p3    # "len":I
    :cond_1e
    invoke-static {p1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v0

    :goto_22
    nop

    .line 303
    .local v0, "bb":Ljava/nio/ByteBuffer;
    add-int v1, p2, p3

    invoke-virtual {v0}, Ljava/nio/Buffer;->capacity()I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    .line 304
    invoke-virtual {v0, p2}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 305
    iput-object v0, p0, Ljava/nio/channels/Channels$3;->bb:Ljava/nio/ByteBuffer;

    .line 306
    iput-object p1, p0, Ljava/nio/channels/Channels$3;->bs:[B
    :try_end_37
    .catchall {:try_start_15 .. :try_end_37} :catchall_1c

    .line 308
    const/4 v1, 0x0

    .line 310
    .local v1, "interrupted":Z
    :goto_38
    :try_start_38
    invoke-virtual {v0}, Ljava/nio/Buffer;->remaining()I

    move-result v2
    :try_end_3c
    .catchall {:try_start_38 .. :try_end_3c} :catchall_5c

    if-lez v2, :cond_5e

    .line 312
    :try_start_3e
    iget-object v2, p0, Ljava/nio/channels/Channels$3;->val$ch:Ljava/nio/channels/AsynchronousByteChannel;

    invoke-interface {v2, v0}, Ljava/nio/channels/AsynchronousByteChannel;->write(Ljava/nio/ByteBuffer;)Ljava/util/concurrent/Future;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/concurrent/Future;->get()Ljava/lang/Object;
    :try_end_47
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_3e .. :try_end_47} :catch_4c
    .catch Ljava/lang/InterruptedException; {:try_start_3e .. :try_end_47} :catch_4a
    .catchall {:try_start_3e .. :try_end_47} :catchall_48

    .line 317
    :goto_47
    goto :goto_38

    .line 320
    :catchall_48
    move-exception v2

    goto :goto_69

    .line 315
    :catch_4a
    move-exception v2

    goto :goto_4e

    .line 313
    :catch_4c
    move-exception v2

    goto :goto_51

    .line 315
    :goto_4e
    nop

    .line 316
    .local v2, "ie":Ljava/lang/InterruptedException;
    const/4 v1, 0x1

    .end local v2    # "ie":Ljava/lang/InterruptedException;
    goto :goto_47

    .line 313
    :goto_51
    nop

    .line 314
    .local v2, "ee":Ljava/util/concurrent/ExecutionException;
    :try_start_52
    new-instance v3, Ljava/io/IOException;

    invoke-virtual {v2}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    .end local v0    # "bb":Ljava/nio/ByteBuffer;
    .end local v1    # "interrupted":Z
    .end local p1    # "bs":[B
    .end local p2    # "off":I
    .end local p3    # "len":I
    throw v3
    :try_end_5c
    .catchall {:try_start_52 .. :try_end_5c} :catchall_5c

    .line 320
    .end local v2    # "ee":Ljava/util/concurrent/ExecutionException;
    .restart local v0    # "bb":Ljava/nio/ByteBuffer;
    .restart local v1    # "interrupted":Z
    .restart local p0    # "this":Ljava/nio/channels/Channels$3;
    .restart local p1    # "bs":[B
    .restart local p2    # "off":I
    .restart local p3    # "len":I
    :catchall_5c
    move-exception v2

    goto :goto_69

    :cond_5e
    if-eqz v1, :cond_67

    .line 321
    :try_start_60
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Thread;->interrupt()V
    :try_end_67
    .catchall {:try_start_60 .. :try_end_67} :catchall_1c

    .line 323
    .end local p0    # "this":Ljava/nio/channels/Channels$3;
    :cond_67
    monitor-exit p0

    return-void

    .line 320
    .restart local p0    # "this":Ljava/nio/channels/Channels$3;
    :goto_69
    if-eqz v1, :cond_72

    .line 321
    :try_start_6b
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Thread;->interrupt()V

    .line 322
    .end local p0    # "this":Ljava/nio/channels/Channels$3;
    :cond_72
    throw v2

    .line 296
    .end local v0    # "bb":Ljava/nio/ByteBuffer;
    .end local v1    # "interrupted":Z
    :cond_73
    new-instance v0, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {v0}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    throw v0

    .line 293
    .end local p1    # "bs":[B
    .end local p2    # "off":I
    .end local p3    # "len":I
    :goto_79
    monitor-exit p0
    :try_end_7a
    .catchall {:try_start_6b .. :try_end_7a} :catchall_1c

    throw p1
.end method
