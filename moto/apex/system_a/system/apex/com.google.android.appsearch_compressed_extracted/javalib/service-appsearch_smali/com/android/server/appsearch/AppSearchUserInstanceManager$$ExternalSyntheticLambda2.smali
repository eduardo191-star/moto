.class public final synthetic Lcom/android/server/appsearch/AppSearchUserInstanceManager$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public synthetic f$0:Lcom/android/server/appsearch/util/ExecutorManager;

.field public synthetic f$1:Landroid/os/UserHandle;

.field public synthetic f$2:Lcom/android/server/appsearch/AppSearchUserInstanceManager$1;


# virtual methods
.method public final run()V
    .registers 4

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/AppSearchUserInstanceManager$$ExternalSyntheticLambda2;->f$0:Lcom/android/server/appsearch/util/ExecutorManager;

    .line 2
    .line 3
    iget-object v1, p0, Lcom/android/server/appsearch/AppSearchUserInstanceManager$$ExternalSyntheticLambda2;->f$1:Landroid/os/UserHandle;

    .line 4
    .line 5
    iget-object p0, p0, Lcom/android/server/appsearch/AppSearchUserInstanceManager$$ExternalSyntheticLambda2;->f$2:Lcom/android/server/appsearch/AppSearchUserInstanceManager$1;

    .line 6
    .line 7
    const/4 v2, 0x0

    .line 8
    invoke-virtual {v0, v1, v2, p0}, Lcom/android/server/appsearch/util/ExecutorManager;->executeLambdaForUserNoCallbackAsync(Landroid/os/UserHandle;ZLjava/lang/Runnable;)V

    .line 9
    .line 10
    .line 11
    return-void
.end method
