.class public final Lcom/android/server/healthconnect/fitness/recordhelpers/SymptomRecordHelper;
.super Lcom/android/server/healthconnect/fitness/recordhelpers/IntervalRecordHelper;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# static fields
.field public static final COUNT_COLUMN_NAME:Ljava/lang/String; = "count"

.field public static final NOTES_COLUMN_NAME:Ljava/lang/String; = "notes"

.field public static final SEVERITY_COLUMN_NAME:Ljava/lang/String; = "severity"

.field public static final SYMPTOM_TYPE_COLUMN_NAME:Ljava/lang/String; = "symptom_type"

.field public static final TABLE_NAME:Ljava/lang/String; = "symptom_record_table"

.field public static final TEMPORAL_TYPE_COLUMN_NAME:Ljava/lang/String; = "temporal_type"


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 1
    const/16 v0, 0x2c

    .line 2
    .line 3
    invoke-direct {p0, v0}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;-><init>(I)V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final addAdditionalDeletionFilters(Lcom/android/server/healthconnect/storage/request/DeleteTableRequest;Ljava/util/Set;)V
    .registers 5

    .line 1
    new-instance p0, Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 2
    .line 3
    sget-object v0, Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;->AND:Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;

    .line 4
    .line 5
    invoke-direct {p0, v0}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;-><init>(Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;)V

    .line 6
    .line 7
    .line 8
    invoke-static {}, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper;->getSymptomTypes()Ljava/util/Set;

    .line 9
    .line 10
    .line 11
    move-result-object v0

    .line 12
    invoke-interface {v0}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    .line 13
    .line 14
    .line 15
    move-result-object v0

    .line 16
    new-instance v1, Lcom/android/server/healthconnect/fitness/recordhelpers/SymptomRecordHelper$$ExternalSyntheticLambda1;

    .line 17
    .line 18
    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    .line 19
    .line 20
    .line 21
    iput-object p2, v1, Lcom/android/server/healthconnect/fitness/recordhelpers/SymptomRecordHelper$$ExternalSyntheticLambda1;->f$0:Ljava/util/Set;

    .line 22
    .line 23
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 24
    .line 25
    .line 26
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    .line 27
    .line 28
    .line 29
    move-result-object p2

    .line 30
    invoke-static {}, Ljava/util/stream/Collectors;->toSet()Ljava/util/stream/Collector;

    .line 31
    .line 32
    .line 33
    move-result-object v0

    .line 34
    invoke-interface {p2, v0}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    .line 35
    .line 36
    .line 37
    move-result-object p2

    .line 38
    check-cast p2, Ljava/util/Set;

    .line 39
    .line 40
    invoke-interface {p2}, Ljava/util/Set;->isEmpty()Z

    .line 41
    .line 42
    .line 43
    move-result v0

    .line 44
    if-eqz v0, :cond_35

    .line 45
    .line 46
    iget-object p2, p0, Lcom/android/server/healthconnect/storage/utils/WhereClauses;->mClauses:Ljava/util/List;

    .line 47
    .line 48
    const-string v0, "1=0"

    .line 49
    .line 50
    invoke-interface {p2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 51
    .line 52
    .line 53
    goto :goto_51

    .line 54
    :cond_35
    invoke-interface {p2}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    .line 55
    .line 56
    .line 57
    move-result-object p2

    .line 58
    new-instance v0, Lcom/android/server/healthconnect/common/accesslog/AccessLogsHelper$$ExternalSyntheticLambda0;

    .line 59
    .line 60
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 61
    .line 62
    .line 63
    invoke-interface {p2, v0}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    .line 64
    .line 65
    .line 66
    move-result-object p2

    .line 67
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    .line 68
    .line 69
    .line 70
    move-result-object v0

    .line 71
    invoke-interface {p2, v0}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    .line 72
    .line 73
    .line 74
    move-result-object p2

    .line 75
    check-cast p2, Ljava/util/List;

    .line 76
    .line 77
    const-string v0, "symptom_type"

    .line 78
    .line 79
    invoke-virtual {p0, v0, p2}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;->addWhereInClause(Ljava/lang/String;Ljava/util/List;)V

    .line 80
    .line 81
    .line 82
    :goto_51
    iget-object p1, p1, Lcom/android/server/healthconnect/storage/request/DeleteTableRequest;->mExtraWhereClauses:Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 83
    .line 84
    filled-new-array {p0}, [Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 85
    .line 86
    .line 87
    move-result-object p0

    .line 88
    invoke-virtual {p1, p0}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;->addNestedWhereClauses([Lcom/android/server/healthconnect/storage/utils/WhereClauses;)V

    .line 89
    .line 90
    .line 91
    return-void
.end method

.method public final addCustomReadTableWhereClauses(Lcom/android/server/healthconnect/storage/utils/WhereClauses;Ljava/util/Set;Z)V
    .registers 5

    .line 1
    invoke-static {}, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper;->getSymptomTypes()Ljava/util/Set;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    invoke-interface {p0}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    new-instance v0, Lcom/android/server/healthconnect/fitness/recordhelpers/SymptomRecordHelper$$ExternalSyntheticLambda2;

    .line 10
    .line 11
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 12
    .line 13
    .line 14
    iput-object p2, v0, Lcom/android/server/healthconnect/fitness/recordhelpers/SymptomRecordHelper$$ExternalSyntheticLambda2;->f$0:Ljava/util/Set;

    .line 15
    .line 16
    iput-boolean p3, v0, Lcom/android/server/healthconnect/fitness/recordhelpers/SymptomRecordHelper$$ExternalSyntheticLambda2;->f$1:Z

    .line 17
    .line 18
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 19
    .line 20
    .line 21
    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    .line 22
    .line 23
    .line 24
    move-result-object p0

    .line 25
    invoke-static {}, Ljava/util/stream/Collectors;->toSet()Ljava/util/stream/Collector;

    .line 26
    .line 27
    .line 28
    move-result-object p2

    .line 29
    invoke-interface {p0, p2}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    .line 30
    .line 31
    .line 32
    move-result-object p0

    .line 33
    check-cast p0, Ljava/util/Set;

    .line 34
    .line 35
    invoke-interface {p0}, Ljava/util/Set;->isEmpty()Z

    .line 36
    .line 37
    .line 38
    move-result p2

    .line 39
    if-eqz p2, :cond_30

    .line 40
    .line 41
    iget-object p0, p1, Lcom/android/server/healthconnect/storage/utils/WhereClauses;->mClauses:Ljava/util/List;

    .line 42
    .line 43
    const-string p1, "1=0"

    .line 44
    .line 45
    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 46
    .line 47
    .line 48
    return-void

    .line 49
    :cond_30
    invoke-interface {p0}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    .line 50
    .line 51
    .line 52
    move-result-object p0

    .line 53
    new-instance p2, Lcom/android/server/healthconnect/common/accesslog/AccessLogsHelper$$ExternalSyntheticLambda0;

    .line 54
    .line 55
    invoke-direct {p2}, Ljava/lang/Object;-><init>()V

    .line 56
    .line 57
    .line 58
    invoke-interface {p0, p2}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    .line 59
    .line 60
    .line 61
    move-result-object p0

    .line 62
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    .line 63
    .line 64
    .line 65
    move-result-object p2

    .line 66
    invoke-interface {p0, p2}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    .line 67
    .line 68
    .line 69
    move-result-object p0

    .line 70
    check-cast p0, Ljava/util/List;

    .line 71
    .line 72
    const-string p2, "symptom_type"

    .line 73
    .line 74
    invoke-virtual {p1, p2, p0}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;->addWhereInClause(Ljava/lang/String;Ljava/util/List;)V

    .line 75
    .line 76
    .line 77
    return-void
.end method

.method public final enforcePreUpsertChecks(Ljava/util/List;Lcom/android/server/healthconnect/storage/TransactionManager;)V
    .registers 8

    .line 1
    new-instance p0, Ljava/util/HashMap;

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/util/HashMap;-><init>()V

    .line 4
    .line 5
    .line 6
    new-instance v0, Ljava/util/ArrayList;

    .line 7
    .line 8
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 9
    .line 10
    .line 11
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 12
    .line 13
    .line 14
    move-result-object p1

    .line 15
    :goto_e
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 16
    .line 17
    .line 18
    move-result v1

    .line 19
    if-eqz v1, :cond_37

    .line 20
    .line 21
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 22
    .line 23
    .line 24
    move-result-object v1

    .line 25
    check-cast v1, Landroid/health/connect/internal/datatypes/RecordInternal;

    .line 26
    .line 27
    check-cast v1, Landroid/health/connect/internal/datatypes/SymptomRecordInternal;

    .line 28
    .line 29
    invoke-virtual {v1}, Landroid/health/connect/internal/datatypes/SymptomRecordInternal;->getUuid()Ljava/util/UUID;

    .line 30
    .line 31
    .line 32
    move-result-object v2

    .line 33
    invoke-static {v2}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->getHexString(Ljava/util/UUID;)Ljava/lang/String;

    .line 34
    .line 35
    .line 36
    move-result-object v2

    .line 37
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 38
    .line 39
    .line 40
    invoke-virtual {v1}, Landroid/health/connect/internal/datatypes/SymptomRecordInternal;->getUuid()Ljava/util/UUID;

    .line 41
    .line 42
    .line 43
    move-result-object v2

    .line 44
    invoke-virtual {v1}, Landroid/health/connect/internal/datatypes/SymptomRecordInternal;->getSymptomType()I

    .line 45
    .line 46
    .line 47
    move-result v1

    .line 48
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 49
    .line 50
    .line 51
    move-result-object v1

    .line 52
    invoke-interface {p0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 53
    .line 54
    .line 55
    goto :goto_e

    .line 56
    :cond_37
    new-instance p1, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;

    .line 57
    .line 58
    const-string v1, "symptom_record_table"

    .line 59
    .line 60
    invoke-direct {p1, v1}, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;-><init>(Ljava/lang/String;)V

    .line 61
    .line 62
    .line 63
    const-string v1, "uuid"

    .line 64
    .line 65
    const-string v2, "symptom_type"

    .line 66
    .line 67
    invoke-static {v1, v2}, Ljava/util/List;->of(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;

    .line 68
    .line 69
    .line 70
    move-result-object v3

    .line 71
    iput-object v3, p1, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mColumnNames:Ljava/util/List;

    .line 72
    .line 73
    new-instance v3, Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 74
    .line 75
    sget-object v4, Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;->AND:Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;

    .line 76
    .line 77
    invoke-direct {v3, v4}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;-><init>(Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;)V

    .line 78
    .line 79
    .line 80
    invoke-virtual {v3, v1, v0}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;->addWhereInClauseWithoutQuotes(Ljava/lang/String;Ljava/util/List;)V

    .line 81
    .line 82
    .line 83
    iput-object v3, p1, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mWhereClauses:Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 84
    .line 85
    invoke-virtual {p2, p1}, Lcom/android/server/healthconnect/storage/TransactionManager;->read(Lcom/android/server/healthconnect/storage/request/ReadTableRequest;)Landroid/database/Cursor;

    .line 86
    .line 87
    .line 88
    move-result-object p1

    .line 89
    :cond_58
    :goto_58
    :try_start_58
    invoke-interface {p1}, Landroid/database/Cursor;->moveToNext()Z

    .line 90
    .line 91
    .line 92
    move-result p2

    .line 93
    if-eqz p2, :cond_8f

    .line 94
    .line 95
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 96
    .line 97
    .line 98
    move-result p2

    .line 99
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getBlob(I)[B

    .line 100
    .line 101
    .line 102
    move-result-object p2

    .line 103
    invoke-static {p2}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->convertBytesToUUID([B)Ljava/util/UUID;

    .line 104
    .line 105
    .line 106
    move-result-object p2

    .line 107
    invoke-interface {p0, p2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    .line 108
    .line 109
    .line 110
    move-result v0

    .line 111
    if-eqz v0, :cond_58

    .line 112
    .line 113
    invoke-interface {p0, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 114
    .line 115
    .line 116
    move-result-object p2

    .line 117
    check-cast p2, Ljava/lang/Integer;

    .line 118
    .line 119
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    .line 120
    .line 121
    .line 122
    move-result p2

    .line 123
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 124
    .line 125
    .line 126
    move-result v0

    .line 127
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getInt(I)I

    .line 128
    .line 129
    .line 130
    move-result v0

    .line 131
    if-ne p2, v0, :cond_85

    .line 132
    .line 133
    goto :goto_58

    .line 134
    :cond_85
    new-instance p0, Ljava/lang/IllegalArgumentException;

    .line 135
    .line 136
    const-string p2, "Updating Symptom type is not allowed."

    .line 137
    .line 138
    invoke-direct {p0, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 139
    .line 140
    .line 141
    throw p0
    :try_end_8d
    .catchall {:try_start_58 .. :try_end_8d} :catchall_8d

    .line 142
    :catchall_8d
    move-exception p0

    .line 143
    goto :goto_93

    .line 144
    :cond_8f
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    .line 145
    .line 146
    .line 147
    return-void

    .line 148
    :goto_93
    if-eqz p1, :cond_9d

    .line 149
    .line 150
    :try_start_95
    invoke-interface {p1}, Landroid/database/Cursor;->close()V
    :try_end_98
    .catchall {:try_start_95 .. :try_end_98} :catchall_99

    .line 151
    .line 152
    .line 153
    goto :goto_9d

    .line 154
    :catchall_99
    move-exception p1

    .line 155
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 156
    .line 157
    .line 158
    :cond_9d
    :goto_9d
    throw p0
.end method

.method public final getAllGranularWritePermissionsForHelper()Ljava/util/Set;
    .registers 3

    .line 1
    invoke-static {}, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper;->getSymptomTypes()Ljava/util/Set;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    invoke-interface {p0}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    new-instance v0, Lcom/android/server/healthconnect/fitness/recordhelpers/SymptomRecordHelper$$ExternalSyntheticLambda0;

    .line 10
    .line 11
    const/4 v1, 0x0

    .line 12
    invoke-direct {v0, v1}, Lcom/android/server/healthconnect/fitness/recordhelpers/SymptomRecordHelper$$ExternalSyntheticLambda0;-><init>(I)V

    .line 13
    .line 14
    .line 15
    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    .line 16
    .line 17
    .line 18
    move-result-object p0

    .line 19
    invoke-static {}, Ljava/util/stream/Collectors;->toSet()Ljava/util/stream/Collector;

    .line 20
    .line 21
    .line 22
    move-result-object v0

    .line 23
    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    .line 24
    .line 25
    .line 26
    move-result-object p0

    .line 27
    check-cast p0, Ljava/util/Set;

    .line 28
    .line 29
    return-object p0
.end method

.method public final getGranularReadPermissions()Ljava/util/Set;
    .registers 3

    .line 1
    invoke-static {}, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper;->getSymptomTypes()Ljava/util/Set;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    invoke-interface {p0}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    new-instance v0, Lcom/android/server/healthconnect/fitness/recordhelpers/SymptomRecordHelper$$ExternalSyntheticLambda0;

    .line 10
    .line 11
    const/4 v1, 0x1

    .line 12
    invoke-direct {v0, v1}, Lcom/android/server/healthconnect/fitness/recordhelpers/SymptomRecordHelper$$ExternalSyntheticLambda0;-><init>(I)V

    .line 13
    .line 14
    .line 15
    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    .line 16
    .line 17
    .line 18
    move-result-object p0

    .line 19
    invoke-static {}, Ljava/util/stream/Collectors;->toSet()Ljava/util/stream/Collector;

    .line 20
    .line 21
    .line 22
    move-result-object v0

    .line 23
    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    .line 24
    .line 25
    .line 26
    move-result-object p0

    .line 27
    check-cast p0, Ljava/util/Set;

    .line 28
    .line 29
    return-object p0
.end method

.method public final getGranularWritePermissions(Landroid/health/connect/internal/datatypes/RecordInternal;)Ljava/util/Set;
    .registers 2

    .line 1
    check-cast p1, Landroid/health/connect/internal/datatypes/SymptomRecordInternal;

    .line 2
    .line 3
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/SymptomRecordInternal;->getSymptomType()I

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    invoke-static {p0}, Landroid/health/connect/internal/datatypes/utils/SymptomTypePermissionMapper;->getWritePermission(I)Ljava/lang/String;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    invoke-static {p0}, Ljava/util/Collections;->singleton(Ljava/lang/Object;)Ljava/util/Set;

    .line 12
    .line 13
    .line 14
    move-result-object p0

    .line 15
    return-object p0
.end method

.method public final getIntervalRecordColumnInfo()Ljava/util/List;
    .registers 5

    .line 1
    const/4 p0, 0x5

    .line 2
    new-array p0, p0, [Landroid/util/Pair;

    .line 3
    .line 4
    new-instance v0, Landroid/util/Pair;

    .line 5
    .line 6
    const-string v1, "symptom_type"

    .line 7
    .line 8
    const-string v2, "INTEGER"

    .line 9
    .line 10
    invoke-direct {v0, v1, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 11
    .line 12
    .line 13
    const/4 v1, 0x0

    .line 14
    aput-object v0, p0, v1

    .line 15
    .line 16
    new-instance v0, Landroid/util/Pair;

    .line 17
    .line 18
    const-string v1, "notes"

    .line 19
    .line 20
    const-string v3, "TEXT"

    .line 21
    .line 22
    invoke-direct {v0, v1, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 23
    .line 24
    .line 25
    const/4 v1, 0x1

    .line 26
    aput-object v0, p0, v1

    .line 27
    .line 28
    new-instance v0, Landroid/util/Pair;

    .line 29
    .line 30
    const-string v1, "severity"

    .line 31
    .line 32
    invoke-direct {v0, v1, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 33
    .line 34
    .line 35
    const/4 v1, 0x2

    .line 36
    aput-object v0, p0, v1

    .line 37
    .line 38
    new-instance v0, Landroid/util/Pair;

    .line 39
    .line 40
    const-string v1, "count"

    .line 41
    .line 42
    invoke-direct {v0, v1, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 43
    .line 44
    .line 45
    const/4 v1, 0x3

    .line 46
    aput-object v0, p0, v1

    .line 47
    .line 48
    new-instance v0, Landroid/util/Pair;

    .line 49
    .line 50
    const-string v1, "temporal_type"

    .line 51
    .line 52
    invoke-direct {v0, v1, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 53
    .line 54
    .line 55
    const/4 v1, 0x4

    .line 56
    aput-object v0, p0, v1

    .line 57
    .line 58
    invoke-static {p0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 59
    .line 60
    .line 61
    move-result-object p0

    .line 62
    return-object p0
.end method

.method public final getMainTableName()Ljava/lang/String;
    .registers 1

    .line 1
    const-string p0, "symptom_record_table"

    .line 2
    .line 3
    return-object p0
.end method

.method public final populateSpecificContentValues(Landroid/content/ContentValues;Landroid/health/connect/internal/datatypes/IntervalRecordInternal;)V
    .registers 4

    .line 1
    check-cast p2, Landroid/health/connect/internal/datatypes/SymptomRecordInternal;

    .line 2
    .line 3
    invoke-virtual {p2}, Landroid/health/connect/internal/datatypes/SymptomRecordInternal;->getSymptomType()I

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    const-string v0, "symptom_type"

    .line 12
    .line 13
    invoke-virtual {p1, v0, p0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 14
    .line 15
    .line 16
    const-string p0, "notes"

    .line 17
    .line 18
    invoke-virtual {p2}, Landroid/health/connect/internal/datatypes/SymptomRecordInternal;->getNotes()Ljava/lang/String;

    .line 19
    .line 20
    .line 21
    move-result-object v0

    .line 22
    invoke-virtual {p1, p0, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 23
    .line 24
    .line 25
    invoke-virtual {p2}, Landroid/health/connect/internal/datatypes/SymptomRecordInternal;->getSeverity()I

    .line 26
    .line 27
    .line 28
    move-result p0

    .line 29
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 30
    .line 31
    .line 32
    move-result-object p0

    .line 33
    const-string v0, "severity"

    .line 34
    .line 35
    invoke-virtual {p1, v0, p0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 36
    .line 37
    .line 38
    invoke-virtual {p2}, Landroid/health/connect/internal/datatypes/SymptomRecordInternal;->getCount()I

    .line 39
    .line 40
    .line 41
    move-result p0

    .line 42
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 43
    .line 44
    .line 45
    move-result-object p0

    .line 46
    const-string v0, "count"

    .line 47
    .line 48
    invoke-virtual {p1, v0, p0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 49
    .line 50
    .line 51
    invoke-virtual {p2}, Landroid/health/connect/internal/datatypes/SymptomRecordInternal;->getTemporalType()I

    .line 52
    .line 53
    .line 54
    move-result p0

    .line 55
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 56
    .line 57
    .line 58
    move-result-object p0

    .line 59
    const-string p2, "temporal_type"

    .line 60
    .line 61
    invoke-virtual {p1, p2, p0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 62
    .line 63
    .line 64
    return-void
.end method

.method public final populateSpecificRecordValue(Landroid/database/Cursor;)Landroid/health/connect/internal/datatypes/IntervalRecordInternal;
    .registers 3

    .line 1
    new-instance p0, Landroid/health/connect/internal/datatypes/SymptomRecordInternal;

    .line 2
    .line 3
    invoke-direct {p0}, Landroid/health/connect/internal/datatypes/SymptomRecordInternal;-><init>()V

    .line 4
    .line 5
    .line 6
    const-string v0, "symptom_type"

    .line 7
    .line 8
    invoke-static {p1, v0}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->getCursorInt(Landroid/database/Cursor;Ljava/lang/String;)I

    .line 9
    .line 10
    .line 11
    move-result v0

    .line 12
    invoke-virtual {p0, v0}, Landroid/health/connect/internal/datatypes/SymptomRecordInternal;->setSymptomType(I)Landroid/health/connect/internal/datatypes/SymptomRecordInternal;

    .line 13
    .line 14
    .line 15
    const-string v0, "notes"

    .line 16
    .line 17
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 18
    .line 19
    .line 20
    move-result v0

    .line 21
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    .line 22
    .line 23
    .line 24
    move-result-object v0

    .line 25
    invoke-virtual {p0, v0}, Landroid/health/connect/internal/datatypes/SymptomRecordInternal;->setNotes(Ljava/lang/String;)Landroid/health/connect/internal/datatypes/SymptomRecordInternal;

    .line 26
    .line 27
    .line 28
    const-string v0, "severity"

    .line 29
    .line 30
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 31
    .line 32
    .line 33
    move-result v0

    .line 34
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getInt(I)I

    .line 35
    .line 36
    .line 37
    move-result v0

    .line 38
    invoke-virtual {p0, v0}, Landroid/health/connect/internal/datatypes/SymptomRecordInternal;->setSeverity(I)Landroid/health/connect/internal/datatypes/SymptomRecordInternal;

    .line 39
    .line 40
    .line 41
    const-string v0, "count"

    .line 42
    .line 43
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 44
    .line 45
    .line 46
    move-result v0

    .line 47
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getInt(I)I

    .line 48
    .line 49
    .line 50
    move-result v0

    .line 51
    invoke-virtual {p0, v0}, Landroid/health/connect/internal/datatypes/SymptomRecordInternal;->setCount(I)Landroid/health/connect/internal/datatypes/SymptomRecordInternal;

    .line 52
    .line 53
    .line 54
    const-string v0, "temporal_type"

    .line 55
    .line 56
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 57
    .line 58
    .line 59
    move-result v0

    .line 60
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getInt(I)I

    .line 61
    .line 62
    .line 63
    move-result p1

    .line 64
    invoke-virtual {p0, p1}, Landroid/health/connect/internal/datatypes/SymptomRecordInternal;->setTemporalType(I)Landroid/health/connect/internal/datatypes/SymptomRecordInternal;

    .line 65
    .line 66
    .line 67
    return-object p0
.end method
