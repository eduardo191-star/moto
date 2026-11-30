.class public Landroid/app/appsearch/SearchResults;
.super Ljava/lang/Object;
.source "go/retraceme 2c0e925127424c327c5e66453ea14f87f51a1081b8a399fcea94e473f4e168c1"

# interfaces
.implements Ljava/io/Closeable;


# static fields
.field private static final blacklist TAG:Ljava/lang/String; = "SearchResults"


# instance fields
.field private final blacklist mAttributionSource:Landroid/app/appsearch/aidl/AppSearchAttributionSource;

.field private final blacklist mDatabaseName:Ljava/lang/String;

.field private blacklist mIsClosed:Z

.field private blacklist mIsFirstLoad:Z

.field private final blacklist mIsForEnterprise:Z

.field private blacklist mNextPageToken:J

.field private final blacklist mQueryExpression:Ljava/lang/String;

.field private final blacklist mSearchSpec:Landroid/app/appsearch/SearchSpec;

.field private final blacklist mService:Landroid/app/appsearch/aidl/IAppSearchManager;

.field private final blacklist mUserHandle:Landroid/os/UserHandle;


# direct methods
.method static bridge synthetic blacklist -$$Nest$minvokeCallback(Landroid/app/appsearch/SearchResults;Landroid/app/appsearch/AppSearchResult;Ljava/util/function/Consumer;)V
    .registers 3

    .line 1
    invoke-direct {p0, p1, p2}, Landroid/app/appsearch/SearchResults;->invokeCallback(Landroid/app/appsearch/AppSearchResult;Ljava/util/function/Consumer;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method constructor blacklist <init>(Landroid/app/appsearch/aidl/IAppSearchManager;Landroid/app/appsearch/aidl/AppSearchAttributionSource;Ljava/lang/String;Ljava/lang/String;Landroid/app/appsearch/SearchSpec;Landroid/os/UserHandle;Z)V
    .registers 9

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const/4 v0, 0x1

    .line 5
    iput-boolean v0, p0, Landroid/app/appsearch/SearchResults;->mIsFirstLoad:Z

    .line 6
    .line 7
    const/4 v0, 0x0

    .line 8
    iput-boolean v0, p0, Landroid/app/appsearch/SearchResults;->mIsClosed:Z

    .line 9
    .line 10
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 11
    .line 12
    .line 13
    check-cast p1, Landroid/app/appsearch/aidl/IAppSearchManager;

    .line 14
    .line 15
    iput-object p1, p0, Landroid/app/appsearch/SearchResults;->mService:Landroid/app/appsearch/aidl/IAppSearchManager;

    .line 16
    .line 17
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 18
    .line 19
    .line 20
    move-object p1, p2

    .line 21
    check-cast p1, Landroid/app/appsearch/aidl/AppSearchAttributionSource;

    .line 22
    .line 23
    iput-object p2, p0, Landroid/app/appsearch/SearchResults;->mAttributionSource:Landroid/app/appsearch/aidl/AppSearchAttributionSource;

    .line 24
    .line 25
    iput-object p3, p0, Landroid/app/appsearch/SearchResults;->mDatabaseName:Ljava/lang/String;

    .line 26
    .line 27
    invoke-static {p4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    iput-object p4, p0, Landroid/app/appsearch/SearchResults;->mQueryExpression:Ljava/lang/String;

    .line 31
    .line 32
    invoke-static {p5}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 33
    .line 34
    .line 35
    move-object p1, p5

    .line 36
    check-cast p1, Landroid/app/appsearch/SearchSpec;

    .line 37
    .line 38
    iput-object p5, p0, Landroid/app/appsearch/SearchResults;->mSearchSpec:Landroid/app/appsearch/SearchSpec;

    .line 39
    .line 40
    invoke-static {p6}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 41
    .line 42
    .line 43
    move-object p1, p6

    .line 44
    check-cast p1, Landroid/os/UserHandle;

    .line 45
    .line 46
    iput-object p6, p0, Landroid/app/appsearch/SearchResults;->mUserHandle:Landroid/os/UserHandle;

    .line 47
    .line 48
    iput-boolean p7, p0, Landroid/app/appsearch/SearchResults;->mIsForEnterprise:Z

    .line 49
    .line 50
    return-void
.end method

.method private blacklist invokeCallback(Landroid/app/appsearch/AppSearchResult;Ljava/util/function/Consumer;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/appsearch/AppSearchResult<",
            "Landroid/app/appsearch/SearchResultPage;",
            ">;",
            "Ljava/util/function/Consumer<",
            "Landroid/app/appsearch/AppSearchResult<",
            "Ljava/util/List<",
            "Landroid/app/appsearch/SearchResult;",
            ">;>;>;)V"
        }
    .end annotation

    .line 1
    invoke-virtual {p1}, Landroid/app/appsearch/AppSearchResult;->isSuccess()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-eqz v0, :cond_2d

    .line 6
    .line 7
    :try_start_6
    invoke-virtual {p1}, Landroid/app/appsearch/AppSearchResult;->getResultValue()Ljava/lang/Object;

    .line 8
    .line 9
    .line 10
    move-result-object p1

    .line 11
    check-cast p1, Landroid/app/appsearch/SearchResultPage;

    .line 12
    .line 13
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 14
    .line 15
    .line 16
    move-object v0, p1

    .line 17
    check-cast v0, Landroid/app/appsearch/SearchResultPage;

    .line 18
    .line 19
    invoke-virtual {p1}, Landroid/app/appsearch/SearchResultPage;->getNextPageToken()J

    .line 20
    .line 21
    .line 22
    move-result-wide v0

    .line 23
    iput-wide v0, p0, Landroid/app/appsearch/SearchResults;->mNextPageToken:J

    .line 24
    .line 25
    invoke-virtual {p1}, Landroid/app/appsearch/SearchResultPage;->getResults()Ljava/util/List;

    .line 26
    .line 27
    .line 28
    move-result-object p0

    .line 29
    invoke-static {p0}, Landroid/app/appsearch/AppSearchResult;->newSuccessfulResult(Ljava/lang/Object;)Landroid/app/appsearch/AppSearchResult;

    .line 30
    .line 31
    .line 32
    move-result-object p0

    .line 33
    invoke-interface {p2, p0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V
    :try_end_23
    .catch Ljava/lang/RuntimeException; {:try_start_6 .. :try_end_23} :catch_24

    .line 34
    .line 35
    .line 36
    return-void

    .line 37
    :catch_24
    move-exception p0

    .line 38
    invoke-static {p0}, Landroid/app/appsearch/AppSearchResult;->throwableToFailedResult(Ljava/lang/Throwable;)Landroid/app/appsearch/AppSearchResult;

    .line 39
    .line 40
    .line 41
    move-result-object p0

    .line 42
    invoke-interface {p2, p0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 43
    .line 44
    .line 45
    return-void

    .line 46
    :cond_2d
    invoke-static {p1}, Landroid/app/appsearch/AppSearchResult;->newFailedResult(Landroid/app/appsearch/AppSearchResult;)Landroid/app/appsearch/AppSearchResult;

    .line 47
    .line 48
    .line 49
    move-result-object p0

    .line 50
    invoke-interface {p2, p0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 51
    .line 52
    .line 53
    return-void
.end method

.method private blacklist wrapCallback(Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)Landroid/app/appsearch/aidl/AppSearchResultCallback;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/Executor;",
            "Ljava/util/function/Consumer<",
            "Landroid/app/appsearch/AppSearchResult<",
            "Ljava/util/List<",
            "Landroid/app/appsearch/SearchResult;",
            ">;>;>;)",
            "Landroid/app/appsearch/aidl/AppSearchResultCallback<",
            "Landroid/app/appsearch/SearchResultPage;",
            ">;"
        }
    .end annotation

    .line 1
    new-instance v0, Landroid/app/appsearch/SearchResults$1;

    .line 2
    .line 3
    invoke-direct {v0, p0, p1, p2}, Landroid/app/appsearch/SearchResults$1;-><init>(Landroid/app/appsearch/SearchResults;Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V

    .line 4
    .line 5
    .line 6
    return-object v0
.end method


# virtual methods
.method public whitelist test-api close()V
    .registers 11

    .line 1
    iget-boolean v0, p0, Landroid/app/appsearch/SearchResults;->mIsClosed:Z

    .line 2
    .line 3
    if-nez v0, :cond_32

    .line 4
    .line 5
    iget-wide v0, p0, Landroid/app/appsearch/SearchResults;->mNextPageToken:J

    .line 6
    .line 7
    const-wide/16 v2, 0x0

    .line 8
    .line 9
    cmp-long v0, v0, v2

    .line 10
    .line 11
    const/4 v1, 0x1

    .line 12
    if-nez v0, :cond_10

    .line 13
    .line 14
    iput-boolean v1, p0, Landroid/app/appsearch/SearchResults;->mIsClosed:Z

    .line 15
    .line 16
    return-void

    .line 17
    :cond_10
    :try_start_10
    iget-object v0, p0, Landroid/app/appsearch/SearchResults;->mService:Landroid/app/appsearch/aidl/IAppSearchManager;

    .line 18
    .line 19
    new-instance v2, Landroid/app/appsearch/aidl/InvalidateNextPageTokenAidlRequest;

    .line 20
    .line 21
    iget-object v3, p0, Landroid/app/appsearch/SearchResults;->mAttributionSource:Landroid/app/appsearch/aidl/AppSearchAttributionSource;

    .line 22
    .line 23
    iget-wide v4, p0, Landroid/app/appsearch/SearchResults;->mNextPageToken:J

    .line 24
    .line 25
    iget-object v6, p0, Landroid/app/appsearch/SearchResults;->mUserHandle:Landroid/os/UserHandle;

    .line 26
    .line 27
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 28
    .line 29
    .line 30
    move-result-wide v7

    .line 31
    iget-boolean v9, p0, Landroid/app/appsearch/SearchResults;->mIsForEnterprise:Z

    .line 32
    .line 33
    invoke-direct/range {v2 .. v9}, Landroid/app/appsearch/aidl/InvalidateNextPageTokenAidlRequest;-><init>(Landroid/app/appsearch/aidl/AppSearchAttributionSource;JLandroid/os/UserHandle;JZ)V

    .line 34
    .line 35
    .line 36
    invoke-interface {v0, v2}, Landroid/app/appsearch/aidl/IAppSearchManager;->invalidateNextPageToken(Landroid/app/appsearch/aidl/InvalidateNextPageTokenAidlRequest;)V

    .line 37
    .line 38
    .line 39
    iput-boolean v1, p0, Landroid/app/appsearch/SearchResults;->mIsClosed:Z
    :try_end_28
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_28} :catch_29

    .line 40
    .line 41
    return-void

    .line 42
    :catch_29
    move-exception v0

    .line 43
    move-object p0, v0

    .line 44
    const-string v0, "SearchResults"

    .line 45
    .line 46
    const-string v1, "Unable to close the SearchResults"

    .line 47
    .line 48
    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 49
    .line 50
    .line 51
    :cond_32
    return-void
.end method

.method public whitelist getNextPage(Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V
    .registers 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/Executor;",
            "Ljava/util/function/Consumer<",
            "Landroid/app/appsearch/AppSearchResult<",
            "Ljava/util/List<",
            "Landroid/app/appsearch/SearchResult;",
            ">;>;>;)V"
        }
    .end annotation

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 5
    .line 6
    .line 7
    iget-boolean v0, p0, Landroid/app/appsearch/SearchResults;->mIsClosed:Z

    .line 8
    .line 9
    const/4 v1, 0x1

    .line 10
    xor-int/2addr v0, v1

    .line 11
    const-string v2, "SearchResults has already been closed"

    .line 12
    .line 13
    invoke-static {v0, v2}, Landroid/app/appsearch/internal/util/Preconditions;->checkState(ZLjava/lang/String;)V

    .line 14
    .line 15
    .line 16
    :try_start_f
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 17
    .line 18
    .line 19
    move-result-wide v8

    .line 20
    iget-boolean v0, p0, Landroid/app/appsearch/SearchResults;->mIsFirstLoad:Z

    .line 21
    .line 22
    const/4 v2, 0x0

    .line 23
    if-eqz v0, :cond_4f

    .line 24
    .line 25
    iput-boolean v2, p0, Landroid/app/appsearch/SearchResults;->mIsFirstLoad:Z

    .line 26
    .line 27
    iget-object v0, p0, Landroid/app/appsearch/SearchResults;->mDatabaseName:Ljava/lang/String;
    :try_end_1c
    .catch Landroid/os/RemoteException; {:try_start_f .. :try_end_1c} :catch_93

    .line 28
    .line 29
    iget-object v1, p0, Landroid/app/appsearch/SearchResults;->mService:Landroid/app/appsearch/aidl/IAppSearchManager;

    .line 30
    .line 31
    if-nez v0, :cond_37

    .line 32
    .line 33
    :try_start_20
    new-instance v3, Landroid/app/appsearch/aidl/GlobalSearchAidlRequest;

    .line 34
    .line 35
    iget-object v4, p0, Landroid/app/appsearch/SearchResults;->mAttributionSource:Landroid/app/appsearch/aidl/AppSearchAttributionSource;

    .line 36
    .line 37
    iget-object v5, p0, Landroid/app/appsearch/SearchResults;->mQueryExpression:Ljava/lang/String;

    .line 38
    .line 39
    iget-object v6, p0, Landroid/app/appsearch/SearchResults;->mSearchSpec:Landroid/app/appsearch/SearchSpec;

    .line 40
    .line 41
    iget-object v7, p0, Landroid/app/appsearch/SearchResults;->mUserHandle:Landroid/os/UserHandle;

    .line 42
    .line 43
    iget-boolean v10, p0, Landroid/app/appsearch/SearchResults;->mIsForEnterprise:Z

    .line 44
    .line 45
    invoke-direct/range {v3 .. v10}, Landroid/app/appsearch/aidl/GlobalSearchAidlRequest;-><init>(Landroid/app/appsearch/aidl/AppSearchAttributionSource;Ljava/lang/String;Landroid/app/appsearch/SearchSpec;Landroid/os/UserHandle;JZ)V

    .line 46
    .line 47
    .line 48
    invoke-direct {p0, p1, p2}, Landroid/app/appsearch/SearchResults;->wrapCallback(Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)Landroid/app/appsearch/aidl/AppSearchResultCallback;

    .line 49
    .line 50
    .line 51
    move-result-object p0

    .line 52
    invoke-interface {v1, v3, p0}, Landroid/app/appsearch/aidl/IAppSearchManager;->globalSearch(Landroid/app/appsearch/aidl/GlobalSearchAidlRequest;Landroid/app/appsearch/aidl/IAppSearchResultCallback;)V

    .line 53
    .line 54
    .line 55
    return-void

    .line 56
    :cond_37
    new-instance v3, Landroid/app/appsearch/aidl/SearchAidlRequest;

    .line 57
    .line 58
    iget-object v4, p0, Landroid/app/appsearch/SearchResults;->mAttributionSource:Landroid/app/appsearch/aidl/AppSearchAttributionSource;

    .line 59
    .line 60
    iget-object v5, p0, Landroid/app/appsearch/SearchResults;->mDatabaseName:Ljava/lang/String;

    .line 61
    .line 62
    iget-object v6, p0, Landroid/app/appsearch/SearchResults;->mQueryExpression:Ljava/lang/String;

    .line 63
    .line 64
    iget-object v7, p0, Landroid/app/appsearch/SearchResults;->mSearchSpec:Landroid/app/appsearch/SearchSpec;

    .line 65
    .line 66
    move-wide v9, v8

    .line 67
    iget-object v8, p0, Landroid/app/appsearch/SearchResults;->mUserHandle:Landroid/os/UserHandle;

    .line 68
    .line 69
    invoke-direct/range {v3 .. v10}, Landroid/app/appsearch/aidl/SearchAidlRequest;-><init>(Landroid/app/appsearch/aidl/AppSearchAttributionSource;Ljava/lang/String;Ljava/lang/String;Landroid/app/appsearch/SearchSpec;Landroid/os/UserHandle;J)V

    .line 70
    .line 71
    .line 72
    invoke-direct {p0, p1, p2}, Landroid/app/appsearch/SearchResults;->wrapCallback(Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)Landroid/app/appsearch/aidl/AppSearchResultCallback;

    .line 73
    .line 74
    .line 75
    move-result-object p0

    .line 76
    invoke-interface {v1, v3, p0}, Landroid/app/appsearch/aidl/IAppSearchManager;->search(Landroid/app/appsearch/aidl/SearchAidlRequest;Landroid/app/appsearch/aidl/IAppSearchResultCallback;)V

    .line 77
    .line 78
    .line 79
    return-void

    .line 80
    :cond_4f
    iget-wide v3, p0, Landroid/app/appsearch/SearchResults;->mNextPageToken:J

    .line 81
    .line 82
    const-wide/16 v5, 0x0

    .line 83
    .line 84
    cmp-long v0, v3, v5

    .line 85
    .line 86
    if-nez v0, :cond_64

    .line 87
    .line 88
    new-instance p1, Landroid/app/appsearch/SearchResultPage;

    .line 89
    .line 90
    invoke-direct {p1}, Landroid/app/appsearch/SearchResultPage;-><init>()V

    .line 91
    .line 92
    .line 93
    invoke-static {p1}, Landroid/app/appsearch/AppSearchResult;->newSuccessfulResult(Ljava/lang/Object;)Landroid/app/appsearch/AppSearchResult;

    .line 94
    .line 95
    .line 96
    move-result-object p1

    .line 97
    invoke-direct {p0, p1, p2}, Landroid/app/appsearch/SearchResults;->invokeCallback(Landroid/app/appsearch/AppSearchResult;Ljava/util/function/Consumer;)V

    .line 98
    .line 99
    .line 100
    return-void

    .line 101
    :cond_64
    iget-object v0, p0, Landroid/app/appsearch/SearchResults;->mSearchSpec:Landroid/app/appsearch/SearchSpec;

    .line 102
    .line 103
    invoke-virtual {v0}, Landroid/app/appsearch/SearchSpec;->getJoinSpec()Landroid/app/appsearch/JoinSpec;

    .line 104
    .line 105
    .line 106
    move-result-object v0

    .line 107
    if-eqz v0, :cond_77

    .line 108
    .line 109
    invoke-virtual {v0}, Landroid/app/appsearch/JoinSpec;->getChildPropertyExpression()Ljava/lang/String;

    .line 110
    .line 111
    .line 112
    move-result-object v0

    .line 113
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    .line 114
    .line 115
    .line 116
    move-result v0

    .line 117
    if-nez v0, :cond_77

    .line 118
    .line 119
    goto :goto_78

    .line 120
    :cond_77
    move v1, v2

    .line 121
    :goto_78
    iget-object v0, p0, Landroid/app/appsearch/SearchResults;->mService:Landroid/app/appsearch/aidl/IAppSearchManager;

    .line 122
    .line 123
    new-instance v3, Landroid/app/appsearch/aidl/GetNextPageAidlRequest;

    .line 124
    .line 125
    iget-object v4, p0, Landroid/app/appsearch/SearchResults;->mAttributionSource:Landroid/app/appsearch/aidl/AppSearchAttributionSource;

    .line 126
    .line 127
    iget-object v5, p0, Landroid/app/appsearch/SearchResults;->mDatabaseName:Ljava/lang/String;

    .line 128
    .line 129
    iget-wide v6, p0, Landroid/app/appsearch/SearchResults;->mNextPageToken:J

    .line 130
    .line 131
    move-wide v10, v8

    .line 132
    iget-object v9, p0, Landroid/app/appsearch/SearchResults;->mUserHandle:Landroid/os/UserHandle;

    .line 133
    .line 134
    iget-boolean v12, p0, Landroid/app/appsearch/SearchResults;->mIsForEnterprise:Z

    .line 135
    .line 136
    move v8, v1

    .line 137
    invoke-direct/range {v3 .. v12}, Landroid/app/appsearch/aidl/GetNextPageAidlRequest;-><init>(Landroid/app/appsearch/aidl/AppSearchAttributionSource;Ljava/lang/String;JILandroid/os/UserHandle;JZ)V

    .line 138
    .line 139
    .line 140
    invoke-direct {p0, p1, p2}, Landroid/app/appsearch/SearchResults;->wrapCallback(Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)Landroid/app/appsearch/aidl/AppSearchResultCallback;

    .line 141
    .line 142
    .line 143
    move-result-object p0

    .line 144
    invoke-interface {v0, v3, p0}, Landroid/app/appsearch/aidl/IAppSearchManager;->getNextPage(Landroid/app/appsearch/aidl/GetNextPageAidlRequest;Landroid/app/appsearch/aidl/IAppSearchResultCallback;)V
    :try_end_92
    .catch Landroid/os/RemoteException; {:try_start_20 .. :try_end_92} :catch_93

    .line 145
    .line 146
    .line 147
    return-void

    .line 148
    :catch_93
    move-exception v0

    .line 149
    move-object p0, v0

    .line 150
    invoke-static {p0}, Landroid/app/appsearch/util/ExceptionUtil;->handleRemoteException(Landroid/os/RemoteException;)V

    .line 151
    .line 152
    .line 153
    return-void
.end method
