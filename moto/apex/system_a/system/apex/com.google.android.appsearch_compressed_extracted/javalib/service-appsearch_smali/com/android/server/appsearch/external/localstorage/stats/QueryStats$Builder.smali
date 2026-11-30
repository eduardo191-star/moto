.class public final Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;
.super Landroid/app/appsearch/stats/BaseStats$Builder;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# instance fields
.field public mAclCheckLatencyMillis:I

.field public mAdditionalPageCount:I

.field public mAdditionalPageRetrievalLatencyMillis:I

.field public mChildSearchStats:Lcom/android/server/appsearch/external/localstorage/stats/SearchStats;

.field public mDatabase:Ljava/lang/String;

.field public mFirstNativeCallLatencyMillis:I

.field public mJavaToNativeJniLatencyMillis:I

.field public mJoinType:I

.field public mLiteIndexHitBufferByteSize:J

.field public mLiteIndexHitBufferUnsortedByteSize:J

.field public mNativeDocumentRetrievingLatencyMillis:I

.field public mNativeIsFirstPage:Z

.field public mNativeJoinLatencyMillis:I

.field public mNativeLatencyMillis:I

.field public mNativeLockAcquisitionLatencyMillis:I

.field public mNativeNumJoinedResultsCurrentPage:I

.field public mNativeNumResultsReturnedCurrentPage:I

.field public mNativeNumResultsWithSnippets:I

.field public mNativeRankingLatencyMillis:I

.field public mNativeRequestedPageSize:I

.field public mNativeToJavaJniLatencyMillis:I

.field public mNumResultStatesEvicted:I

.field public mNumResultsReturnedAdditionalPages:I

.field public final mPackageName:Ljava/lang/String;

.field public mPageTokenType:I

.field public mParentSearchStats:Lcom/android/server/appsearch/external/localstorage/stats/SearchStats;

.field public mRewriteSearchResultLatencyMillis:I

.field public mRewriteSearchSpecLatencyMillis:I

.field public mSearchSourceLogTag:Ljava/lang/String;

.field public mStatusCode:I

.field public mTotalLatencyMillis:I

.field public final mVisibilityScope:I


# direct methods
.method public constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 1
    invoke-direct {p0}, Landroid/app/appsearch/stats/BaseStats$Builder;-><init>()V

    .line 2
    .line 3
    .line 4
    iput p2, p0, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;->mVisibilityScope:I

    .line 5
    .line 6
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 7
    .line 8
    .line 9
    iput-object p1, p0, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;->mPackageName:Ljava/lang/String;

    .line 10
    .line 11
    return-void
.end method


# virtual methods
.method public final bridge synthetic build()Landroid/app/appsearch/stats/BaseStats;
    .registers 1

    .line 29
    invoke-virtual {p0}, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;->build()Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;

    move-result-object p0

    return-object p0
.end method

.method public final build()Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;
    .registers 3

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;->mDatabase:Ljava/lang/String;

    .line 2
    .line 3
    if-nez v0, :cond_16

    .line 4
    .line 5
    iget v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;->mVisibilityScope:I

    .line 6
    .line 7
    const/4 v1, 0x1

    .line 8
    if-eq v0, v1, :cond_a

    .line 9
    .line 10
    goto :goto_b

    .line 11
    :cond_a
    const/4 v1, 0x0

    .line 12
    :goto_b
    if-eqz v1, :cond_e

    .line 13
    .line 14
    goto :goto_16

    .line 15
    :cond_e
    new-instance p0, Ljava/lang/IllegalStateException;

    .line 16
    .line 17
    const-string v0, "database can not be null if visibilityScope is local."

    .line 18
    .line 19
    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 20
    .line 21
    .line 22
    throw p0

    .line 23
    :cond_16
    :goto_16
    new-instance v0, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;

    .line 24
    .line 25
    invoke-direct {v0, p0}, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;-><init>(Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;)V

    .line 26
    .line 27
    .line 28
    return-object v0
.end method
