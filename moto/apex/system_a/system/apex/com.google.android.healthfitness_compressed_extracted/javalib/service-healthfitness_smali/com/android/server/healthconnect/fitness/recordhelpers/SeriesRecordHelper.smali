.class public abstract Lcom/android/server/healthconnect/fitness/recordhelpers/SeriesRecordHelper;
.super Lcom/android/server/healthconnect/fitness/recordhelpers/IntervalRecordHelper;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# virtual methods
.method public final getChildTableCreateRequests()Ljava/util/List;
    .registers 7

    .line 1
    new-instance v0, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;

    .line 2
    .line 3
    invoke-virtual {p0}, Lcom/android/server/healthconnect/fitness/recordhelpers/SeriesRecordHelper;->getSeriesDataTableName()Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object v1

    .line 7
    new-instance v2, Ljava/util/ArrayList;

    .line 8
    .line 9
    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 10
    .line 11
    .line 12
    new-instance v3, Landroid/util/Pair;

    .line 13
    .line 14
    const-string v4, "INTEGER"

    .line 15
    .line 16
    const-string v5, "parent_key"

    .line 17
    .line 18
    invoke-direct {v3, v5, v4}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 19
    .line 20
    .line 21
    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 22
    .line 23
    .line 24
    invoke-virtual {p0}, Lcom/android/server/healthconnect/fitness/recordhelpers/SeriesRecordHelper;->getSeriesRecordColumnInfo()Ljava/util/List;

    .line 25
    .line 26
    .line 27
    move-result-object v3

    .line 28
    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 29
    .line 30
    .line 31
    invoke-direct {v0, v1, v2}, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;-><init>(Ljava/lang/String;Ljava/util/List;)V

    .line 32
    .line 33
    .line 34
    invoke-virtual {p0}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->getMainTableName()Ljava/lang/String;

    .line 35
    .line 36
    .line 37
    move-result-object p0

    .line 38
    invoke-static {v5}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    .line 39
    .line 40
    .line 41
    move-result-object v1

    .line 42
    const-string v2, "row_id"

    .line 43
    .line 44
    invoke-static {v2}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    .line 45
    .line 46
    .line 47
    move-result-object v2

    .line 48
    invoke-virtual {v0, p0, v1, v2}, Lcom/android/server/healthconnect/storage/request/CreateTableRequest;->addForeignKey(Ljava/lang/String;Ljava/util/List;Ljava/util/List;)V

    .line 49
    .line 50
    .line 51
    invoke-static {v0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    .line 52
    .line 53
    .line 54
    move-result-object p0

    .line 55
    return-object p0
.end method

.method public final getChildTableUpsertRequests(Landroid/health/connect/internal/datatypes/RecordInternal;)Ljava/util/List;
    .registers 4

    .line 1
    check-cast p1, Landroid/health/connect/internal/datatypes/SeriesRecordInternal;

    .line 2
    .line 3
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/SeriesRecordInternal;->getSamples()Ljava/util/Set;

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    invoke-interface {p1}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    .line 8
    .line 9
    .line 10
    move-result-object p1

    .line 11
    invoke-interface {p1}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    .line 12
    .line 13
    .line 14
    move-result-object p1

    .line 15
    new-instance v0, Ljava/util/ArrayList;

    .line 16
    .line 17
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 18
    .line 19
    .line 20
    move-result v1

    .line 21
    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 22
    .line 23
    .line 24
    new-instance v1, Lcom/android/server/healthconnect/fitness/recordhelpers/SeriesRecordHelper$$ExternalSyntheticLambda0;

    .line 25
    .line 26
    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    .line 27
    .line 28
    .line 29
    iput-object p0, v1, Lcom/android/server/healthconnect/fitness/recordhelpers/SeriesRecordHelper$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/healthconnect/fitness/recordhelpers/SeriesRecordHelper;

    .line 30
    .line 31
    iput-object v0, v1, Lcom/android/server/healthconnect/fitness/recordhelpers/SeriesRecordHelper$$ExternalSyntheticLambda0;->f$1:Ljava/util/List;

    .line 32
    .line 33
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 34
    .line 35
    .line 36
    invoke-interface {p1, v1}, Ljava/util/List;->forEach(Ljava/util/function/Consumer;)V

    .line 37
    .line 38
    .line 39
    return-object v0
.end method

.method public getIntervalRecordColumnInfo()Ljava/util/List;
    .registers 1

    .line 1
    sget-object p0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    .line 2
    .line 3
    return-object p0
.end method

.method public final getJoinForReadRequest()Lcom/android/server/healthconnect/storage/utils/SqlJoin;
    .registers 5

    .line 1
    new-instance v0, Lcom/android/server/healthconnect/storage/utils/SqlJoin;

    .line 2
    .line 3
    invoke-virtual {p0}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->getMainTableName()Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object v1

    .line 7
    invoke-virtual {p0}, Lcom/android/server/healthconnect/fitness/recordhelpers/SeriesRecordHelper;->getSeriesDataTableName()Ljava/lang/String;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    const-string v2, "row_id"

    .line 12
    .line 13
    const-string v3, "parent_key"

    .line 14
    .line 15
    invoke-direct {v0, v1, p0, v2, v3}, Lcom/android/server/healthconnect/storage/utils/SqlJoin;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 16
    .line 17
    .line 18
    return-object v0
.end method

.method public final getSampleTimestampsColumnName()Ljava/lang/String;
    .registers 1

    .line 1
    const-string p0, "epoch_millis"

    .line 2
    .line 3
    return-object p0
.end method

.method public abstract getSeriesDataTableName()Ljava/lang/String;
.end method

.method public abstract getSeriesRecordColumnInfo()Ljava/util/List;
.end method

.method public abstract populateSampleTo(Landroid/content/ContentValues;Landroid/health/connect/internal/datatypes/SeriesRecordInternal$Sample;)V
.end method

.method public bridge synthetic populateSpecificContentValues(Landroid/content/ContentValues;Landroid/health/connect/internal/datatypes/IntervalRecordInternal;)V
    .registers 3

    .line 1
    check-cast p2, Landroid/health/connect/internal/datatypes/SeriesRecordInternal;

    .line 2
    .line 3
    invoke-virtual {p0, p1, p2}, Lcom/android/server/healthconnect/fitness/recordhelpers/SeriesRecordHelper;->populateSpecificContentValues(Landroid/content/ContentValues;Landroid/health/connect/internal/datatypes/SeriesRecordInternal;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public populateSpecificContentValues(Landroid/content/ContentValues;Landroid/health/connect/internal/datatypes/SeriesRecordInternal;)V
    .registers 3

    .line 7
    return-void
.end method

.method public final populateSpecificRecordValue(Landroid/database/Cursor;)Landroid/health/connect/internal/datatypes/IntervalRecordInternal;
    .registers 2

    .line 1
    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/fitness/recordhelpers/SeriesRecordHelper;->populateSpecificValues(Landroid/database/Cursor;)Landroid/health/connect/internal/datatypes/SeriesRecordInternal;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public abstract populateSpecificValues(Landroid/database/Cursor;)Landroid/health/connect/internal/datatypes/SeriesRecordInternal;
.end method
