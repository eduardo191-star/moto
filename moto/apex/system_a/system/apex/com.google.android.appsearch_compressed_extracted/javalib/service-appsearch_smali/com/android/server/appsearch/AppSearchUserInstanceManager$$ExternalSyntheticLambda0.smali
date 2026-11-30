.class public final synthetic Lcom/android/server/appsearch/AppSearchUserInstanceManager$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"

# interfaces
.implements Ljava/util/concurrent/Callable;


# instance fields
.field public synthetic f$0:Lcom/android/server/appsearch/AppSearchUserInstanceManager;

.field public synthetic f$1:Landroid/content/Context;

.field public synthetic f$2:Landroid/os/UserHandle;

.field public synthetic f$3:Lcom/android/server/appsearch/ServiceAppSearchConfig;

.field public synthetic f$4:Lcom/android/server/appsearch/util/ExecutorManager;

.field public synthetic f$5:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

.field public synthetic f$6:Z

.field public synthetic f$7:Z


# virtual methods
.method public final call()Ljava/lang/Object;
    .registers 9

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/AppSearchUserInstanceManager$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/appsearch/AppSearchUserInstanceManager;

    .line 2
    .line 3
    iget-object v1, p0, Lcom/android/server/appsearch/AppSearchUserInstanceManager$$ExternalSyntheticLambda0;->f$1:Landroid/content/Context;

    .line 4
    .line 5
    iget-object v2, p0, Lcom/android/server/appsearch/AppSearchUserInstanceManager$$ExternalSyntheticLambda0;->f$2:Landroid/os/UserHandle;

    .line 6
    .line 7
    iget-object v3, p0, Lcom/android/server/appsearch/AppSearchUserInstanceManager$$ExternalSyntheticLambda0;->f$3:Lcom/android/server/appsearch/ServiceAppSearchConfig;

    .line 8
    .line 9
    iget-object v4, p0, Lcom/android/server/appsearch/AppSearchUserInstanceManager$$ExternalSyntheticLambda0;->f$4:Lcom/android/server/appsearch/util/ExecutorManager;

    .line 10
    .line 11
    iget-object v5, p0, Lcom/android/server/appsearch/AppSearchUserInstanceManager$$ExternalSyntheticLambda0;->f$5:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 12
    .line 13
    iget-boolean v6, p0, Lcom/android/server/appsearch/AppSearchUserInstanceManager$$ExternalSyntheticLambda0;->f$6:Z

    .line 14
    .line 15
    iget-boolean v7, p0, Lcom/android/server/appsearch/AppSearchUserInstanceManager$$ExternalSyntheticLambda0;->f$7:Z

    .line 16
    .line 17
    invoke-virtual/range {v0 .. v7}, Lcom/android/server/appsearch/AppSearchUserInstanceManager;->createUserInstance(Landroid/content/Context;Landroid/os/UserHandle;Lcom/android/server/appsearch/ServiceAppSearchConfig;Lcom/android/server/appsearch/util/ExecutorManager;Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;ZZ)Lcom/android/server/appsearch/AppSearchUserInstance;

    .line 18
    .line 19
    .line 20
    move-result-object p0

    .line 21
    return-object p0
.end method
