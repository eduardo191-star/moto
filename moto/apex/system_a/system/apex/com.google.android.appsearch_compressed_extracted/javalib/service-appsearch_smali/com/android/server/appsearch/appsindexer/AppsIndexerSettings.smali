.class public final Lcom/android/server/appsearch/appsindexer/AppsIndexerSettings;
.super Lcom/android/server/appsearch/indexer/BaseSettings;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# instance fields
.field public mLastAppUpdateTimestampMillis:J

.field public mLastPartitionFingerprints:[Ljava/lang/String;

.field public mLogLines:Ljava/util/Deque;

.field public mPreviousIndexerVersionCode:I

.field public mPreviousLocaleCode:Ljava/lang/String;


# virtual methods
.method public final appendLog(Ljava/lang/String;)V
    .registers 4

    .line 1
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    const/16 v1, 0x2710

    .line 6
    .line 7
    if-le v0, v1, :cond_d

    .line 8
    .line 9
    const/4 v0, 0x0

    .line 10
    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    .line 11
    .line 12
    .line 13
    move-result-object p1

    .line 14
    :cond_d
    iget-object v0, p0, Lcom/android/server/appsearch/appsindexer/AppsIndexerSettings;->mLogLines:Ljava/util/Deque;

    .line 15
    .line 16
    check-cast v0, Ljava/util/ArrayDeque;

    .line 17
    .line 18
    invoke-virtual {v0, p1}, Ljava/util/ArrayDeque;->offerLast(Ljava/lang/Object;)Z

    .line 19
    .line 20
    .line 21
    iget-object p1, p0, Lcom/android/server/appsearch/appsindexer/AppsIndexerSettings;->mLogLines:Ljava/util/Deque;

    .line 22
    .line 23
    check-cast p1, Ljava/util/ArrayDeque;

    .line 24
    .line 25
    invoke-virtual {p1}, Ljava/util/ArrayDeque;->size()I

    .line 26
    .line 27
    .line 28
    move-result p1

    .line 29
    const/16 v0, 0xf

    .line 30
    .line 31
    if-le p1, v0, :cond_27

    .line 32
    .line 33
    iget-object p0, p0, Lcom/android/server/appsearch/appsindexer/AppsIndexerSettings;->mLogLines:Ljava/util/Deque;

    .line 34
    .line 35
    check-cast p0, Ljava/util/ArrayDeque;

    .line 36
    .line 37
    invoke-virtual {p0}, Ljava/util/ArrayDeque;->pollFirst()Ljava/lang/Object;

    .line 38
    .line 39
    .line 40
    :cond_27
    return-void
.end method

.method public final reset()V
    .registers 4

    .line 1
    const-wide/16 v0, 0x0

    .line 2
    .line 3
    iput-wide v0, p0, Lcom/android/server/appsearch/indexer/BaseSettings;->mLastUpdateTimestampMillis:J

    .line 4
    .line 5
    iput-wide v0, p0, Lcom/android/server/appsearch/indexer/BaseSettings;->mLastAttemptedUpdateTimestampMillis:J

    .line 6
    .line 7
    const/4 v2, 0x0

    .line 8
    iput v2, p0, Lcom/android/server/appsearch/indexer/BaseSettings;->mIndexerForceUpdateEmergencyCounter:I

    .line 9
    .line 10
    iput-wide v0, p0, Lcom/android/server/appsearch/appsindexer/AppsIndexerSettings;->mLastAppUpdateTimestampMillis:J

    .line 11
    .line 12
    iput v2, p0, Lcom/android/server/appsearch/appsindexer/AppsIndexerSettings;->mPreviousIndexerVersionCode:I

    .line 13
    .line 14
    const/4 v0, 0x0

    .line 15
    iput-object v0, p0, Lcom/android/server/appsearch/appsindexer/AppsIndexerSettings;->mLastPartitionFingerprints:[Ljava/lang/String;

    .line 16
    .line 17
    const-string v0, ""

    .line 18
    .line 19
    iput-object v0, p0, Lcom/android/server/appsearch/appsindexer/AppsIndexerSettings;->mPreviousLocaleCode:Ljava/lang/String;

    .line 20
    .line 21
    iget-object p0, p0, Lcom/android/server/appsearch/appsindexer/AppsIndexerSettings;->mLogLines:Ljava/util/Deque;

    .line 22
    .line 23
    invoke-interface {p0}, Ljava/util/Deque;->clear()V

    .line 24
    .line 25
    .line 26
    return-void
.end method

.method public final setLastPartitionFingerprintsSortedByPartitionName(Ljava/util/List;)V
    .registers 5

    .line 1
    check-cast p1, Ljava/util/ArrayList;

    .line 2
    .line 3
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    new-array v0, v0, [Ljava/lang/String;

    .line 8
    .line 9
    const/4 v1, 0x0

    .line 10
    :goto_9
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    .line 11
    .line 12
    .line 13
    move-result v2

    .line 14
    if-ge v1, v2, :cond_1e

    .line 15
    .line 16
    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 17
    .line 18
    .line 19
    move-result-object v2

    .line 20
    check-cast v2, Landroid/os/Build$Partition;

    .line 21
    .line 22
    invoke-virtual {v2}, Landroid/os/Build$Partition;->getFingerprint()Ljava/lang/String;

    .line 23
    .line 24
    .line 25
    move-result-object v2

    .line 26
    aput-object v2, v0, v1

    .line 27
    .line 28
    add-int/lit8 v1, v1, 0x1

    .line 29
    .line 30
    goto :goto_9

    .line 31
    :cond_1e
    iput-object v0, p0, Lcom/android/server/appsearch/appsindexer/AppsIndexerSettings;->mLastPartitionFingerprints:[Ljava/lang/String;

    .line 32
    .line 33
    return-void
.end method
