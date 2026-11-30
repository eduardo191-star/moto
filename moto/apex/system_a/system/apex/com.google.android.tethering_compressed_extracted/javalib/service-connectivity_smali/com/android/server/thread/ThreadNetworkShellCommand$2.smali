.class Lcom/android/server/thread/ThreadNetworkShellCommand$2;
.super Landroid/net/connectivity/android/net/thread/IOperationReceiver$Stub;
.source "ThreadNetworkShellCommand.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/server/thread/ThreadNetworkShellCommand;->newOperationReceiver(Ljava/util/concurrent/CompletableFuture;)Landroid/net/connectivity/android/net/thread/IOperationReceiver;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$future:Ljava/util/concurrent/CompletableFuture;


# direct methods
.method constructor <init>(Ljava/util/concurrent/CompletableFuture;)V
    .registers 2

    .line 379
    iput-object p1, p0, Lcom/android/server/thread/ThreadNetworkShellCommand$2;->val$future:Ljava/util/concurrent/CompletableFuture;

    invoke-direct {p0}, Landroid/net/connectivity/android/net/thread/IOperationReceiver$Stub;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(ILjava/lang/String;)V
    .registers 4

    .line 387
    iget-object p0, p0, Lcom/android/server/thread/ThreadNetworkShellCommand$2;->val$future:Ljava/util/concurrent/CompletableFuture;

    new-instance v0, Landroid/net/thread/ThreadNetworkException;

    invoke-direct {v0, p1, p2}, Landroid/net/thread/ThreadNetworkException;-><init>(ILjava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/util/concurrent/CompletableFuture;->completeExceptionally(Ljava/lang/Throwable;)Z

    return-void
.end method

.method public onSuccess()V
    .registers 2

    .line 382
    iget-object p0, p0, Lcom/android/server/thread/ThreadNetworkShellCommand$2;->val$future:Ljava/util/concurrent/CompletableFuture;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Ljava/util/concurrent/CompletableFuture;->complete(Ljava/lang/Object;)Z

    return-void
.end method
