.class public final synthetic Lcom/android/server/appsearch/sync/SyncAppSearchBase$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public synthetic f$0:Lcom/android/server/appsearch/sync/SyncAppSearchBase;

.field public synthetic f$1:Ljava/util/function/Consumer;

.field public synthetic f$2:Ljava/util/concurrent/CompletableFuture;


# virtual methods
.method public final run()V
    .registers 3

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/sync/SyncAppSearchBase$$ExternalSyntheticLambda1;->f$1:Ljava/util/function/Consumer;

    .line 2
    .line 3
    iget-object p0, p0, Lcom/android/server/appsearch/sync/SyncAppSearchBase$$ExternalSyntheticLambda1;->f$2:Ljava/util/concurrent/CompletableFuture;

    .line 4
    .line 5
    :try_start_4
    new-instance v1, Lcom/android/server/appsearch/sync/SyncAppSearchBase$1;

    .line 6
    .line 7
    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    .line 8
    .line 9
    .line 10
    iput-object p0, v1, Lcom/android/server/appsearch/sync/SyncAppSearchBase$1;->val$futureResult:Ljava/util/concurrent/CompletableFuture;

    .line 11
    .line 12
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 13
    .line 14
    .line 15
    invoke-interface {v0, v1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V
    :try_end_11
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_11} :catch_12

    .line 16
    .line 17
    .line 18
    return-void

    .line 19
    :catch_12
    move-exception v0

    .line 20
    invoke-virtual {p0, v0}, Ljava/util/concurrent/CompletableFuture;->completeExceptionally(Ljava/lang/Throwable;)Z

    .line 21
    .line 22
    .line 23
    return-void
.end method
