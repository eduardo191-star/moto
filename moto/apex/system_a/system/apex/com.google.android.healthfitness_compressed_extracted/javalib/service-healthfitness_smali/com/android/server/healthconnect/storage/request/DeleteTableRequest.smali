.class public final Lcom/android/server/healthconnect/storage/request/DeleteTableRequest;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# instance fields
.field public mEndTime:J

.field public final mExtraWhereClauses:Lcom/android/server/healthconnect/storage/utils/WhereClauses;

.field public mIdColumnName:Ljava/lang/String;

.field public mIds:Ljava/util/List;

.field public mPackageColumnName:Ljava/lang/String;

.field public mPackageFilters:Ljava/util/List;

.field public mStartTime:J

.field public final mTableName:Ljava/lang/String;

.field public mTimeColumnName:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 4

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const-wide/16 v0, -0x1

    .line 5
    .line 6
    iput-wide v0, p0, Lcom/android/server/healthconnect/storage/request/DeleteTableRequest;->mStartTime:J

    .line 7
    .line 8
    iput-wide v0, p0, Lcom/android/server/healthconnect/storage/request/DeleteTableRequest;->mEndTime:J

    .line 9
    .line 10
    new-instance v0, Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 11
    .line 12
    sget-object v1, Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;->AND:Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;

    .line 13
    .line 14
    invoke-direct {v0, v1}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;-><init>(Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;)V

    .line 15
    .line 16
    .line 17
    iput-object v0, p0, Lcom/android/server/healthconnect/storage/request/DeleteTableRequest;->mExtraWhereClauses:Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 18
    .line 19
    iput-object p1, p0, Lcom/android/server/healthconnect/storage/request/DeleteTableRequest;->mTableName:Ljava/lang/String;

    .line 20
    .line 21
    return-void
.end method


# virtual methods
.method public final getDeleteCommand()Ljava/lang/String;
    .registers 3

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    const-string v1, "DELETE FROM "

    .line 4
    .line 5
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    iget-object v1, p0, Lcom/android/server/healthconnect/storage/request/DeleteTableRequest;->mTableName:Ljava/lang/String;

    .line 9
    .line 10
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 11
    .line 12
    .line 13
    invoke-virtual {p0}, Lcom/android/server/healthconnect/storage/request/DeleteTableRequest;->getWhereCommand()Ljava/lang/String;

    .line 14
    .line 15
    .line 16
    move-result-object p0

    .line 17
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 18
    .line 19
    .line 20
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 21
    .line 22
    .line 23
    move-result-object p0

    .line 24
    return-object p0
.end method

.method public final getWhereCommand()Ljava/lang/String;
    .registers 7

    .line 1
    new-instance v0, Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 2
    .line 3
    sget-object v1, Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;->AND:Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;

    .line 4
    .line 5
    invoke-direct {v0, v1}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;-><init>(Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;)V

    .line 6
    .line 7
    .line 8
    iget-object v1, p0, Lcom/android/server/healthconnect/storage/request/DeleteTableRequest;->mExtraWhereClauses:Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 9
    .line 10
    filled-new-array {v1}, [Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 11
    .line 12
    .line 13
    move-result-object v1

    .line 14
    invoke-virtual {v0, v1}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;->addNestedWhereClauses([Lcom/android/server/healthconnect/storage/utils/WhereClauses;)V

    .line 15
    .line 16
    .line 17
    iget-object v1, p0, Lcom/android/server/healthconnect/storage/request/DeleteTableRequest;->mPackageColumnName:Ljava/lang/String;

    .line 18
    .line 19
    iget-object v2, p0, Lcom/android/server/healthconnect/storage/request/DeleteTableRequest;->mPackageFilters:Ljava/util/List;

    .line 20
    .line 21
    invoke-virtual {v0, v1, v2}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;->addWhereInLongsClause(Ljava/lang/String;Ljava/util/Collection;)V

    .line 22
    .line 23
    .line 24
    iget-object v1, p0, Lcom/android/server/healthconnect/storage/request/DeleteTableRequest;->mTimeColumnName:Ljava/lang/String;

    .line 25
    .line 26
    iget-wide v2, p0, Lcom/android/server/healthconnect/storage/request/DeleteTableRequest;->mStartTime:J

    .line 27
    .line 28
    iget-wide v4, p0, Lcom/android/server/healthconnect/storage/request/DeleteTableRequest;->mEndTime:J

    .line 29
    .line 30
    invoke-virtual/range {v0 .. v5}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;->addWhereBetweenTimeClause(Ljava/lang/String;JJ)V

    .line 31
    .line 32
    .line 33
    iget-object v1, p0, Lcom/android/server/healthconnect/storage/request/DeleteTableRequest;->mIdColumnName:Ljava/lang/String;

    .line 34
    .line 35
    iget-object p0, p0, Lcom/android/server/healthconnect/storage/request/DeleteTableRequest;->mIds:Ljava/util/List;

    .line 36
    .line 37
    invoke-virtual {v0, v1, p0}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;->addWhereInClauseWithoutQuotes(Ljava/lang/String;Ljava/util/List;)V

    .line 38
    .line 39
    .line 40
    const/4 p0, 0x1

    .line 41
    invoke-virtual {v0, p0}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;->get(Z)Ljava/lang/String;

    .line 42
    .line 43
    .line 44
    move-result-object p0

    .line 45
    return-object p0
.end method

.method public final setIds(Ljava/lang/String;Ljava/util/List;)V
    .registers 4

    .line 1
    invoke-interface {p2}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    .line 2
    .line 3
    .line 4
    move-result-object p2

    .line 5
    new-instance v0, Lcom/android/server/healthconnect/storage/request/DeleteTableRequest$$ExternalSyntheticLambda0;

    .line 6
    .line 7
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 8
    .line 9
    .line 10
    invoke-interface {p2, v0}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    .line 11
    .line 12
    .line 13
    move-result-object p2

    .line 14
    invoke-interface {p2}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    .line 15
    .line 16
    .line 17
    move-result-object p2

    .line 18
    iput-object p2, p0, Lcom/android/server/healthconnect/storage/request/DeleteTableRequest;->mIds:Ljava/util/List;

    .line 19
    .line 20
    iput-object p1, p0, Lcom/android/server/healthconnect/storage/request/DeleteTableRequest;->mIdColumnName:Ljava/lang/String;

    .line 21
    .line 22
    return-void
.end method

.method public final setTimeFilter(Ljava/lang/String;JJ)V
    .registers 8

    .line 1
    const-wide/16 v0, 0x0

    .line 2
    .line 3
    cmp-long v0, p2, v0

    .line 4
    .line 5
    if-ltz v0, :cond_11

    .line 6
    .line 7
    cmp-long v0, p4, p2

    .line 8
    .line 9
    if-gez v0, :cond_b

    .line 10
    .line 11
    goto :goto_11

    .line 12
    :cond_b
    iput-wide p2, p0, Lcom/android/server/healthconnect/storage/request/DeleteTableRequest;->mStartTime:J

    .line 13
    .line 14
    iput-wide p4, p0, Lcom/android/server/healthconnect/storage/request/DeleteTableRequest;->mEndTime:J

    .line 15
    .line 16
    iput-object p1, p0, Lcom/android/server/healthconnect/storage/request/DeleteTableRequest;->mTimeColumnName:Ljava/lang/String;

    .line 17
    .line 18
    :cond_11
    :goto_11
    return-void
.end method
