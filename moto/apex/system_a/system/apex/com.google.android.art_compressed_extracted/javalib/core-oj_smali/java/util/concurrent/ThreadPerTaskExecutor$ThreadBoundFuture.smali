.class Ljava/util/concurrent/ThreadPerTaskExecutor$ThreadBoundFuture;
.super Ljava/util/concurrent/FutureTask;
.source "ThreadPerTaskExecutor.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljava/util/concurrent/ThreadPerTaskExecutor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "ThreadBoundFuture"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/util/concurrent/FutureTask<",
        "TT;>;",
        "Ljava/lang/Runnable;"
    }
.end annotation


# instance fields
.field final blacklist executor:Ljava/util/concurrent/ThreadPerTaskExecutor;

.field final blacklist thread:Ljava/lang/Thread;


# direct methods
.method constructor blacklist <init>(Ljava/util/concurrent/ThreadPerTaskExecutor;Ljava/util/concurrent/Callable;)V
    .registers 4
    .param p1, "executor"    # Ljava/util/concurrent/ThreadPerTaskExecutor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/ThreadPerTaskExecutor;",
            "Ljava/util/concurrent/Callable<",
            "TT;>;)V"
        }
    .end annotation

    .line 333
    .local p0, "this":Ljava/util/concurrent/ThreadPerTaskExecutor$ThreadBoundFuture;, "Ljava/util/concurrent/ThreadPerTaskExecutor$ThreadBoundFuture<TT;>;"
    .local p2, "task":Ljava/util/concurrent/Callable;, "Ljava/util/concurrent/Callable<TT;>;"
    invoke-direct {p0, p2}, Ljava/util/concurrent/FutureTask;-><init>(Ljava/util/concurrent/Callable;)V

    .line 334
    iput-object p1, p0, Ljava/util/concurrent/ThreadPerTaskExecutor$ThreadBoundFuture;->executor:Ljava/util/concurrent/ThreadPerTaskExecutor;

    .line 335
    invoke-static {p1, p0}, Ljava/util/concurrent/ThreadPerTaskExecutor;->-$$Nest$mnewThread(Ljava/util/concurrent/ThreadPerTaskExecutor;Ljava/lang/Runnable;)Ljava/lang/Thread;

    move-result-object v0

    iput-object v0, p0, Ljava/util/concurrent/ThreadPerTaskExecutor$ThreadBoundFuture;->thread:Ljava/lang/Thread;

    .line 336
    return-void
.end method


# virtual methods
.method protected whitelist test-api done()V
    .registers 3

    .line 344
    .local p0, "this":Ljava/util/concurrent/ThreadPerTaskExecutor$ThreadBoundFuture;, "Ljava/util/concurrent/ThreadPerTaskExecutor$ThreadBoundFuture<TT;>;"
    iget-object v0, p0, Ljava/util/concurrent/ThreadPerTaskExecutor$ThreadBoundFuture;->executor:Ljava/util/concurrent/ThreadPerTaskExecutor;

    iget-object v1, p0, Ljava/util/concurrent/ThreadPerTaskExecutor$ThreadBoundFuture;->thread:Ljava/lang/Thread;

    invoke-static {v0, v1}, Ljava/util/concurrent/ThreadPerTaskExecutor;->-$$Nest$mtaskComplete(Ljava/util/concurrent/ThreadPerTaskExecutor;Ljava/lang/Thread;)V

    .line 345
    return-void
.end method

.method blacklist thread()Ljava/lang/Thread;
    .registers 2

    .line 339
    .local p0, "this":Ljava/util/concurrent/ThreadPerTaskExecutor$ThreadBoundFuture;, "Ljava/util/concurrent/ThreadPerTaskExecutor$ThreadBoundFuture<TT;>;"
    iget-object v0, p0, Ljava/util/concurrent/ThreadPerTaskExecutor$ThreadBoundFuture;->thread:Ljava/lang/Thread;

    return-object v0
.end method
