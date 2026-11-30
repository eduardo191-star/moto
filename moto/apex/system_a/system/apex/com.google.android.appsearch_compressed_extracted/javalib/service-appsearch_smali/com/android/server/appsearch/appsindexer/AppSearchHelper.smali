.class public final Lcom/android/server/appsearch/appsindexer/AppSearchHelper;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"

# interfaces
.implements Ljava/io/Closeable;


# instance fields
.field public final mContext:Landroid/content/Context;

.field public volatile mSyncAppSearchAppOpenEventDbSession:Lcom/android/server/appsearch/sync/SyncAppSearchSession;

.field public volatile mSyncAppSearchAppsDbSession:Lcom/android/server/appsearch/sync/SyncAppSearchSession;

.field public final mSyncGlobalSearchSession:Lcom/android/server/appsearch/sync/SyncGlobalSearchSessionImpl;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 6

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 5
    .line 6
    .line 7
    move-object v0, p1

    .line 8
    check-cast v0, Landroid/content/Context;

    .line 9
    .line 10
    iput-object p1, p0, Lcom/android/server/appsearch/appsindexer/AppSearchHelper;->mContext:Landroid/content/Context;

    .line 11
    .line 12
    const-class v0, Landroid/app/appsearch/AppSearchManager;

    .line 13
    .line 14
    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    .line 15
    .line 16
    .line 17
    move-result-object p1

    .line 18
    check-cast p1, Landroid/app/appsearch/AppSearchManager;

    .line 19
    .line 20
    if-eqz p1, :cond_4e

    .line 21
    .line 22
    new-instance v0, Landroid/app/appsearch/AppSearchManager$SearchContext$Builder;

    .line 23
    .line 24
    const-string v1, "apps-db"

    .line 25
    .line 26
    invoke-direct {v0, v1}, Landroid/app/appsearch/AppSearchManager$SearchContext$Builder;-><init>(Ljava/lang/String;)V

    .line 27
    .line 28
    .line 29
    invoke-virtual {v0}, Landroid/app/appsearch/AppSearchManager$SearchContext$Builder;->build()Landroid/app/appsearch/AppSearchManager$SearchContext;

    .line 30
    .line 31
    .line 32
    move-result-object v0

    .line 33
    new-instance v1, Landroid/app/appsearch/AppSearchManager$SearchContext$Builder;

    .line 34
    .line 35
    const-string v2, "app-open-events-db"

    .line 36
    .line 37
    invoke-direct {v1, v2}, Landroid/app/appsearch/AppSearchManager$SearchContext$Builder;-><init>(Ljava/lang/String;)V

    .line 38
    .line 39
    .line 40
    invoke-virtual {v1}, Landroid/app/appsearch/AppSearchManager$SearchContext$Builder;->build()Landroid/app/appsearch/AppSearchManager$SearchContext;

    .line 41
    .line 42
    .line 43
    move-result-object v1

    .line 44
    invoke-static {}, Landroid/app/appsearch/AppSearchEnvironmentFactory;->getEnvironmentInstance()Landroid/app/appsearch/AppSearchEnvironment;

    .line 45
    .line 46
    .line 47
    move-result-object v2

    .line 48
    invoke-interface {v2}, Landroid/app/appsearch/AppSearchEnvironment;->createSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    .line 49
    .line 50
    .line 51
    move-result-object v2

    .line 52
    new-instance v3, Lcom/android/server/appsearch/sync/SyncAppSearchSessionImpl;

    .line 53
    .line 54
    invoke-direct {v3, p1, v0, v2}, Lcom/android/server/appsearch/sync/SyncAppSearchSessionImpl;-><init>(Landroid/app/appsearch/AppSearchManager;Landroid/app/appsearch/AppSearchManager$SearchContext;Ljava/util/concurrent/Executor;)V

    .line 55
    .line 56
    .line 57
    iput-object v3, p0, Lcom/android/server/appsearch/appsindexer/AppSearchHelper;->mSyncAppSearchAppsDbSession:Lcom/android/server/appsearch/sync/SyncAppSearchSession;

    .line 58
    .line 59
    new-instance v0, Lcom/android/server/appsearch/sync/SyncAppSearchSessionImpl;

    .line 60
    .line 61
    invoke-direct {v0, p1, v1, v2}, Lcom/android/server/appsearch/sync/SyncAppSearchSessionImpl;-><init>(Landroid/app/appsearch/AppSearchManager;Landroid/app/appsearch/AppSearchManager$SearchContext;Ljava/util/concurrent/Executor;)V

    .line 62
    .line 63
    .line 64
    iput-object v0, p0, Lcom/android/server/appsearch/appsindexer/AppSearchHelper;->mSyncAppSearchAppOpenEventDbSession:Lcom/android/server/appsearch/sync/SyncAppSearchSession;

    .line 65
    .line 66
    new-instance v0, Lcom/android/server/appsearch/sync/SyncGlobalSearchSessionImpl;

    .line 67
    .line 68
    invoke-direct {v0, v2}, Lcom/android/server/appsearch/sync/SyncAppSearchBase;-><init>(Ljava/util/concurrent/Executor;)V

    .line 69
    .line 70
    .line 71
    iput-object p1, v0, Lcom/android/server/appsearch/sync/SyncGlobalSearchSessionImpl;->mAppSearchManager:Landroid/app/appsearch/AppSearchManager;

    .line 72
    .line 73
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 74
    .line 75
    .line 76
    iput-object v0, p0, Lcom/android/server/appsearch/appsindexer/AppSearchHelper;->mSyncGlobalSearchSession:Lcom/android/server/appsearch/sync/SyncGlobalSearchSessionImpl;

    .line 77
    .line 78
    return-void

    .line 79
    :cond_4e
    new-instance p0, Landroid/util/AndroidRuntimeException;

    .line 80
    .line 81
    const-string p1, "Can\'t get AppSearchManager to initialize AppSearchHelper."

    .line 82
    .line 83
    invoke-direct {p0, p1}, Landroid/util/AndroidRuntimeException;-><init>(Ljava/lang/String;)V

    .line 84
    .line 85
    .line 86
    throw p0
.end method

.method public static collectAppFunctionDocumentsFromAllPages(Lcom/android/server/appsearch/sync/SyncSearchResultsImpl;Ljava/util/Set;)Ljava/util/Map;
    .registers 11

    .line 1
    new-instance v0, Landroid/util/ArrayMap;

    .line 2
    .line 3
    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    .line 4
    .line 5
    .line 6
    :try_start_5
    invoke-virtual {p0}, Lcom/android/server/appsearch/sync/SyncSearchResultsImpl;->getNextPage()Ljava/util/List;

    .line 7
    .line 8
    .line 9
    move-result-object v1

    .line 10
    :goto_9
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    .line 11
    .line 12
    .line 13
    move-result v2

    .line 14
    if-nez v2, :cond_76

    .line 15
    .line 16
    const/4 v2, 0x0

    .line 17
    move v3, v2

    .line 18
    :goto_11
    invoke-interface {v1}, Ljava/util/List;->size()I

    .line 19
    .line 20
    .line 21
    move-result v4

    .line 22
    if-ge v3, v4, :cond_71

    .line 23
    .line 24
    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 25
    .line 26
    .line 27
    move-result-object v4

    .line 28
    check-cast v4, Landroid/app/appsearch/SearchResult;

    .line 29
    .line 30
    invoke-virtual {v4}, Landroid/app/appsearch/SearchResult;->getGenericDocument()Landroid/app/appsearch/GenericDocument;

    .line 31
    .line 32
    .line 33
    move-result-object v4

    .line 34
    const-string v5, "packageName"

    .line 35
    .line 36
    invoke-virtual {v4, v5}, Landroid/app/appsearch/GenericDocument;->getPropertyString(Ljava/lang/String;)Ljava/lang/String;

    .line 37
    .line 38
    .line 39
    move-result-object v4

    .line 40
    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 41
    .line 42
    .line 43
    move-result-object v5

    .line 44
    check-cast v5, Landroid/app/appsearch/SearchResult;

    .line 45
    .line 46
    invoke-virtual {v5}, Landroid/app/appsearch/SearchResult;->getJoinedResults()Ljava/util/List;

    .line 47
    .line 48
    .line 49
    move-result-object v5

    .line 50
    move-object v6, p1

    .line 51
    check-cast v6, Landroid/util/ArraySet;

    .line 52
    .line 53
    invoke-virtual {v6, v4}, Landroid/util/ArraySet;->contains(Ljava/lang/Object;)Z

    .line 54
    .line 55
    .line 56
    move-result v6

    .line 57
    if-eqz v6, :cond_6e

    .line 58
    .line 59
    invoke-interface {v5}, Ljava/util/List;->isEmpty()Z

    .line 60
    .line 61
    .line 62
    move-result v6

    .line 63
    if-eqz v6, :cond_41

    .line 64
    .line 65
    goto :goto_6e

    .line 66
    :cond_41
    new-instance v6, Lcom/android/server/appsearch/appsindexer/AppSearchHelper$$ExternalSyntheticLambda0;

    .line 67
    .line 68
    invoke-direct {v6}, Ljava/lang/Object;-><init>()V

    .line 69
    .line 70
    .line 71
    invoke-interface {v0, v4, v6}, Ljava/util/Map;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    .line 72
    .line 73
    .line 74
    move-result-object v4

    .line 75
    check-cast v4, Ljava/util/Map;

    .line 76
    .line 77
    move v6, v2

    .line 78
    :goto_4d
    invoke-interface {v5}, Ljava/util/List;->size()I

    .line 79
    .line 80
    .line 81
    move-result v7

    .line 82
    if-ge v6, v7, :cond_6e

    .line 83
    .line 84
    new-instance v7, Lcom/android/server/appsearch/appsindexer/appsearchtypes/AppFunctionDocument;

    .line 85
    .line 86
    invoke-interface {v5, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 87
    .line 88
    .line 89
    move-result-object v8

    .line 90
    check-cast v8, Landroid/app/appsearch/SearchResult;

    .line 91
    .line 92
    invoke-virtual {v8}, Landroid/app/appsearch/SearchResult;->getGenericDocument()Landroid/app/appsearch/GenericDocument;

    .line 93
    .line 94
    .line 95
    move-result-object v8

    .line 96
    invoke-direct {v7, v8}, Lcom/android/server/appsearch/appsindexer/appsearchtypes/AppFunctionDocument;-><init>(Landroid/app/appsearch/GenericDocument;)V

    .line 97
    .line 98
    .line 99
    invoke-virtual {v7}, Landroid/app/appsearch/GenericDocument;->getId()Ljava/lang/String;

    .line 100
    .line 101
    .line 102
    move-result-object v8

    .line 103
    invoke-interface {v4, v8, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 104
    .line 105
    .line 106
    add-int/lit8 v6, v6, 0x1

    .line 107
    .line 108
    goto :goto_4d

    .line 109
    :catch_6c
    move-exception p0

    .line 110
    goto :goto_77

    .line 111
    :cond_6e
    :goto_6e
    add-int/lit8 v3, v3, 0x1

    .line 112
    .line 113
    goto :goto_11

    .line 114
    :cond_71
    invoke-virtual {p0}, Lcom/android/server/appsearch/sync/SyncSearchResultsImpl;->getNextPage()Ljava/util/List;

    .line 115
    .line 116
    .line 117
    move-result-object v1
    :try_end_75
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_5 .. :try_end_75} :catch_6c

    .line 118
    goto :goto_9

    .line 119
    :cond_76
    return-object v0

    .line 120
    :goto_77
    const-string p1, "AppSearchAppIndxrHlp"

    .line 121
    .line 122
    const-string v1, "Error while searching for all app documents"

    .line 123
    .line 124
    invoke-static {p1, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 125
    .line 126
    .line 127
    return-object v0
.end method

.method public static collectUpdatedTimestampAndAppFunctionServiceEnabledFromAllPages(Lcom/android/server/appsearch/sync/SyncSearchResultsImpl;)Ljava/util/Map;
    .registers 7

    .line 1
    new-instance v0, Landroid/util/ArrayMap;

    .line 2
    .line 3
    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    .line 4
    .line 5
    .line 6
    :try_start_5
    invoke-virtual {p0}, Lcom/android/server/appsearch/sync/SyncSearchResultsImpl;->getNextPage()Ljava/util/List;

    .line 7
    .line 8
    .line 9
    move-result-object v1

    .line 10
    :goto_9
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    .line 11
    .line 12
    .line 13
    move-result v2

    .line 14
    if-nez v2, :cond_3a

    .line 15
    .line 16
    const/4 v2, 0x0

    .line 17
    :goto_10
    invoke-interface {v1}, Ljava/util/List;->size()I

    .line 18
    .line 19
    .line 20
    move-result v3

    .line 21
    if-ge v2, v3, :cond_35

    .line 22
    .line 23
    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 24
    .line 25
    .line 26
    move-result-object v3

    .line 27
    check-cast v3, Landroid/app/appsearch/SearchResult;

    .line 28
    .line 29
    invoke-virtual {v3}, Landroid/app/appsearch/SearchResult;->getGenericDocument()Landroid/app/appsearch/GenericDocument;

    .line 30
    .line 31
    .line 32
    move-result-object v4

    .line 33
    invoke-virtual {v4}, Landroid/app/appsearch/GenericDocument;->getId()Ljava/lang/String;

    .line 34
    .line 35
    .line 36
    move-result-object v4

    .line 37
    new-instance v5, Lcom/android/server/appsearch/appsindexer/appsearchtypes/MobileApplication;

    .line 38
    .line 39
    invoke-virtual {v3}, Landroid/app/appsearch/SearchResult;->getGenericDocument()Landroid/app/appsearch/GenericDocument;

    .line 40
    .line 41
    .line 42
    move-result-object v3

    .line 43
    invoke-direct {v5, v3}, Lcom/android/server/appsearch/appsindexer/appsearchtypes/MobileApplication;-><init>(Landroid/app/appsearch/GenericDocument;)V

    .line 44
    .line 45
    .line 46
    invoke-virtual {v0, v4, v5}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 47
    .line 48
    .line 49
    add-int/lit8 v2, v2, 0x1

    .line 50
    .line 51
    goto :goto_10

    .line 52
    :catch_33
    move-exception p0

    .line 53
    goto :goto_3b

    .line 54
    :cond_35
    invoke-virtual {p0}, Lcom/android/server/appsearch/sync/SyncSearchResultsImpl;->getNextPage()Ljava/util/List;

    .line 55
    .line 56
    .line 57
    move-result-object v1
    :try_end_39
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_5 .. :try_end_39} :catch_33

    .line 58
    goto :goto_9

    .line 59
    :cond_3a
    return-object v0

    .line 60
    :goto_3b
    const-string v1, "AppSearchAppIndxrHlp"

    .line 61
    .line 62
    const-string v2, "Error while searching for all app documents"

    .line 63
    .line 64
    invoke-static {v1, v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 65
    .line 66
    .line 67
    return-object v0
.end method


# virtual methods
.method public final close()V
    .registers 2

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/appsindexer/AppSearchHelper;->mSyncAppSearchAppsDbSession:Lcom/android/server/appsearch/sync/SyncAppSearchSession;

    .line 2
    .line 3
    check-cast v0, Lcom/android/server/appsearch/sync/SyncAppSearchSessionImpl;

    .line 4
    .line 5
    invoke-virtual {v0}, Lcom/android/server/appsearch/sync/SyncAppSearchSessionImpl;->close()V

    .line 6
    .line 7
    .line 8
    iget-object v0, p0, Lcom/android/server/appsearch/appsindexer/AppSearchHelper;->mSyncAppSearchAppOpenEventDbSession:Lcom/android/server/appsearch/sync/SyncAppSearchSession;

    .line 9
    .line 10
    check-cast v0, Lcom/android/server/appsearch/sync/SyncAppSearchSessionImpl;

    .line 11
    .line 12
    invoke-virtual {v0}, Lcom/android/server/appsearch/sync/SyncAppSearchSessionImpl;->close()V

    .line 13
    .line 14
    .line 15
    iget-object p0, p0, Lcom/android/server/appsearch/appsindexer/AppSearchHelper;->mSyncGlobalSearchSession:Lcom/android/server/appsearch/sync/SyncGlobalSearchSessionImpl;

    .line 16
    .line 17
    invoke-virtual {p0}, Lcom/android/server/appsearch/sync/SyncGlobalSearchSessionImpl;->close()V

    .line 18
    .line 19
    .line 20
    return-void
.end method

.method public getAppFunctionDocumentsFromAppSearch(Ljava/util/Set;)Ljava/util/Map;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/android/server/appsearch/appsindexer/appsearchtypes/AppFunctionDocument;",
            ">;>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/app/appsearch/exceptions/AppSearchException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 153
    invoke-virtual {p0, p1, v0}, Lcom/android/server/appsearch/appsindexer/AppSearchHelper;->getAppFunctionDocumentsFromAppSearch(Ljava/util/Set;Lcom/android/server/appsearch/appsindexer/AppsIndexerConfig;)Ljava/util/Map;

    move-result-object p0

    return-object p0
.end method

.method public final getAppFunctionDocumentsFromAppSearch(Ljava/util/Set;Lcom/android/server/appsearch/appsindexer/AppsIndexerConfig;)Ljava/util/Map;
    .registers 7

    .line 1
    new-instance v0, Landroid/app/appsearch/SearchSpec$Builder;

    .line 2
    .line 3
    invoke-direct {v0}, Landroid/app/appsearch/SearchSpec$Builder;-><init>()V

    .line 4
    .line 5
    .line 6
    const-string v1, "app_functions"

    .line 7
    .line 8
    filled-new-array {v1}, [Ljava/lang/String;

    .line 9
    .line 10
    .line 11
    move-result-object v1

    .line 12
    invoke-virtual {v0, v1}, Landroid/app/appsearch/SearchSpec$Builder;->addFilterNamespaces([Ljava/lang/String;)Landroid/app/appsearch/SearchSpec$Builder;

    .line 13
    .line 14
    .line 15
    move-result-object v0

    .line 16
    invoke-virtual {v0}, Landroid/app/appsearch/SearchSpec$Builder;->build()Landroid/app/appsearch/SearchSpec;

    .line 17
    .line 18
    .line 19
    move-result-object v0

    .line 20
    new-instance v1, Landroid/app/appsearch/JoinSpec$Builder;

    .line 21
    .line 22
    const-string v2, "mobileApplicationQualifiedId"

    .line 23
    .line 24
    invoke-direct {v1, v2}, Landroid/app/appsearch/JoinSpec$Builder;-><init>(Ljava/lang/String;)V

    .line 25
    .line 26
    .line 27
    const-string v2, ""

    .line 28
    .line 29
    invoke-virtual {v1, v2, v0}, Landroid/app/appsearch/JoinSpec$Builder;->setNestedSearch(Ljava/lang/String;Landroid/app/appsearch/SearchSpec;)Landroid/app/appsearch/JoinSpec$Builder;

    .line 30
    .line 31
    .line 32
    move-result-object v0

    .line 33
    if-eqz p2, :cond_30

    .line 34
    .line 35
    const-string p2, "max_app_functions_per_package"

    .line 36
    .line 37
    const/16 v1, 0xfa

    .line 38
    .line 39
    const-string v3, "appsearch"

    .line 40
    .line 41
    invoke-static {v3, p2, v1}, Landroid/provider/DeviceConfig;->getInt(Ljava/lang/String;Ljava/lang/String;I)I

    .line 42
    .line 43
    .line 44
    move-result p2

    .line 45
    invoke-virtual {v0, p2}, Landroid/app/appsearch/JoinSpec$Builder;->setMaxJoinedResultCount(I)Landroid/app/appsearch/JoinSpec$Builder;

    .line 46
    .line 47
    .line 48
    goto :goto_36

    .line 49
    :cond_30
    const p2, 0x7fffffff

    .line 50
    .line 51
    .line 52
    invoke-virtual {v0, p2}, Landroid/app/appsearch/JoinSpec$Builder;->setMaxJoinedResultCount(I)Landroid/app/appsearch/JoinSpec$Builder;

    .line 53
    .line 54
    .line 55
    :goto_36
    new-instance p2, Landroid/app/appsearch/SearchSpec$Builder;

    .line 56
    .line 57
    invoke-direct {p2}, Landroid/app/appsearch/SearchSpec$Builder;-><init>()V

    .line 58
    .line 59
    .line 60
    const-string v1, "apps"

    .line 61
    .line 62
    filled-new-array {v1}, [Ljava/lang/String;

    .line 63
    .line 64
    .line 65
    move-result-object v1

    .line 66
    invoke-virtual {p2, v1}, Landroid/app/appsearch/SearchSpec$Builder;->addFilterNamespaces([Ljava/lang/String;)Landroid/app/appsearch/SearchSpec$Builder;

    .line 67
    .line 68
    .line 69
    move-result-object p2

    .line 70
    const-string v1, "packageName"

    .line 71
    .line 72
    invoke-static {v1}, Ljava/util/List;->of(Ljava/lang/Object;)Ljava/util/List;

    .line 73
    .line 74
    .line 75
    move-result-object v1

    .line 76
    const-string v3, "*"

    .line 77
    .line 78
    invoke-virtual {p2, v3, v1}, Landroid/app/appsearch/SearchSpec$Builder;->addProjection(Ljava/lang/String;Ljava/util/Collection;)Landroid/app/appsearch/SearchSpec$Builder;

    .line 79
    .line 80
    .line 81
    move-result-object p2

    .line 82
    invoke-virtual {v0}, Landroid/app/appsearch/JoinSpec$Builder;->build()Landroid/app/appsearch/JoinSpec;

    .line 83
    .line 84
    .line 85
    move-result-object v0

    .line 86
    invoke-virtual {p2, v0}, Landroid/app/appsearch/SearchSpec$Builder;->setJoinSpec(Landroid/app/appsearch/JoinSpec;)Landroid/app/appsearch/SearchSpec$Builder;

    .line 87
    .line 88
    .line 89
    move-result-object p2

    .line 90
    invoke-virtual {p2}, Landroid/app/appsearch/SearchSpec$Builder;->build()Landroid/app/appsearch/SearchSpec;

    .line 91
    .line 92
    .line 93
    move-result-object p2

    .line 94
    :try_start_5d
    iget-object p0, p0, Lcom/android/server/appsearch/appsindexer/AppSearchHelper;->mSyncAppSearchAppsDbSession:Lcom/android/server/appsearch/sync/SyncAppSearchSession;

    .line 95
    .line 96
    check-cast p0, Lcom/android/server/appsearch/sync/SyncAppSearchSessionImpl;

    .line 97
    .line 98
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 99
    .line 100
    .line 101
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 102
    .line 103
    .line 104
    invoke-virtual {p0}, Lcom/android/server/appsearch/sync/SyncAppSearchSessionImpl;->ensureSessionInitializedLocked()V

    .line 105
    .line 106
    .line 107
    new-instance v0, Lcom/android/server/appsearch/sync/SyncSearchResultsImpl;

    .line 108
    .line 109
    iget-object v1, p0, Lcom/android/server/appsearch/sync/SyncAppSearchSessionImpl;->mSession:Landroid/app/appsearch/AppSearchSession;

    .line 110
    .line 111
    invoke-virtual {v1, v2, p2}, Landroid/app/appsearch/AppSearchSession;->search(Ljava/lang/String;Landroid/app/appsearch/SearchSpec;)Landroid/app/appsearch/SearchResults;

    .line 112
    .line 113
    .line 114
    move-result-object p2

    .line 115
    iget-object p0, p0, Lcom/android/server/appsearch/sync/SyncAppSearchBase;->mExecutor:Ljava/util/concurrent/Executor;

    .line 116
    .line 117
    invoke-direct {v0, p2, p0}, Lcom/android/server/appsearch/sync/SyncSearchResultsImpl;-><init>(Landroid/app/appsearch/SearchResults;Ljava/util/concurrent/Executor;)V
    :try_end_77
    .catch Ljava/io/IOException; {:try_start_5d .. :try_end_77} :catch_8e

    .line 118
    .line 119
    .line 120
    :try_start_77
    new-instance p0, Landroid/util/ArraySet;

    .line 121
    .line 122
    invoke-direct {p0, p1}, Landroid/util/ArraySet;-><init>(Ljava/util/Collection;)V

    .line 123
    .line 124
    .line 125
    invoke-static {v0, p0}, Lcom/android/server/appsearch/appsindexer/AppSearchHelper;->collectAppFunctionDocumentsFromAllPages(Lcom/android/server/appsearch/sync/SyncSearchResultsImpl;Ljava/util/Set;)Ljava/util/Map;

    .line 126
    .line 127
    .line 128
    move-result-object p0
    :try_end_80
    .catchall {:try_start_77 .. :try_end_80} :catchall_84

    .line 129
    :try_start_80
    invoke-virtual {v0}, Lcom/android/server/appsearch/sync/SyncSearchResultsImpl;->close()V
    :try_end_83
    .catch Ljava/io/IOException; {:try_start_80 .. :try_end_83} :catch_8e

    .line 130
    .line 131
    .line 132
    return-object p0

    .line 133
    :catchall_84
    move-exception p0

    .line 134
    :try_start_85
    invoke-virtual {v0}, Lcom/android/server/appsearch/sync/SyncSearchResultsImpl;->close()V
    :try_end_88
    .catchall {:try_start_85 .. :try_end_88} :catchall_89

    .line 135
    .line 136
    .line 137
    goto :goto_8d

    .line 138
    :catchall_89
    move-exception p1

    .line 139
    :try_start_8a
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 140
    .line 141
    .line 142
    :goto_8d
    throw p0
    :try_end_8e
    .catch Ljava/io/IOException; {:try_start_8a .. :try_end_8e} :catch_8e

    .line 143
    :catch_8e
    move-exception p0

    .line 144
    new-instance p1, Landroid/app/appsearch/exceptions/AppSearchException;

    .line 145
    .line 146
    const/4 p2, 0x4

    .line 147
    const-string v0, "Failed to close search results"

    .line 148
    .line 149
    invoke-direct {p1, p2, v0, p0}, Landroid/app/appsearch/exceptions/AppSearchException;-><init>(ILjava/lang/String;Ljava/lang/Throwable;)V

    .line 150
    .line 151
    .line 152
    throw p1
.end method

.method public final getAppsLastUpdatedTimeAndAppFunctionServiceEnabledFromAppSearch()Ljava/util/Map;
    .registers 4

    .line 1
    new-instance v0, Landroid/app/appsearch/SearchSpec$Builder;

    .line 2
    .line 3
    invoke-direct {v0}, Landroid/app/appsearch/SearchSpec$Builder;-><init>()V

    .line 4
    .line 5
    .line 6
    const-string v1, "apps"

    .line 7
    .line 8
    filled-new-array {v1}, [Ljava/lang/String;

    .line 9
    .line 10
    .line 11
    move-result-object v1

    .line 12
    invoke-virtual {v0, v1}, Landroid/app/appsearch/SearchSpec$Builder;->addFilterNamespaces([Ljava/lang/String;)Landroid/app/appsearch/SearchSpec$Builder;

    .line 13
    .line 14
    .line 15
    move-result-object v0

    .line 16
    const-string v1, "updatedTimestamp"

    .line 17
    .line 18
    const-string v2, "isAppFunctionServiceEnabled"

    .line 19
    .line 20
    invoke-static {v1, v2}, Ljava/util/List;->of(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;

    .line 21
    .line 22
    .line 23
    move-result-object v1

    .line 24
    const-string v2, "*"

    .line 25
    .line 26
    invoke-virtual {v0, v2, v1}, Landroid/app/appsearch/SearchSpec$Builder;->addProjection(Ljava/lang/String;Ljava/util/Collection;)Landroid/app/appsearch/SearchSpec$Builder;

    .line 27
    .line 28
    .line 29
    move-result-object v0

    .line 30
    iget-object v1, p0, Lcom/android/server/appsearch/appsindexer/AppSearchHelper;->mContext:Landroid/content/Context;

    .line 31
    .line 32
    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    .line 33
    .line 34
    .line 35
    move-result-object v1

    .line 36
    filled-new-array {v1}, [Ljava/lang/String;

    .line 37
    .line 38
    .line 39
    move-result-object v1

    .line 40
    invoke-virtual {v0, v1}, Landroid/app/appsearch/SearchSpec$Builder;->addFilterPackageNames([Ljava/lang/String;)Landroid/app/appsearch/SearchSpec$Builder;

    .line 41
    .line 42
    .line 43
    move-result-object v0

    .line 44
    const/16 v1, 0x3e8

    .line 45
    .line 46
    invoke-virtual {v0, v1}, Landroid/app/appsearch/SearchSpec$Builder;->setResultCountPerPage(I)Landroid/app/appsearch/SearchSpec$Builder;

    .line 47
    .line 48
    .line 49
    move-result-object v0

    .line 50
    invoke-virtual {v0}, Landroid/app/appsearch/SearchSpec$Builder;->build()Landroid/app/appsearch/SearchSpec;

    .line 51
    .line 52
    .line 53
    move-result-object v0

    .line 54
    :try_start_35
    iget-object p0, p0, Lcom/android/server/appsearch/appsindexer/AppSearchHelper;->mSyncGlobalSearchSession:Lcom/android/server/appsearch/sync/SyncGlobalSearchSessionImpl;

    .line 55
    .line 56
    invoke-virtual {p0, v0}, Lcom/android/server/appsearch/sync/SyncGlobalSearchSessionImpl;->search(Landroid/app/appsearch/SearchSpec;)Lcom/android/server/appsearch/sync/SyncSearchResultsImpl;

    .line 57
    .line 58
    .line 59
    move-result-object p0
    :try_end_3b
    .catch Ljava/io/IOException; {:try_start_35 .. :try_end_3b} :catch_4d

    .line 60
    :try_start_3b
    invoke-static {p0}, Lcom/android/server/appsearch/appsindexer/AppSearchHelper;->collectUpdatedTimestampAndAppFunctionServiceEnabledFromAllPages(Lcom/android/server/appsearch/sync/SyncSearchResultsImpl;)Ljava/util/Map;

    .line 61
    .line 62
    .line 63
    move-result-object v0
    :try_end_3f
    .catchall {:try_start_3b .. :try_end_3f} :catchall_43

    .line 64
    :try_start_3f
    invoke-virtual {p0}, Lcom/android/server/appsearch/sync/SyncSearchResultsImpl;->close()V
    :try_end_42
    .catch Ljava/io/IOException; {:try_start_3f .. :try_end_42} :catch_4d

    .line 65
    .line 66
    .line 67
    return-object v0

    .line 68
    :catchall_43
    move-exception v0

    .line 69
    :try_start_44
    invoke-virtual {p0}, Lcom/android/server/appsearch/sync/SyncSearchResultsImpl;->close()V
    :try_end_47
    .catchall {:try_start_44 .. :try_end_47} :catchall_48

    .line 70
    .line 71
    .line 72
    goto :goto_4c

    .line 73
    :catchall_48
    move-exception p0

    .line 74
    :try_start_49
    invoke-virtual {v0, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 75
    .line 76
    .line 77
    :goto_4c
    throw v0
    :try_end_4d
    .catch Ljava/io/IOException; {:try_start_49 .. :try_end_4d} :catch_4d

    .line 78
    :catch_4d
    move-exception p0

    .line 79
    new-instance v0, Landroid/app/appsearch/exceptions/AppSearchException;

    .line 80
    .line 81
    const/4 v1, 0x4

    .line 82
    const-string v2, "Failed to close search results"

    .line 83
    .line 84
    invoke-direct {v0, v1, v2, p0}, Landroid/app/appsearch/exceptions/AppSearchException;-><init>(ILjava/lang/String;Ljava/lang/Throwable;)V

    .line 85
    .line 86
    .line 87
    throw v0
.end method

.method public final indexAppOpenEvents(Ljava/util/List;Lcom/android/server/appsearch/appsindexer/AppOpenEventStats$Builder;)V
    .registers 5

    .line 1
    new-instance v0, Landroid/app/appsearch/PutDocumentsRequest$Builder;

    .line 2
    .line 3
    invoke-direct {v0}, Landroid/app/appsearch/PutDocumentsRequest$Builder;-><init>()V

    .line 4
    .line 5
    .line 6
    invoke-virtual {v0, p1}, Landroid/app/appsearch/PutDocumentsRequest$Builder;->addGenericDocuments(Ljava/util/Collection;)Landroid/app/appsearch/PutDocumentsRequest$Builder;

    .line 7
    .line 8
    .line 9
    move-result-object p1

    .line 10
    invoke-virtual {p1}, Landroid/app/appsearch/PutDocumentsRequest$Builder;->build()Landroid/app/appsearch/PutDocumentsRequest;

    .line 11
    .line 12
    .line 13
    move-result-object p1

    .line 14
    iget-object p0, p0, Lcom/android/server/appsearch/appsindexer/AppSearchHelper;->mSyncAppSearchAppOpenEventDbSession:Lcom/android/server/appsearch/sync/SyncAppSearchSession;

    .line 15
    .line 16
    check-cast p0, Lcom/android/server/appsearch/sync/SyncAppSearchSessionImpl;

    .line 17
    .line 18
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 19
    .line 20
    .line 21
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 22
    .line 23
    .line 24
    invoke-virtual {p0}, Lcom/android/server/appsearch/sync/SyncAppSearchSessionImpl;->ensureSessionInitializedLocked()V

    .line 25
    .line 26
    .line 27
    new-instance v0, Lcom/android/server/appsearch/sync/SyncAppSearchSessionImpl$$ExternalSyntheticLambda0;

    .line 28
    .line 29
    const/4 v1, 0x2

    .line 30
    invoke-direct {v0, v1}, Lcom/android/server/appsearch/sync/SyncAppSearchSessionImpl$$ExternalSyntheticLambda0;-><init>(I)V

    .line 31
    .line 32
    .line 33
    iput-object p0, v0, Lcom/android/server/appsearch/sync/SyncAppSearchSessionImpl$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/appsearch/sync/SyncAppSearchSessionImpl;

    .line 34
    .line 35
    iput-object p1, v0, Lcom/android/server/appsearch/sync/SyncAppSearchSessionImpl$$ExternalSyntheticLambda0;->f$1:Ljava/lang/Object;

    .line 36
    .line 37
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 38
    .line 39
    .line 40
    invoke-virtual {p0, v0}, Lcom/android/server/appsearch/sync/SyncAppSearchBase;->executeAppSearchBatchResultOperation(Ljava/util/function/Consumer;)Landroid/app/appsearch/AppSearchBatchResult;

    .line 41
    .line 42
    .line 43
    move-result-object p0

    .line 44
    invoke-virtual {p0}, Landroid/app/appsearch/AppSearchBatchResult;->isSuccess()Z

    .line 45
    .line 46
    .line 47
    move-result p1

    .line 48
    if-nez p1, :cond_82

    .line 49
    .line 50
    invoke-virtual {p0}, Landroid/app/appsearch/AppSearchBatchResult;->getFailures()Ljava/util/Map;

    .line 51
    .line 52
    .line 53
    move-result-object p0

    .line 54
    invoke-interface {p0}, Ljava/util/Map;->values()Ljava/util/Collection;

    .line 55
    .line 56
    .line 57
    move-result-object p0

    .line 58
    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 59
    .line 60
    .line 61
    move-result-object p0

    .line 62
    :goto_3d
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 63
    .line 64
    .line 65
    move-result p1

    .line 66
    if-eqz p1, :cond_81

    .line 67
    .line 68
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 69
    .line 70
    .line 71
    move-result-object p1

    .line 72
    check-cast p1, Landroid/app/appsearch/AppSearchResult;

    .line 73
    .line 74
    invoke-virtual {p1}, Landroid/app/appsearch/AppSearchResult;->getResultCode()I

    .line 75
    .line 76
    .line 77
    move-result v0

    .line 78
    iget-object v1, p2, Lcom/android/server/appsearch/appsindexer/AppOpenEventStats$Builder;->mUpdateStatusCodes:Ljava/util/Set;

    .line 79
    .line 80
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 81
    .line 82
    .line 83
    move-result-object v0

    .line 84
    check-cast v1, Landroid/util/ArraySet;

    .line 85
    .line 86
    invoke-virtual {v1, v0}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 87
    .line 88
    .line 89
    invoke-virtual {p1}, Landroid/app/appsearch/AppSearchResult;->getResultCode()I

    .line 90
    .line 91
    .line 92
    move-result v0

    .line 93
    const/4 v1, 0x5

    .line 94
    if-eq v0, v1, :cond_73

    .line 95
    .line 96
    new-instance v0, Ljava/lang/StringBuilder;

    .line 97
    .line 98
    const-string v1, "Ran into error while indexing apps: "

    .line 99
    .line 100
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 101
    .line 102
    .line 103
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 104
    .line 105
    .line 106
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 107
    .line 108
    .line 109
    move-result-object p1

    .line 110
    const-string v0, "AppSearchAppIndxrHlp"

    .line 111
    .line 112
    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 113
    .line 114
    .line 115
    goto :goto_3d

    .line 116
    :cond_73
    new-instance p0, Landroid/app/appsearch/exceptions/AppSearchException;

    .line 117
    .line 118
    invoke-virtual {p1}, Landroid/app/appsearch/AppSearchResult;->getResultCode()I

    .line 119
    .line 120
    .line 121
    move-result p2

    .line 122
    invoke-virtual {p1}, Landroid/app/appsearch/AppSearchResult;->getErrorMessage()Ljava/lang/String;

    .line 123
    .line 124
    .line 125
    move-result-object p1

    .line 126
    invoke-direct {p0, p2, p1}, Landroid/app/appsearch/exceptions/AppSearchException;-><init>(ILjava/lang/String;)V

    .line 127
    .line 128
    .line 129
    throw p0

    .line 130
    :cond_81
    return-void

    .line 131
    :cond_82
    iget-object p0, p2, Lcom/android/server/appsearch/appsindexer/AppOpenEventStats$Builder;->mUpdateStatusCodes:Ljava/util/Set;

    .line 132
    .line 133
    const/4 p1, 0x0

    .line 134
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 135
    .line 136
    .line 137
    move-result-object p1

    .line 138
    check-cast p0, Landroid/util/ArraySet;

    .line 139
    .line 140
    invoke-virtual {p0, p1}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 141
    .line 142
    .line 143
    return-void
.end method

.method public final indexApps(Ljava/util/List;Ljava/util/List;)Landroid/app/appsearch/AppSearchBatchResult;
    .registers 5

    .line 1
    new-instance v0, Landroid/app/appsearch/PutDocumentsRequest$Builder;

    .line 2
    .line 3
    invoke-direct {v0}, Landroid/app/appsearch/PutDocumentsRequest$Builder;-><init>()V

    .line 4
    .line 5
    .line 6
    invoke-virtual {v0, p1}, Landroid/app/appsearch/PutDocumentsRequest$Builder;->addGenericDocuments(Ljava/util/Collection;)Landroid/app/appsearch/PutDocumentsRequest$Builder;

    .line 7
    .line 8
    .line 9
    move-result-object p1

    .line 10
    invoke-virtual {p1, p2}, Landroid/app/appsearch/PutDocumentsRequest$Builder;->addGenericDocuments(Ljava/util/Collection;)Landroid/app/appsearch/PutDocumentsRequest$Builder;

    .line 11
    .line 12
    .line 13
    move-result-object p1

    .line 14
    invoke-virtual {p1}, Landroid/app/appsearch/PutDocumentsRequest$Builder;->build()Landroid/app/appsearch/PutDocumentsRequest;

    .line 15
    .line 16
    .line 17
    move-result-object p1

    .line 18
    iget-object p0, p0, Lcom/android/server/appsearch/appsindexer/AppSearchHelper;->mSyncAppSearchAppsDbSession:Lcom/android/server/appsearch/sync/SyncAppSearchSession;

    .line 19
    .line 20
    check-cast p0, Lcom/android/server/appsearch/sync/SyncAppSearchSessionImpl;

    .line 21
    .line 22
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 23
    .line 24
    .line 25
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 26
    .line 27
    .line 28
    invoke-virtual {p0}, Lcom/android/server/appsearch/sync/SyncAppSearchSessionImpl;->ensureSessionInitializedLocked()V

    .line 29
    .line 30
    .line 31
    new-instance p2, Lcom/android/server/appsearch/sync/SyncAppSearchSessionImpl$$ExternalSyntheticLambda0;

    .line 32
    .line 33
    const/4 v0, 0x2

    .line 34
    invoke-direct {p2, v0}, Lcom/android/server/appsearch/sync/SyncAppSearchSessionImpl$$ExternalSyntheticLambda0;-><init>(I)V

    .line 35
    .line 36
    .line 37
    iput-object p0, p2, Lcom/android/server/appsearch/sync/SyncAppSearchSessionImpl$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/appsearch/sync/SyncAppSearchSessionImpl;

    .line 38
    .line 39
    iput-object p1, p2, Lcom/android/server/appsearch/sync/SyncAppSearchSessionImpl$$ExternalSyntheticLambda0;->f$1:Ljava/lang/Object;

    .line 40
    .line 41
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 42
    .line 43
    .line 44
    invoke-virtual {p0, p2}, Lcom/android/server/appsearch/sync/SyncAppSearchBase;->executeAppSearchBatchResultOperation(Ljava/util/function/Consumer;)Landroid/app/appsearch/AppSearchBatchResult;

    .line 45
    .line 46
    .line 47
    move-result-object p0

    .line 48
    invoke-virtual {p0}, Landroid/app/appsearch/AppSearchBatchResult;->isSuccess()Z

    .line 49
    .line 50
    .line 51
    move-result p1

    .line 52
    if-nez p1, :cond_76

    .line 53
    .line 54
    invoke-virtual {p0}, Landroid/app/appsearch/AppSearchBatchResult;->getFailures()Ljava/util/Map;

    .line 55
    .line 56
    .line 57
    move-result-object p1

    .line 58
    invoke-interface {p1}, Ljava/util/Map;->values()Ljava/util/Collection;

    .line 59
    .line 60
    .line 61
    move-result-object p1

    .line 62
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 63
    .line 64
    .line 65
    move-result-object p1

    .line 66
    :goto_41
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 67
    .line 68
    .line 69
    move-result p2

    .line 70
    if-eqz p2, :cond_76

    .line 71
    .line 72
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 73
    .line 74
    .line 75
    move-result-object p2

    .line 76
    check-cast p2, Landroid/app/appsearch/AppSearchResult;

    .line 77
    .line 78
    invoke-virtual {p2}, Landroid/app/appsearch/AppSearchResult;->getResultCode()I

    .line 79
    .line 80
    .line 81
    move-result v0

    .line 82
    const/4 v1, 0x5

    .line 83
    if-eq v0, v1, :cond_68

    .line 84
    .line 85
    new-instance v0, Ljava/lang/StringBuilder;

    .line 86
    .line 87
    const-string v1, "Ran into error while indexing apps: "

    .line 88
    .line 89
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 90
    .line 91
    .line 92
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 93
    .line 94
    .line 95
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 96
    .line 97
    .line 98
    move-result-object p2

    .line 99
    const-string v0, "AppSearchAppIndxrHlp"

    .line 100
    .line 101
    invoke-static {v0, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 102
    .line 103
    .line 104
    goto :goto_41

    .line 105
    :cond_68
    new-instance p0, Landroid/app/appsearch/exceptions/AppSearchException;

    .line 106
    .line 107
    invoke-virtual {p2}, Landroid/app/appsearch/AppSearchResult;->getResultCode()I

    .line 108
    .line 109
    .line 110
    move-result p1

    .line 111
    invoke-virtual {p2}, Landroid/app/appsearch/AppSearchResult;->getErrorMessage()Ljava/lang/String;

    .line 112
    .line 113
    .line 114
    move-result-object p2

    .line 115
    invoke-direct {p0, p1, p2}, Landroid/app/appsearch/exceptions/AppSearchException;-><init>(ILjava/lang/String;)V

    .line 116
    .line 117
    .line 118
    throw p0

    .line 119
    :cond_76
    return-object p0
.end method

.method public final removeAppFunctionsById(Ljava/util/Collection;)Landroid/app/appsearch/AppSearchBatchResult;
    .registers 4

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/appsindexer/AppSearchHelper;->mSyncAppSearchAppsDbSession:Lcom/android/server/appsearch/sync/SyncAppSearchSession;

    .line 2
    .line 3
    new-instance v0, Landroid/app/appsearch/RemoveByDocumentIdRequest$Builder;

    .line 4
    .line 5
    const-string v1, "app_functions"

    .line 6
    .line 7
    invoke-direct {v0, v1}, Landroid/app/appsearch/RemoveByDocumentIdRequest$Builder;-><init>(Ljava/lang/String;)V

    .line 8
    .line 9
    .line 10
    invoke-virtual {v0, p1}, Landroid/app/appsearch/RemoveByDocumentIdRequest$Builder;->addIds(Ljava/util/Collection;)Landroid/app/appsearch/RemoveByDocumentIdRequest$Builder;

    .line 11
    .line 12
    .line 13
    move-result-object p1

    .line 14
    invoke-virtual {p1}, Landroid/app/appsearch/RemoveByDocumentIdRequest$Builder;->build()Landroid/app/appsearch/RemoveByDocumentIdRequest;

    .line 15
    .line 16
    .line 17
    move-result-object p1

    .line 18
    check-cast p0, Lcom/android/server/appsearch/sync/SyncAppSearchSessionImpl;

    .line 19
    .line 20
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 21
    .line 22
    .line 23
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 24
    .line 25
    .line 26
    invoke-virtual {p0}, Lcom/android/server/appsearch/sync/SyncAppSearchSessionImpl;->ensureSessionInitializedLocked()V

    .line 27
    .line 28
    .line 29
    new-instance v0, Lcom/android/server/appsearch/sync/SyncAppSearchSessionImpl$$ExternalSyntheticLambda0;

    .line 30
    .line 31
    const/4 v1, 0x1

    .line 32
    invoke-direct {v0, v1}, Lcom/android/server/appsearch/sync/SyncAppSearchSessionImpl$$ExternalSyntheticLambda0;-><init>(I)V

    .line 33
    .line 34
    .line 35
    iput-object p0, v0, Lcom/android/server/appsearch/sync/SyncAppSearchSessionImpl$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/appsearch/sync/SyncAppSearchSessionImpl;

    .line 36
    .line 37
    iput-object p1, v0, Lcom/android/server/appsearch/sync/SyncAppSearchSessionImpl$$ExternalSyntheticLambda0;->f$1:Ljava/lang/Object;

    .line 38
    .line 39
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 40
    .line 41
    .line 42
    invoke-virtual {p0, v0}, Lcom/android/server/appsearch/sync/SyncAppSearchBase;->executeAppSearchBatchResultOperation(Ljava/util/function/Consumer;)Landroid/app/appsearch/AppSearchBatchResult;

    .line 43
    .line 44
    .line 45
    move-result-object p0

    .line 46
    return-object p0
.end method

.method public setAppSearchSessionForTest(Lcom/android/server/appsearch/sync/SyncAppSearchSession;)V
    .registers 3

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/appsindexer/AppSearchHelper;->mSyncAppSearchAppsDbSession:Lcom/android/server/appsearch/sync/SyncAppSearchSession;

    .line 2
    .line 3
    if-eqz v0, :cond_b

    .line 4
    .line 5
    iget-object v0, p0, Lcom/android/server/appsearch/appsindexer/AppSearchHelper;->mSyncAppSearchAppsDbSession:Lcom/android/server/appsearch/sync/SyncAppSearchSession;

    .line 6
    .line 7
    check-cast v0, Lcom/android/server/appsearch/sync/SyncAppSearchSessionImpl;

    .line 8
    .line 9
    invoke-virtual {v0}, Lcom/android/server/appsearch/sync/SyncAppSearchSessionImpl;->close()V

    .line 10
    .line 11
    .line 12
    :cond_b
    iget-object v0, p0, Lcom/android/server/appsearch/appsindexer/AppSearchHelper;->mSyncAppSearchAppOpenEventDbSession:Lcom/android/server/appsearch/sync/SyncAppSearchSession;

    .line 13
    .line 14
    if-eqz v0, :cond_16

    .line 15
    .line 16
    iget-object v0, p0, Lcom/android/server/appsearch/appsindexer/AppSearchHelper;->mSyncAppSearchAppOpenEventDbSession:Lcom/android/server/appsearch/sync/SyncAppSearchSession;

    .line 17
    .line 18
    check-cast v0, Lcom/android/server/appsearch/sync/SyncAppSearchSessionImpl;

    .line 19
    .line 20
    invoke-virtual {v0}, Lcom/android/server/appsearch/sync/SyncAppSearchSessionImpl;->close()V

    .line 21
    .line 22
    .line 23
    :cond_16
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 24
    .line 25
    .line 26
    move-object v0, p1

    .line 27
    check-cast v0, Lcom/android/server/appsearch/sync/SyncAppSearchSession;

    .line 28
    .line 29
    iput-object v0, p0, Lcom/android/server/appsearch/appsindexer/AppSearchHelper;->mSyncAppSearchAppsDbSession:Lcom/android/server/appsearch/sync/SyncAppSearchSession;

    .line 30
    .line 31
    iput-object p1, p0, Lcom/android/server/appsearch/appsindexer/AppSearchHelper;->mSyncAppSearchAppOpenEventDbSession:Lcom/android/server/appsearch/sync/SyncAppSearchSession;

    .line 32
    .line 33
    return-void
.end method

.method public final setSchemaForAppOpenEvents()V
    .registers 5

    .line 1
    new-instance v0, Landroid/app/appsearch/SetSchemaRequest$Builder;

    .line 2
    .line 3
    invoke-direct {v0}, Landroid/app/appsearch/SetSchemaRequest$Builder;-><init>()V

    .line 4
    .line 5
    .line 6
    const/16 v1, 0xb

    .line 7
    .line 8
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 9
    .line 10
    .line 11
    move-result-object v1

    .line 12
    invoke-static {v1}, Ljava/util/Collections;->singleton(Ljava/lang/Object;)Ljava/util/Set;

    .line 13
    .line 14
    .line 15
    move-result-object v1

    .line 16
    const-string v2, "builtin:AppOpenEvent"

    .line 17
    .line 18
    invoke-virtual {v0, v2, v1}, Landroid/app/appsearch/SetSchemaRequest$Builder;->addRequiredPermissionsForSchemaTypeVisibility(Ljava/lang/String;Ljava/util/Set;)Landroid/app/appsearch/SetSchemaRequest$Builder;

    .line 19
    .line 20
    .line 21
    move-result-object v0

    .line 22
    const/4 v1, 0x1

    .line 23
    invoke-virtual {v0, v1}, Landroid/app/appsearch/SetSchemaRequest$Builder;->setForceOverride(Z)Landroid/app/appsearch/SetSchemaRequest$Builder;

    .line 24
    .line 25
    .line 26
    move-result-object v0

    .line 27
    new-array v1, v1, [Landroid/app/appsearch/AppSearchSchema;

    .line 28
    .line 29
    const/4 v2, 0x0

    .line 30
    sget-object v3, Lcom/android/server/appsearch/appsindexer/appsearchtypes/AppOpenEvent;->SCHEMA:Landroid/app/appsearch/AppSearchSchema;

    .line 31
    .line 32
    aput-object v3, v1, v2

    .line 33
    .line 34
    invoke-virtual {v0, v1}, Landroid/app/appsearch/SetSchemaRequest$Builder;->addSchemas([Landroid/app/appsearch/AppSearchSchema;)Landroid/app/appsearch/SetSchemaRequest$Builder;

    .line 35
    .line 36
    .line 37
    move-result-object v0

    .line 38
    iget-object p0, p0, Lcom/android/server/appsearch/appsindexer/AppSearchHelper;->mSyncAppSearchAppOpenEventDbSession:Lcom/android/server/appsearch/sync/SyncAppSearchSession;

    .line 39
    .line 40
    invoke-virtual {v0}, Landroid/app/appsearch/SetSchemaRequest$Builder;->build()Landroid/app/appsearch/SetSchemaRequest;

    .line 41
    .line 42
    .line 43
    move-result-object v0

    .line 44
    check-cast p0, Lcom/android/server/appsearch/sync/SyncAppSearchSessionImpl;

    .line 45
    .line 46
    invoke-virtual {p0, v0}, Lcom/android/server/appsearch/sync/SyncAppSearchSessionImpl;->setSchema(Landroid/app/appsearch/SetSchemaRequest;)Landroid/app/appsearch/SetSchemaResponse;

    .line 47
    .line 48
    .line 49
    return-void
.end method

.method public final setSchemasForPackages(Ljava/util/List;Ljava/util/List;Ljava/util/Map;)V
    .registers 14

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 5
    .line 6
    .line 7
    new-instance v0, Landroid/app/appsearch/SetSchemaRequest$Builder;

    .line 8
    .line 9
    invoke-direct {v0}, Landroid/app/appsearch/SetSchemaRequest$Builder;-><init>()V

    .line 10
    .line 11
    .line 12
    const/4 v1, 0x1

    .line 13
    invoke-virtual {v0, v1}, Landroid/app/appsearch/SetSchemaRequest$Builder;->setForceOverride(Z)Landroid/app/appsearch/SetSchemaRequest$Builder;

    .line 14
    .line 15
    .line 16
    move-result-object v0

    .line 17
    const/4 v2, 0x0

    .line 18
    move v3, v2

    .line 19
    :goto_12
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 20
    .line 21
    .line 22
    move-result v4

    .line 23
    if-ge v3, v4, :cond_fb

    .line 24
    .line 25
    invoke-interface {p1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 26
    .line 27
    .line 28
    move-result-object v4

    .line 29
    check-cast v4, Landroid/app/appsearch/PackageIdentifier;

    .line 30
    .line 31
    invoke-virtual {v4}, Landroid/app/appsearch/PackageIdentifier;->getPackageName()Ljava/lang/String;

    .line 32
    .line 33
    .line 34
    move-result-object v5

    .line 35
    sget v6, Lcom/android/server/appsearch/appsindexer/appsearchtypes/MobileApplication;->$r8$clinit:I

    .line 36
    .line 37
    invoke-static {v5}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 38
    .line 39
    .line 40
    new-instance v6, Landroid/app/appsearch/AppSearchSchema$Builder;

    .line 41
    .line 42
    invoke-static {v5}, Lcom/android/server/appsearch/appsindexer/appsearchtypes/MobileApplication;->getSchemaNameForPackage(Ljava/lang/String;)Ljava/lang/String;

    .line 43
    .line 44
    .line 45
    move-result-object v5

    .line 46
    invoke-direct {v6, v5}, Landroid/app/appsearch/AppSearchSchema$Builder;-><init>(Ljava/lang/String;)V

    .line 47
    .line 48
    .line 49
    new-instance v5, Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig$Builder;

    .line 50
    .line 51
    const-string v7, "packageName"

    .line 52
    .line 53
    invoke-direct {v5, v7}, Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig$Builder;-><init>(Ljava/lang/String;)V

    .line 54
    .line 55
    .line 56
    const/4 v7, 0x2

    .line 57
    invoke-virtual {v5, v7}, Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig$Builder;->setCardinality(I)Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig$Builder;

    .line 58
    .line 59
    .line 60
    move-result-object v5

    .line 61
    invoke-virtual {v5, v7}, Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig$Builder;->setIndexingType(I)Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig$Builder;

    .line 62
    .line 63
    .line 64
    move-result-object v5

    .line 65
    invoke-virtual {v5, v7}, Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig$Builder;->setTokenizerType(I)Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig$Builder;

    .line 66
    .line 67
    .line 68
    move-result-object v5

    .line 69
    invoke-virtual {v5}, Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig$Builder;->build()Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig;

    .line 70
    .line 71
    .line 72
    move-result-object v5

    .line 73
    invoke-virtual {v6, v5}, Landroid/app/appsearch/AppSearchSchema$Builder;->addProperty(Landroid/app/appsearch/AppSearchSchema$PropertyConfig;)Landroid/app/appsearch/AppSearchSchema$Builder;

    .line 74
    .line 75
    .line 76
    move-result-object v5

    .line 77
    new-instance v6, Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig$Builder;

    .line 78
    .line 79
    const-string v8, "displayName"

    .line 80
    .line 81
    invoke-direct {v6, v8}, Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig$Builder;-><init>(Ljava/lang/String;)V

    .line 82
    .line 83
    .line 84
    invoke-virtual {v6, v7}, Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig$Builder;->setCardinality(I)Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig$Builder;

    .line 85
    .line 86
    .line 87
    move-result-object v6

    .line 88
    invoke-virtual {v6, v7}, Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig$Builder;->setIndexingType(I)Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig$Builder;

    .line 89
    .line 90
    .line 91
    move-result-object v6

    .line 92
    invoke-virtual {v6, v1}, Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig$Builder;->setTokenizerType(I)Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig$Builder;

    .line 93
    .line 94
    .line 95
    move-result-object v6

    .line 96
    invoke-virtual {v6}, Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig$Builder;->build()Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig;

    .line 97
    .line 98
    .line 99
    move-result-object v6

    .line 100
    invoke-virtual {v5, v6}, Landroid/app/appsearch/AppSearchSchema$Builder;->addProperty(Landroid/app/appsearch/AppSearchSchema$PropertyConfig;)Landroid/app/appsearch/AppSearchSchema$Builder;

    .line 101
    .line 102
    .line 103
    move-result-object v5

    .line 104
    new-instance v6, Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig$Builder;

    .line 105
    .line 106
    const-string v8, "alternateNames"

    .line 107
    .line 108
    invoke-direct {v6, v8}, Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig$Builder;-><init>(Ljava/lang/String;)V

    .line 109
    .line 110
    .line 111
    invoke-virtual {v6, v1}, Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig$Builder;->setCardinality(I)Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig$Builder;

    .line 112
    .line 113
    .line 114
    move-result-object v6

    .line 115
    invoke-virtual {v6, v7}, Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig$Builder;->setIndexingType(I)Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig$Builder;

    .line 116
    .line 117
    .line 118
    move-result-object v6

    .line 119
    invoke-virtual {v6, v1}, Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig$Builder;->setTokenizerType(I)Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig$Builder;

    .line 120
    .line 121
    .line 122
    move-result-object v6

    .line 123
    invoke-virtual {v6}, Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig$Builder;->build()Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig;

    .line 124
    .line 125
    .line 126
    move-result-object v6

    .line 127
    invoke-virtual {v5, v6}, Landroid/app/appsearch/AppSearchSchema$Builder;->addProperty(Landroid/app/appsearch/AppSearchSchema$PropertyConfig;)Landroid/app/appsearch/AppSearchSchema$Builder;

    .line 128
    .line 129
    .line 130
    move-result-object v5

    .line 131
    new-instance v6, Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig$Builder;

    .line 132
    .line 133
    const-string v8, "iconUri"

    .line 134
    .line 135
    invoke-direct {v6, v8}, Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig$Builder;-><init>(Ljava/lang/String;)V

    .line 136
    .line 137
    .line 138
    invoke-virtual {v6, v7}, Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig$Builder;->setCardinality(I)Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig$Builder;

    .line 139
    .line 140
    .line 141
    move-result-object v6

    .line 142
    invoke-virtual {v6}, Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig$Builder;->build()Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig;

    .line 143
    .line 144
    .line 145
    move-result-object v6

    .line 146
    invoke-virtual {v5, v6}, Landroid/app/appsearch/AppSearchSchema$Builder;->addProperty(Landroid/app/appsearch/AppSearchSchema$PropertyConfig;)Landroid/app/appsearch/AppSearchSchema$Builder;

    .line 147
    .line 148
    .line 149
    move-result-object v5

    .line 150
    new-instance v6, Landroid/app/appsearch/AppSearchSchema$BytesPropertyConfig$Builder;

    .line 151
    .line 152
    const-string v8, "sha256Certificate"

    .line 153
    .line 154
    invoke-direct {v6, v8}, Landroid/app/appsearch/AppSearchSchema$BytesPropertyConfig$Builder;-><init>(Ljava/lang/String;)V

    .line 155
    .line 156
    .line 157
    invoke-virtual {v6, v7}, Landroid/app/appsearch/AppSearchSchema$BytesPropertyConfig$Builder;->setCardinality(I)Landroid/app/appsearch/AppSearchSchema$BytesPropertyConfig$Builder;

    .line 158
    .line 159
    .line 160
    move-result-object v6

    .line 161
    invoke-virtual {v6}, Landroid/app/appsearch/AppSearchSchema$BytesPropertyConfig$Builder;->build()Landroid/app/appsearch/AppSearchSchema$BytesPropertyConfig;

    .line 162
    .line 163
    .line 164
    move-result-object v6

    .line 165
    invoke-virtual {v5, v6}, Landroid/app/appsearch/AppSearchSchema$Builder;->addProperty(Landroid/app/appsearch/AppSearchSchema$PropertyConfig;)Landroid/app/appsearch/AppSearchSchema$Builder;

    .line 166
    .line 167
    .line 168
    move-result-object v5

    .line 169
    new-instance v6, Landroid/app/appsearch/AppSearchSchema$LongPropertyConfig$Builder;

    .line 170
    .line 171
    const-string v8, "updatedTimestamp"

    .line 172
    .line 173
    invoke-direct {v6, v8}, Landroid/app/appsearch/AppSearchSchema$LongPropertyConfig$Builder;-><init>(Ljava/lang/String;)V

    .line 174
    .line 175
    .line 176
    invoke-virtual {v6, v1}, Landroid/app/appsearch/AppSearchSchema$LongPropertyConfig$Builder;->setIndexingType(I)Landroid/app/appsearch/AppSearchSchema$LongPropertyConfig$Builder;

    .line 177
    .line 178
    .line 179
    move-result-object v6

    .line 180
    invoke-virtual {v6, v7}, Landroid/app/appsearch/AppSearchSchema$LongPropertyConfig$Builder;->setCardinality(I)Landroid/app/appsearch/AppSearchSchema$LongPropertyConfig$Builder;

    .line 181
    .line 182
    .line 183
    move-result-object v6

    .line 184
    invoke-virtual {v6}, Landroid/app/appsearch/AppSearchSchema$LongPropertyConfig$Builder;->build()Landroid/app/appsearch/AppSearchSchema$LongPropertyConfig;

    .line 185
    .line 186
    .line 187
    move-result-object v6

    .line 188
    invoke-virtual {v5, v6}, Landroid/app/appsearch/AppSearchSchema$Builder;->addProperty(Landroid/app/appsearch/AppSearchSchema$PropertyConfig;)Landroid/app/appsearch/AppSearchSchema$Builder;

    .line 189
    .line 190
    .line 191
    move-result-object v5

    .line 192
    new-instance v6, Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig$Builder;

    .line 193
    .line 194
    const-string v8, "className"

    .line 195
    .line 196
    invoke-direct {v6, v8}, Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig$Builder;-><init>(Ljava/lang/String;)V

    .line 197
    .line 198
    .line 199
    invoke-virtual {v6, v7}, Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig$Builder;->setCardinality(I)Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig$Builder;

    .line 200
    .line 201
    .line 202
    move-result-object v6

    .line 203
    invoke-virtual {v6}, Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig$Builder;->build()Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig;

    .line 204
    .line 205
    .line 206
    move-result-object v6

    .line 207
    invoke-virtual {v5, v6}, Landroid/app/appsearch/AppSearchSchema$Builder;->addProperty(Landroid/app/appsearch/AppSearchSchema$PropertyConfig;)Landroid/app/appsearch/AppSearchSchema$Builder;

    .line 208
    .line 209
    .line 210
    move-result-object v5

    .line 211
    new-instance v6, Landroid/app/appsearch/AppSearchSchema$BooleanPropertyConfig$Builder;

    .line 212
    .line 213
    const-string v8, "isAppFunctionServiceEnabled"

    .line 214
    .line 215
    invoke-direct {v6, v8}, Landroid/app/appsearch/AppSearchSchema$BooleanPropertyConfig$Builder;-><init>(Ljava/lang/String;)V

    .line 216
    .line 217
    .line 218
    invoke-virtual {v6, v7}, Landroid/app/appsearch/AppSearchSchema$BooleanPropertyConfig$Builder;->setCardinality(I)Landroid/app/appsearch/AppSearchSchema$BooleanPropertyConfig$Builder;

    .line 219
    .line 220
    .line 221
    move-result-object v6

    .line 222
    invoke-virtual {v6}, Landroid/app/appsearch/AppSearchSchema$BooleanPropertyConfig$Builder;->build()Landroid/app/appsearch/AppSearchSchema$BooleanPropertyConfig;

    .line 223
    .line 224
    .line 225
    move-result-object v6

    .line 226
    invoke-virtual {v5, v6}, Landroid/app/appsearch/AppSearchSchema$Builder;->addProperty(Landroid/app/appsearch/AppSearchSchema$PropertyConfig;)Landroid/app/appsearch/AppSearchSchema$Builder;

    .line 227
    .line 228
    .line 229
    move-result-object v5

    .line 230
    invoke-virtual {v5}, Landroid/app/appsearch/AppSearchSchema$Builder;->build()Landroid/app/appsearch/AppSearchSchema;

    .line 231
    .line 232
    .line 233
    move-result-object v5

    .line 234
    new-array v6, v1, [Landroid/app/appsearch/AppSearchSchema;

    .line 235
    .line 236
    aput-object v5, v6, v2

    .line 237
    .line 238
    invoke-virtual {v0, v6}, Landroid/app/appsearch/SetSchemaRequest$Builder;->addSchemas([Landroid/app/appsearch/AppSearchSchema;)Landroid/app/appsearch/SetSchemaRequest$Builder;

    .line 239
    .line 240
    .line 241
    invoke-virtual {v5}, Landroid/app/appsearch/AppSearchSchema;->getSchemaType()Ljava/lang/String;

    .line 242
    .line 243
    .line 244
    move-result-object v5

    .line 245
    invoke-virtual {v0, v5, v4}, Landroid/app/appsearch/SetSchemaRequest$Builder;->setPubliclyVisibleSchema(Ljava/lang/String;Landroid/app/appsearch/PackageIdentifier;)Landroid/app/appsearch/SetSchemaRequest$Builder;

    .line 246
    .line 247
    .line 248
    add-int/lit8 v3, v3, 0x1

    .line 249
    .line 250
    goto/16 :goto_12

    .line 251
    .line 252
    :cond_fb
    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    .line 253
    .line 254
    .line 255
    move-result p1

    .line 256
    if-nez p1, :cond_112

    .line 257
    .line 258
    sget-object p1, Lcom/android/server/appsearch/appsindexer/appsearchtypes/AppFunctionStaticMetadata;->SERVICE_PROPERTY_CONFIG:Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig;

    .line 259
    .line 260
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 261
    .line 262
    const/16 v3, 0x22

    .line 263
    .line 264
    if-lt p1, v3, :cond_112

    .line 265
    .line 266
    new-array p1, v1, [Landroid/app/appsearch/AppSearchSchema;

    .line 267
    .line 268
    sget-object v3, Lcom/android/server/appsearch/appsindexer/appsearchtypes/AppFunctionStaticMetadata;->PARENT_TYPE_APPSEARCH_SCHEMA:Landroid/app/appsearch/AppSearchSchema;

    .line 269
    .line 270
    aput-object v3, p1, v2

    .line 271
    .line 272
    invoke-virtual {v0, p1}, Landroid/app/appsearch/SetSchemaRequest$Builder;->addSchemas([Landroid/app/appsearch/AppSearchSchema;)Landroid/app/appsearch/SetSchemaRequest$Builder;

    .line 273
    .line 274
    .line 275
    :cond_112
    move p1, v2

    .line 276
    :goto_113
    invoke-interface {p2}, Ljava/util/List;->size()I

    .line 277
    .line 278
    .line 279
    move-result v3

    .line 280
    if-ge p1, v3, :cond_14b

    .line 281
    .line 282
    invoke-interface {p2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 283
    .line 284
    .line 285
    move-result-object v3

    .line 286
    check-cast v3, Landroid/app/appsearch/PackageIdentifier;

    .line 287
    .line 288
    invoke-virtual {v3}, Landroid/app/appsearch/PackageIdentifier;->getPackageName()Ljava/lang/String;

    .line 289
    .line 290
    .line 291
    move-result-object v4

    .line 292
    sget-object v5, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    .line 293
    .line 294
    invoke-interface {p3, v4, v5}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 295
    .line 296
    .line 297
    move-result-object v4

    .line 298
    check-cast v4, Ljava/util/Map;

    .line 299
    .line 300
    invoke-interface {v4}, Ljava/util/Map;->isEmpty()Z

    .line 301
    .line 302
    .line 303
    move-result v4

    .line 304
    if-nez v4, :cond_132

    .line 305
    .line 306
    goto :goto_148

    .line 307
    :cond_132
    invoke-virtual {v3}, Landroid/app/appsearch/PackageIdentifier;->getPackageName()Ljava/lang/String;

    .line 308
    .line 309
    .line 310
    move-result-object v4

    .line 311
    invoke-static {v4}, Lcom/android/server/appsearch/appsindexer/appsearchtypes/AppFunctionStaticMetadata;->createAppFunctionSchemaForPackage(Ljava/lang/String;)Landroid/app/appsearch/AppSearchSchema;

    .line 312
    .line 313
    .line 314
    move-result-object v4

    .line 315
    new-array v5, v1, [Landroid/app/appsearch/AppSearchSchema;

    .line 316
    .line 317
    aput-object v4, v5, v2

    .line 318
    .line 319
    invoke-virtual {v0, v5}, Landroid/app/appsearch/SetSchemaRequest$Builder;->addSchemas([Landroid/app/appsearch/AppSearchSchema;)Landroid/app/appsearch/SetSchemaRequest$Builder;

    .line 320
    .line 321
    .line 322
    invoke-virtual {v4}, Landroid/app/appsearch/AppSearchSchema;->getSchemaType()Ljava/lang/String;

    .line 323
    .line 324
    .line 325
    move-result-object v4

    .line 326
    invoke-virtual {v0, v4, v3}, Landroid/app/appsearch/SetSchemaRequest$Builder;->setPubliclyVisibleSchema(Ljava/lang/String;Landroid/app/appsearch/PackageIdentifier;)Landroid/app/appsearch/SetSchemaRequest$Builder;

    .line 327
    .line 328
    .line 329
    :goto_148
    add-int/lit8 p1, p1, 0x1

    .line 330
    .line 331
    goto :goto_113

    .line 332
    :cond_14b
    invoke-virtual {v0}, Landroid/app/appsearch/SetSchemaRequest$Builder;->build()Landroid/app/appsearch/SetSchemaRequest;

    .line 333
    .line 334
    .line 335
    move-result-object p1

    .line 336
    new-instance v0, Landroid/app/appsearch/SetSchemaRequest$Builder;

    .line 337
    .line 338
    invoke-direct {v0, p1}, Landroid/app/appsearch/SetSchemaRequest$Builder;-><init>(Landroid/app/appsearch/SetSchemaRequest;)V

    .line 339
    .line 340
    .line 341
    move v3, v2

    .line 342
    :goto_155
    invoke-interface {p2}, Ljava/util/List;->size()I

    .line 343
    .line 344
    .line 345
    move-result v4

    .line 346
    if-ge v3, v4, :cond_19b

    .line 347
    .line 348
    invoke-interface {p2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 349
    .line 350
    .line 351
    move-result-object v4

    .line 352
    check-cast v4, Landroid/app/appsearch/PackageIdentifier;

    .line 353
    .line 354
    invoke-virtual {v4}, Landroid/app/appsearch/PackageIdentifier;->getPackageName()Ljava/lang/String;

    .line 355
    .line 356
    .line 357
    move-result-object v5

    .line 358
    sget-object v6, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    .line 359
    .line 360
    invoke-interface {p3, v5, v6}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 361
    .line 362
    .line 363
    move-result-object v5

    .line 364
    check-cast v5, Ljava/util/Map;

    .line 365
    .line 366
    invoke-interface {v5}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    .line 367
    .line 368
    .line 369
    move-result-object v5

    .line 370
    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 371
    .line 372
    .line 373
    move-result-object v5

    .line 374
    :goto_175
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    .line 375
    .line 376
    .line 377
    move-result v6

    .line 378
    if-eqz v6, :cond_198

    .line 379
    .line 380
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 381
    .line 382
    .line 383
    move-result-object v6

    .line 384
    check-cast v6, Ljava/util/Map$Entry;

    .line 385
    .line 386
    new-array v7, v1, [Landroid/app/appsearch/AppSearchSchema;

    .line 387
    .line 388
    invoke-interface {v6}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 389
    .line 390
    .line 391
    move-result-object v8

    .line 392
    check-cast v8, Landroid/app/appsearch/AppSearchSchema;

    .line 393
    .line 394
    aput-object v8, v7, v2

    .line 395
    .line 396
    invoke-virtual {v0, v7}, Landroid/app/appsearch/SetSchemaRequest$Builder;->addSchemas([Landroid/app/appsearch/AppSearchSchema;)Landroid/app/appsearch/SetSchemaRequest$Builder;

    .line 397
    .line 398
    .line 399
    invoke-interface {v6}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 400
    .line 401
    .line 402
    move-result-object v6

    .line 403
    check-cast v6, Ljava/lang/String;

    .line 404
    .line 405
    invoke-virtual {v0, v6, v4}, Landroid/app/appsearch/SetSchemaRequest$Builder;->setPubliclyVisibleSchema(Ljava/lang/String;Landroid/app/appsearch/PackageIdentifier;)Landroid/app/appsearch/SetSchemaRequest$Builder;

    .line 406
    .line 407
    .line 408
    goto :goto_175

    .line 409
    :cond_198
    add-int/lit8 v3, v3, 0x1

    .line 410
    .line 411
    goto :goto_155

    .line 412
    :cond_19b
    :try_start_19b
    iget-object v3, p0, Lcom/android/server/appsearch/appsindexer/AppSearchHelper;->mSyncAppSearchAppsDbSession:Lcom/android/server/appsearch/sync/SyncAppSearchSession;

    .line 413
    .line 414
    invoke-virtual {v0}, Landroid/app/appsearch/SetSchemaRequest$Builder;->build()Landroid/app/appsearch/SetSchemaRequest;

    .line 415
    .line 416
    .line 417
    move-result-object v0

    .line 418
    check-cast v3, Lcom/android/server/appsearch/sync/SyncAppSearchSessionImpl;

    .line 419
    .line 420
    invoke-virtual {v3, v0}, Lcom/android/server/appsearch/sync/SyncAppSearchSessionImpl;->setSchema(Landroid/app/appsearch/SetSchemaRequest;)Landroid/app/appsearch/SetSchemaResponse;
    :try_end_1a6
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_19b .. :try_end_1a6} :catch_1a7

    .line 421
    .line 422
    .line 423
    return-void

    .line 424
    :catch_1a7
    move-exception v0

    .line 425
    const-string v3, "Failed to setSchema in batch due to invalid schema."

    .line 426
    .line 427
    const-string v4, "AppSearchAppIndxrHlp"

    .line 428
    .line 429
    invoke-static {v4, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 430
    .line 431
    .line 432
    move v0, v2

    .line 433
    :goto_1b0
    invoke-interface {p2}, Ljava/util/List;->size()I

    .line 434
    .line 435
    .line 436
    move-result v3

    .line 437
    if-ge v0, v3, :cond_225

    .line 438
    .line 439
    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 440
    .line 441
    .line 442
    move-result-object v3

    .line 443
    check-cast v3, Landroid/app/appsearch/PackageIdentifier;

    .line 444
    .line 445
    invoke-virtual {v3}, Landroid/app/appsearch/PackageIdentifier;->getPackageName()Ljava/lang/String;

    .line 446
    .line 447
    .line 448
    move-result-object v5

    .line 449
    sget-object v6, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    .line 450
    .line 451
    invoke-interface {p3, v5, v6}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 452
    .line 453
    .line 454
    move-result-object v5

    .line 455
    check-cast v5, Ljava/util/Map;

    .line 456
    .line 457
    invoke-interface {v5}, Ljava/util/Map;->isEmpty()Z

    .line 458
    .line 459
    .line 460
    move-result v6

    .line 461
    if-eqz v6, :cond_1cf

    .line 462
    .line 463
    goto :goto_222

    .line 464
    :cond_1cf
    new-instance v6, Landroid/app/appsearch/SetSchemaRequest$Builder;

    .line 465
    .line 466
    invoke-direct {v6, p1}, Landroid/app/appsearch/SetSchemaRequest$Builder;-><init>(Landroid/app/appsearch/SetSchemaRequest;)V

    .line 467
    .line 468
    .line 469
    invoke-interface {v5}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    .line 470
    .line 471
    .line 472
    move-result-object v5

    .line 473
    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 474
    .line 475
    .line 476
    move-result-object v5

    .line 477
    :goto_1dc
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    .line 478
    .line 479
    .line 480
    move-result v7

    .line 481
    if-eqz v7, :cond_1ff

    .line 482
    .line 483
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 484
    .line 485
    .line 486
    move-result-object v7

    .line 487
    check-cast v7, Ljava/util/Map$Entry;

    .line 488
    .line 489
    new-array v8, v1, [Landroid/app/appsearch/AppSearchSchema;

    .line 490
    .line 491
    invoke-interface {v7}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 492
    .line 493
    .line 494
    move-result-object v9

    .line 495
    check-cast v9, Landroid/app/appsearch/AppSearchSchema;

    .line 496
    .line 497
    aput-object v9, v8, v2

    .line 498
    .line 499
    invoke-virtual {v6, v8}, Landroid/app/appsearch/SetSchemaRequest$Builder;->addSchemas([Landroid/app/appsearch/AppSearchSchema;)Landroid/app/appsearch/SetSchemaRequest$Builder;

    .line 500
    .line 501
    .line 502
    invoke-interface {v7}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 503
    .line 504
    .line 505
    move-result-object v7

    .line 506
    check-cast v7, Ljava/lang/String;

    .line 507
    .line 508
    invoke-virtual {v6, v7, v3}, Landroid/app/appsearch/SetSchemaRequest$Builder;->setPubliclyVisibleSchema(Ljava/lang/String;Landroid/app/appsearch/PackageIdentifier;)Landroid/app/appsearch/SetSchemaRequest$Builder;

    .line 509
    .line 510
    .line 511
    goto :goto_1dc

    .line 512
    :cond_1ff
    :try_start_1ff
    invoke-virtual {v6}, Landroid/app/appsearch/SetSchemaRequest$Builder;->build()Landroid/app/appsearch/SetSchemaRequest;

    .line 513
    .line 514
    .line 515
    move-result-object v5

    .line 516
    iget-object v6, p0, Lcom/android/server/appsearch/appsindexer/AppSearchHelper;->mSyncAppSearchAppsDbSession:Lcom/android/server/appsearch/sync/SyncAppSearchSession;

    .line 517
    .line 518
    check-cast v6, Lcom/android/server/appsearch/sync/SyncAppSearchSessionImpl;

    .line 519
    .line 520
    invoke-virtual {v6, v5}, Lcom/android/server/appsearch/sync/SyncAppSearchSessionImpl;->setSchema(Landroid/app/appsearch/SetSchemaRequest;)Landroid/app/appsearch/SetSchemaResponse;
    :try_end_20a
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_1ff .. :try_end_20a} :catch_20c

    .line 521
    .line 522
    .line 523
    move-object p1, v5

    .line 524
    goto :goto_222

    .line 525
    :catch_20c
    move-exception v5

    .line 526
    new-instance v6, Ljava/lang/StringBuilder;

    .line 527
    .line 528
    const-string v7, "Skipping invalid schemas for package: "

    .line 529
    .line 530
    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 531
    .line 532
    .line 533
    invoke-virtual {v3}, Landroid/app/appsearch/PackageIdentifier;->getPackageName()Ljava/lang/String;

    .line 534
    .line 535
    .line 536
    move-result-object v3

    .line 537
    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 538
    .line 539
    .line 540
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 541
    .line 542
    .line 543
    move-result-object v3

    .line 544
    invoke-static {v4, v3, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 545
    .line 546
    .line 547
    :goto_222
    add-int/lit8 v0, v0, 0x1

    .line 548
    .line 549
    goto :goto_1b0

    .line 550
    :cond_225
    return-void
.end method
