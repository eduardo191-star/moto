.class public final Lcom/android/server/appsearch/sync/SyncSearchResultsImpl;
.super Lcom/android/server/appsearch/sync/SyncAppSearchBase;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"

# interfaces
.implements Ljava/io/Closeable;


# instance fields
.field public final mSearchResults:Landroid/app/appsearch/SearchResults;


# direct methods
.method public constructor <init>(Landroid/app/appsearch/SearchResults;Ljava/util/concurrent/Executor;)V
    .registers 3

    .line 1
    invoke-direct {p0, p2}, Lcom/android/server/appsearch/sync/SyncAppSearchBase;-><init>(Ljava/util/concurrent/Executor;)V

    .line 2
    .line 3
    .line 4
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 5
    .line 6
    .line 7
    move-object p2, p1

    .line 8
    check-cast p2, Landroid/app/appsearch/SearchResults;

    .line 9
    .line 10
    iput-object p1, p0, Lcom/android/server/appsearch/sync/SyncSearchResultsImpl;->mSearchResults:Landroid/app/appsearch/SearchResults;

    .line 11
    .line 12
    return-void
.end method


# virtual methods
.method public final close()V
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/sync/SyncSearchResultsImpl;->mSearchResults:Landroid/app/appsearch/SearchResults;

    .line 2
    .line 3
    invoke-virtual {p0}, Landroid/app/appsearch/SearchResults;->close()V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public final getNextPage()Ljava/util/List;
    .registers 2

    .line 1
    new-instance v0, Lcom/android/server/appsearch/sync/SyncSearchResultsImpl$$ExternalSyntheticLambda0;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    iput-object p0, v0, Lcom/android/server/appsearch/sync/SyncSearchResultsImpl$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/appsearch/sync/SyncSearchResultsImpl;

    .line 7
    .line 8
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 9
    .line 10
    .line 11
    invoke-virtual {p0, v0}, Lcom/android/server/appsearch/sync/SyncAppSearchBase;->executeAppSearchResultOperation(Ljava/util/function/Consumer;)Ljava/lang/Object;

    .line 12
    .line 13
    .line 14
    move-result-object p0

    .line 15
    check-cast p0, Ljava/util/List;

    .line 16
    .line 17
    return-object p0
.end method
