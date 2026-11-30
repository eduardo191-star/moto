.class public final synthetic Lcom/android/server/healthconnect/fitness/FitnessRecordReadHelper$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Ljava/util/function/BiConsumer;


# instance fields
.field public synthetic f$0:Lcom/android/server/healthconnect/fitness/FitnessRecordReadHelper;

.field public synthetic f$1:Ljava/util/List;

.field public synthetic f$2:Ljava/lang/String;

.field public synthetic f$3:J

.field public synthetic f$4:Ljava/util/Set;

.field public synthetic f$5:Ljava/util/Set;

.field public synthetic f$6:Z


# virtual methods
.method public final accept(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 13

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/fitness/FitnessRecordReadHelper$$ExternalSyntheticLambda3;->f$0:Lcom/android/server/healthconnect/fitness/FitnessRecordReadHelper;

    .line 2
    .line 3
    iget-object v1, p0, Lcom/android/server/healthconnect/fitness/FitnessRecordReadHelper$$ExternalSyntheticLambda3;->f$1:Ljava/util/List;

    .line 4
    .line 5
    iget-object v3, p0, Lcom/android/server/healthconnect/fitness/FitnessRecordReadHelper$$ExternalSyntheticLambda3;->f$2:Ljava/lang/String;

    .line 6
    .line 7
    iget-wide v5, p0, Lcom/android/server/healthconnect/fitness/FitnessRecordReadHelper$$ExternalSyntheticLambda3;->f$3:J

    .line 8
    .line 9
    iget-object v7, p0, Lcom/android/server/healthconnect/fitness/FitnessRecordReadHelper$$ExternalSyntheticLambda3;->f$4:Ljava/util/Set;

    .line 10
    .line 11
    iget-object v2, p0, Lcom/android/server/healthconnect/fitness/FitnessRecordReadHelper$$ExternalSyntheticLambda3;->f$5:Ljava/util/Set;

    .line 12
    .line 13
    iget-boolean v8, p0, Lcom/android/server/healthconnect/fitness/FitnessRecordReadHelper$$ExternalSyntheticLambda3;->f$6:Z

    .line 14
    .line 15
    check-cast p1, Ljava/lang/Integer;

    .line 16
    .line 17
    move-object v4, p2

    .line 18
    check-cast v4, Ljava/util/List;

    .line 19
    .line 20
    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    .line 21
    .line 22
    .line 23
    move-result p0

    .line 24
    if-nez p0, :cond_6a

    .line 25
    .line 26
    iget-object p0, v0, Lcom/android/server/healthconnect/fitness/FitnessRecordReadHelper;->mInternalHealthConnectMappings:Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;

    .line 27
    .line 28
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    .line 29
    .line 30
    .line 31
    move-result p1

    .line 32
    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;->getDescriptorFor(I)Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;

    .line 33
    .line 34
    .line 35
    move-result-object p0

    .line 36
    iget-object p0, p0, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;->mRecordHelper:Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;

    .line 37
    .line 38
    iget-object v9, v0, Lcom/android/server/healthconnect/fitness/FitnessRecordReadHelper;->mAppInfoHelper:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

    .line 39
    .line 40
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 41
    .line 42
    .line 43
    new-instance p1, Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 44
    .line 45
    sget-object p2, Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;->AND:Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;

    .line 46
    .line 47
    invoke-direct {p1, p2}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;-><init>(Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;)V

    .line 48
    .line 49
    .line 50
    const-string p2, "uuid"

    .line 51
    .line 52
    invoke-static {v4}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->getListOfHexStrings(Ljava/util/List;)Ljava/util/List;

    .line 53
    .line 54
    .line 55
    move-result-object v0

    .line 56
    invoke-virtual {p1, p2, v0}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;->addWhereInClauseWithoutQuotes(Ljava/lang/String;Ljava/util/List;)V

    .line 57
    .line 58
    .line 59
    invoke-virtual {p0}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->getStartTimeColumnName()Ljava/lang/String;

    .line 60
    .line 61
    .line 62
    move-result-object p2

    .line 63
    invoke-virtual {p1, p2, v5, v6}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;->addWhereLaterThanTimeClause(Ljava/lang/String;J)V

    .line 64
    .line 65
    .line 66
    const/4 p2, 0x0

    .line 67
    invoke-virtual {p0, p1, v2, p2}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->addCustomReadTableWhereClauses(Lcom/android/server/healthconnect/storage/utils/WhereClauses;Ljava/util/Set;Z)V

    .line 68
    .line 69
    .line 70
    new-instance p2, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;

    .line 71
    .line 72
    invoke-virtual {p0}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->getMainTableName()Ljava/lang/String;

    .line 73
    .line 74
    .line 75
    move-result-object v0

    .line 76
    invoke-direct {p2, v0}, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;-><init>(Ljava/lang/String;)V

    .line 77
    .line 78
    .line 79
    invoke-virtual {p0}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->getJoinForReadRequest()Lcom/android/server/healthconnect/storage/utils/SqlJoin;

    .line 80
    .line 81
    .line 82
    move-result-object v0

    .line 83
    iput-object v0, p2, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mJoinClause:Lcom/android/server/healthconnect/storage/utils/SqlJoin;

    .line 84
    .line 85
    iput-object p1, p2, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mWhereClauses:Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 86
    .line 87
    move-object v2, p0

    .line 88
    invoke-virtual/range {v2 .. v9}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->getExtraDataReadRequests(Ljava/lang/String;Ljava/util/List;JLjava/util/Set;ZLcom/android/server/healthconnect/common/metadata/AppInfoHelper;)Ljava/util/List;

    .line 89
    .line 90
    .line 91
    move-result-object p0

    .line 92
    new-instance p1, Ljava/util/ArrayList;

    .line 93
    .line 94
    invoke-direct {p1, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 95
    .line 96
    .line 97
    iput-object p1, p2, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mExtraReadRequests:Ljava/util/List;

    .line 98
    .line 99
    new-instance p0, Lcom/android/server/healthconnect/fitness/RecordReadTableRequest;

    .line 100
    .line 101
    invoke-direct {p0, p2, v2}, Lcom/android/server/healthconnect/fitness/RecordReadTableRequest;-><init>(Lcom/android/server/healthconnect/storage/request/ReadTableRequest;Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;)V

    .line 102
    .line 103
    .line 104
    invoke-interface {v1, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 105
    .line 106
    .line 107
    :cond_6a
    return-void
.end method
