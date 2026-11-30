.class public final synthetic Lcom/android/server/appsearch/AppSearchUserInstanceManager$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public synthetic f$0:Lcom/android/server/appsearch/AppSearchUserInstanceManager;

.field public synthetic f$1:Lcom/android/server/appsearch/util/ExecutorManager;

.field public synthetic f$2:Landroid/os/UserHandle;

.field public synthetic f$3:Landroid/content/Context;

.field public synthetic f$4:Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;


# virtual methods
.method public final run()V
    .registers 6

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/AppSearchUserInstanceManager$$ExternalSyntheticLambda3;->f$0:Lcom/android/server/appsearch/AppSearchUserInstanceManager;

    .line 2
    .line 3
    iget-object v1, p0, Lcom/android/server/appsearch/AppSearchUserInstanceManager$$ExternalSyntheticLambda3;->f$1:Lcom/android/server/appsearch/util/ExecutorManager;

    .line 4
    .line 5
    iget-object v2, p0, Lcom/android/server/appsearch/AppSearchUserInstanceManager$$ExternalSyntheticLambda3;->f$2:Landroid/os/UserHandle;

    .line 6
    .line 7
    iget-object v3, p0, Lcom/android/server/appsearch/AppSearchUserInstanceManager$$ExternalSyntheticLambda3;->f$3:Landroid/content/Context;

    .line 8
    .line 9
    iget-object p0, p0, Lcom/android/server/appsearch/AppSearchUserInstanceManager$$ExternalSyntheticLambda3;->f$4:Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;

    .line 10
    .line 11
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 12
    .line 13
    .line 14
    new-instance v4, Lcom/android/server/appsearch/AppSearchUserInstanceManager$$ExternalSyntheticLambda4;

    .line 15
    .line 16
    invoke-direct {v4}, Ljava/lang/Object;-><init>()V

    .line 17
    .line 18
    .line 19
    iput-object v0, v4, Lcom/android/server/appsearch/AppSearchUserInstanceManager$$ExternalSyntheticLambda4;->f$0:Lcom/android/server/appsearch/AppSearchUserInstanceManager;

    .line 20
    .line 21
    iput-object v2, v4, Lcom/android/server/appsearch/AppSearchUserInstanceManager$$ExternalSyntheticLambda4;->f$1:Landroid/os/UserHandle;

    .line 22
    .line 23
    iput-object v3, v4, Lcom/android/server/appsearch/AppSearchUserInstanceManager$$ExternalSyntheticLambda4;->f$2:Landroid/content/Context;

    .line 24
    .line 25
    iput-object p0, v4, Lcom/android/server/appsearch/AppSearchUserInstanceManager$$ExternalSyntheticLambda4;->f$3:Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;

    .line 26
    .line 27
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 28
    .line 29
    .line 30
    const/4 p0, 0x0

    .line 31
    invoke-virtual {v1, v2, p0, v4}, Lcom/android/server/appsearch/util/ExecutorManager;->executeLambdaForUserNoCallbackAsync(Landroid/os/UserHandle;ZLjava/lang/Runnable;)V

    .line 32
    .line 33
    .line 34
    return-void
.end method
