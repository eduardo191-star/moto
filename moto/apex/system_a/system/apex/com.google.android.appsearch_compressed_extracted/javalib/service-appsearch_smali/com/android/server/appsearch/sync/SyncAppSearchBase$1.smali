.class public final Lcom/android/server/appsearch/sync/SyncAppSearchBase$1;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"

# interfaces
.implements Landroid/app/appsearch/BatchResultCallback;


# instance fields
.field public synthetic val$futureResult:Ljava/util/concurrent/CompletableFuture;


# virtual methods
.method public final onResult(Landroid/app/appsearch/AppSearchBatchResult;)V
    .registers 2

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/sync/SyncAppSearchBase$1;->val$futureResult:Ljava/util/concurrent/CompletableFuture;

    .line 2
    .line 3
    invoke-virtual {p0, p1}, Ljava/util/concurrent/CompletableFuture;->complete(Ljava/lang/Object;)Z

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public final onSystemError(Ljava/lang/Throwable;)V
    .registers 2

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/sync/SyncAppSearchBase$1;->val$futureResult:Ljava/util/concurrent/CompletableFuture;

    .line 2
    .line 3
    invoke-virtual {p0, p1}, Ljava/util/concurrent/CompletableFuture;->completeExceptionally(Ljava/lang/Throwable;)Z

    .line 4
    .line 5
    .line 6
    return-void
.end method
