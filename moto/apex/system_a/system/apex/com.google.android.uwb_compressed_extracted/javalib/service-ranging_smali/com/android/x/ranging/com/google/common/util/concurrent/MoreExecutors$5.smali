.class Lcom/android/x/ranging/com/google/common/util/concurrent/MoreExecutors$5;
.super Ljava/lang/Object;
.source "MoreExecutors.java"

# interfaces
.implements Ljava/util/concurrent/Executor;


# instance fields
.field final synthetic val$delegate:Ljava/util/concurrent/Executor;

.field final synthetic val$future:Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture;


# direct methods
.method constructor <init>(Ljava/util/concurrent/Executor;Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture;)V
    .registers 3

    .line 938
    iput-object p1, p0, Lcom/android/x/ranging/com/google/common/util/concurrent/MoreExecutors$5;->val$delegate:Ljava/util/concurrent/Executor;

    iput-object p2, p0, Lcom/android/x/ranging/com/google/common/util/concurrent/MoreExecutors$5;->val$future:Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public execute(Ljava/lang/Runnable;)V
    .registers 3

    .line 942
    :try_start_0
    iget-object v0, p0, Lcom/android/x/ranging/com/google/common/util/concurrent/MoreExecutors$5;->val$delegate:Ljava/util/concurrent/Executor;

    invoke-interface {v0, p1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V
    :try_end_5
    .catch Ljava/util/concurrent/RejectedExecutionException; {:try_start_0 .. :try_end_5} :catch_6

    return-void

    :catch_6
    move-exception p1

    .line 944
    iget-object p0, p0, Lcom/android/x/ranging/com/google/common/util/concurrent/MoreExecutors$5;->val$future:Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture;

    invoke-virtual {p0, p1}, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture;->setException(Ljava/lang/Throwable;)Z

    return-void
.end method
