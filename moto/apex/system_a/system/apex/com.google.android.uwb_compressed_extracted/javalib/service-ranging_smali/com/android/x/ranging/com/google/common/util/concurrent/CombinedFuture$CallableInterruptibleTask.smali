.class final Lcom/android/x/ranging/com/google/common/util/concurrent/CombinedFuture$CallableInterruptibleTask;
.super Lcom/android/x/ranging/com/google/common/util/concurrent/CombinedFuture$CombinedFutureInterruptibleTask;
.source "CombinedFuture.java"


# instance fields
.field private final callable:Ljava/util/concurrent/Callable;

.field final synthetic this$0:Lcom/android/x/ranging/com/google/common/util/concurrent/CombinedFuture;


# direct methods
.method constructor <init>(Lcom/android/x/ranging/com/google/common/util/concurrent/CombinedFuture;Ljava/util/concurrent/Callable;Ljava/util/concurrent/Executor;)V
    .registers 4

    .line 189
    iput-object p1, p0, Lcom/android/x/ranging/com/google/common/util/concurrent/CombinedFuture$CallableInterruptibleTask;->this$0:Lcom/android/x/ranging/com/google/common/util/concurrent/CombinedFuture;

    .line 190
    invoke-direct {p0, p1, p3}, Lcom/android/x/ranging/com/google/common/util/concurrent/CombinedFuture$CombinedFutureInterruptibleTask;-><init>(Lcom/android/x/ranging/com/google/common/util/concurrent/CombinedFuture;Ljava/util/concurrent/Executor;)V

    .line 191
    invoke-static {p2}, Lcom/android/x/ranging/com/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/concurrent/Callable;

    iput-object p1, p0, Lcom/android/x/ranging/com/google/common/util/concurrent/CombinedFuture$CallableInterruptibleTask;->callable:Ljava/util/concurrent/Callable;

    return-void
.end method


# virtual methods
.method runInterruptibly()Ljava/lang/Object;
    .registers 1

    .line 197
    iget-object p0, p0, Lcom/android/x/ranging/com/google/common/util/concurrent/CombinedFuture$CallableInterruptibleTask;->callable:Ljava/util/concurrent/Callable;

    invoke-interface {p0}, Ljava/util/concurrent/Callable;->call()Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method setValue(Ljava/lang/Object;)V
    .registers 2

    .line 202
    iget-object p0, p0, Lcom/android/x/ranging/com/google/common/util/concurrent/CombinedFuture$CallableInterruptibleTask;->this$0:Lcom/android/x/ranging/com/google/common/util/concurrent/CombinedFuture;

    invoke-virtual {p0, p1}, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture;->set(Ljava/lang/Object;)Z

    return-void
.end method

.method toPendingString()Ljava/lang/String;
    .registers 1

    .line 207
    iget-object p0, p0, Lcom/android/x/ranging/com/google/common/util/concurrent/CombinedFuture$CallableInterruptibleTask;->callable:Ljava/util/concurrent/Callable;

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
