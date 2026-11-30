.class Lsun/nio/ch/SimpleAsynchronousFileChannelImpl$1;
.super Ljava/lang/Object;
.source "SimpleAsynchronousFileChannelImpl.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lsun/nio/ch/SimpleAsynchronousFileChannelImpl;->implLock(JJZLjava/lang/Object;Ljava/nio/channels/CompletionHandler;)Ljava/util/concurrent/Future;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic blacklist this$0:Lsun/nio/ch/SimpleAsynchronousFileChannelImpl;

.field final synthetic blacklist val$attachment:Ljava/lang/Object;

.field final synthetic blacklist val$fli:Lsun/nio/ch/FileLockImpl;

.field final synthetic blacklist val$handler:Ljava/nio/channels/CompletionHandler;

.field final synthetic blacklist val$position:J

.field final synthetic blacklist val$result:Lsun/nio/ch/PendingFuture;

.field final synthetic blacklist val$shared:Z

.field final synthetic blacklist val$size:J


# direct methods
.method constructor blacklist <init>(Lsun/nio/ch/SimpleAsynchronousFileChannelImpl;JJZLsun/nio/ch/FileLockImpl;Ljava/nio/channels/CompletionHandler;Lsun/nio/ch/PendingFuture;Ljava/lang/Object;)V
    .registers 11
    .param p1, "this$0"    # Lsun/nio/ch/SimpleAsynchronousFileChannelImpl;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010,
            0x1010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null,
            null,
            null,
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 196
    iput-object p1, p0, Lsun/nio/ch/SimpleAsynchronousFileChannelImpl$1;->this$0:Lsun/nio/ch/SimpleAsynchronousFileChannelImpl;

    iput-wide p2, p0, Lsun/nio/ch/SimpleAsynchronousFileChannelImpl$1;->val$position:J

    iput-wide p4, p0, Lsun/nio/ch/SimpleAsynchronousFileChannelImpl$1;->val$size:J

    iput-boolean p6, p0, Lsun/nio/ch/SimpleAsynchronousFileChannelImpl$1;->val$shared:Z

    iput-object p7, p0, Lsun/nio/ch/SimpleAsynchronousFileChannelImpl$1;->val$fli:Lsun/nio/ch/FileLockImpl;

    iput-object p8, p0, Lsun/nio/ch/SimpleAsynchronousFileChannelImpl$1;->val$handler:Ljava/nio/channels/CompletionHandler;

    iput-object p9, p0, Lsun/nio/ch/SimpleAsynchronousFileChannelImpl$1;->val$result:Lsun/nio/ch/PendingFuture;

    iput-object p10, p0, Lsun/nio/ch/SimpleAsynchronousFileChannelImpl$1;->val$attachment:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public whitelist test-api run()V
    .registers 12

    .line 198
    const/4 v1, 0x0

    .line 200
    .local v1, "exc":Ljava/lang/Throwable;
    iget-object v0, p0, Lsun/nio/ch/SimpleAsynchronousFileChannelImpl$1;->this$0:Lsun/nio/ch/SimpleAsynchronousFileChannelImpl;

    invoke-static {v0}, Lsun/nio/ch/SimpleAsynchronousFileChannelImpl;->-$$Nest$fgetthreads(Lsun/nio/ch/SimpleAsynchronousFileChannelImpl;)Lsun/nio/ch/NativeThreadSet;

    move-result-object v0

    invoke-virtual {v0}, Lsun/nio/ch/NativeThreadSet;->add()I

    move-result v2

    .line 204
    .local v2, "ti":I
    :try_start_b
    iget-object v0, p0, Lsun/nio/ch/SimpleAsynchronousFileChannelImpl$1;->this$0:Lsun/nio/ch/SimpleAsynchronousFileChannelImpl;

    invoke-virtual {v0}, Lsun/nio/ch/AsynchronousFileChannelImpl;->begin()V

    .line 206
    :cond_10
    invoke-static {}, Lsun/nio/ch/SimpleAsynchronousFileChannelImpl;->-$$Nest$sfgetnd()Lsun/nio/ch/FileDispatcher;

    move-result-object v3

    iget-object v0, p0, Lsun/nio/ch/SimpleAsynchronousFileChannelImpl$1;->this$0:Lsun/nio/ch/SimpleAsynchronousFileChannelImpl;

    iget-object v4, v0, Lsun/nio/ch/AsynchronousFileChannelImpl;->fdObj:Ljava/io/FileDescriptor;

    iget-wide v6, p0, Lsun/nio/ch/SimpleAsynchronousFileChannelImpl$1;->val$position:J

    iget-wide v8, p0, Lsun/nio/ch/SimpleAsynchronousFileChannelImpl$1;->val$size:J

    iget-boolean v10, p0, Lsun/nio/ch/SimpleAsynchronousFileChannelImpl$1;->val$shared:Z

    const/4 v5, 0x1

    invoke-virtual/range {v3 .. v10}, Lsun/nio/ch/FileDispatcher;->lock(Ljava/io/FileDescriptor;ZJJZ)I

    move-result v0

    .line 207
    .local v0, "n":I
    const/4 v3, 0x2

    if-ne v0, v3, :cond_2e

    iget-object v3, p0, Lsun/nio/ch/SimpleAsynchronousFileChannelImpl$1;->this$0:Lsun/nio/ch/SimpleAsynchronousFileChannelImpl;

    invoke-virtual {v3}, Lsun/nio/ch/AsynchronousFileChannelImpl;->isOpen()Z

    move-result v3

    if-nez v3, :cond_10

    :cond_2e
    goto :goto_33

    .line 217
    .end local v0    # "n":I
    :catchall_2f
    move-exception v0

    goto :goto_88

    .line 211
    :catch_31
    move-exception v0

    goto :goto_4b

    .line 208
    .restart local v0    # "n":I
    :goto_33
    if-nez v0, :cond_45

    iget-object v3, p0, Lsun/nio/ch/SimpleAsynchronousFileChannelImpl$1;->this$0:Lsun/nio/ch/SimpleAsynchronousFileChannelImpl;

    invoke-virtual {v3}, Lsun/nio/ch/AsynchronousFileChannelImpl;->isOpen()Z

    move-result v3
    :try_end_3b
    .catch Ljava/io/IOException; {:try_start_b .. :try_end_3b} :catch_31
    .catchall {:try_start_b .. :try_end_3b} :catchall_2f

    if-eqz v3, :cond_45

    .line 217
    :try_start_3d
    iget-object v3, p0, Lsun/nio/ch/SimpleAsynchronousFileChannelImpl$1;->this$0:Lsun/nio/ch/SimpleAsynchronousFileChannelImpl;

    invoke-virtual {v3}, Lsun/nio/ch/AsynchronousFileChannelImpl;->end()V
    :try_end_42
    .catchall {:try_start_3d .. :try_end_42} :catchall_43

    .line 218
    goto :goto_68

    .line 220
    .end local v0    # "n":I
    :catchall_43
    move-exception v0

    goto :goto_8f

    .line 209
    .restart local v0    # "n":I
    :cond_45
    :try_start_45
    new-instance v3, Ljava/nio/channels/AsynchronousCloseException;

    invoke-direct {v3}, Ljava/nio/channels/AsynchronousCloseException;-><init>()V

    .end local v1    # "exc":Ljava/lang/Throwable;
    .end local v2    # "ti":I
    .end local p0    # "this":Lsun/nio/ch/SimpleAsynchronousFileChannelImpl$1;
    throw v3
    :try_end_4b
    .catch Ljava/io/IOException; {:try_start_45 .. :try_end_4b} :catch_31
    .catchall {:try_start_45 .. :try_end_4b} :catchall_2f

    .line 211
    .end local v0    # "n":I
    .restart local v1    # "exc":Ljava/lang/Throwable;
    .restart local v2    # "ti":I
    .restart local p0    # "this":Lsun/nio/ch/SimpleAsynchronousFileChannelImpl$1;
    :goto_4b
    nop

    .line 212
    .local v0, "x":Ljava/io/IOException;
    :try_start_4c
    iget-object v3, p0, Lsun/nio/ch/SimpleAsynchronousFileChannelImpl$1;->this$0:Lsun/nio/ch/SimpleAsynchronousFileChannelImpl;

    iget-object v4, p0, Lsun/nio/ch/SimpleAsynchronousFileChannelImpl$1;->val$fli:Lsun/nio/ch/FileLockImpl;

    invoke-virtual {v3, v4}, Lsun/nio/ch/AsynchronousFileChannelImpl;->removeFromFileLockTable(Lsun/nio/ch/FileLockImpl;)V

    .line 213
    iget-object v3, p0, Lsun/nio/ch/SimpleAsynchronousFileChannelImpl$1;->this$0:Lsun/nio/ch/SimpleAsynchronousFileChannelImpl;

    invoke-virtual {v3}, Lsun/nio/ch/AsynchronousFileChannelImpl;->isOpen()Z

    move-result v3

    if-nez v3, :cond_61

    .line 214
    new-instance v3, Ljava/nio/channels/AsynchronousCloseException;

    invoke-direct {v3}, Ljava/nio/channels/AsynchronousCloseException;-><init>()V
    :try_end_60
    .catchall {:try_start_4c .. :try_end_60} :catchall_2f

    move-object v0, v3

    .line 215
    :cond_61
    move-object v1, v0

    .line 217
    .end local v0    # "x":Ljava/io/IOException;
    :try_start_62
    iget-object v0, p0, Lsun/nio/ch/SimpleAsynchronousFileChannelImpl$1;->this$0:Lsun/nio/ch/SimpleAsynchronousFileChannelImpl;

    invoke-virtual {v0}, Lsun/nio/ch/AsynchronousFileChannelImpl;->end()V
    :try_end_67
    .catchall {:try_start_62 .. :try_end_67} :catchall_43

    .line 218
    nop

    .line 220
    :goto_68
    iget-object v0, p0, Lsun/nio/ch/SimpleAsynchronousFileChannelImpl$1;->this$0:Lsun/nio/ch/SimpleAsynchronousFileChannelImpl;

    invoke-static {v0}, Lsun/nio/ch/SimpleAsynchronousFileChannelImpl;->-$$Nest$fgetthreads(Lsun/nio/ch/SimpleAsynchronousFileChannelImpl;)Lsun/nio/ch/NativeThreadSet;

    move-result-object v0

    invoke-virtual {v0, v2}, Lsun/nio/ch/NativeThreadSet;->remove(I)V

    .line 221
    nop

    .line 222
    iget-object v0, p0, Lsun/nio/ch/SimpleAsynchronousFileChannelImpl$1;->val$handler:Ljava/nio/channels/CompletionHandler;

    if-nez v0, :cond_7e

    .line 223
    iget-object v0, p0, Lsun/nio/ch/SimpleAsynchronousFileChannelImpl$1;->val$result:Lsun/nio/ch/PendingFuture;

    iget-object v3, p0, Lsun/nio/ch/SimpleAsynchronousFileChannelImpl$1;->val$fli:Lsun/nio/ch/FileLockImpl;

    invoke-virtual {v0, v3, v1}, Lsun/nio/ch/PendingFuture;->setResult(Ljava/lang/Object;Ljava/lang/Throwable;)V

    goto :goto_87

    .line 225
    :cond_7e
    iget-object v0, p0, Lsun/nio/ch/SimpleAsynchronousFileChannelImpl$1;->val$handler:Ljava/nio/channels/CompletionHandler;

    iget-object v3, p0, Lsun/nio/ch/SimpleAsynchronousFileChannelImpl$1;->val$attachment:Ljava/lang/Object;

    iget-object v4, p0, Lsun/nio/ch/SimpleAsynchronousFileChannelImpl$1;->val$fli:Lsun/nio/ch/FileLockImpl;

    invoke-static {v0, v3, v4, v1}, Lsun/nio/ch/Invoker;->invokeUnchecked(Ljava/nio/channels/CompletionHandler;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    .line 227
    :goto_87
    return-void

    .line 217
    :goto_88
    :try_start_88
    iget-object v3, p0, Lsun/nio/ch/SimpleAsynchronousFileChannelImpl$1;->this$0:Lsun/nio/ch/SimpleAsynchronousFileChannelImpl;

    invoke-virtual {v3}, Lsun/nio/ch/AsynchronousFileChannelImpl;->end()V

    .line 218
    nop

    .end local v1    # "exc":Ljava/lang/Throwable;
    .end local v2    # "ti":I
    .end local p0    # "this":Lsun/nio/ch/SimpleAsynchronousFileChannelImpl$1;
    throw v0
    :try_end_8f
    .catchall {:try_start_88 .. :try_end_8f} :catchall_43

    .line 220
    .restart local v1    # "exc":Ljava/lang/Throwable;
    .restart local v2    # "ti":I
    .restart local p0    # "this":Lsun/nio/ch/SimpleAsynchronousFileChannelImpl$1;
    :goto_8f
    iget-object v3, p0, Lsun/nio/ch/SimpleAsynchronousFileChannelImpl$1;->this$0:Lsun/nio/ch/SimpleAsynchronousFileChannelImpl;

    invoke-static {v3}, Lsun/nio/ch/SimpleAsynchronousFileChannelImpl;->-$$Nest$fgetthreads(Lsun/nio/ch/SimpleAsynchronousFileChannelImpl;)Lsun/nio/ch/NativeThreadSet;

    move-result-object v3

    invoke-virtual {v3, v2}, Lsun/nio/ch/NativeThreadSet;->remove(I)V

    .line 221
    throw v0
.end method
