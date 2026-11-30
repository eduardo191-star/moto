.class public final Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# static fields
.field static final DATA_SOURCE_UUID_COLUMN_NAME:Ljava/lang/String; = "data_source_uuid"

.field static final DISPLAY_NAME_COLUMN_NAME:Ljava/lang/String; = "display_name"

.field static final FHIR_BASE_URI_COLUMN_NAME:Ljava/lang/String; = "fhir_base_uri"

.field static final FHIR_VERSION_COLUMN_NAME:Ljava/lang/String; = "fhir_version"

.field static final MAX_ALLOWED_MEDICAL_DATA_SOURCES:I = 0x14

.field static final MEDICAL_DATA_SOURCE_TABLE_NAME:Ljava/lang/String; = "medical_data_source_table"

.field public static final UNIQUE_COLUMNS_INFO:Ljava/util/List;


# instance fields
.field public mAccessLogsHelper:Lcom/android/server/healthconnect/common/accesslog/AccessLogsHelper;

.field public mAppInfoHelper:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

.field public mMedicalChangeLogsHelper:Lcom/android/server/healthconnect/phr/storage/MedicalChangeLogsHelper;

.field public mTimeSource:Lcom/android/server/healthconnect/utils/TimeSourceImpl;

.field public mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 1
    new-instance v0, Landroid/util/Pair;

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 5
    .line 6
    .line 7
    move-result-object v1

    .line 8
    const-string v2, "data_source_uuid"

    .line 9
    .line 10
    invoke-direct {v0, v2, v1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 11
    .line 12
    .line 13
    invoke-static {v0}, Ljava/util/List;->of(Ljava/lang/Object;)Ljava/util/List;

    .line 14
    .line 15
    .line 16
    move-result-object v0

    .line 17
    sput-object v0, Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper;->UNIQUE_COLUMNS_INFO:Ljava/util/List;

    .line 18
    .line 19
    return-void
.end method

.method public static getMedicalDataSource(Landroid/database/Cursor;)Landroid/health/connect/datatypes/MedicalDataSource;
    .registers 8

    .line 1
    const-string v0, "last_data_update_time"

    .line 2
    .line 3
    invoke-interface {p0, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 4
    .line 5
    .line 6
    move-result v1

    .line 7
    invoke-interface {p0, v1}, Landroid/database/Cursor;->isNull(I)Z

    .line 8
    .line 9
    .line 10
    move-result v1

    .line 11
    if-eqz v1, :cond_e

    .line 12
    .line 13
    const/4 v0, 0x0

    .line 14
    goto :goto_1a

    .line 15
    :cond_e
    invoke-interface {p0, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 16
    .line 17
    .line 18
    move-result v0

    .line 19
    invoke-interface {p0, v0}, Landroid/database/Cursor;->getLong(I)J

    .line 20
    .line 21
    .line 22
    move-result-wide v0

    .line 23
    invoke-static {v0, v1}, Ljava/time/Instant;->ofEpochMilli(J)Ljava/time/Instant;

    .line 24
    .line 25
    .line 26
    move-result-object v0

    .line 27
    :goto_1a
    new-instance v1, Landroid/health/connect/datatypes/MedicalDataSource$Builder;

    .line 28
    .line 29
    const-string v2, "data_source_uuid"

    .line 30
    .line 31
    invoke-interface {p0, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 32
    .line 33
    .line 34
    move-result v2

    .line 35
    invoke-interface {p0, v2}, Landroid/database/Cursor;->getBlob(I)[B

    .line 36
    .line 37
    .line 38
    move-result-object v2

    .line 39
    invoke-static {v2}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->convertBytesToUUID([B)Ljava/util/UUID;

    .line 40
    .line 41
    .line 42
    move-result-object v2

    .line 43
    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 44
    .line 45
    .line 46
    move-result-object v2

    .line 47
    const-string v3, "package_name"

    .line 48
    .line 49
    invoke-interface {p0, v3}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 50
    .line 51
    .line 52
    move-result v3

    .line 53
    invoke-interface {p0, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    .line 54
    .line 55
    .line 56
    move-result-object v3

    .line 57
    const-string v4, "fhir_base_uri"

    .line 58
    .line 59
    invoke-interface {p0, v4}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 60
    .line 61
    .line 62
    move-result v4

    .line 63
    invoke-interface {p0, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    .line 64
    .line 65
    .line 66
    move-result-object v4

    .line 67
    invoke-static {v4}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    .line 68
    .line 69
    .line 70
    move-result-object v4

    .line 71
    const-string v5, "display_name"

    .line 72
    .line 73
    invoke-interface {p0, v5}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 74
    .line 75
    .line 76
    move-result v5

    .line 77
    invoke-interface {p0, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    .line 78
    .line 79
    .line 80
    move-result-object v5

    .line 81
    const-string v6, "fhir_version"

    .line 82
    .line 83
    invoke-interface {p0, v6}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 84
    .line 85
    .line 86
    move-result v6

    .line 87
    invoke-interface {p0, v6}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    .line 88
    .line 89
    .line 90
    move-result-object p0

    .line 91
    invoke-static {p0}, Landroid/health/connect/datatypes/FhirVersion;->parseFhirVersion(Ljava/lang/String;)Landroid/health/connect/datatypes/FhirVersion;

    .line 92
    .line 93
    .line 94
    move-result-object v6

    .line 95
    invoke-direct/range {v1 .. v6}, Landroid/health/connect/datatypes/MedicalDataSource$Builder;-><init>(Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;Ljava/lang/String;Landroid/health/connect/datatypes/FhirVersion;)V

    .line 96
    .line 97
    .line 98
    invoke-virtual {v1, v0}, Landroid/health/connect/datatypes/MedicalDataSource$Builder;->setLastDataUpdateTime(Ljava/time/Instant;)Landroid/health/connect/datatypes/MedicalDataSource$Builder;

    .line 99
    .line 100
    .line 101
    move-result-object p0

    .line 102
    invoke-virtual {p0}, Landroid/health/connect/datatypes/MedicalDataSource$Builder;->build()Landroid/health/connect/datatypes/MedicalDataSource;

    .line 103
    .line 104
    .line 105
    move-result-object p0

    .line 106
    return-object p0
.end method

.method public static getMedicalDataSources(Landroid/database/Cursor;)Ljava/util/List;
    .registers 3

    .line 1
    invoke-interface {p0}, Landroid/database/Cursor;->getCount()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    const v1, 0x186a0

    .line 6
    .line 7
    .line 8
    if-gt v0, v1, :cond_22

    .line 9
    .line 10
    new-instance v0, Ljava/util/ArrayList;

    .line 11
    .line 12
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 13
    .line 14
    .line 15
    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    .line 16
    .line 17
    .line 18
    move-result v1

    .line 19
    if-eqz v1, :cond_21

    .line 20
    .line 21
    :cond_14
    invoke-static {p0}, Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper;->getMedicalDataSource(Landroid/database/Cursor;)Landroid/health/connect/datatypes/MedicalDataSource;

    .line 22
    .line 23
    .line 24
    move-result-object v1

    .line 25
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 26
    .line 27
    .line 28
    invoke-interface {p0}, Landroid/database/Cursor;->moveToNext()Z

    .line 29
    .line 30
    .line 31
    move-result v1

    .line 32
    if-nez v1, :cond_14

    .line 33
    .line 34
    :cond_21
    return-object v0

    .line 35
    :cond_22
    const-string p0, "Too many data sources in the cursor. Max allowed: 100000"

    .line 36
    .line 37
    invoke-static {p0}, Lcom/android/server/healthconnect/proto/Kind$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    .line 38
    .line 39
    .line 40
    const/4 p0, 0x0

    .line 41
    return-object p0
.end method

.method public static getMedicalDataSourcesWithTimestamps(Landroid/database/Cursor;)Ljava/util/List;
    .registers 6

    .line 1
    invoke-interface {p0}, Landroid/database/Cursor;->getCount()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    const v1, 0x186a0

    .line 6
    .line 7
    .line 8
    if-gt v0, v1, :cond_35

    .line 9
    .line 10
    new-instance v0, Ljava/util/ArrayList;

    .line 11
    .line 12
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 13
    .line 14
    .line 15
    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    .line 16
    .line 17
    .line 18
    move-result v1

    .line 19
    if-eqz v1, :cond_34

    .line 20
    .line 21
    :cond_14
    const-string v1, "last_data_source_update_time"

    .line 22
    .line 23
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 24
    .line 25
    .line 26
    move-result v1

    .line 27
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getLong(I)J

    .line 28
    .line 29
    .line 30
    move-result-wide v1

    .line 31
    invoke-static {p0}, Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper;->getMedicalDataSource(Landroid/database/Cursor;)Landroid/health/connect/datatypes/MedicalDataSource;

    .line 32
    .line 33
    .line 34
    move-result-object v3

    .line 35
    new-instance v4, Landroid/util/Pair;

    .line 36
    .line 37
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 38
    .line 39
    .line 40
    move-result-object v1

    .line 41
    invoke-direct {v4, v3, v1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 42
    .line 43
    .line 44
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 45
    .line 46
    .line 47
    invoke-interface {p0}, Landroid/database/Cursor;->moveToNext()Z

    .line 48
    .line 49
    .line 50
    move-result v1

    .line 51
    if-nez v1, :cond_14

    .line 52
    .line 53
    :cond_34
    return-object v0

    .line 54
    :cond_35
    const-string p0, "Too many data sources in the cursor. Max allowed: 100000"

    .line 55
    .line 56
    invoke-static {p0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    .line 57
    .line 58
    .line 59
    const/4 p0, 0x0

    .line 60
    return-object p0
.end method

.method public static getReadQueryForDataSourcesFilterOnIdsAndAppIdsAndResourceTypes(Ljava/util/List;Ljava/util/Set;Ljava/util/Set;)Ljava/lang/String;
    .registers 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/util/UUID;",
            ">;",
            "Ljava/util/Set<",
            "Ljava/lang/Long;",
            ">;",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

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
    if-eqz p0, :cond_d

    .line 9
    .line 10
    invoke-static {p0}, Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper;->getReadTableWhereClause(Ljava/util/List;)Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 11
    .line 12
    .line 13
    move-result-object v0

    .line 14
    :cond_d
    const-string p0, "app_info_id"

    .line 15
    .line 16
    if-eqz p1, :cond_14

    .line 17
    .line 18
    invoke-virtual {v0, p0, p1}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;->addWhereInLongsClause(Ljava/lang/String;Ljava/util/Collection;)V

    .line 19
    .line 20
    .line 21
    :cond_14
    new-instance p1, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;

    .line 22
    .line 23
    const-string v2, "medical_data_source_table"

    .line 24
    .line 25
    invoke-direct {p1, v2}, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;-><init>(Ljava/lang/String;)V

    .line 26
    .line 27
    .line 28
    iput-object v0, p1, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mWhereClauses:Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 29
    .line 30
    const-string v0, "medical_data_source_row_id"

    .line 31
    .line 32
    invoke-static {v0}, Ljava/util/List;->of(Ljava/lang/Object;)Ljava/util/List;

    .line 33
    .line 34
    .line 35
    move-result-object v3

    .line 36
    iput-object v3, p1, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mColumnNames:Ljava/util/List;

    .line 37
    .line 38
    const-string v3, "INNER"

    .line 39
    .line 40
    const-string v4, "data_source_id"

    .line 41
    .line 42
    const-string v5, "medical_resource_table"

    .line 43
    .line 44
    if-eqz p2, :cond_3f

    .line 45
    .line 46
    new-instance v6, Lcom/android/server/healthconnect/storage/utils/SqlJoin;

    .line 47
    .line 48
    sget-object v7, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->sLastModifiedTimeInInnerQuery:Ljava/lang/String;

    .line 49
    .line 50
    invoke-direct {v6, v2, v5, v0, v4}, Lcom/android/server/healthconnect/storage/utils/SqlJoin;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 51
    .line 52
    .line 53
    iput-object v3, v6, Lcom/android/server/healthconnect/storage/utils/SqlJoin;->mJoinType:Ljava/lang/String;

    .line 54
    .line 55
    invoke-static {p2}, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->getJoinWithIndicesTableFilterOnMedicalResourceTypes(Ljava/util/Set;)Lcom/android/server/healthconnect/storage/utils/SqlJoin;

    .line 56
    .line 57
    .line 58
    move-result-object p2

    .line 59
    invoke-virtual {v6, p2}, Lcom/android/server/healthconnect/storage/utils/SqlJoin;->attachJoin(Lcom/android/server/healthconnect/storage/utils/SqlJoin;)V

    .line 60
    .line 61
    .line 62
    iput-object v6, p1, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mJoinClause:Lcom/android/server/healthconnect/storage/utils/SqlJoin;

    .line 63
    .line 64
    :cond_3f
    const-string v11, "data_source_uuid"

    .line 65
    .line 66
    const-string v12, "package_name"

    .line 67
    .line 68
    const-string v7, "medical_data_source_row_id"

    .line 69
    .line 70
    const-string v8, "display_name"

    .line 71
    .line 72
    const-string v9, "fhir_base_uri"

    .line 73
    .line 74
    const-string v10, "fhir_version"

    .line 75
    .line 76
    invoke-static/range {v7 .. v12}, Ljava/util/List;->of(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;

    .line 77
    .line 78
    .line 79
    move-result-object p2

    .line 80
    sget-object v6, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->sLastModifiedTimeInInnerQuery:Ljava/lang/String;

    .line 81
    .line 82
    const-string v6, "last_data_update_time"

    .line 83
    .line 84
    const-string v7, "last_modified_time"

    .line 85
    .line 86
    filled-new-array {v5, v7, v6}, [Ljava/lang/Object;

    .line 87
    .line 88
    .line 89
    move-result-object v6

    .line 90
    const-string v8, "MAX(%1$s.%2$s) AS %3$s"

    .line 91
    .line 92
    invoke-static {v8, v6}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 93
    .line 94
    .line 95
    move-result-object v6

    .line 96
    const-string v8, "inner_query_result"

    .line 97
    .line 98
    const-string v9, "last_data_source_update_time"

    .line 99
    .line 100
    filled-new-array {v8, v7, v9}, [Ljava/lang/Object;

    .line 101
    .line 102
    .line 103
    move-result-object v7

    .line 104
    const-string v8, "%1$s.%2$s AS %3$s"

    .line 105
    .line 106
    invoke-static {v8, v7}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 107
    .line 108
    .line 109
    move-result-object v7

    .line 110
    new-instance v8, Ljava/util/ArrayList;

    .line 111
    .line 112
    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 113
    .line 114
    .line 115
    invoke-interface {v8, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 116
    .line 117
    .line 118
    invoke-interface {v8, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 119
    .line 120
    .line 121
    invoke-interface {v8, p2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 122
    .line 123
    .line 124
    new-instance v6, Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 125
    .line 126
    invoke-direct {v6, v1}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;-><init>(Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;)V

    .line 127
    .line 128
    .line 129
    invoke-virtual {v6, v0, p1}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;->addWhereInSQLRequestClause(Ljava/lang/String;Lcom/android/server/healthconnect/storage/request/ReadTableRequest;)V

    .line 130
    .line 131
    .line 132
    new-instance p1, Lcom/android/server/healthconnect/storage/utils/SqlJoin;

    .line 133
    .line 134
    const-string v1, "application_info_table"

    .line 135
    .line 136
    const-string v7, "row_id"

    .line 137
    .line 138
    invoke-direct {p1, v2, v1, p0, v7}, Lcom/android/server/healthconnect/storage/utils/SqlJoin;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 139
    .line 140
    .line 141
    iput-object v3, p1, Lcom/android/server/healthconnect/storage/utils/SqlJoin;->mJoinType:Ljava/lang/String;

    .line 142
    .line 143
    new-instance p0, Lcom/android/server/healthconnect/storage/utils/SqlJoin;

    .line 144
    .line 145
    invoke-direct {p0, v2, v5, v0, v4}, Lcom/android/server/healthconnect/storage/utils/SqlJoin;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 146
    .line 147
    .line 148
    const-string v0, "LEFT"

    .line 149
    .line 150
    iput-object v0, p0, Lcom/android/server/healthconnect/storage/utils/SqlJoin;->mJoinType:Ljava/lang/String;

    .line 151
    .line 152
    invoke-virtual {p1, p0}, Lcom/android/server/healthconnect/storage/utils/SqlJoin;->attachJoin(Lcom/android/server/healthconnect/storage/utils/SqlJoin;)V

    .line 153
    .line 154
    .line 155
    new-instance p0, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;

    .line 156
    .line 157
    invoke-direct {p0, v2}, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;-><init>(Ljava/lang/String;)V

    .line 158
    .line 159
    .line 160
    iput-object v6, p0, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mWhereClauses:Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 161
    .line 162
    iput-object p1, p0, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mJoinClause:Lcom/android/server/healthconnect/storage/utils/SqlJoin;

    .line 163
    .line 164
    iput-object v8, p0, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mColumnNames:Ljava/util/List;

    .line 165
    .line 166
    new-instance p1, Ljava/lang/StringBuilder;

    .line 167
    .line 168
    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    .line 169
    .line 170
    .line 171
    const/4 v0, 0x0

    .line 172
    invoke-virtual {p0, v0}, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->getReadCommand(Z)Ljava/lang/String;

    .line 173
    .line 174
    .line 175
    move-result-object p0

    .line 176
    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 177
    .line 178
    .line 179
    const-string p0, " GROUP BY "

    .line 180
    .line 181
    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 182
    .line 183
    .line 184
    const-string p0, ","

    .line 185
    .line 186
    invoke-static {p0, p2}, Ljava/lang/String;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    .line 187
    .line 188
    .line 189
    move-result-object p0

    .line 190
    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 191
    .line 192
    .line 193
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 194
    .line 195
    .line 196
    move-result-object p0

    .line 197
    return-object p0
.end method

.method public static getReadTableWhereClause(Ljava/util/List;)Lcom/android/server/healthconnect/storage/utils/WhereClauses;
    .registers 3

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
    const-string v1, "data_source_uuid"

    .line 9
    .line 10
    invoke-static {p0}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->getListOfHexStrings(Ljava/util/List;)Ljava/util/List;

    .line 11
    .line 12
    .line 13
    move-result-object p0

    .line 14
    invoke-virtual {v0, v1, p0}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;->addWhereInClauseWithoutQuotes(Ljava/lang/String;Ljava/util/List;)V

    .line 15
    .line 16
    .line 17
    return-object v0
.end method


# virtual methods
.method public final deleteMedicalDataSource(Ljava/util/UUID;Ljava/lang/String;)V
    .registers 8

    .line 1
    if-eqz p2, :cond_19

    .line 2
    .line 3
    iget-object v0, p0, Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper;->mAppInfoHelper:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

    .line 4
    .line 5
    invoke-virtual {v0, p2}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->getAppInfoId(Ljava/lang/String;)J

    .line 6
    .line 7
    .line 8
    move-result-wide v0

    .line 9
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 10
    .line 11
    .line 12
    move-result-object v2

    .line 13
    const-wide/16 v3, -0x1

    .line 14
    .line 15
    cmp-long v0, v0, v3

    .line 16
    .line 17
    if-eqz v0, :cond_13

    .line 18
    .line 19
    goto :goto_1a

    .line 20
    :cond_13
    const-string p0, "Deletion not permitted as app has inserted no data."

    .line 21
    .line 22
    invoke-static {p0}, Lcom/android/server/healthconnect/proto/Kind$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    .line 23
    .line 24
    .line 25
    return-void

    .line 26
    :cond_19
    const/4 v2, 0x0

    .line 27
    :goto_1a
    iget-object v0, p0, Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 28
    .line 29
    new-instance v1, Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper$$ExternalSyntheticLambda1;

    .line 30
    .line 31
    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    .line 32
    .line 33
    .line 34
    iput-object p0, v1, Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper;

    .line 35
    .line 36
    iput-object p1, v1, Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper$$ExternalSyntheticLambda1;->f$1:Ljava/util/UUID;

    .line 37
    .line 38
    iput-object v2, v1, Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper$$ExternalSyntheticLambda1;->f$2:Ljava/lang/Long;

    .line 39
    .line 40
    iput-object p2, v1, Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper$$ExternalSyntheticLambda1;->f$3:Ljava/lang/String;

    .line 41
    .line 42
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 43
    .line 44
    .line 45
    invoke-virtual {v0, v1}, Lcom/android/server/healthconnect/storage/TransactionManager;->runAsTransaction(Lcom/android/server/healthconnect/storage/TransactionManager$Runnable;)V

    .line 46
    .line 47
    .line 48
    return-void
.end method

.method public final getMedicalResourceTypesBelongingToDataSourceIds(Ljava/util/List;)Ljava/util/Set;
    .registers 6

    .line 1
    new-instance v0, Ljava/util/HashSet;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 4
    .line 5
    .line 6
    sget-object v1, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->sLastModifiedTimeInInnerQuery:Ljava/lang/String;

    .line 7
    .line 8
    new-instance v1, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;

    .line 9
    .line 10
    const-string v2, "medical_resource_table"

    .line 11
    .line 12
    invoke-direct {v1, v2}, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;-><init>(Ljava/lang/String;)V

    .line 13
    .line 14
    .line 15
    const/4 v2, 0x1

    .line 16
    iput-boolean v2, v1, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mDistinct:Z

    .line 17
    .line 18
    const-string v2, "medical_resource_type"

    .line 19
    .line 20
    invoke-static {v2}, Ljava/util/List;->of(Ljava/lang/Object;)Ljava/util/List;

    .line 21
    .line 22
    .line 23
    move-result-object v3

    .line 24
    iput-object v3, v1, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mColumnNames:Ljava/util/List;

    .line 25
    .line 26
    invoke-static {}, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->joinWithMedicalResourceIndicesTable()Lcom/android/server/healthconnect/storage/utils/SqlJoin;

    .line 27
    .line 28
    .line 29
    move-result-object v3

    .line 30
    invoke-static {p1, v3}, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->getJoinWithMedicalDataSourceFilterOnDataSourceIds(Ljava/util/List;Lcom/android/server/healthconnect/storage/utils/SqlJoin;)Lcom/android/server/healthconnect/storage/utils/SqlJoin;

    .line 31
    .line 32
    .line 33
    move-result-object p1

    .line 34
    iput-object p1, v1, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mJoinClause:Lcom/android/server/healthconnect/storage/utils/SqlJoin;

    .line 35
    .line 36
    iget-object p0, p0, Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 37
    .line 38
    invoke-virtual {p0, v1}, Lcom/android/server/healthconnect/storage/TransactionManager;->read(Lcom/android/server/healthconnect/storage/request/ReadTableRequest;)Landroid/database/Cursor;

    .line 39
    .line 40
    .line 41
    move-result-object p0

    .line 42
    :try_start_29
    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    .line 43
    .line 44
    .line 45
    move-result p1

    .line 46
    if-eqz p1, :cond_47

    .line 47
    .line 48
    :cond_2f
    invoke-interface {p0, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 49
    .line 50
    .line 51
    move-result p1

    .line 52
    invoke-interface {p0, p1}, Landroid/database/Cursor;->getInt(I)I

    .line 53
    .line 54
    .line 55
    move-result p1

    .line 56
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 57
    .line 58
    .line 59
    move-result-object p1

    .line 60
    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 61
    .line 62
    .line 63
    invoke-interface {p0}, Landroid/database/Cursor;->moveToNext()Z

    .line 64
    .line 65
    .line 66
    move-result p1
    :try_end_42
    .catchall {:try_start_29 .. :try_end_42} :catchall_45

    .line 67
    if-nez p1, :cond_2f

    .line 68
    .line 69
    goto :goto_47

    .line 70
    :catchall_45
    move-exception p1

    .line 71
    goto :goto_4b

    .line 72
    :cond_47
    :goto_47
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    .line 73
    .line 74
    .line 75
    return-object v0

    .line 76
    :goto_4b
    if-eqz p0, :cond_55

    .line 77
    .line 78
    :try_start_4d
    invoke-interface {p0}, Landroid/database/Cursor;->close()V
    :try_end_50
    .catchall {:try_start_4d .. :try_end_50} :catchall_51

    .line 79
    .line 80
    .line 81
    goto :goto_55

    .line 82
    :catchall_51
    move-exception p0

    .line 83
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 84
    .line 85
    .line 86
    :cond_55
    :goto_55
    throw p1
.end method

.method public final readMedicalDataSourcesAndAddAccessLog(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;Ljava/util/Set;Ljava/lang/String;Z)Ljava/util/List;
    .registers 13

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-virtual {v0}, Lcom/android/server/healthconnect/storage/TransactionManager;->getReadableDb()Landroid/database/sqlite/SQLiteDatabase;

    .line 5
    .line 6
    .line 7
    move-result-object v0

    .line 8
    invoke-virtual {v0, p2, v1}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    .line 9
    .line 10
    .line 11
    move-result-object p2

    .line 12
    :try_start_b
    invoke-static {p2}, Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper;->getMedicalDataSources(Landroid/database/Cursor;)Ljava/util/List;

    .line 13
    .line 14
    .line 15
    move-result-object v0
    :try_end_f
    .catchall {:try_start_b .. :try_end_f} :catchall_60

    .line 16
    invoke-interface {p2}, Landroid/database/Cursor;->close()V

    .line 17
    .line 18
    .line 19
    if-nez p5, :cond_5f

    .line 20
    .line 21
    invoke-interface {p3}, Ljava/util/Set;->isEmpty()Z

    .line 22
    .line 23
    .line 24
    move-result p2

    .line 25
    if-nez p2, :cond_5f

    .line 26
    .line 27
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    .line 28
    .line 29
    .line 30
    move-result p2

    .line 31
    if-nez p2, :cond_5f

    .line 32
    .line 33
    invoke-interface {v0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    .line 34
    .line 35
    .line 36
    move-result-object p2

    .line 37
    new-instance p5, Lcom/android/server/healthconnect/phr/storage/MedicalChangeLogsHelper$$ExternalSyntheticLambda0;

    .line 38
    .line 39
    const/4 v1, 0x2

    .line 40
    invoke-direct {p5, v1}, Lcom/android/server/healthconnect/phr/storage/MedicalChangeLogsHelper$$ExternalSyntheticLambda0;-><init>(I)V

    .line 41
    .line 42
    .line 43
    invoke-interface {p2, p5}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    .line 44
    .line 45
    .line 46
    move-result-object p2

    .line 47
    new-instance p5, Lcom/android/server/healthconnect/phr/storage/MedicalChangeLogsHelper$$ExternalSyntheticLambda0;

    .line 48
    .line 49
    const/4 v1, 0x1

    .line 50
    invoke-direct {p5, v1}, Lcom/android/server/healthconnect/phr/storage/MedicalChangeLogsHelper$$ExternalSyntheticLambda0;-><init>(I)V

    .line 51
    .line 52
    .line 53
    invoke-interface {p2, p5}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    .line 54
    .line 55
    .line 56
    move-result-object p2

    .line 57
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    .line 58
    .line 59
    .line 60
    move-result-object p5

    .line 61
    invoke-interface {p2, p5}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    .line 62
    .line 63
    .line 64
    move-result-object p2

    .line 65
    check-cast p2, Ljava/util/List;

    .line 66
    .line 67
    invoke-virtual {p0, p2}, Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper;->getMedicalResourceTypesBelongingToDataSourceIds(Ljava/util/List;)Ljava/util/Set;

    .line 68
    .line 69
    .line 70
    move-result-object p2

    .line 71
    new-instance p5, Ljava/util/HashSet;

    .line 72
    .line 73
    invoke-direct {p5, p2}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 74
    .line 75
    .line 76
    invoke-interface {p5, p3}, Ljava/util/Set;->retainAll(Ljava/util/Collection;)Z

    .line 77
    .line 78
    .line 79
    invoke-interface {p5}, Ljava/util/Set;->isEmpty()Z

    .line 80
    .line 81
    .line 82
    move-result p2

    .line 83
    if-nez p2, :cond_5f

    .line 84
    .line 85
    iget-object v1, p0, Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper;->mAccessLogsHelper:Lcom/android/server/healthconnect/common/accesslog/AccessLogsHelper;

    .line 86
    .line 87
    sget-object v4, Ljava/util/Collections;->EMPTY_SET:Ljava/util/Set;

    .line 88
    .line 89
    const/4 v5, 0x2

    .line 90
    const/4 v6, 0x1

    .line 91
    move-object v2, p1

    .line 92
    move-object v3, p4

    .line 93
    invoke-virtual/range {v1 .. v6}, Lcom/android/server/healthconnect/common/accesslog/AccessLogsHelper;->addAccessLog(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;Ljava/util/Set;IZ)V

    .line 94
    .line 95
    .line 96
    :cond_5f
    return-object v0

    .line 97
    :catchall_60
    move-exception v0

    .line 98
    move-object p0, v0

    .line 99
    if-eqz p2, :cond_6d

    .line 100
    .line 101
    :try_start_64
    invoke-interface {p2}, Landroid/database/Cursor;->close()V
    :try_end_67
    .catchall {:try_start_64 .. :try_end_67} :catchall_68

    .line 102
    .line 103
    .line 104
    goto :goto_6d

    .line 105
    :catchall_68
    move-exception v0

    .line 106
    move-object p1, v0

    .line 107
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 108
    .line 109
    .line 110
    :cond_6d
    :goto_6d
    throw p0
.end method
