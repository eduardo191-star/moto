.class public final synthetic Lcom/android/server/appsearch/AppSearchUserInstanceManager$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public synthetic f$0:Lcom/android/server/appsearch/AppSearchUserInstanceManager;

.field public synthetic f$1:Landroid/os/UserHandle;

.field public synthetic f$2:Landroid/content/Context;

.field public synthetic f$3:Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;


# virtual methods
.method public final run()V
    .registers 8

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/AppSearchUserInstanceManager$$ExternalSyntheticLambda4;->f$0:Lcom/android/server/appsearch/AppSearchUserInstanceManager;

    .line 2
    .line 3
    iget-object v2, p0, Lcom/android/server/appsearch/AppSearchUserInstanceManager$$ExternalSyntheticLambda4;->f$1:Landroid/os/UserHandle;

    .line 4
    .line 5
    iget-object v1, p0, Lcom/android/server/appsearch/AppSearchUserInstanceManager$$ExternalSyntheticLambda4;->f$2:Landroid/content/Context;

    .line 6
    .line 7
    iget-object v4, p0, Lcom/android/server/appsearch/AppSearchUserInstanceManager$$ExternalSyntheticLambda4;->f$3:Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine;

    .line 8
    .line 9
    invoke-virtual {v0, v2}, Lcom/android/server/appsearch/AppSearchUserInstanceManager;->getUserInstanceOrNull(Landroid/os/UserHandle;)Lcom/android/server/appsearch/AppSearchUserInstance;

    .line 10
    .line 11
    .line 12
    move-result-object p0

    .line 13
    if-eqz p0, :cond_16

    .line 14
    .line 15
    iget-object v3, p0, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 16
    .line 17
    const/4 v5, 0x1

    .line 18
    iget-object v6, p0, Lcom/android/server/appsearch/AppSearchUserInstance;->mLogger:Lcom/android/server/appsearch/InternalAppSearchLogger;

    .line 19
    .line 20
    invoke-static/range {v1 .. v6}, Lcom/android/server/appsearch/isolated_storage_service/DataMigrationUtil;->runDataMigrationForUser(Landroid/content/Context;Landroid/os/UserHandle;Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;Lcom/google/android/icing/IcingSearchEngineInterface;ZLcom/android/server/appsearch/InternalAppSearchLogger;)V

    .line 21
    .line 22
    .line 23
    :cond_16
    return-void
.end method
