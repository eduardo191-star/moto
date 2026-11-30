.class Lsun/nio/ch/EPollPort$EventHandlerTask;
.super Ljava/lang/Object;
.source "EPollPort.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lsun/nio/ch/EPollPort;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "EventHandlerTask"
.end annotation


# instance fields
.field final synthetic blacklist this$0:Lsun/nio/ch/EPollPort;


# direct methods
.method private constructor blacklist <init>(Lsun/nio/ch/EPollPort;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 190
    iput-object p1, p0, Lsun/nio/ch/EPollPort$EventHandlerTask;->this$0:Lsun/nio/ch/EPollPort;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor blacklist <init>(Lsun/nio/ch/EPollPort;Lsun/nio/ch/EPollPort-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lsun/nio/ch/EPollPort$EventHandlerTask;-><init>(Lsun/nio/ch/EPollPort;)V

    return-void
.end method

.method private blacklist poll()Lsun/nio/ch/EPollPort$Event;
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 194
    nop

    :goto_1
    :try_start_1
    iget-object v0, p0, Lsun/nio/ch/EPollPort$EventHandlerTask;->this$0:Lsun/nio/ch/EPollPort;

    invoke-static {v0}, Lsun/nio/ch/EPollPort;->-$$Nest$fgetepfd(Lsun/nio/ch/EPollPort;)I

    move-result v0

    iget-object v1, p0, Lsun/nio/ch/EPollPort$EventHandlerTask;->this$0:Lsun/nio/ch/EPollPort;

    invoke-static {v1}, Lsun/nio/ch/EPollPort;->-$$Nest$fgetaddress(Lsun/nio/ch/EPollPort;)J

    move-result-wide v1

    const/16 v3, 0x200

    invoke-static {v0, v1, v2, v3}, Lsun/nio/ch/EPoll;->epollWait(IJI)I

    move-result v0

    .line 201
    .local v0, "n":I
    iget-object v1, p0, Lsun/nio/ch/EPollPort$EventHandlerTask;->this$0:Lsun/nio/ch/EPollPort;

    iget-object v1, v1, Lsun/nio/ch/Port;->fdToChannelLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {v1}, Ljava/util/concurrent/locks/ReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/concurrent/locks/Lock;->lock()V
    :try_end_1e
    .catchall {:try_start_1 .. :try_end_1e} :catchall_89

    .line 203
    :goto_1e
    add-int/lit8 v1, v0, -0x1

    .end local v0    # "n":I
    .local v1, "n":I
    if-lez v0, :cond_dd

    .line 204
    :try_start_22
    iget-object v0, p0, Lsun/nio/ch/EPollPort$EventHandlerTask;->this$0:Lsun/nio/ch/EPollPort;

    invoke-static {v0}, Lsun/nio/ch/EPollPort;->-$$Nest$fgetaddress(Lsun/nio/ch/EPollPort;)J

    move-result-wide v2

    invoke-static {v2, v3, v1}, Lsun/nio/ch/EPoll;->getEvent(JI)J

    move-result-wide v2

    .line 205
    .local v2, "eventAddress":J
    invoke-static {v2, v3}, Lsun/nio/ch/EPoll;->getDescriptor(J)I

    move-result v0

    .line 208
    .local v0, "fd":I
    iget-object v4, p0, Lsun/nio/ch/EPollPort$EventHandlerTask;->this$0:Lsun/nio/ch/EPollPort;

    invoke-static {v4}, Lsun/nio/ch/EPollPort;->-$$Nest$fgetsp(Lsun/nio/ch/EPollPort;)[I

    move-result-object v4

    const/4 v5, 0x0

    aget v4, v4, v5

    if-ne v0, v4, :cond_8b

    .line 209
    iget-object v4, p0, Lsun/nio/ch/EPollPort$EventHandlerTask;->this$0:Lsun/nio/ch/EPollPort;

    invoke-static {v4}, Lsun/nio/ch/EPollPort;->-$$Nest$fgetwakeupCount(Lsun/nio/ch/EPollPort;)Ljava/util/concurrent/atomic/AtomicInteger;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/concurrent/atomic/AtomicInteger;->decrementAndGet()I

    move-result v4

    if-nez v4, :cond_56

    .line 211
    iget-object v4, p0, Lsun/nio/ch/EPollPort$EventHandlerTask;->this$0:Lsun/nio/ch/EPollPort;

    invoke-static {v4}, Lsun/nio/ch/EPollPort;->-$$Nest$fgetsp(Lsun/nio/ch/EPollPort;)[I

    move-result-object v4

    aget v4, v4, v5

    invoke-static {v4}, Lsun/nio/ch/EPollPort;->-$$Nest$smdrain1(I)V

    goto :goto_56

    .line 238
    .end local v0    # "fd":I
    .end local v2    # "eventAddress":J
    :catchall_53
    move-exception v0

    goto/16 :goto_d0

    .line 216
    .restart local v0    # "fd":I
    .restart local v2    # "eventAddress":J
    :cond_56
    :goto_56
    if-lez v1, :cond_68

    .line 217
    iget-object v4, p0, Lsun/nio/ch/EPollPort$EventHandlerTask;->this$0:Lsun/nio/ch/EPollPort;

    invoke-static {v4}, Lsun/nio/ch/EPollPort;->-$$Nest$fgetqueue(Lsun/nio/ch/EPollPort;)Ljava/util/concurrent/ArrayBlockingQueue;

    move-result-object v4

    iget-object v5, p0, Lsun/nio/ch/EPollPort$EventHandlerTask;->this$0:Lsun/nio/ch/EPollPort;

    invoke-static {v5}, Lsun/nio/ch/EPollPort;->-$$Nest$fgetEXECUTE_TASK_OR_SHUTDOWN(Lsun/nio/ch/EPollPort;)Lsun/nio/ch/EPollPort$Event;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/util/concurrent/ArrayBlockingQueue;->offer(Ljava/lang/Object;)Z

    .line 218
    goto :goto_cd

    .line 220
    :cond_68
    iget-object v4, p0, Lsun/nio/ch/EPollPort$EventHandlerTask;->this$0:Lsun/nio/ch/EPollPort;

    invoke-static {v4}, Lsun/nio/ch/EPollPort;->-$$Nest$fgetEXECUTE_TASK_OR_SHUTDOWN(Lsun/nio/ch/EPollPort;)Lsun/nio/ch/EPollPort$Event;

    move-result-object v4
    :try_end_6e
    .catchall {:try_start_22 .. :try_end_6e} :catchall_53

    .line 238
    :try_start_6e
    iget-object v5, p0, Lsun/nio/ch/EPollPort$EventHandlerTask;->this$0:Lsun/nio/ch/EPollPort;

    iget-object v5, v5, Lsun/nio/ch/Port;->fdToChannelLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {v5}, Ljava/util/concurrent/locks/ReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/concurrent/locks/Lock;->unlock()V
    :try_end_79
    .catchall {:try_start_6e .. :try_end_79} :catchall_89

    .line 244
    iget-object v5, p0, Lsun/nio/ch/EPollPort$EventHandlerTask;->this$0:Lsun/nio/ch/EPollPort;

    invoke-static {v5}, Lsun/nio/ch/EPollPort;->-$$Nest$fgetqueue(Lsun/nio/ch/EPollPort;)Ljava/util/concurrent/ArrayBlockingQueue;

    move-result-object v5

    iget-object v6, p0, Lsun/nio/ch/EPollPort$EventHandlerTask;->this$0:Lsun/nio/ch/EPollPort;

    invoke-static {v6}, Lsun/nio/ch/EPollPort;->-$$Nest$fgetNEED_TO_POLL(Lsun/nio/ch/EPollPort;)Lsun/nio/ch/EPollPort$Event;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/util/concurrent/ArrayBlockingQueue;->offer(Ljava/lang/Object;)Z

    .line 220
    return-object v4

    .line 244
    .end local v0    # "fd":I
    .end local v1    # "n":I
    .end local v2    # "eventAddress":J
    :catchall_89
    move-exception v0

    goto :goto_eb

    .line 223
    .restart local v0    # "fd":I
    .restart local v1    # "n":I
    .restart local v2    # "eventAddress":J
    :cond_8b
    :try_start_8b
    iget-object v4, p0, Lsun/nio/ch/EPollPort$EventHandlerTask;->this$0:Lsun/nio/ch/EPollPort;

    iget-object v4, v4, Lsun/nio/ch/Port;->fdToChannel:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lsun/nio/ch/Port$PollableChannel;

    .line 224
    .local v4, "channel":Lsun/nio/ch/Port$PollableChannel;
    if-eqz v4, :cond_cc

    .line 225
    invoke-static {v2, v3}, Lsun/nio/ch/EPoll;->getEvents(J)I

    move-result v5

    .line 226
    .local v5, "events":I
    new-instance v6, Lsun/nio/ch/EPollPort$Event;

    invoke-direct {v6, v4, v5}, Lsun/nio/ch/EPollPort$Event;-><init>(Lsun/nio/ch/Port$PollableChannel;I)V

    .line 230
    .local v6, "ev":Lsun/nio/ch/EPollPort$Event;
    if-lez v1, :cond_b0

    .line 231
    iget-object v7, p0, Lsun/nio/ch/EPollPort$EventHandlerTask;->this$0:Lsun/nio/ch/EPollPort;

    invoke-static {v7}, Lsun/nio/ch/EPollPort;->-$$Nest$fgetqueue(Lsun/nio/ch/EPollPort;)Ljava/util/concurrent/ArrayBlockingQueue;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/util/concurrent/ArrayBlockingQueue;->offer(Ljava/lang/Object;)Z
    :try_end_af
    .catchall {:try_start_8b .. :try_end_af} :catchall_53

    goto :goto_cc

    .line 233
    :cond_b0
    nop

    .line 238
    :try_start_b1
    iget-object v7, p0, Lsun/nio/ch/EPollPort$EventHandlerTask;->this$0:Lsun/nio/ch/EPollPort;

    iget-object v7, v7, Lsun/nio/ch/Port;->fdToChannelLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {v7}, Ljava/util/concurrent/locks/ReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    move-result-object v7

    invoke-interface {v7}, Ljava/util/concurrent/locks/Lock;->unlock()V
    :try_end_bc
    .catchall {:try_start_b1 .. :try_end_bc} :catchall_89

    .line 244
    iget-object v7, p0, Lsun/nio/ch/EPollPort$EventHandlerTask;->this$0:Lsun/nio/ch/EPollPort;

    invoke-static {v7}, Lsun/nio/ch/EPollPort;->-$$Nest$fgetqueue(Lsun/nio/ch/EPollPort;)Ljava/util/concurrent/ArrayBlockingQueue;

    move-result-object v7

    iget-object v8, p0, Lsun/nio/ch/EPollPort$EventHandlerTask;->this$0:Lsun/nio/ch/EPollPort;

    invoke-static {v8}, Lsun/nio/ch/EPollPort;->-$$Nest$fgetNEED_TO_POLL(Lsun/nio/ch/EPollPort;)Lsun/nio/ch/EPollPort$Event;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/util/concurrent/ArrayBlockingQueue;->offer(Ljava/lang/Object;)Z

    .line 233
    return-object v6

    .line 236
    .end local v0    # "fd":I
    .end local v2    # "eventAddress":J
    .end local v4    # "channel":Lsun/nio/ch/Port$PollableChannel;
    .end local v5    # "events":I
    .end local v6    # "ev":Lsun/nio/ch/EPollPort$Event;
    :cond_cc
    :goto_cc
    nop

    .line 203
    :goto_cd
    move v0, v1

    goto/16 :goto_1e

    .line 238
    :goto_d0
    :try_start_d0
    iget-object v2, p0, Lsun/nio/ch/EPollPort$EventHandlerTask;->this$0:Lsun/nio/ch/EPollPort;

    iget-object v2, v2, Lsun/nio/ch/Port;->fdToChannelLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {v2}, Ljava/util/concurrent/locks/ReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 239
    nop

    .end local p0    # "this":Lsun/nio/ch/EPollPort$EventHandlerTask;
    throw v0

    .line 238
    .restart local p0    # "this":Lsun/nio/ch/EPollPort$EventHandlerTask;
    :cond_dd
    iget-object v0, p0, Lsun/nio/ch/EPollPort$EventHandlerTask;->this$0:Lsun/nio/ch/EPollPort;

    iget-object v0, v0, Lsun/nio/ch/Port;->fdToChannelLock:Ljava/util/concurrent/locks/ReadWriteLock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/ReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V
    :try_end_e8
    .catchall {:try_start_d0 .. :try_end_e8} :catchall_89

    .line 239
    nop

    .line 240
    .end local v1    # "n":I
    goto/16 :goto_1

    .line 244
    :goto_eb
    iget-object v1, p0, Lsun/nio/ch/EPollPort$EventHandlerTask;->this$0:Lsun/nio/ch/EPollPort;

    invoke-static {v1}, Lsun/nio/ch/EPollPort;->-$$Nest$fgetqueue(Lsun/nio/ch/EPollPort;)Ljava/util/concurrent/ArrayBlockingQueue;

    move-result-object v1

    iget-object v2, p0, Lsun/nio/ch/EPollPort$EventHandlerTask;->this$0:Lsun/nio/ch/EPollPort;

    invoke-static {v2}, Lsun/nio/ch/EPollPort;->-$$Nest$fgetNEED_TO_POLL(Lsun/nio/ch/EPollPort;)Lsun/nio/ch/EPollPort$Event;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/concurrent/ArrayBlockingQueue;->offer(Ljava/lang/Object;)Z

    .line 245
    throw v0
.end method


# virtual methods
.method public whitelist test-api run()V
    .registers 8

    .line 250
    invoke-static {}, Lsun/nio/ch/Invoker;->getGroupAndInvokeCount()Lsun/nio/ch/Invoker$GroupAndInvokeCount;

    move-result-object v0

    .line 251
    .local v0, "myGroupAndInvokeCount":Lsun/nio/ch/Invoker$GroupAndInvokeCount;
    if-eqz v0, :cond_8

    const/4 v1, 0x1

    goto :goto_9

    :cond_8
    const/4 v1, 0x0

    .line 252
    .local v1, "isPooledThread":Z
    :goto_9
    const/4 v2, 0x0

    .line 257
    .local v2, "replaceMe":Z
    :goto_a
    if-eqz v1, :cond_13

    .line 258
    :try_start_c
    invoke-virtual {v0}, Lsun/nio/ch/Invoker$GroupAndInvokeCount;->resetInvokeCount()V
    :try_end_f
    .catchall {:try_start_c .. :try_end_f} :catchall_10

    goto :goto_13

    .line 302
    :catchall_10
    move-exception v3

    goto/16 :goto_8d

    .line 261
    :cond_13
    :goto_13
    const/4 v2, 0x0

    .line 262
    :try_start_14
    iget-object v3, p0, Lsun/nio/ch/EPollPort$EventHandlerTask;->this$0:Lsun/nio/ch/EPollPort;

    invoke-static {v3}, Lsun/nio/ch/EPollPort;->-$$Nest$fgetqueue(Lsun/nio/ch/EPollPort;)Ljava/util/concurrent/ArrayBlockingQueue;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/concurrent/ArrayBlockingQueue;->take()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lsun/nio/ch/EPollPort$Event;

    .line 266
    .local v3, "ev":Lsun/nio/ch/EPollPort$Event;
    iget-object v4, p0, Lsun/nio/ch/EPollPort$EventHandlerTask;->this$0:Lsun/nio/ch/EPollPort;

    invoke-static {v4}, Lsun/nio/ch/EPollPort;->-$$Nest$fgetNEED_TO_POLL(Lsun/nio/ch/EPollPort;)Lsun/nio/ch/EPollPort$Event;

    move-result-object v4
    :try_end_26
    .catch Ljava/lang/InterruptedException; {:try_start_14 .. :try_end_26} :catch_2e
    .catchall {:try_start_14 .. :try_end_26} :catchall_10

    if-ne v3, v4, :cond_4b

    .line 268
    :try_start_28
    invoke-direct {p0}, Lsun/nio/ch/EPollPort$EventHandlerTask;->poll()Lsun/nio/ch/EPollPort$Event;

    move-result-object v4
    :try_end_2c
    .catch Ljava/io/IOException; {:try_start_28 .. :try_end_2c} :catch_31
    .catch Ljava/lang/InterruptedException; {:try_start_28 .. :try_end_2c} :catch_2e
    .catchall {:try_start_28 .. :try_end_2c} :catchall_10

    move-object v3, v4

    .line 272
    goto :goto_4b

    .line 274
    .end local v3    # "ev":Lsun/nio/ch/EPollPort$Event;
    :catch_2e
    move-exception v3

    goto/16 :goto_a3

    .line 269
    .restart local v3    # "ev":Lsun/nio/ch/EPollPort$Event;
    :catch_31
    move-exception v4

    .line 270
    .local v4, "x":Ljava/io/IOException;
    :try_start_32
    invoke-virtual {v4}, Ljava/lang/Throwable;->printStackTrace()V
    :try_end_35
    .catch Ljava/lang/InterruptedException; {:try_start_32 .. :try_end_35} :catch_2e
    .catchall {:try_start_32 .. :try_end_35} :catchall_10

    .line 302
    iget-object v5, p0, Lsun/nio/ch/EPollPort$EventHandlerTask;->this$0:Lsun/nio/ch/EPollPort;

    invoke-virtual {v5, p0, v2}, Lsun/nio/ch/AsynchronousChannelGroupImpl;->threadExit(Ljava/lang/Runnable;Z)I

    move-result v5

    .line 303
    .local v5, "remaining":I
    if-nez v5, :cond_4a

    iget-object v6, p0, Lsun/nio/ch/EPollPort$EventHandlerTask;->this$0:Lsun/nio/ch/EPollPort;

    invoke-virtual {v6}, Lsun/nio/ch/AsynchronousChannelGroupImpl;->isShutdown()Z

    move-result v6

    if-eqz v6, :cond_4a

    .line 304
    iget-object v6, p0, Lsun/nio/ch/EPollPort$EventHandlerTask;->this$0:Lsun/nio/ch/EPollPort;

    invoke-static {v6}, Lsun/nio/ch/EPollPort;->-$$Nest$mimplClose(Lsun/nio/ch/EPollPort;)V

    .line 271
    .end local v5    # "remaining":I
    :cond_4a
    return-void

    .line 276
    .end local v4    # "x":Ljava/io/IOException;
    :cond_4b
    :goto_4b
    nop

    .line 279
    :try_start_4c
    iget-object v4, p0, Lsun/nio/ch/EPollPort$EventHandlerTask;->this$0:Lsun/nio/ch/EPollPort;

    invoke-static {v4}, Lsun/nio/ch/EPollPort;->-$$Nest$fgetEXECUTE_TASK_OR_SHUTDOWN(Lsun/nio/ch/EPollPort;)Lsun/nio/ch/EPollPort$Event;

    move-result-object v4

    if-ne v3, v4, :cond_77

    .line 280
    iget-object v4, p0, Lsun/nio/ch/EPollPort$EventHandlerTask;->this$0:Lsun/nio/ch/EPollPort;

    invoke-virtual {v4}, Lsun/nio/ch/AsynchronousChannelGroupImpl;->pollTask()Ljava/lang/Runnable;

    move-result-object v4
    :try_end_5a
    .catchall {:try_start_4c .. :try_end_5a} :catchall_10

    .line 281
    .local v4, "task":Ljava/lang/Runnable;
    if-nez v4, :cond_72

    .line 302
    iget-object v5, p0, Lsun/nio/ch/EPollPort$EventHandlerTask;->this$0:Lsun/nio/ch/EPollPort;

    invoke-virtual {v5, p0, v2}, Lsun/nio/ch/AsynchronousChannelGroupImpl;->threadExit(Ljava/lang/Runnable;Z)I

    move-result v5

    .line 303
    .restart local v5    # "remaining":I
    if-nez v5, :cond_71

    iget-object v6, p0, Lsun/nio/ch/EPollPort$EventHandlerTask;->this$0:Lsun/nio/ch/EPollPort;

    invoke-virtual {v6}, Lsun/nio/ch/AsynchronousChannelGroupImpl;->isShutdown()Z

    move-result v6

    if-eqz v6, :cond_71

    .line 304
    iget-object v6, p0, Lsun/nio/ch/EPollPort$EventHandlerTask;->this$0:Lsun/nio/ch/EPollPort;

    invoke-static {v6}, Lsun/nio/ch/EPollPort;->-$$Nest$mimplClose(Lsun/nio/ch/EPollPort;)V

    .line 283
    .end local v5    # "remaining":I
    :cond_71
    return-void

    .line 286
    :cond_72
    const/4 v2, 0x1

    .line 287
    :try_start_73
    invoke-interface {v4}, Ljava/lang/Runnable;->run()V
    :try_end_76
    .catchall {:try_start_73 .. :try_end_76} :catchall_10

    .line 288
    goto :goto_a

    .line 293
    .end local v4    # "task":Ljava/lang/Runnable;
    :cond_77
    :try_start_77
    invoke-virtual {v3}, Lsun/nio/ch/EPollPort$Event;->channel()Lsun/nio/ch/Port$PollableChannel;

    move-result-object v4

    invoke-virtual {v3}, Lsun/nio/ch/EPollPort$Event;->events()I

    move-result v5

    invoke-interface {v4, v5, v1}, Lsun/nio/ch/Port$PollableChannel;->onEvent(IZ)V
    :try_end_82
    .catch Ljava/lang/Error; {:try_start_77 .. :try_end_82} :catch_85
    .catch Ljava/lang/RuntimeException; {:try_start_77 .. :try_end_82} :catch_83
    .catchall {:try_start_77 .. :try_end_82} :catchall_10

    .line 298
    goto :goto_a

    .line 296
    :catch_83
    move-exception v4

    goto :goto_87

    .line 294
    :catch_85
    move-exception v4

    goto :goto_8a

    .line 296
    :goto_87
    nop

    .line 297
    .local v4, "x":Ljava/lang/RuntimeException;
    const/4 v2, 0x1

    .end local v0    # "myGroupAndInvokeCount":Lsun/nio/ch/Invoker$GroupAndInvokeCount;
    .end local v1    # "isPooledThread":Z
    .end local v2    # "replaceMe":Z
    .end local p0    # "this":Lsun/nio/ch/EPollPort$EventHandlerTask;
    :try_start_89
    throw v4

    .line 294
    .end local v4    # "x":Ljava/lang/RuntimeException;
    .restart local v0    # "myGroupAndInvokeCount":Lsun/nio/ch/Invoker$GroupAndInvokeCount;
    .restart local v1    # "isPooledThread":Z
    .restart local v2    # "replaceMe":Z
    .restart local p0    # "this":Lsun/nio/ch/EPollPort$EventHandlerTask;
    :goto_8a
    nop

    .line 295
    .local v4, "x":Ljava/lang/Error;
    const/4 v2, 0x1

    .end local v0    # "myGroupAndInvokeCount":Lsun/nio/ch/Invoker$GroupAndInvokeCount;
    .end local v1    # "isPooledThread":Z
    .end local v2    # "replaceMe":Z
    .end local p0    # "this":Lsun/nio/ch/EPollPort$EventHandlerTask;
    throw v4
    :try_end_8d
    .catchall {:try_start_89 .. :try_end_8d} :catchall_10

    .line 302
    .end local v3    # "ev":Lsun/nio/ch/EPollPort$Event;
    .end local v4    # "x":Ljava/lang/Error;
    .restart local v0    # "myGroupAndInvokeCount":Lsun/nio/ch/Invoker$GroupAndInvokeCount;
    .restart local v1    # "isPooledThread":Z
    .restart local v2    # "replaceMe":Z
    .restart local p0    # "this":Lsun/nio/ch/EPollPort$EventHandlerTask;
    :goto_8d
    iget-object v4, p0, Lsun/nio/ch/EPollPort$EventHandlerTask;->this$0:Lsun/nio/ch/EPollPort;

    invoke-virtual {v4, p0, v2}, Lsun/nio/ch/AsynchronousChannelGroupImpl;->threadExit(Ljava/lang/Runnable;Z)I

    move-result v4

    .line 303
    .local v4, "remaining":I
    if-nez v4, :cond_a2

    iget-object v5, p0, Lsun/nio/ch/EPollPort$EventHandlerTask;->this$0:Lsun/nio/ch/EPollPort;

    invoke-virtual {v5}, Lsun/nio/ch/AsynchronousChannelGroupImpl;->isShutdown()Z

    move-result v5

    if-eqz v5, :cond_a2

    .line 304
    iget-object v5, p0, Lsun/nio/ch/EPollPort$EventHandlerTask;->this$0:Lsun/nio/ch/EPollPort;

    invoke-static {v5}, Lsun/nio/ch/EPollPort;->-$$Nest$mimplClose(Lsun/nio/ch/EPollPort;)V

    .line 306
    .end local v4    # "remaining":I
    :cond_a2
    throw v3

    .line 274
    :goto_a3
    nop

    .line 275
    .local v3, "x":Ljava/lang/InterruptedException;
    goto/16 :goto_a
.end method
