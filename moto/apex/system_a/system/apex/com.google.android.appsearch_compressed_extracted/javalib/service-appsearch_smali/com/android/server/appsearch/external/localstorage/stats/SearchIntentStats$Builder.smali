.class public final Lcom/android/server/appsearch/external/localstorage/stats/SearchIntentStats$Builder;
.super Landroid/app/appsearch/stats/BaseStats$Builder;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# instance fields
.field public mBuilt:Z

.field public mClicksStats:Ljava/util/List;

.field public mCurrQuery:Ljava/lang/String;

.field public mDatabase:Ljava/lang/String;

.field public mNumResultsFetched:I

.field public mPackageName:Ljava/lang/String;

.field public mPrevQuery:Ljava/lang/String;

.field public mQueryCorrectionType:I

.field public mTimestampMillis:J


# virtual methods
.method public final build()Landroid/app/appsearch/stats/BaseStats;
    .registers 2

    .line 1
    const/4 v0, 0x1

    .line 2
    iput-boolean v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/SearchIntentStats$Builder;->mBuilt:Z

    .line 3
    .line 4
    new-instance v0, Lcom/android/server/appsearch/external/localstorage/stats/SearchIntentStats;

    .line 5
    .line 6
    invoke-direct {v0, p0}, Lcom/android/server/appsearch/external/localstorage/stats/SearchIntentStats;-><init>(Lcom/android/server/appsearch/external/localstorage/stats/SearchIntentStats$Builder;)V

    .line 7
    .line 8
    .line 9
    return-object v0
.end method

.method public final resetIfBuilt()V
    .registers 3

    .line 1
    iget-boolean v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/SearchIntentStats$Builder;->mBuilt:Z

    .line 2
    .line 3
    if-eqz v0, :cond_10

    .line 4
    .line 5
    new-instance v0, Ljava/util/ArrayList;

    .line 6
    .line 7
    iget-object v1, p0, Lcom/android/server/appsearch/external/localstorage/stats/SearchIntentStats$Builder;->mClicksStats:Ljava/util/List;

    .line 8
    .line 9
    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 10
    .line 11
    .line 12
    iput-object v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/SearchIntentStats$Builder;->mClicksStats:Ljava/util/List;

    .line 13
    .line 14
    const/4 v0, 0x0

    .line 15
    iput-boolean v0, p0, Lcom/android/server/appsearch/external/localstorage/stats/SearchIntentStats$Builder;->mBuilt:Z

    .line 16
    .line 17
    :cond_10
    return-void
.end method
