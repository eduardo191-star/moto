.class public abstract Lcom/android/server/healthconnect/fitness/recordhelpers/ExerciseSegmentRecordHelper;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# direct methods
.method public static getJoinForDurationAggregation()Lcom/android/server/healthconnect/storage/utils/SqlJoin;
    .registers 5

    .line 1
    new-instance v0, Lcom/android/server/healthconnect/storage/utils/SqlJoin;

    .line 2
    .line 3
    const-string v1, "row_id"

    .line 4
    .line 5
    const-string v2, "parent_key"

    .line 6
    .line 7
    const-string v3, "exercise_session_record_table"

    .line 8
    .line 9
    const-string v4, "exercise_segments_table"

    .line 10
    .line 11
    invoke-direct {v0, v3, v4, v1, v2}, Lcom/android/server/healthconnect/storage/utils/SqlJoin;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 12
    .line 13
    .line 14
    const-string v1, "LEFT"

    .line 15
    .line 16
    iput-object v1, v0, Lcom/android/server/healthconnect/storage/utils/SqlJoin;->mJoinType:Ljava/lang/String;

    .line 17
    .line 18
    new-instance v1, Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 19
    .line 20
    sget-object v2, Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;->AND:Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;

    .line 21
    .line 22
    invoke-direct {v1, v2}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;-><init>(Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;)V

    .line 23
    .line 24
    .line 25
    const-string v2, "segment_type"

    .line 26
    .line 27
    sget-object v3, Landroid/health/connect/datatypes/ExerciseSegmentType;->DURATION_EXCLUDE_TYPES:Ljava/util/List;

    .line 28
    .line 29
    invoke-virtual {v1, v2, v3}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;->addWhereInIntsClause(Ljava/lang/String;Ljava/util/Collection;)V

    .line 30
    .line 31
    .line 32
    iput-object v1, v0, Lcom/android/server/healthconnect/storage/utils/SqlJoin;->mTableToJoinWhereClause:Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 33
    .line 34
    return-object v0
.end method
