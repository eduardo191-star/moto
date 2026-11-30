.class public final Lcom/android/server/healthconnect/fitness/aggregation/AggregateParams;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# instance fields
.field public final mColumnsToFetch:Ljava/util/List;

.field public mExtraTimeColumnName:Ljava/lang/String;

.field public mJoin:Lcom/android/server/healthconnect/storage/utils/SqlJoin;

.field public mPriorityAggregationExtraParams:Lcom/android/server/healthconnect/fitness/aggregation/AggregateParams$PriorityAggregationExtraParams;

.field public final mTableName:Ljava/lang/String;

.field public mTimeColumnName:Ljava/lang/String;

.field public mTimeOffsetColumnName:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/util/List;I)V
    .registers 5

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const/4 v0, 0x0

    .line 5
    iput-object v0, p0, Lcom/android/server/healthconnect/fitness/aggregation/AggregateParams;->mExtraTimeColumnName:Ljava/lang/String;

    .line 6
    .line 7
    iput-object p1, p0, Lcom/android/server/healthconnect/fitness/aggregation/AggregateParams;->mTableName:Ljava/lang/String;

    .line 8
    .line 9
    new-instance p1, Ljava/util/ArrayList;

    .line 10
    .line 11
    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 12
    .line 13
    .line 14
    iput-object p1, p0, Lcom/android/server/healthconnect/fitness/aggregation/AggregateParams;->mColumnsToFetch:Ljava/util/List;

    .line 15
    .line 16
    invoke-interface {p1, p2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 17
    .line 18
    .line 19
    new-instance p1, Lcom/android/server/healthconnect/fitness/aggregation/AggregateParams$PriorityAggregationExtraParams;

    .line 20
    .line 21
    const/4 v0, 0x0

    .line 22
    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 23
    .line 24
    .line 25
    move-result-object p2

    .line 26
    check-cast p2, Ljava/lang/String;

    .line 27
    .line 28
    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    .line 29
    .line 30
    .line 31
    iput-object p2, p1, Lcom/android/server/healthconnect/fitness/aggregation/AggregateParams$PriorityAggregationExtraParams;->mColumnToAggregateName:Ljava/lang/String;

    .line 32
    .line 33
    iput p3, p1, Lcom/android/server/healthconnect/fitness/aggregation/AggregateParams$PriorityAggregationExtraParams;->mColumnToAggregateType:I

    .line 34
    .line 35
    iput-object p1, p0, Lcom/android/server/healthconnect/fitness/aggregation/AggregateParams;->mPriorityAggregationExtraParams:Lcom/android/server/healthconnect/fitness/aggregation/AggregateParams$PriorityAggregationExtraParams;

    .line 36
    .line 37
    return-void
.end method
