.class public final Lcom/android/server/appsearch/AppSearchUserInstanceManager$1;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public synthetic this$0:Lcom/android/server/appsearch/AppSearchUserInstanceManager;

.field public synthetic val$config:Lcom/android/server/appsearch/ServiceAppSearchConfig;

.field public synthetic val$userContext:Landroid/content/Context;

.field public synthetic val$userHandle:Landroid/os/UserHandle;


# virtual methods
.method public final run()V
    .registers 10

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/AppSearchUserInstanceManager$1;->this$0:Lcom/android/server/appsearch/AppSearchUserInstanceManager;

    .line 2
    .line 3
    iget-object v1, p0, Lcom/android/server/appsearch/AppSearchUserInstanceManager$1;->val$userHandle:Landroid/os/UserHandle;

    .line 4
    .line 5
    invoke-virtual {v0, v1}, Lcom/android/server/appsearch/AppSearchUserInstanceManager;->getUserInstanceOrNull(Landroid/os/UserHandle;)Lcom/android/server/appsearch/AppSearchUserInstance;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    if-eqz v0, :cond_4c

    .line 10
    .line 11
    invoke-static {}, Landroid/app/appsearch/AppSearchEnvironmentFactory;->getEnvironmentInstance()Landroid/app/appsearch/AppSearchEnvironment;

    .line 12
    .line 13
    .line 14
    move-result-object v1

    .line 15
    iget-object v2, p0, Lcom/android/server/appsearch/AppSearchUserInstanceManager$1;->val$userContext:Landroid/content/Context;

    .line 16
    .line 17
    iget-object v3, p0, Lcom/android/server/appsearch/AppSearchUserInstanceManager$1;->val$userHandle:Landroid/os/UserHandle;

    .line 18
    .line 19
    invoke-interface {v1, v2, v3}, Landroid/app/appsearch/AppSearchEnvironment;->getAppSearchDir(Landroid/content/Context;Landroid/os/UserHandle;)Ljava/io/File;

    .line 20
    .line 21
    .line 22
    move-result-object v1

    .line 23
    new-instance v2, Ljava/io/File;

    .line 24
    .line 25
    const-string v3, "icing"

    .line 26
    .line 27
    invoke-direct {v2, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 28
    .line 29
    .line 30
    iget-object v3, p0, Lcom/android/server/appsearch/AppSearchUserInstanceManager$1;->val$config:Lcom/android/server/appsearch/ServiceAppSearchConfig;

    .line 31
    .line 32
    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    .line 33
    .line 34
    .line 35
    move-result-object v2

    .line 36
    invoke-interface {v3, v2}, Lcom/android/server/appsearch/ServiceAppSearchConfig;->toIcingSearchEngineOptions(Ljava/lang/String;)Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;

    .line 37
    .line 38
    .line 39
    move-result-object v2

    .line 40
    new-instance v6, Lcom/google/android/icing/IcingSearchEngine;

    .line 41
    .line 42
    invoke-direct {v6, v2}, Lcom/google/android/icing/IcingSearchEngine;-><init>(Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;)V

    .line 43
    .line 44
    .line 45
    iget-object v3, p0, Lcom/android/server/appsearch/AppSearchUserInstanceManager$1;->val$userContext:Landroid/content/Context;

    .line 46
    .line 47
    iget-object v4, p0, Lcom/android/server/appsearch/AppSearchUserInstanceManager$1;->val$userHandle:Landroid/os/UserHandle;

    .line 48
    .line 49
    iget-object v5, v0, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 50
    .line 51
    const/4 v7, 0x0

    .line 52
    iget-object v8, v0, Lcom/android/server/appsearch/AppSearchUserInstance;->mLogger:Lcom/android/server/appsearch/InternalAppSearchLogger;

    .line 53
    .line 54
    invoke-static/range {v3 .. v8}, Lcom/android/server/appsearch/isolated_storage_service/DataMigrationUtil;->runDataMigrationForUser(Landroid/content/Context;Landroid/os/UserHandle;Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;Lcom/google/android/icing/IcingSearchEngineInterface;ZLcom/android/server/appsearch/InternalAppSearchLogger;)V

    .line 55
    .line 56
    .line 57
    iget-object v0, p0, Lcom/android/server/appsearch/AppSearchUserInstanceManager$1;->val$userContext:Landroid/content/Context;

    .line 58
    .line 59
    iget-object p0, p0, Lcom/android/server/appsearch/AppSearchUserInstanceManager$1;->val$userHandle:Landroid/os/UserHandle;

    .line 60
    .line 61
    new-instance v2, Lcom/android/server/appsearch/AppSearchUserInstanceManager$$ExternalSyntheticLambda1;

    .line 62
    .line 63
    const/4 v3, 0x1

    .line 64
    invoke-direct {v2, v3}, Lcom/android/server/appsearch/AppSearchUserInstanceManager$$ExternalSyntheticLambda1;-><init>(I)V

    .line 65
    .line 66
    .line 67
    iput-object p0, v2, Lcom/android/server/appsearch/AppSearchUserInstanceManager$$ExternalSyntheticLambda1;->f$0:Landroid/os/UserHandle;

    .line 68
    .line 69
    iput-object v1, v2, Lcom/android/server/appsearch/AppSearchUserInstanceManager$$ExternalSyntheticLambda1;->f$1:Ljava/io/File;

    .line 70
    .line 71
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 72
    .line 73
    .line 74
    invoke-static {v0, v2}, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->cleanUp(Landroid/content/Context;Ljava/util/function/Consumer;)V

    .line 75
    .line 76
    .line 77
    :cond_4c
    return-void
.end method
