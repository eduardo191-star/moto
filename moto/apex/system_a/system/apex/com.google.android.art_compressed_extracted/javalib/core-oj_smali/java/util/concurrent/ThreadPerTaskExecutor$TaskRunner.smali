.class Ljava/util/concurrent/ThreadPerTaskExecutor$TaskRunner;
.super Ljava/lang/Object;
.source "ThreadPerTaskExecutor.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljava/util/concurrent/ThreadPerTaskExecutor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "TaskRunner"
.end annotation


# instance fields
.field final blacklist executor:Ljava/util/concurrent/ThreadPerTaskExecutor;

.field final blacklist task:Ljava/lang/Runnable;


# direct methods
.method constructor blacklist <init>(Ljava/util/concurrent/ThreadPerTaskExecutor;Ljava/lang/Runnable;)V
    .registers 3
    .param p1, "executor"    # Ljava/util/concurrent/ThreadPerTaskExecutor;
    .param p2, "task"    # Ljava/lang/Runnable;

    .line 306
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 307
    iput-object p1, p0, Ljava/util/concurrent/ThreadPerTaskExecutor$TaskRunner;->executor:Ljava/util/concurrent/ThreadPerTaskExecutor;

    .line 308
    iput-object p2, p0, Ljava/util/concurrent/ThreadPerTaskExecutor$TaskRunner;->task:Ljava/lang/Runnable;

    .line 309
    return-void
.end method


# virtual methods
.method public whitelist test-api run()V
    .registers 4

    .line 313
    :try_start_0
    iget-object v0, p0, Ljava/util/concurrent/ThreadPerTaskExecutor$TaskRunner;->task:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V
    :try_end_5
    .catchall {:try_start_0 .. :try_end_5} :catchall_10

    .line 315
    iget-object v0, p0, Ljava/util/concurrent/ThreadPerTaskExecutor$TaskRunner;->executor:Ljava/util/concurrent/ThreadPerTaskExecutor;

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-static {v0, v1}, Ljava/util/concurrent/ThreadPerTaskExecutor;->-$$Nest$mtaskComplete(Ljava/util/concurrent/ThreadPerTaskExecutor;Ljava/lang/Thread;)V

    .line 316
    nop

    .line 317
    return-void

    .line 315
    :catchall_10
    move-exception v0

    iget-object v1, p0, Ljava/util/concurrent/ThreadPerTaskExecutor$TaskRunner;->executor:Ljava/util/concurrent/ThreadPerTaskExecutor;

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v2

    invoke-static {v1, v2}, Ljava/util/concurrent/ThreadPerTaskExecutor;->-$$Nest$mtaskComplete(Ljava/util/concurrent/ThreadPerTaskExecutor;Ljava/lang/Thread;)V

    .line 316
    throw v0
.end method
