.class public final synthetic Lcom/android/server/appsearch/sync/SyncGlobalSearchSessionImpl$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public synthetic f$0:Lcom/android/server/appsearch/sync/SyncGlobalSearchSessionImpl;


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 3

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/sync/SyncGlobalSearchSessionImpl$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/appsearch/sync/SyncGlobalSearchSessionImpl;

    .line 2
    .line 3
    check-cast p1, Ljava/util/function/Consumer;

    .line 4
    .line 5
    iget-object v0, p0, Lcom/android/server/appsearch/sync/SyncGlobalSearchSessionImpl;->mAppSearchManager:Landroid/app/appsearch/AppSearchManager;

    .line 6
    .line 7
    iget-object p0, p0, Lcom/android/server/appsearch/sync/SyncAppSearchBase;->mExecutor:Ljava/util/concurrent/Executor;

    .line 8
    .line 9
    invoke-virtual {v0, p0, p1}, Landroid/app/appsearch/AppSearchManager;->createGlobalSearchSession(Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V

    .line 10
    .line 11
    .line 12
    return-void
.end method
