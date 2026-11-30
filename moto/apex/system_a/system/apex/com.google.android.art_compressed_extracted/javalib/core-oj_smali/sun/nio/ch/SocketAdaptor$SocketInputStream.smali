.class Lsun/nio/ch/SocketAdaptor$SocketInputStream;
.super Lsun/nio/ch/ChannelInputStream;
.source "SocketAdaptor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lsun/nio/ch/SocketAdaptor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "SocketInputStream"
.end annotation


# instance fields
.field final synthetic blacklist this$0:Lsun/nio/ch/SocketAdaptor;


# direct methods
.method private constructor blacklist <init>(Lsun/nio/ch/SocketAdaptor;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 198
    iput-object p1, p0, Lsun/nio/ch/SocketAdaptor$SocketInputStream;->this$0:Lsun/nio/ch/SocketAdaptor;

    .line 199
    invoke-static {p1}, Lsun/nio/ch/SocketAdaptor;->-$$Nest$fgetsc(Lsun/nio/ch/SocketAdaptor;)Lsun/nio/ch/SocketChannelImpl;

    move-result-object p1

    invoke-direct {p0, p1}, Lsun/nio/ch/ChannelInputStream;-><init>(Ljava/nio/channels/ReadableByteChannel;)V

    .line 200
    return-void
.end method

.method synthetic constructor blacklist <init>(Lsun/nio/ch/SocketAdaptor;Lsun/nio/ch/SocketAdaptor-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lsun/nio/ch/SocketAdaptor$SocketInputStream;-><init>(Lsun/nio/ch/SocketAdaptor;)V

    return-void
.end method


# virtual methods
.method protected blacklist read(Ljava/nio/ByteBuffer;)I
    .registers 12
    .param p1, "bb"    # Ljava/nio/ByteBuffer;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 205
    iget-object v0, p0, Lsun/nio/ch/SocketAdaptor$SocketInputStream;->this$0:Lsun/nio/ch/SocketAdaptor;

    invoke-static {v0}, Lsun/nio/ch/SocketAdaptor;->-$$Nest$fgetsc(Lsun/nio/ch/SocketAdaptor;)Lsun/nio/ch/SocketChannelImpl;

    move-result-object v0

    invoke-virtual {v0}, Ljava/nio/channels/spi/AbstractSelectableChannel;->blockingLock()Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 206
    :try_start_b
    iget-object v1, p0, Lsun/nio/ch/SocketAdaptor$SocketInputStream;->this$0:Lsun/nio/ch/SocketAdaptor;

    invoke-static {v1}, Lsun/nio/ch/SocketAdaptor;->-$$Nest$fgetsc(Lsun/nio/ch/SocketAdaptor;)Lsun/nio/ch/SocketChannelImpl;

    move-result-object v1

    invoke-virtual {v1}, Ljava/nio/channels/spi/AbstractSelectableChannel;->isBlocking()Z

    move-result v1

    if-eqz v1, :cond_da

    .line 208
    iget-object v1, p0, Lsun/nio/ch/SocketAdaptor$SocketInputStream;->this$0:Lsun/nio/ch/SocketAdaptor;

    invoke-static {v1}, Lsun/nio/ch/SocketAdaptor;->-$$Nest$fgettimeout(Lsun/nio/ch/SocketAdaptor;)I

    move-result v1

    if-nez v1, :cond_2e

    .line 209
    iget-object v1, p0, Lsun/nio/ch/SocketAdaptor$SocketInputStream;->this$0:Lsun/nio/ch/SocketAdaptor;

    invoke-static {v1}, Lsun/nio/ch/SocketAdaptor;->-$$Nest$fgetsc(Lsun/nio/ch/SocketAdaptor;)Lsun/nio/ch/SocketChannelImpl;

    move-result-object v1

    invoke-virtual {v1, p1}, Lsun/nio/ch/SocketChannelImpl;->read(Ljava/nio/ByteBuffer;)I

    move-result v1

    monitor-exit v0

    return v1

    .line 235
    :catchall_2b
    move-exception v1

    goto/16 :goto_e0

    .line 210
    :cond_2e
    iget-object v1, p0, Lsun/nio/ch/SocketAdaptor$SocketInputStream;->this$0:Lsun/nio/ch/SocketAdaptor;

    invoke-static {v1}, Lsun/nio/ch/SocketAdaptor;->-$$Nest$fgetsc(Lsun/nio/ch/SocketAdaptor;)Lsun/nio/ch/SocketChannelImpl;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/nio/channels/spi/AbstractSelectableChannel;->configureBlocking(Z)Ljava/nio/channels/SelectableChannel;
    :try_end_38
    .catchall {:try_start_b .. :try_end_38} :catchall_2b

    .line 214
    const/4 v1, 0x1

    :try_start_39
    iget-object v2, p0, Lsun/nio/ch/SocketAdaptor$SocketInputStream;->this$0:Lsun/nio/ch/SocketAdaptor;

    invoke-static {v2}, Lsun/nio/ch/SocketAdaptor;->-$$Nest$fgetsc(Lsun/nio/ch/SocketAdaptor;)Lsun/nio/ch/SocketChannelImpl;

    move-result-object v2

    invoke-virtual {v2, p1}, Lsun/nio/ch/SocketChannelImpl;->read(Ljava/nio/ByteBuffer;)I

    move-result v2
    :try_end_43
    .catchall {:try_start_39 .. :try_end_43} :catchall_a8

    move v3, v2

    .local v3, "n":I
    if-eqz v2, :cond_5e

    .line 215
    nop

    .line 231
    :try_start_47
    iget-object v2, p0, Lsun/nio/ch/SocketAdaptor$SocketInputStream;->this$0:Lsun/nio/ch/SocketAdaptor;

    invoke-static {v2}, Lsun/nio/ch/SocketAdaptor;->-$$Nest$fgetsc(Lsun/nio/ch/SocketAdaptor;)Lsun/nio/ch/SocketChannelImpl;

    move-result-object v2

    invoke-virtual {v2}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->isOpen()Z

    move-result v2

    if-eqz v2, :cond_5c

    .line 232
    iget-object v2, p0, Lsun/nio/ch/SocketAdaptor$SocketInputStream;->this$0:Lsun/nio/ch/SocketAdaptor;

    invoke-static {v2}, Lsun/nio/ch/SocketAdaptor;->-$$Nest$fgetsc(Lsun/nio/ch/SocketAdaptor;)Lsun/nio/ch/SocketChannelImpl;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/nio/channels/spi/AbstractSelectableChannel;->configureBlocking(Z)Ljava/nio/channels/SelectableChannel;

    :cond_5c
    monitor-exit v0
    :try_end_5d
    .catchall {:try_start_47 .. :try_end_5d} :catchall_2b

    .line 215
    return v3

    .line 216
    :cond_5e
    :try_start_5e
    iget-object v2, p0, Lsun/nio/ch/SocketAdaptor$SocketInputStream;->this$0:Lsun/nio/ch/SocketAdaptor;

    invoke-static {v2}, Lsun/nio/ch/SocketAdaptor;->-$$Nest$fgettimeout(Lsun/nio/ch/SocketAdaptor;)I

    move-result v2

    int-to-long v4, v2

    .line 218
    .local v4, "to":J
    :goto_65
    iget-object v2, p0, Lsun/nio/ch/SocketAdaptor$SocketInputStream;->this$0:Lsun/nio/ch/SocketAdaptor;

    invoke-static {v2}, Lsun/nio/ch/SocketAdaptor;->-$$Nest$fgetsc(Lsun/nio/ch/SocketAdaptor;)Lsun/nio/ch/SocketChannelImpl;

    move-result-object v2

    invoke-virtual {v2}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->isOpen()Z

    move-result v2

    if-eqz v2, :cond_bd

    .line 220
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    .line 221
    .local v6, "st":J
    iget-object v2, p0, Lsun/nio/ch/SocketAdaptor$SocketInputStream;->this$0:Lsun/nio/ch/SocketAdaptor;

    invoke-static {v2}, Lsun/nio/ch/SocketAdaptor;->-$$Nest$fgetsc(Lsun/nio/ch/SocketAdaptor;)Lsun/nio/ch/SocketChannelImpl;

    move-result-object v2

    sget-short v8, Lsun/nio/ch/Net;->POLLIN:S

    invoke-virtual {v2, v8, v4, v5}, Lsun/nio/ch/SocketChannelImpl;->poll(IJ)I

    move-result v2

    .line 222
    .local v2, "result":I
    if-lez v2, :cond_aa

    .line 223
    iget-object v8, p0, Lsun/nio/ch/SocketAdaptor$SocketInputStream;->this$0:Lsun/nio/ch/SocketAdaptor;

    invoke-static {v8}, Lsun/nio/ch/SocketAdaptor;->-$$Nest$fgetsc(Lsun/nio/ch/SocketAdaptor;)Lsun/nio/ch/SocketChannelImpl;

    move-result-object v8

    invoke-virtual {v8, p1}, Lsun/nio/ch/SocketChannelImpl;->read(Ljava/nio/ByteBuffer;)I

    move-result v8
    :try_end_8d
    .catchall {:try_start_5e .. :try_end_8d} :catchall_a8

    move v3, v8

    if-eqz v8, :cond_aa

    .line 224
    nop

    .line 231
    :try_start_91
    iget-object v8, p0, Lsun/nio/ch/SocketAdaptor$SocketInputStream;->this$0:Lsun/nio/ch/SocketAdaptor;

    invoke-static {v8}, Lsun/nio/ch/SocketAdaptor;->-$$Nest$fgetsc(Lsun/nio/ch/SocketAdaptor;)Lsun/nio/ch/SocketChannelImpl;

    move-result-object v8

    invoke-virtual {v8}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->isOpen()Z

    move-result v8

    if-eqz v8, :cond_a6

    .line 232
    iget-object v8, p0, Lsun/nio/ch/SocketAdaptor$SocketInputStream;->this$0:Lsun/nio/ch/SocketAdaptor;

    invoke-static {v8}, Lsun/nio/ch/SocketAdaptor;->-$$Nest$fgetsc(Lsun/nio/ch/SocketAdaptor;)Lsun/nio/ch/SocketChannelImpl;

    move-result-object v8

    invoke-virtual {v8, v1}, Ljava/nio/channels/spi/AbstractSelectableChannel;->configureBlocking(Z)Ljava/nio/channels/SelectableChannel;

    :cond_a6
    monitor-exit v0
    :try_end_a7
    .catchall {:try_start_91 .. :try_end_a7} :catchall_2b

    .line 224
    return v3

    .line 231
    .end local v2    # "result":I
    .end local v3    # "n":I
    .end local v4    # "to":J
    .end local v6    # "st":J
    :catchall_a8
    move-exception v2

    goto :goto_c3

    .line 226
    .restart local v2    # "result":I
    .restart local v3    # "n":I
    .restart local v4    # "to":J
    .restart local v6    # "st":J
    :cond_aa
    :try_start_aa
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    sub-long/2addr v8, v6

    sub-long/2addr v4, v8

    .line 227
    const-wide/16 v8, 0x0

    cmp-long v8, v4, v8

    if-lez v8, :cond_b7

    .line 229
    .end local v2    # "result":I
    .end local v6    # "st":J
    goto :goto_65

    .line 228
    .restart local v2    # "result":I
    .restart local v6    # "st":J
    :cond_b7
    new-instance v8, Ljava/net/SocketTimeoutException;

    invoke-direct {v8}, Ljava/net/SocketTimeoutException;-><init>()V

    .end local p0    # "this":Lsun/nio/ch/SocketAdaptor$SocketInputStream;
    .end local p1    # "bb":Ljava/nio/ByteBuffer;
    throw v8

    .line 219
    .end local v2    # "result":I
    .end local v6    # "st":J
    .restart local p0    # "this":Lsun/nio/ch/SocketAdaptor$SocketInputStream;
    .restart local p1    # "bb":Ljava/nio/ByteBuffer;
    :cond_bd
    new-instance v2, Ljava/nio/channels/ClosedChannelException;

    invoke-direct {v2}, Ljava/nio/channels/ClosedChannelException;-><init>()V

    .end local p0    # "this":Lsun/nio/ch/SocketAdaptor$SocketInputStream;
    .end local p1    # "bb":Ljava/nio/ByteBuffer;
    throw v2
    :try_end_c3
    .catchall {:try_start_aa .. :try_end_c3} :catchall_a8

    .line 231
    .end local v3    # "n":I
    .end local v4    # "to":J
    .restart local p0    # "this":Lsun/nio/ch/SocketAdaptor$SocketInputStream;
    .restart local p1    # "bb":Ljava/nio/ByteBuffer;
    :goto_c3
    :try_start_c3
    iget-object v3, p0, Lsun/nio/ch/SocketAdaptor$SocketInputStream;->this$0:Lsun/nio/ch/SocketAdaptor;

    invoke-static {v3}, Lsun/nio/ch/SocketAdaptor;->-$$Nest$fgetsc(Lsun/nio/ch/SocketAdaptor;)Lsun/nio/ch/SocketChannelImpl;

    move-result-object v3

    invoke-virtual {v3}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->isOpen()Z

    move-result v3

    if-eqz v3, :cond_d8

    .line 232
    iget-object v3, p0, Lsun/nio/ch/SocketAdaptor$SocketInputStream;->this$0:Lsun/nio/ch/SocketAdaptor;

    invoke-static {v3}, Lsun/nio/ch/SocketAdaptor;->-$$Nest$fgetsc(Lsun/nio/ch/SocketAdaptor;)Lsun/nio/ch/SocketChannelImpl;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/nio/channels/spi/AbstractSelectableChannel;->configureBlocking(Z)Ljava/nio/channels/SelectableChannel;

    .line 233
    :cond_d8
    nop

    .end local p0    # "this":Lsun/nio/ch/SocketAdaptor$SocketInputStream;
    .end local p1    # "bb":Ljava/nio/ByteBuffer;
    throw v2

    .line 207
    .restart local p0    # "this":Lsun/nio/ch/SocketAdaptor$SocketInputStream;
    .restart local p1    # "bb":Ljava/nio/ByteBuffer;
    :cond_da
    new-instance v1, Ljava/nio/channels/IllegalBlockingModeException;

    invoke-direct {v1}, Ljava/nio/channels/IllegalBlockingModeException;-><init>()V

    .end local p0    # "this":Lsun/nio/ch/SocketAdaptor$SocketInputStream;
    .end local p1    # "bb":Ljava/nio/ByteBuffer;
    throw v1

    .line 235
    .restart local p0    # "this":Lsun/nio/ch/SocketAdaptor$SocketInputStream;
    .restart local p1    # "bb":Ljava/nio/ByteBuffer;
    :goto_e0
    monitor-exit v0
    :try_end_e1
    .catchall {:try_start_c3 .. :try_end_e1} :catchall_2b

    throw v1
.end method
