.class public final Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# static fields
.field static final DATA_SOURCE_ID_COLUMN_NAME:Ljava/lang/String; = "data_source_id"

.field public static final DELETE_ON_IDS_WHERE_CLAUSE:Ljava/lang/String;

.field static final FHIR_DATA_COLUMN_NAME:Ljava/lang/String; = "fhir_data"

.field static final FHIR_RESOURCE_ID_COLUMN_NAME:Ljava/lang/String; = "fhir_resource_id"

.field static final FHIR_RESOURCE_TYPE_COLUMN_NAME:Ljava/lang/String; = "fhir_resource_type"

.field static final MEDICAL_RESOURCE_TABLE_NAME:Ljava/lang/String; = "medical_resource_table"

.field public static final RESOURCES_JOIN_DATA_SOURCES_JOIN_INDICES:Ljava/lang/String;

.field public static final SELECT_ON_IDS_WHERE_CLAUSE:Ljava/lang/String;

.field public static final sLastModifiedTimeInInnerQuery:Ljava/lang/String;

.field public static final sMedicalResourceColumns:Ljava/util/List;

.field public static final sMedicalResourceLastModifiedTime:Ljava/lang/String;


# instance fields
.field public mAccessLogsHelper:Lcom/android/server/healthconnect/common/accesslog/AccessLogsHelper;

.field public mAppInfoHelper:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

.field public mMedicalChangeLogsHelper:Lcom/android/server/healthconnect/phr/storage/MedicalChangeLogsHelper;

.field public mMedicalDataSourceHelper:Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper;

.field public mTimeSource:Lcom/android/server/healthconnect/utils/TimeSourceImpl;

.field public mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;


# direct methods
.method static constructor <clinit>()V
    .registers 8

    .line 1
    const-string v0, "inner_query_result"

    .line 2
    .line 3
    const-string v1, "last_modified_time"

    .line 4
    .line 5
    const-string v2, "medical_resource_last_modified_time"

    .line 6
    .line 7
    filled-new-array {v0, v1, v2}, [Ljava/lang/Object;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    const-string v3, "%1$s.%2$s AS %3$s"

    .line 12
    .line 13
    invoke-static {v3, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 14
    .line 15
    .line 16
    move-result-object v0

    .line 17
    sput-object v0, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->sLastModifiedTimeInInnerQuery:Ljava/lang/String;

    .line 18
    .line 19
    const-string v0, "medical_resource_table"

    .line 20
    .line 21
    filled-new-array {v0, v1, v2}, [Ljava/lang/Object;

    .line 22
    .line 23
    .line 24
    move-result-object v0

    .line 25
    invoke-static {v3, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 26
    .line 27
    .line 28
    move-result-object v0

    .line 29
    sput-object v0, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->sMedicalResourceLastModifiedTime:Ljava/lang/String;

    .line 30
    .line 31
    sget-object v0, Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper;->UNIQUE_COLUMNS_INFO:Ljava/util/List;

    .line 32
    .line 33
    const-string v6, "medical_resource_type"

    .line 34
    .line 35
    const-string v7, "data_source_uuid"

    .line 36
    .line 37
    const-string v1, "medical_resource_row_id"

    .line 38
    .line 39
    const-string v2, "fhir_resource_type"

    .line 40
    .line 41
    const-string v3, "fhir_resource_id"

    .line 42
    .line 43
    const-string v4, "fhir_data"

    .line 44
    .line 45
    const-string v5, "fhir_version"

    .line 46
    .line 47
    invoke-static/range {v1 .. v7}, Ljava/util/List;->of(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;

    .line 48
    .line 49
    .line 50
    move-result-object v0

    .line 51
    sput-object v0, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->sMedicalResourceColumns:Ljava/util/List;

    .line 52
    .line 53
    const-string v0, "(medical_data_source_table.data_source_uuid,medical_resource_table.fhir_resource_type,medical_resource_table.fhir_resource_id) IN "

    .line 54
    .line 55
    sput-object v0, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->SELECT_ON_IDS_WHERE_CLAUSE:Ljava/lang/String;

    .line 56
    .line 57
    const-string v0, "medical_resource_table.medical_resource_row_id IN (SELECT medical_resource_row_id FROM medical_resource_table INNER JOIN medical_data_source_table ON medical_resource_table.data_source_id=medical_data_source_table.medical_data_source_row_id WHERE (medical_data_source_table.data_source_uuid,fhir_resource_type,fhir_resource_id) IN "

    .line 58
    .line 59
    sput-object v0, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->DELETE_ON_IDS_WHERE_CLAUSE:Ljava/lang/String;

    .line 60
    .line 61
    const-string v0, "medical_resource_table INNER JOIN medical_resource_indices_table ON medical_resource_table.medical_resource_row_id = medical_resource_indices_table.medical_resource_id INNER JOIN medical_data_source_table ON medical_resource_table.data_source_id = medical_data_source_table.medical_data_source_row_id"

    .line 62
    .line 63
    sput-object v0, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->RESOURCES_JOIN_DATA_SOURCES_JOIN_INDICES:Ljava/lang/String;

    .line 64
    .line 65
    return-void
.end method

.method public static appendMedicalResourceId(Landroid/health/connect/MedicalResourceId;Ljava/lang/StringBuilder;[Ljava/lang/String;I)I
    .registers 5

    .line 1
    const-string v0, "("

    .line 2
    .line 3
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4
    .line 5
    .line 6
    invoke-virtual {p0}, Landroid/health/connect/MedicalResourceId;->getDataSourceId()Ljava/lang/String;

    .line 7
    .line 8
    .line 9
    move-result-object v0

    .line 10
    invoke-static {v0}, Ljava/util/UUID;->fromString(Ljava/lang/String;)Ljava/util/UUID;

    .line 11
    .line 12
    .line 13
    move-result-object v0

    .line 14
    invoke-static {v0}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->getHexString(Ljava/util/UUID;)Ljava/lang/String;

    .line 15
    .line 16
    .line 17
    move-result-object v0

    .line 18
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 19
    .line 20
    .line 21
    const-string v0, ",?,?),"

    .line 22
    .line 23
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 24
    .line 25
    .line 26
    add-int/lit8 p1, p3, 0x1

    .line 27
    .line 28
    invoke-virtual {p0}, Landroid/health/connect/MedicalResourceId;->getFhirResourceType()I

    .line 29
    .line 30
    .line 31
    move-result v0

    .line 32
    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 33
    .line 34
    .line 35
    move-result-object v0

    .line 36
    aput-object v0, p2, p3

    .line 37
    .line 38
    add-int/lit8 p3, p3, 0x2

    .line 39
    .line 40
    invoke-virtual {p0}, Landroid/health/connect/MedicalResourceId;->getFhirResourceId()Ljava/lang/String;

    .line 41
    .line 42
    .line 43
    move-result-object p0

    .line 44
    aput-object p0, p2, p1

    .line 45
    .line 46
    return p3
.end method

.method public static getContentValues(JLcom/android/server/healthconnect/phr/UpsertMedicalResourceInternalRequest;Ljava/time/Instant;)Landroid/content/ContentValues;
    .registers 6

    .line 1
    new-instance v0, Landroid/content/ContentValues;

    .line 2
    .line 3
    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 4
    .line 5
    .line 6
    const-string v1, "data_source_id"

    .line 7
    .line 8
    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 9
    .line 10
    .line 11
    move-result-object p0

    .line 12
    invoke-virtual {v0, v1, p0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 13
    .line 14
    .line 15
    const-string p0, "fhir_data"

    .line 16
    .line 17
    iget-object p1, p2, Lcom/android/server/healthconnect/phr/UpsertMedicalResourceInternalRequest;->mData:Ljava/lang/String;

    .line 18
    .line 19
    invoke-virtual {v0, p0, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 20
    .line 21
    .line 22
    iget p0, p2, Lcom/android/server/healthconnect/phr/UpsertMedicalResourceInternalRequest;->mFhirResourceType:I

    .line 23
    .line 24
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 25
    .line 26
    .line 27
    move-result-object p0

    .line 28
    const-string p1, "fhir_resource_type"

    .line 29
    .line 30
    invoke-virtual {v0, p1, p0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 31
    .line 32
    .line 33
    const-string p0, "fhir_resource_id"

    .line 34
    .line 35
    iget-object p1, p2, Lcom/android/server/healthconnect/phr/UpsertMedicalResourceInternalRequest;->mFhirResourceId:Ljava/lang/String;

    .line 36
    .line 37
    invoke-virtual {v0, p0, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 38
    .line 39
    .line 40
    invoke-virtual {p3}, Ljava/time/Instant;->toEpochMilli()J

    .line 41
    .line 42
    .line 43
    move-result-wide p0

    .line 44
    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 45
    .line 46
    .line 47
    move-result-object p0

    .line 48
    const-string p1, "last_modified_time"

    .line 49
    .line 50
    invoke-virtual {v0, p1, p0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 51
    .line 52
    .line 53
    return-object v0
.end method

.method public static getFilteredReadRequestForDistinctResourceTypes(Ljava/util/List;Ljava/util/Set;J)Lcom/android/server/healthconnect/storage/request/ReadTableRequest;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/util/UUID;",
            ">;",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;J)",
            "Lcom/android/server/healthconnect/storage/request/ReadTableRequest;"
        }
    .end annotation

    .line 1
    new-instance v0, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;

    .line 2
    .line 3
    const-string v1, "medical_resource_table"

    .line 4
    .line 5
    invoke-direct {v0, v1}, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    const/4 v1, 0x1

    .line 9
    iput-boolean v1, v0, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mDistinct:Z

    .line 10
    .line 11
    const-string v1, "medical_resource_type"

    .line 12
    .line 13
    invoke-static {v1}, Ljava/util/List;->of(Ljava/lang/Object;)Ljava/util/List;

    .line 14
    .line 15
    .line 16
    move-result-object v1

    .line 17
    iput-object v1, v0, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mColumnNames:Ljava/util/List;

    .line 18
    .line 19
    invoke-static {p1}, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->getJoinWithIndicesTableFilterOnMedicalResourceTypes(Ljava/util/Set;)Lcom/android/server/healthconnect/storage/utils/SqlJoin;

    .line 20
    .line 21
    .line 22
    move-result-object p1

    .line 23
    invoke-static {p0, p2, p3, p1}, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->getJoinWithMedicalDataSourceFilterOnDataSourceIdsAndAppId(Ljava/util/List;JLcom/android/server/healthconnect/storage/utils/SqlJoin;)Lcom/android/server/healthconnect/storage/utils/SqlJoin;

    .line 24
    .line 25
    .line 26
    move-result-object p0

    .line 27
    iput-object p0, v0, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mJoinClause:Lcom/android/server/healthconnect/storage/utils/SqlJoin;

    .line 28
    .line 29
    return-object v0
.end method

.method public static getFilteredReadRequestForResources(Ljava/util/List;Ljava/util/Set;Ljava/lang/Long;)Lcom/android/server/healthconnect/storage/request/ReadTableRequest;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/util/UUID;",
            ">;",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;",
            "Ljava/lang/Long;",
            ")",
            "Lcom/android/server/healthconnect/storage/request/ReadTableRequest;"
        }
    .end annotation

    .line 1
    new-instance v0, Ljava/util/ArrayList;

    .line 2
    .line 3
    sget-object v1, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->sMedicalResourceColumns:Ljava/util/List;

    .line 4
    .line 5
    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 6
    .line 7
    .line 8
    sget-object v1, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->sLastModifiedTimeInInnerQuery:Ljava/lang/String;

    .line 9
    .line 10
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 11
    .line 12
    .line 13
    new-instance v1, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;

    .line 14
    .line 15
    const-string v2, "medical_resource_table"

    .line 16
    .line 17
    invoke-direct {v1, v2}, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;-><init>(Ljava/lang/String;)V

    .line 18
    .line 19
    .line 20
    iput-object v0, v1, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mColumnNames:Ljava/util/List;

    .line 21
    .line 22
    if-nez p2, :cond_20

    .line 23
    .line 24
    invoke-static {p1}, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->getJoinWithIndicesTableFilterOnMedicalResourceTypes(Ljava/util/Set;)Lcom/android/server/healthconnect/storage/utils/SqlJoin;

    .line 25
    .line 26
    .line 27
    move-result-object p1

    .line 28
    invoke-static {p0, p1}, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->getJoinWithMedicalDataSourceFilterOnDataSourceIds(Ljava/util/List;Lcom/android/server/healthconnect/storage/utils/SqlJoin;)Lcom/android/server/healthconnect/storage/utils/SqlJoin;

    .line 29
    .line 30
    .line 31
    move-result-object p0

    .line 32
    goto :goto_2c

    .line 33
    :cond_20
    invoke-virtual {p2}, Ljava/lang/Long;->longValue()J

    .line 34
    .line 35
    .line 36
    move-result-wide v2

    .line 37
    invoke-static {p1}, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->getJoinWithIndicesTableFilterOnMedicalResourceTypes(Ljava/util/Set;)Lcom/android/server/healthconnect/storage/utils/SqlJoin;

    .line 38
    .line 39
    .line 40
    move-result-object p1

    .line 41
    invoke-static {p0, v2, v3, p1}, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->getJoinWithMedicalDataSourceFilterOnDataSourceIdsAndAppId(Ljava/util/List;JLcom/android/server/healthconnect/storage/utils/SqlJoin;)Lcom/android/server/healthconnect/storage/utils/SqlJoin;

    .line 42
    .line 43
    .line 44
    move-result-object p0

    .line 45
    :goto_2c
    iput-object p0, v1, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mJoinClause:Lcom/android/server/healthconnect/storage/utils/SqlJoin;

    .line 46
    .line 47
    return-object v1
.end method

.method public static getJoinWithIndicesTableFilterOnMedicalResourceTypes(Ljava/util/Set;)Lcom/android/server/healthconnect/storage/utils/SqlJoin;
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
    new-instance v1, Ljava/util/ArrayList;

    .line 9
    .line 10
    invoke-direct {v1, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 11
    .line 12
    .line 13
    const-string p0, "medical_resource_type"

    .line 14
    .line 15
    invoke-virtual {v0, p0, v1}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;->addWhereInIntsClause(Ljava/lang/String;Ljava/util/Collection;)V

    .line 16
    .line 17
    .line 18
    invoke-static {}, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->joinWithMedicalResourceIndicesTable()Lcom/android/server/healthconnect/storage/utils/SqlJoin;

    .line 19
    .line 20
    .line 21
    move-result-object p0

    .line 22
    iput-object v0, p0, Lcom/android/server/healthconnect/storage/utils/SqlJoin;->mTableToJoinWhereClause:Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 23
    .line 24
    return-object p0
.end method

.method public static getJoinWithMedicalDataSourceFilterOnDataSourceIds(Ljava/util/List;Lcom/android/server/healthconnect/storage/utils/SqlJoin;)Lcom/android/server/healthconnect/storage/utils/SqlJoin;
    .registers 5

    .line 1
    invoke-static {}, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->joinWithMedicalDataSourceTable()Lcom/android/server/healthconnect/storage/utils/SqlJoin;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    new-instance v1, Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 6
    .line 7
    sget-object v2, Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;->AND:Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;

    .line 8
    .line 9
    invoke-direct {v1, v2}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;-><init>(Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;)V

    .line 10
    .line 11
    .line 12
    sget-object v2, Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper;->UNIQUE_COLUMNS_INFO:Ljava/util/List;

    .line 13
    .line 14
    const-string v2, "data_source_uuid"

    .line 15
    .line 16
    invoke-static {p0}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->getListOfHexStrings(Ljava/util/List;)Ljava/util/List;

    .line 17
    .line 18
    .line 19
    move-result-object p0

    .line 20
    invoke-virtual {v1, v2, p0}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;->addWhereInClauseWithoutQuotes(Ljava/lang/String;Ljava/util/List;)V

    .line 21
    .line 22
    .line 23
    iput-object v1, v0, Lcom/android/server/healthconnect/storage/utils/SqlJoin;->mTableToJoinWhereClause:Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 24
    .line 25
    invoke-virtual {v0, p1}, Lcom/android/server/healthconnect/storage/utils/SqlJoin;->attachJoin(Lcom/android/server/healthconnect/storage/utils/SqlJoin;)V

    .line 26
    .line 27
    .line 28
    return-object v0
.end method

.method public static getJoinWithMedicalDataSourceFilterOnDataSourceIdsAndAppId(Ljava/util/List;JLcom/android/server/healthconnect/storage/utils/SqlJoin;)Lcom/android/server/healthconnect/storage/utils/SqlJoin;
    .registers 7

    .line 1
    invoke-static {}, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->joinWithMedicalDataSourceTable()Lcom/android/server/healthconnect/storage/utils/SqlJoin;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    new-instance v1, Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 6
    .line 7
    sget-object v2, Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;->AND:Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;

    .line 8
    .line 9
    invoke-direct {v1, v2}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;-><init>(Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;)V

    .line 10
    .line 11
    .line 12
    sget-object v2, Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper;->UNIQUE_COLUMNS_INFO:Ljava/util/List;

    .line 13
    .line 14
    const-string v2, "app_info_id"

    .line 15
    .line 16
    invoke-static {p1, p2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    .line 17
    .line 18
    .line 19
    move-result-object p1

    .line 20
    invoke-virtual {v1, v2, p1}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;->addWhereEqualsClause(Ljava/lang/String;Ljava/lang/String;)V

    .line 21
    .line 22
    .line 23
    const-string p1, "data_source_uuid"

    .line 24
    .line 25
    invoke-static {p0}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->getListOfHexStrings(Ljava/util/List;)Ljava/util/List;

    .line 26
    .line 27
    .line 28
    move-result-object p0

    .line 29
    invoke-virtual {v1, p1, p0}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;->addWhereInClauseWithoutQuotes(Ljava/lang/String;Ljava/util/List;)V

    .line 30
    .line 31
    .line 32
    iput-object v1, v0, Lcom/android/server/healthconnect/storage/utils/SqlJoin;->mTableToJoinWhereClause:Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 33
    .line 34
    invoke-virtual {v0, p3}, Lcom/android/server/healthconnect/storage/utils/SqlJoin;->attachJoin(Lcom/android/server/healthconnect/storage/utils/SqlJoin;)V

    .line 35
    .line 36
    .line 37
    return-object v0
.end method

.method public static getMedicalResource(Landroid/database/Cursor;)Landroid/health/connect/datatypes/MedicalResource;
    .registers 12

    .line 1
    const-string v0, "fhir_resource_type"

    .line 2
    .line 3
    invoke-static {p0, v0}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->getCursorInt(Landroid/database/Cursor;Ljava/lang/String;)I

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    new-instance v1, Landroid/health/connect/datatypes/FhirResource$Builder;

    .line 8
    .line 9
    const-string v2, "fhir_resource_id"

    .line 10
    .line 11
    invoke-interface {p0, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 12
    .line 13
    .line 14
    move-result v2

    .line 15
    invoke-interface {p0, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    .line 16
    .line 17
    .line 18
    move-result-object v2

    .line 19
    const-string v3, "fhir_data"

    .line 20
    .line 21
    invoke-interface {p0, v3}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 22
    .line 23
    .line 24
    move-result v3

    .line 25
    invoke-interface {p0, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    .line 26
    .line 27
    .line 28
    move-result-object v3

    .line 29
    invoke-direct {v1, v0, v2, v3}, Landroid/health/connect/datatypes/FhirResource$Builder;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    .line 30
    .line 31
    .line 32
    invoke-virtual {v1}, Landroid/health/connect/datatypes/FhirResource$Builder;->build()Landroid/health/connect/datatypes/FhirResource;

    .line 33
    .line 34
    .line 35
    move-result-object v8

    .line 36
    sget-object v0, Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper;->UNIQUE_COLUMNS_INFO:Ljava/util/List;

    .line 37
    .line 38
    const-string v0, "fhir_version"

    .line 39
    .line 40
    invoke-interface {p0, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 41
    .line 42
    .line 43
    move-result v0

    .line 44
    invoke-interface {p0, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    .line 45
    .line 46
    .line 47
    move-result-object v0

    .line 48
    invoke-static {v0}, Landroid/health/connect/datatypes/FhirVersion;->parseFhirVersion(Ljava/lang/String;)Landroid/health/connect/datatypes/FhirVersion;

    .line 49
    .line 50
    .line 51
    move-result-object v7

    .line 52
    const-string v0, "medical_resource_last_modified_time"

    .line 53
    .line 54
    invoke-interface {p0, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 55
    .line 56
    .line 57
    move-result v0

    .line 58
    invoke-interface {p0, v0}, Landroid/database/Cursor;->getLong(I)J

    .line 59
    .line 60
    .line 61
    move-result-wide v9

    .line 62
    new-instance v4, Landroid/health/connect/datatypes/MedicalResource;

    .line 63
    .line 64
    const-string v0, "medical_resource_type"

    .line 65
    .line 66
    invoke-interface {p0, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 67
    .line 68
    .line 69
    move-result v0

    .line 70
    invoke-interface {p0, v0}, Landroid/database/Cursor;->getInt(I)I

    .line 71
    .line 72
    .line 73
    move-result v5

    .line 74
    const-string v0, "data_source_uuid"

    .line 75
    .line 76
    invoke-interface {p0, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 77
    .line 78
    .line 79
    move-result v0

    .line 80
    invoke-interface {p0, v0}, Landroid/database/Cursor;->getBlob(I)[B

    .line 81
    .line 82
    .line 83
    move-result-object p0

    .line 84
    invoke-static {p0}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->convertBytesToUUID([B)Ljava/util/UUID;

    .line 85
    .line 86
    .line 87
    move-result-object p0

    .line 88
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 89
    .line 90
    .line 91
    move-result-object v6

    .line 92
    invoke-direct/range {v4 .. v10}, Landroid/health/connect/datatypes/MedicalResource;-><init>(ILjava/lang/String;Landroid/health/connect/datatypes/FhirVersion;Landroid/health/connect/datatypes/FhirResource;J)V

    .line 93
    .line 94
    .line 95
    return-object v4
.end method

.method public static getMedicalResourceColumns()Ljava/lang/String;
    .registers 2

    .line 1
    new-instance v0, Ljava/util/ArrayList;

    .line 2
    .line 3
    sget-object v1, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->sMedicalResourceColumns:Ljava/util/List;

    .line 4
    .line 5
    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 6
    .line 7
    .line 8
    sget-object v1, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->sMedicalResourceLastModifiedTime:Ljava/lang/String;

    .line 9
    .line 10
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 11
    .line 12
    .line 13
    const-string v1, ","

    .line 14
    .line 15
    invoke-static {v1, v0}, Ljava/lang/String;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    .line 16
    .line 17
    .line 18
    move-result-object v0

    .line 19
    return-object v0
.end method

.method public static getMedicalResources(Landroid/database/Cursor;Lcom/android/server/healthconnect/phr/PhrPageTokenWrapper;II)Lcom/android/server/healthconnect/phr/ReadMedicalResourcesInternalResponse;
    .registers 9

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
    if-gt v0, v1, :cond_96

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
    if-eqz v1, :cond_60

    .line 20
    .line 21
    const-wide/16 v1, -0x1

    .line 22
    .line 23
    :cond_16
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 24
    .line 25
    .line 26
    move-result v3

    .line 27
    if-lt v3, p2, :cond_49

    .line 28
    .line 29
    const-wide/16 v3, 0x0

    .line 30
    .line 31
    cmp-long p0, v1, v3

    .line 32
    .line 33
    if-ltz p0, :cond_43

    .line 34
    .line 35
    new-instance p2, Lcom/android/server/healthconnect/phr/PhrPageTokenWrapper;

    .line 36
    .line 37
    iget-object p1, p1, Lcom/android/server/healthconnect/phr/PhrPageTokenWrapper;->mRequest:Landroid/health/connect/ReadMedicalResourcesInitialRequest;

    .line 38
    .line 39
    invoke-direct {p2, p1, v1, v2}, Lcom/android/server/healthconnect/phr/PhrPageTokenWrapper;-><init>(Landroid/health/connect/ReadMedicalResourcesInitialRequest;J)V

    .line 40
    .line 41
    .line 42
    if-ltz p0, :cond_3c

    .line 43
    .line 44
    invoke-static {}, Ljava/util/Base64;->getEncoder()Ljava/util/Base64$Encoder;

    .line 45
    .line 46
    .line 47
    move-result-object p0

    .line 48
    invoke-virtual {p2}, Lcom/android/server/healthconnect/phr/PhrPageTokenWrapper;->toReadableTokenString()Ljava/lang/String;

    .line 49
    .line 50
    .line 51
    move-result-object p1

    .line 52
    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    .line 53
    .line 54
    .line 55
    move-result-object p1

    .line 56
    invoke-virtual {p0, p1}, Ljava/util/Base64$Encoder;->encodeToString([B)Ljava/lang/String;

    .line 57
    .line 58
    .line 59
    move-result-object p0

    .line 60
    goto :goto_61

    .line 61
    :cond_3c
    const-string p0, "cannot encode when mLastRowId is negative"

    .line 62
    .line 63
    invoke-static {p0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    .line 64
    .line 65
    .line 66
    :goto_41
    const/4 p0, 0x0

    .line 67
    return-object p0

    .line 68
    :cond_43
    const-string p0, "cannot set mLastRowId to negative"

    .line 69
    .line 70
    invoke-static {p0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    .line 71
    .line 72
    .line 73
    goto :goto_41

    .line 74
    :cond_49
    invoke-static {p0}, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->getMedicalResource(Landroid/database/Cursor;)Landroid/health/connect/datatypes/MedicalResource;

    .line 75
    .line 76
    .line 77
    move-result-object v1

    .line 78
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 79
    .line 80
    .line 81
    const-string v1, "medical_resource_row_id"

    .line 82
    .line 83
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 84
    .line 85
    .line 86
    move-result v1

    .line 87
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getLong(I)J

    .line 88
    .line 89
    .line 90
    move-result-wide v1

    .line 91
    invoke-interface {p0}, Landroid/database/Cursor;->moveToNext()Z

    .line 92
    .line 93
    .line 94
    move-result v3

    .line 95
    if-nez v3, :cond_16

    .line 96
    .line 97
    :cond_60
    const/4 p0, 0x0

    .line 98
    :goto_61
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 99
    .line 100
    .line 101
    move-result p1

    .line 102
    sub-int/2addr p3, p1

    .line 103
    new-instance p1, Lcom/android/server/healthconnect/phr/ReadMedicalResourcesInternalResponse;

    .line 104
    .line 105
    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    .line 106
    .line 107
    .line 108
    if-nez p0, :cond_84

    .line 109
    .line 110
    if-gtz p3, :cond_70

    .line 111
    .line 112
    goto :goto_84

    .line 113
    :cond_70
    new-instance p0, Ljava/lang/IllegalArgumentException;

    .line 114
    .line 115
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 116
    .line 117
    .line 118
    move-result-object p1

    .line 119
    filled-new-array {p1}, [Ljava/lang/Object;

    .line 120
    .line 121
    .line 122
    move-result-object p1

    .line 123
    const-string p2, "Remaining count must be 0 to have a null next page token, but was %d"

    .line 124
    .line 125
    invoke-static {p2, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 126
    .line 127
    .line 128
    move-result-object p1

    .line 129
    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 130
    .line 131
    .line 132
    throw p0

    .line 133
    :cond_84
    :goto_84
    if-eqz p0, :cond_8f

    .line 134
    .line 135
    if-eqz p3, :cond_89

    .line 136
    .line 137
    goto :goto_8f

    .line 138
    :cond_89
    const-string p0, "Next page token provided with no remaining data"

    .line 139
    .line 140
    invoke-static {p0}, Lcom/android/server/healthconnect/proto/Kind$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    .line 141
    .line 142
    .line 143
    goto :goto_41

    .line 144
    :cond_8f
    :goto_8f
    iput-object v0, p1, Lcom/android/server/healthconnect/phr/ReadMedicalResourcesInternalResponse;->mMedicalResources:Ljava/util/List;

    .line 145
    .line 146
    iput-object p0, p1, Lcom/android/server/healthconnect/phr/ReadMedicalResourcesInternalResponse;->mPageToken:Ljava/lang/String;

    .line 147
    .line 148
    iput p3, p1, Lcom/android/server/healthconnect/phr/ReadMedicalResourcesInternalResponse;->mRemainingCount:I

    .line 149
    .line 150
    return-object p1

    .line 151
    :cond_96
    const-string p0, "Too many resources in the cursor. Max allowed: 100000"

    .line 152
    .line 153
    invoke-static {p0}, Lcom/android/server/healthconnect/proto/Kind$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    .line 154
    .line 155
    .line 156
    goto :goto_41
.end method

.method public static getMedicalResources(Landroid/database/sqlite/SQLiteDatabase;Lcom/android/server/healthconnect/storage/request/ReadTableRequest;Lcom/android/server/healthconnect/phr/PhrPageTokenWrapper;I)Lcom/android/server/healthconnect/phr/ReadMedicalResourcesInternalResponse;
    .registers 7

    .line 157
    iget-object v0, p1, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mFinalLimit:Ljava/lang/Integer;

    const/4 v1, 0x0

    .line 158
    iput-object v1, p1, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mFinalLimit:Ljava/lang/Integer;

    .line 159
    invoke-static {p0, p1}, Lcom/android/server/healthconnect/storage/TransactionManager;->count(Landroid/database/sqlite/SQLiteDatabase;Lcom/android/server/healthconnect/storage/request/ReadTableRequest;)I

    move-result v2

    .line 160
    iput-object v0, p1, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mFinalLimit:Ljava/lang/Integer;

    .line 161
    invoke-virtual {p1}, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->getReadCommand()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1, v1}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p0

    .line 162
    :try_start_13
    invoke-static {p0, p2, p3, v2}, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->getMedicalResources(Landroid/database/Cursor;Lcom/android/server/healthconnect/phr/PhrPageTokenWrapper;II)Lcom/android/server/healthconnect/phr/ReadMedicalResourcesInternalResponse;

    move-result-object p1
    :try_end_17
    .catchall {:try_start_13 .. :try_end_17} :catchall_1b

    .line 163
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    return-object p1

    :catchall_1b
    move-exception p1

    if-eqz p0, :cond_26

    .line 164
    :try_start_1e
    invoke-interface {p0}, Landroid/database/Cursor;->close()V
    :try_end_21
    .catchall {:try_start_1e .. :try_end_21} :catchall_22

    goto :goto_26

    :catchall_22
    move-exception p0

    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_26
    :goto_26
    throw p1
.end method

.method public static getMedicalResources(Landroid/database/Cursor;)Ljava/util/List;
    .registers 3

    .line 165
    invoke-interface {p0}, Landroid/database/Cursor;->getCount()I

    move-result v0

    const v1, 0x186a0

    if-gt v0, v1, :cond_25

    .line 166
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 167
    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v1

    if-eqz v1, :cond_21

    .line 168
    :cond_14
    invoke-static {p0}, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->getMedicalResource(Landroid/database/Cursor;)Landroid/health/connect/datatypes/MedicalResource;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 169
    invoke-interface {p0}, Landroid/database/Cursor;->moveToNext()Z

    move-result v1

    if-nez v1, :cond_14

    .line 170
    :cond_21
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    return-object v0

    .line 171
    :cond_25
    const-string p0, "Too many resources in the cursor. Max allowed: 100000"

    invoke-static {p0}, Lcom/android/server/healthconnect/proto/Kind$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public static getReadQueryForMedicalResourceTypeToDataSourceIdsMap()Ljava/lang/String;
    .registers 8

    .line 1
    new-instance v0, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;

    .line 2
    .line 3
    const-string v1, "medical_resource_table"

    .line 4
    .line 5
    invoke-direct {v0, v1}, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    const/4 v1, 0x1

    .line 9
    iput-boolean v1, v0, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mDistinct:Z

    .line 10
    .line 11
    const-string v1, "medical_resource_type"

    .line 12
    .line 13
    const-string v2, "data_source_id"

    .line 14
    .line 15
    invoke-static {v1, v2}, Ljava/util/List;->of(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;

    .line 16
    .line 17
    .line 18
    move-result-object v1

    .line 19
    iput-object v1, v0, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mColumnNames:Ljava/util/List;

    .line 20
    .line 21
    invoke-static {}, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->joinWithMedicalResourceIndicesTable()Lcom/android/server/healthconnect/storage/utils/SqlJoin;

    .line 22
    .line 23
    .line 24
    move-result-object v1

    .line 25
    iput-object v1, v0, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mJoinClause:Lcom/android/server/healthconnect/storage/utils/SqlJoin;

    .line 26
    .line 27
    const/4 v1, 0x0

    .line 28
    invoke-virtual {v0, v1}, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->getReadCommand(Z)Ljava/lang/String;

    .line 29
    .line 30
    .line 31
    move-result-object v6

    .line 32
    const-string v7, "medical_resource_type"

    .line 33
    .line 34
    const-string v2, "medical_resource_type"

    .line 35
    .line 36
    const-string v3, "data_source_id"

    .line 37
    .line 38
    const-string v4, ","

    .line 39
    .line 40
    const-string v5, "data_source_id"

    .line 41
    .line 42
    filled-new-array/range {v2 .. v7}, [Ljava/lang/Object;

    .line 43
    .line 44
    .line 45
    move-result-object v0

    .line 46
    const-string v1, "SELECT %1$s, GROUP_CONCAT(%2$s, \'%3$s\') AS %4$s FROM (%5$s) GROUP BY %6$s"

    .line 47
    .line 48
    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 49
    .line 50
    .line 51
    move-result-object v0

    .line 52
    return-object v0
.end method

.method public static getReadTableRequestUsingPageSizeAndLastRowId(IJ)Lcom/android/server/healthconnect/storage/request/ReadTableRequest;
    .registers 8

    .line 1
    new-instance v0, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;

    .line 2
    .line 3
    const-string v1, "medical_resource_table"

    .line 4
    .line 5
    invoke-direct {v0, v1}, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    new-instance v1, Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 9
    .line 10
    sget-object v2, Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;->AND:Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;

    .line 11
    .line 12
    invoke-direct {v1, v2}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;-><init>(Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;)V

    .line 13
    .line 14
    .line 15
    const-wide/16 v2, -0x1

    .line 16
    .line 17
    cmp-long v2, p1, v2

    .line 18
    .line 19
    if-nez v2, :cond_15

    .line 20
    .line 21
    goto :goto_28

    .line 22
    :cond_15
    iget-object v2, v1, Lcom/android/server/healthconnect/storage/utils/WhereClauses;->mClauses:Ljava/util/List;

    .line 23
    .line 24
    new-instance v3, Ljava/lang/StringBuilder;

    .line 25
    .line 26
    const-string v4, "medical_resource_row_id > "

    .line 27
    .line 28
    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 29
    .line 30
    .line 31
    invoke-virtual {v3, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 32
    .line 33
    .line 34
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 35
    .line 36
    .line 37
    move-result-object p1

    .line 38
    invoke-interface {v2, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 39
    .line 40
    .line 41
    :goto_28
    iput-object v1, v0, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mWhereClauses:Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 42
    .line 43
    new-instance p1, Lcom/android/server/healthconnect/storage/utils/OrderByClause;

    .line 44
    .line 45
    invoke-direct {p1}, Lcom/android/server/healthconnect/storage/utils/OrderByClause;-><init>()V

    .line 46
    .line 47
    .line 48
    const-string p2, "medical_resource_row_id"

    .line 49
    .line 50
    const/4 v1, 0x1

    .line 51
    invoke-virtual {p1, p2, v1}, Lcom/android/server/healthconnect/storage/utils/OrderByClause;->addOrderByClause(Ljava/lang/String;Z)V

    .line 52
    .line 53
    .line 54
    iput-object p1, v0, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mFinalOrderByClause:Lcom/android/server/healthconnect/storage/utils/OrderByClause;

    .line 55
    .line 56
    add-int/2addr p0, v1

    .line 57
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 58
    .line 59
    .line 60
    move-result-object p0

    .line 61
    iput-object p0, v0, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mFinalLimit:Ljava/lang/Integer;

    .line 62
    .line 63
    return-object v0
.end method

.method public static getReadTableRequestUsingRequestFilters(Lcom/android/server/healthconnect/phr/PhrPageTokenWrapper;I)Lcom/android/server/healthconnect/storage/request/ReadTableRequest;
    .registers 5

    .line 1
    new-instance v0, Ljava/util/ArrayList;

    .line 2
    .line 3
    sget-object v1, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->sMedicalResourceColumns:Ljava/util/List;

    .line 4
    .line 5
    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 6
    .line 7
    .line 8
    sget-object v1, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->sLastModifiedTimeInInnerQuery:Ljava/lang/String;

    .line 9
    .line 10
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 11
    .line 12
    .line 13
    iget-wide v1, p0, Lcom/android/server/healthconnect/phr/PhrPageTokenWrapper;->mLastRowId:J

    .line 14
    .line 15
    invoke-static {p1, v1, v2}, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->getReadTableRequestUsingPageSizeAndLastRowId(IJ)Lcom/android/server/healthconnect/storage/request/ReadTableRequest;

    .line 16
    .line 17
    .line 18
    move-result-object p1

    .line 19
    iput-object v0, p1, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mColumnNames:Ljava/util/List;

    .line 20
    .line 21
    iget-object p0, p0, Lcom/android/server/healthconnect/phr/PhrPageTokenWrapper;->mRequest:Landroid/health/connect/ReadMedicalResourcesInitialRequest;

    .line 22
    .line 23
    if-nez p0, :cond_24

    .line 24
    .line 25
    invoke-static {}, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->joinWithMedicalResourceIndicesTable()Lcom/android/server/healthconnect/storage/utils/SqlJoin;

    .line 26
    .line 27
    .line 28
    move-result-object p0

    .line 29
    invoke-static {}, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->joinWithMedicalDataSourceTable()Lcom/android/server/healthconnect/storage/utils/SqlJoin;

    .line 30
    .line 31
    .line 32
    move-result-object v0

    .line 33
    invoke-virtual {p0, v0}, Lcom/android/server/healthconnect/storage/utils/SqlJoin;->attachJoin(Lcom/android/server/healthconnect/storage/utils/SqlJoin;)V

    .line 34
    .line 35
    .line 36
    goto :goto_6b

    .line 37
    :cond_24
    invoke-virtual {p0}, Landroid/health/connect/ReadMedicalResourcesInitialRequest;->getDataSourceIds()Ljava/util/Set;

    .line 38
    .line 39
    .line 40
    move-result-object v0

    .line 41
    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    .line 42
    .line 43
    .line 44
    move-result v0

    .line 45
    if-eqz v0, :cond_46

    .line 46
    .line 47
    invoke-virtual {p0}, Landroid/health/connect/ReadMedicalResourcesInitialRequest;->getMedicalResourceType()I

    .line 48
    .line 49
    .line 50
    move-result p0

    .line 51
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 52
    .line 53
    .line 54
    move-result-object p0

    .line 55
    invoke-static {p0}, Ljava/util/Set;->of(Ljava/lang/Object;)Ljava/util/Set;

    .line 56
    .line 57
    .line 58
    move-result-object p0

    .line 59
    invoke-static {p0}, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->getJoinWithIndicesTableFilterOnMedicalResourceTypes(Ljava/util/Set;)Lcom/android/server/healthconnect/storage/utils/SqlJoin;

    .line 60
    .line 61
    .line 62
    move-result-object p0

    .line 63
    invoke-static {}, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->joinWithMedicalDataSourceTable()Lcom/android/server/healthconnect/storage/utils/SqlJoin;

    .line 64
    .line 65
    .line 66
    move-result-object v0

    .line 67
    invoke-virtual {p0, v0}, Lcom/android/server/healthconnect/storage/utils/SqlJoin;->attachJoin(Lcom/android/server/healthconnect/storage/utils/SqlJoin;)V

    .line 68
    .line 69
    .line 70
    goto :goto_6b

    .line 71
    :cond_46
    invoke-virtual {p0}, Landroid/health/connect/ReadMedicalResourcesInitialRequest;->getDataSourceIds()Ljava/util/Set;

    .line 72
    .line 73
    .line 74
    move-result-object v0

    .line 75
    invoke-static {v0}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->toUuids(Ljava/util/Collection;)Ljava/util/List;

    .line 76
    .line 77
    .line 78
    move-result-object v0

    .line 79
    invoke-virtual {p0}, Landroid/health/connect/ReadMedicalResourcesInitialRequest;->getMedicalResourceType()I

    .line 80
    .line 81
    .line 82
    move-result p0

    .line 83
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 84
    .line 85
    .line 86
    move-result-object p0

    .line 87
    invoke-static {p0}, Ljava/util/Set;->of(Ljava/lang/Object;)Ljava/util/Set;

    .line 88
    .line 89
    .line 90
    move-result-object p0

    .line 91
    invoke-static {p0}, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->getJoinWithIndicesTableFilterOnMedicalResourceTypes(Ljava/util/Set;)Lcom/android/server/healthconnect/storage/utils/SqlJoin;

    .line 92
    .line 93
    .line 94
    move-result-object p0

    .line 95
    invoke-static {}, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->joinWithMedicalDataSourceTable()Lcom/android/server/healthconnect/storage/utils/SqlJoin;

    .line 96
    .line 97
    .line 98
    move-result-object v1

    .line 99
    invoke-static {v0}, Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper;->getReadTableWhereClause(Ljava/util/List;)Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 100
    .line 101
    .line 102
    move-result-object v0

    .line 103
    iput-object v0, v1, Lcom/android/server/healthconnect/storage/utils/SqlJoin;->mTableToJoinWhereClause:Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 104
    .line 105
    invoke-virtual {p0, v1}, Lcom/android/server/healthconnect/storage/utils/SqlJoin;->attachJoin(Lcom/android/server/healthconnect/storage/utils/SqlJoin;)V

    .line 106
    .line 107
    .line 108
    :goto_6b
    iput-object p0, p1, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mJoinClause:Lcom/android/server/healthconnect/storage/utils/SqlJoin;

    .line 109
    .line 110
    return-object p1
.end method

.method public static joinWithMedicalDataSourceTable()Lcom/android/server/healthconnect/storage/utils/SqlJoin;
    .registers 5

    .line 1
    new-instance v0, Lcom/android/server/healthconnect/storage/utils/SqlJoin;

    .line 2
    .line 3
    sget-object v1, Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper;->UNIQUE_COLUMNS_INFO:Ljava/util/List;

    .line 4
    .line 5
    const-string v1, "data_source_id"

    .line 6
    .line 7
    const-string v2, "medical_data_source_row_id"

    .line 8
    .line 9
    const-string v3, "medical_resource_table"

    .line 10
    .line 11
    const-string v4, "medical_data_source_table"

    .line 12
    .line 13
    invoke-direct {v0, v3, v4, v1, v2}, Lcom/android/server/healthconnect/storage/utils/SqlJoin;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 14
    .line 15
    .line 16
    const-string v1, "INNER"

    .line 17
    .line 18
    iput-object v1, v0, Lcom/android/server/healthconnect/storage/utils/SqlJoin;->mJoinType:Ljava/lang/String;

    .line 19
    .line 20
    return-object v0
.end method

.method public static joinWithMedicalResourceIndicesTable()Lcom/android/server/healthconnect/storage/utils/SqlJoin;
    .registers 5

    .line 1
    new-instance v0, Lcom/android/server/healthconnect/storage/utils/SqlJoin;

    .line 2
    .line 3
    const-string v1, "medical_resource_row_id"

    .line 4
    .line 5
    const-string v2, "medical_resource_id"

    .line 6
    .line 7
    const-string v3, "medical_resource_table"

    .line 8
    .line 9
    const-string v4, "medical_resource_indices_table"

    .line 10
    .line 11
    invoke-direct {v0, v3, v4, v1, v2}, Lcom/android/server/healthconnect/storage/utils/SqlJoin;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 12
    .line 13
    .line 14
    const-string v1, "INNER"

    .line 15
    .line 16
    iput-object v1, v0, Lcom/android/server/healthconnect/storage/utils/SqlJoin;->mJoinType:Ljava/lang/String;

    .line 17
    .line 18
    return-object v0
.end method

.method public static makeParametersAndArgs(Ljava/util/List;Ljava/lang/Long;)Landroid/util/Pair;
    .registers 7

    .line 1
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-nez v0, :cond_62

    .line 6
    .line 7
    new-instance v0, Ljava/lang/StringBuilder;

    .line 8
    .line 9
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 10
    .line 11
    .line 12
    invoke-interface {p0}, Ljava/util/List;->size()I

    .line 13
    .line 14
    .line 15
    move-result v1

    .line 16
    mul-int/lit8 v1, v1, 0x2

    .line 17
    .line 18
    const/4 v2, 0x1

    .line 19
    const/4 v3, 0x0

    .line 20
    if-nez p1, :cond_17

    .line 21
    .line 22
    move v4, v3

    .line 23
    goto :goto_18

    .line 24
    :cond_17
    move v4, v2

    .line 25
    :goto_18
    add-int/2addr v1, v4

    .line 26
    new-array v1, v1, [Ljava/lang/String;

    .line 27
    .line 28
    const/16 v4, 0x28

    .line 29
    .line 30
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 31
    .line 32
    .line 33
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 34
    .line 35
    .line 36
    move-result-object p0

    .line 37
    :goto_24
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 38
    .line 39
    .line 40
    move-result v4

    .line 41
    if-eqz v4, :cond_35

    .line 42
    .line 43
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 44
    .line 45
    .line 46
    move-result-object v4

    .line 47
    check-cast v4, Landroid/health/connect/MedicalResourceId;

    .line 48
    .line 49
    invoke-static {v4, v0, v1, v3}, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->appendMedicalResourceId(Landroid/health/connect/MedicalResourceId;Ljava/lang/StringBuilder;[Ljava/lang/String;I)I

    .line 50
    .line 51
    .line 52
    move-result v3

    .line 53
    goto :goto_24

    .line 54
    :cond_35
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    .line 55
    .line 56
    .line 57
    move-result p0

    .line 58
    sub-int/2addr p0, v2

    .line 59
    const/16 v2, 0x29

    .line 60
    .line 61
    invoke-virtual {v0, p0, v2}, Ljava/lang/StringBuilder;->setCharAt(IC)V

    .line 62
    .line 63
    .line 64
    if-eqz p1, :cond_58

    .line 65
    .line 66
    const-string p0, " AND "

    .line 67
    .line 68
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 69
    .line 70
    .line 71
    sget-object p0, Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper;->UNIQUE_COLUMNS_INFO:Ljava/util/List;

    .line 72
    .line 73
    const-string p0, "app_info_id"

    .line 74
    .line 75
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 76
    .line 77
    .line 78
    const-string p0, "=?"

    .line 79
    .line 80
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 81
    .line 82
    .line 83
    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 84
    .line 85
    .line 86
    move-result-object p0

    .line 87
    aput-object p0, v1, v3

    .line 88
    .line 89
    :cond_58
    new-instance p0, Landroid/util/Pair;

    .line 90
    .line 91
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 92
    .line 93
    .line 94
    move-result-object p1

    .line 95
    invoke-direct {p0, p1, v1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 96
    .line 97
    .line 98
    return-object p0

    .line 99
    :cond_62
    const-string p0, "No ids provided"

    .line 100
    .line 101
    invoke-static {p0}, Lcom/android/server/healthconnect/proto/Kind$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    .line 102
    .line 103
    .line 104
    const/4 p0, 0x0

    .line 105
    return-object p0
.end method

.method public static readAllIdsWrittenByCallingPackage(Ljava/util/List;J)Landroid/util/Pair;
    .registers 3

    .line 1
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    invoke-static {p0, p1}, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->makeParametersAndArgs(Ljava/util/List;Ljava/lang/Long;)Landroid/util/Pair;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    new-instance p1, Ljava/lang/StringBuilder;

    .line 10
    .line 11
    const-string p2, "SELECT "

    .line 12
    .line 13
    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 14
    .line 15
    .line 16
    invoke-static {}, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->getMedicalResourceColumns()Ljava/lang/String;

    .line 17
    .line 18
    .line 19
    move-result-object p2

    .line 20
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 21
    .line 22
    .line 23
    const-string p2, " FROM "

    .line 24
    .line 25
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 26
    .line 27
    .line 28
    sget-object p2, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->RESOURCES_JOIN_DATA_SOURCES_JOIN_INDICES:Ljava/lang/String;

    .line 29
    .line 30
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 31
    .line 32
    .line 33
    const-string p2, " WHERE "

    .line 34
    .line 35
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 36
    .line 37
    .line 38
    sget-object p2, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->SELECT_ON_IDS_WHERE_CLAUSE:Ljava/lang/String;

    .line 39
    .line 40
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 41
    .line 42
    .line 43
    iget-object p2, p0, Landroid/util/Pair;->first:Ljava/lang/Object;

    .line 44
    .line 45
    check-cast p2, Ljava/lang/String;

    .line 46
    .line 47
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 48
    .line 49
    .line 50
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 51
    .line 52
    .line 53
    move-result-object p1

    .line 54
    iget-object p0, p0, Landroid/util/Pair;->second:Ljava/lang/Object;

    .line 55
    .line 56
    check-cast p0, [Ljava/lang/String;

    .line 57
    .line 58
    invoke-static {p1, p0}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    .line 59
    .line 60
    .line 61
    move-result-object p0

    .line 62
    return-object p0
.end method

.method public static readResourcesByIdsAppIdResourceTypes(Ljava/util/List;Ljava/lang/Long;Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper$LogicalOperator;Ljava/util/Set;)Landroid/util/Pair;
    .registers 9

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    new-instance v1, Ljava/lang/StringBuilder;

    .line 4
    .line 5
    const-string v2, "SELECT "

    .line 6
    .line 7
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 8
    .line 9
    .line 10
    invoke-static {}, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->getMedicalResourceColumns()Ljava/lang/String;

    .line 11
    .line 12
    .line 13
    move-result-object v2

    .line 14
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 15
    .line 16
    .line 17
    const-string v2, " FROM "

    .line 18
    .line 19
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 20
    .line 21
    .line 22
    sget-object v2, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->RESOURCES_JOIN_DATA_SOURCES_JOIN_INDICES:Ljava/lang/String;

    .line 23
    .line 24
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 25
    .line 26
    .line 27
    const-string v2, " WHERE "

    .line 28
    .line 29
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 30
    .line 31
    .line 32
    sget-object v2, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->SELECT_ON_IDS_WHERE_CLAUSE:Ljava/lang/String;

    .line 33
    .line 34
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 35
    .line 36
    .line 37
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 38
    .line 39
    .line 40
    move-result-object v1

    .line 41
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 42
    .line 43
    .line 44
    invoke-interface {p0}, Ljava/util/List;->size()I

    .line 45
    .line 46
    .line 47
    move-result v1

    .line 48
    mul-int/lit8 v1, v1, 0x2

    .line 49
    .line 50
    const/4 v2, 0x0

    .line 51
    const/4 v3, 0x1

    .line 52
    if-nez p1, :cond_37

    .line 53
    .line 54
    move v4, v2

    .line 55
    goto :goto_38

    .line 56
    :cond_37
    move v4, v3

    .line 57
    :goto_38
    add-int/2addr v1, v4

    .line 58
    invoke-interface {p3}, Ljava/util/Set;->size()I

    .line 59
    .line 60
    .line 61
    move-result v4

    .line 62
    add-int/2addr v4, v1

    .line 63
    new-array v1, v4, [Ljava/lang/String;

    .line 64
    .line 65
    const/16 v4, 0x28

    .line 66
    .line 67
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 68
    .line 69
    .line 70
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 71
    .line 72
    .line 73
    move-result-object p0

    .line 74
    :goto_49
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 75
    .line 76
    .line 77
    move-result v4

    .line 78
    if-eqz v4, :cond_5a

    .line 79
    .line 80
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 81
    .line 82
    .line 83
    move-result-object v4

    .line 84
    check-cast v4, Landroid/health/connect/MedicalResourceId;

    .line 85
    .line 86
    invoke-static {v4, v0, v1, v2}, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->appendMedicalResourceId(Landroid/health/connect/MedicalResourceId;Ljava/lang/StringBuilder;[Ljava/lang/String;I)I

    .line 87
    .line 88
    .line 89
    move-result v2

    .line 90
    goto :goto_49

    .line 91
    :cond_5a
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    .line 92
    .line 93
    .line 94
    move-result p0

    .line 95
    sub-int/2addr p0, v3

    .line 96
    const/16 v4, 0x29

    .line 97
    .line 98
    invoke-virtual {v0, p0, v4}, Ljava/lang/StringBuilder;->setCharAt(IC)V

    .line 99
    .line 100
    .line 101
    const-string p0, " AND ("

    .line 102
    .line 103
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 104
    .line 105
    .line 106
    if-eqz p1, :cond_90

    .line 107
    .line 108
    sget-object p0, Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper;->UNIQUE_COLUMNS_INFO:Ljava/util/List;

    .line 109
    .line 110
    const-string p0, "app_info_id"

    .line 111
    .line 112
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 113
    .line 114
    .line 115
    const-string p0, "=?"

    .line 116
    .line 117
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 118
    .line 119
    .line 120
    sget-object p0, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper$LogicalOperator;->AND:Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper$LogicalOperator;

    .line 121
    .line 122
    invoke-virtual {p2, p0}, Ljava/lang/Enum;->equals(Ljava/lang/Object;)Z

    .line 123
    .line 124
    .line 125
    move-result p0

    .line 126
    if-eqz p0, :cond_82

    .line 127
    .line 128
    const-string p0, " AND "

    .line 129
    .line 130
    goto :goto_84

    .line 131
    :cond_82
    const-string p0, " OR "

    .line 132
    .line 133
    :goto_84
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 134
    .line 135
    .line 136
    add-int/lit8 p0, v2, 0x1

    .line 137
    .line 138
    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 139
    .line 140
    .line 141
    move-result-object p1

    .line 142
    aput-object p1, v1, v2

    .line 143
    .line 144
    move v2, p0

    .line 145
    :cond_90
    const-string p0, "medical_resource_type"

    .line 146
    .line 147
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 148
    .line 149
    .line 150
    const-string p0, " IN ("

    .line 151
    .line 152
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 153
    .line 154
    .line 155
    invoke-interface {p3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 156
    .line 157
    .line 158
    move-result-object p0

    .line 159
    :goto_9e
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 160
    .line 161
    .line 162
    move-result p1

    .line 163
    if-eqz p1, :cond_b9

    .line 164
    .line 165
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 166
    .line 167
    .line 168
    move-result-object p1

    .line 169
    check-cast p1, Ljava/lang/Integer;

    .line 170
    .line 171
    const-string p2, "?,"

    .line 172
    .line 173
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 174
    .line 175
    .line 176
    add-int/lit8 p2, v2, 0x1

    .line 177
    .line 178
    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 179
    .line 180
    .line 181
    move-result-object p1

    .line 182
    aput-object p1, v1, v2

    .line 183
    .line 184
    move v2, p2

    .line 185
    goto :goto_9e

    .line 186
    :cond_b9
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    .line 187
    .line 188
    .line 189
    move-result p0

    .line 190
    sub-int/2addr p0, v3

    .line 191
    invoke-virtual {v0, p0, v4}, Ljava/lang/StringBuilder;->setCharAt(IC)V

    .line 192
    .line 193
    .line 194
    const-string p0, ")"

    .line 195
    .line 196
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 197
    .line 198
    .line 199
    new-instance p0, Landroid/util/Pair;

    .line 200
    .line 201
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 202
    .line 203
    .line 204
    move-result-object p1

    .line 205
    invoke-direct {p0, p1, v1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 206
    .line 207
    .line 208
    return-object p0
.end method


# virtual methods
.method public final deleteMedicalResourcesByIds(Ljava/lang/String;Ljava/util/List;)V
    .registers 8

    .line 1
    if-eqz p1, :cond_19

    .line 2
    .line 3
    iget-object v0, p0, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->mAppInfoHelper:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

    .line 4
    .line 5
    invoke-virtual {v0, p1}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->getAppInfoId(Ljava/lang/String;)J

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
    invoke-static {p2, v2}, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->makeParametersAndArgs(Ljava/util/List;Ljava/lang/Long;)Landroid/util/Pair;

    .line 28
    .line 29
    .line 30
    move-result-object v0

    .line 31
    new-instance v1, Ljava/lang/StringBuilder;

    .line 32
    .line 33
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 34
    .line 35
    .line 36
    sget-object v3, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->DELETE_ON_IDS_WHERE_CLAUSE:Ljava/lang/String;

    .line 37
    .line 38
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 39
    .line 40
    .line 41
    iget-object v3, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    .line 42
    .line 43
    check-cast v3, Ljava/lang/String;

    .line 44
    .line 45
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 46
    .line 47
    .line 48
    const-string v3, ")"

    .line 49
    .line 50
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 51
    .line 52
    .line 53
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 54
    .line 55
    .line 56
    move-result-object v1

    .line 57
    iget-object v0, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    .line 58
    .line 59
    check-cast v0, [Ljava/lang/String;

    .line 60
    .line 61
    iget-object v3, p0, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 62
    .line 63
    new-instance v4, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper$$ExternalSyntheticLambda2;

    .line 64
    .line 65
    invoke-direct {v4}, Ljava/lang/Object;-><init>()V

    .line 66
    .line 67
    .line 68
    iput-object p0, v4, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper$$ExternalSyntheticLambda2;->f$0:Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;

    .line 69
    .line 70
    iput-object p1, v4, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper$$ExternalSyntheticLambda2;->f$1:Ljava/lang/String;

    .line 71
    .line 72
    iput-object p2, v4, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper$$ExternalSyntheticLambda2;->f$2:Ljava/util/List;

    .line 73
    .line 74
    iput-object v2, v4, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper$$ExternalSyntheticLambda2;->f$3:Ljava/lang/Long;

    .line 75
    .line 76
    iput-object v1, v4, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper$$ExternalSyntheticLambda2;->f$4:Ljava/lang/String;

    .line 77
    .line 78
    iput-object v0, v4, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper$$ExternalSyntheticLambda2;->f$5:[Ljava/lang/String;

    .line 79
    .line 80
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 81
    .line 82
    .line 83
    invoke-virtual {v3, v4}, Lcom/android/server/healthconnect/storage/TransactionManager;->runAsTransaction(Lcom/android/server/healthconnect/storage/TransactionManager$Runnable;)V

    .line 84
    .line 85
    .line 86
    return-void
.end method

.method public final deleteMedicalResourcesByRequest(Landroid/health/connect/DeleteMedicalResourcesRequest;Ljava/lang/String;)V
    .registers 9

    .line 1
    invoke-virtual {p1}, Landroid/health/connect/DeleteMedicalResourcesRequest;->getDataSourceIds()Ljava/util/Set;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-virtual {p1}, Landroid/health/connect/DeleteMedicalResourcesRequest;->getMedicalResourceTypes()Ljava/util/Set;

    .line 6
    .line 7
    .line 8
    move-result-object p1

    .line 9
    invoke-static {v0}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->toUuids(Ljava/util/Collection;)Ljava/util/List;

    .line 10
    .line 11
    .line 12
    move-result-object v1

    .line 13
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    .line 14
    .line 15
    .line 16
    move-result v2

    .line 17
    if-eqz v2, :cond_19

    .line 18
    .line 19
    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    .line 20
    .line 21
    .line 22
    move-result v0

    .line 23
    if-nez v0, :cond_19

    .line 24
    .line 25
    return-void

    .line 26
    :cond_19
    if-eqz p2, :cond_32

    .line 27
    .line 28
    iget-object v0, p0, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->mAppInfoHelper:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

    .line 29
    .line 30
    invoke-virtual {v0, p2}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->getAppInfoId(Ljava/lang/String;)J

    .line 31
    .line 32
    .line 33
    move-result-wide v2

    .line 34
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 35
    .line 36
    .line 37
    move-result-object v0

    .line 38
    const-wide/16 v4, -0x1

    .line 39
    .line 40
    cmp-long v2, v2, v4

    .line 41
    .line 42
    if-eqz v2, :cond_2c

    .line 43
    .line 44
    goto :goto_33

    .line 45
    :cond_2c
    const-string p0, "Deletion not permitted as app has inserted no data."

    .line 46
    .line 47
    invoke-static {p0}, Lcom/android/server/healthconnect/proto/Kind$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    .line 48
    .line 49
    .line 50
    return-void

    .line 51
    :cond_32
    const/4 v0, 0x0

    .line 52
    :goto_33
    iget-object v2, p0, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 53
    .line 54
    new-instance v3, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper$$ExternalSyntheticLambda1;

    .line 55
    .line 56
    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    .line 57
    .line 58
    .line 59
    iput-object p0, v3, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;

    .line 60
    .line 61
    iput-object p2, v3, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper$$ExternalSyntheticLambda1;->f$1:Ljava/lang/String;

    .line 62
    .line 63
    iput-object v0, v3, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper$$ExternalSyntheticLambda1;->f$2:Ljava/lang/Long;

    .line 64
    .line 65
    iput-object v1, v3, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper$$ExternalSyntheticLambda1;->f$3:Ljava/util/List;

    .line 66
    .line 67
    iput-object p1, v3, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper$$ExternalSyntheticLambda1;->f$4:Ljava/util/Set;

    .line 68
    .line 69
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 70
    .line 71
    .line 72
    invoke-virtual {v2, v3}, Lcom/android/server/healthconnect/storage/TransactionManager;->runAsTransaction(Lcom/android/server/healthconnect/storage/TransactionManager$Runnable;)V

    .line 73
    .line 74
    .line 75
    return-void
.end method

.method public final readMedicalResourcesByIds(Ljava/util/List;Ljava/lang/Long;)Ljava/util/List;
    .registers 4

    .line 1
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-eqz v0, :cond_9

    .line 6
    .line 7
    sget-object p0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    .line 8
    .line 9
    return-object p0

    .line 10
    :cond_9
    invoke-static {p1, p2}, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->makeParametersAndArgs(Ljava/util/List;Ljava/lang/Long;)Landroid/util/Pair;

    .line 11
    .line 12
    .line 13
    move-result-object p1

    .line 14
    new-instance p2, Ljava/lang/StringBuilder;

    .line 15
    .line 16
    const-string v0, "SELECT "

    .line 17
    .line 18
    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 19
    .line 20
    .line 21
    invoke-static {}, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->getMedicalResourceColumns()Ljava/lang/String;

    .line 22
    .line 23
    .line 24
    move-result-object v0

    .line 25
    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 26
    .line 27
    .line 28
    const-string v0, " FROM "

    .line 29
    .line 30
    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 31
    .line 32
    .line 33
    sget-object v0, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->RESOURCES_JOIN_DATA_SOURCES_JOIN_INDICES:Ljava/lang/String;

    .line 34
    .line 35
    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 36
    .line 37
    .line 38
    const-string v0, " WHERE "

    .line 39
    .line 40
    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 41
    .line 42
    .line 43
    sget-object v0, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->SELECT_ON_IDS_WHERE_CLAUSE:Ljava/lang/String;

    .line 44
    .line 45
    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 46
    .line 47
    .line 48
    iget-object v0, p1, Landroid/util/Pair;->first:Ljava/lang/Object;

    .line 49
    .line 50
    check-cast v0, Ljava/lang/String;

    .line 51
    .line 52
    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 53
    .line 54
    .line 55
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 56
    .line 57
    .line 58
    move-result-object p2

    .line 59
    iget-object p0, p0, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 60
    .line 61
    iget-object p1, p1, Landroid/util/Pair;->second:Ljava/lang/Object;

    .line 62
    .line 63
    check-cast p1, [Ljava/lang/String;

    .line 64
    .line 65
    invoke-virtual {p0}, Lcom/android/server/healthconnect/storage/TransactionManager;->getReadableDb()Landroid/database/sqlite/SQLiteDatabase;

    .line 66
    .line 67
    .line 68
    move-result-object p0

    .line 69
    invoke-virtual {p0, p2, p1}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    .line 70
    .line 71
    .line 72
    move-result-object p0

    .line 73
    :try_start_48
    invoke-static {p0}, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->getMedicalResources(Landroid/database/Cursor;)Ljava/util/List;

    .line 74
    .line 75
    .line 76
    move-result-object p1
    :try_end_4c
    .catchall {:try_start_48 .. :try_end_4c} :catchall_50

    .line 77
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    .line 78
    .line 79
    .line 80
    return-object p1

    .line 81
    :catchall_50
    move-exception p1

    .line 82
    if-eqz p0, :cond_5b

    .line 83
    .line 84
    :try_start_53
    invoke-interface {p0}, Landroid/database/Cursor;->close()V
    :try_end_56
    .catchall {:try_start_53 .. :try_end_56} :catchall_57

    .line 85
    .line 86
    .line 87
    goto :goto_5b

    .line 88
    :catchall_57
    move-exception p0

    .line 89
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 90
    .line 91
    .line 92
    :cond_5b
    :goto_5b
    throw p1
.end method

.method public final readMedicalResourcesByIdsWithPermissionChecks(Ljava/lang/String;Ljava/util/List;Ljava/util/Set;ZZ)Ljava/util/List;
    .registers 10

    .line 1
    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-eqz v0, :cond_9

    .line 6
    .line 7
    sget-object p0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    .line 8
    .line 9
    return-object p0

    .line 10
    :cond_9
    const/4 v0, 0x0

    .line 11
    if-nez p4, :cond_19

    .line 12
    .line 13
    invoke-interface {p3}, Ljava/util/Set;->isEmpty()Z

    .line 14
    .line 15
    .line 16
    move-result v1

    .line 17
    if-nez v1, :cond_13

    .line 18
    .line 19
    goto :goto_19

    .line 20
    :cond_13
    const-string p0, "no read or write permission"

    .line 21
    .line 22
    invoke-static {p0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    .line 23
    .line 24
    .line 25
    return-object v0

    .line 26
    :cond_19
    :goto_19
    iget-object v1, p0, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->mAppInfoHelper:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

    .line 27
    .line 28
    invoke-virtual {v1, p1}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->getAppInfoId(Ljava/lang/String;)J

    .line 29
    .line 30
    .line 31
    move-result-wide v1

    .line 32
    sget-object v3, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper$LogicalOperator;->AND:Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper$LogicalOperator;

    .line 33
    .line 34
    if-eqz p5, :cond_33

    .line 35
    .line 36
    if-eqz p4, :cond_2a

    .line 37
    .line 38
    invoke-static {p2, v1, v2}, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->readAllIdsWrittenByCallingPackage(Ljava/util/List;J)Landroid/util/Pair;

    .line 39
    .line 40
    .line 41
    move-result-object p2

    .line 42
    goto :goto_4f

    .line 43
    :cond_2a
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 44
    .line 45
    .line 46
    move-result-object p4

    .line 47
    invoke-static {p2, p4, v3, p3}, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->readResourcesByIdsAppIdResourceTypes(Ljava/util/List;Ljava/lang/Long;Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper$LogicalOperator;Ljava/util/Set;)Landroid/util/Pair;

    .line 48
    .line 49
    .line 50
    move-result-object p2

    .line 51
    goto :goto_4f

    .line 52
    :cond_33
    if-eqz p4, :cond_4b

    .line 53
    .line 54
    invoke-interface {p3}, Ljava/util/Set;->isEmpty()Z

    .line 55
    .line 56
    .line 57
    move-result p4

    .line 58
    if-eqz p4, :cond_40

    .line 59
    .line 60
    invoke-static {p2, v1, v2}, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->readAllIdsWrittenByCallingPackage(Ljava/util/List;J)Landroid/util/Pair;

    .line 61
    .line 62
    .line 63
    move-result-object p2

    .line 64
    goto :goto_4f

    .line 65
    :cond_40
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 66
    .line 67
    .line 68
    move-result-object p4

    .line 69
    sget-object v0, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper$LogicalOperator;->OR:Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper$LogicalOperator;

    .line 70
    .line 71
    invoke-static {p2, p4, v0, p3}, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->readResourcesByIdsAppIdResourceTypes(Ljava/util/List;Ljava/lang/Long;Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper$LogicalOperator;Ljava/util/Set;)Landroid/util/Pair;

    .line 72
    .line 73
    .line 74
    move-result-object p2

    .line 75
    goto :goto_4f

    .line 76
    :cond_4b
    invoke-static {p2, v0, v3, p3}, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->readResourcesByIdsAppIdResourceTypes(Ljava/util/List;Ljava/lang/Long;Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper$LogicalOperator;Ljava/util/Set;)Landroid/util/Pair;

    .line 77
    .line 78
    .line 79
    move-result-object p2

    .line 80
    :goto_4f
    iget-object p4, p0, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 81
    .line 82
    new-instance v0, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper$$ExternalSyntheticLambda0;

    .line 83
    .line 84
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 85
    .line 86
    .line 87
    iput-object p0, v0, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;

    .line 88
    .line 89
    iput-object p2, v0, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper$$ExternalSyntheticLambda0;->f$1:Landroid/util/Pair;

    .line 90
    .line 91
    iput-boolean p5, v0, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper$$ExternalSyntheticLambda0;->f$2:Z

    .line 92
    .line 93
    iput-object p3, v0, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper$$ExternalSyntheticLambda0;->f$3:Ljava/util/Set;

    .line 94
    .line 95
    iput-object p1, v0, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper$$ExternalSyntheticLambda0;->f$4:Ljava/lang/String;

    .line 96
    .line 97
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 98
    .line 99
    .line 100
    invoke-virtual {p4, v0}, Lcom/android/server/healthconnect/storage/TransactionManager;->runAsTransaction(Lcom/android/server/healthconnect/storage/TransactionManager$RunnableWithReturn;)Ljava/lang/Object;

    .line 101
    .line 102
    .line 103
    move-result-object p0

    .line 104
    check-cast p0, Ljava/util/List;

    .line 105
    .line 106
    return-object p0
.end method
