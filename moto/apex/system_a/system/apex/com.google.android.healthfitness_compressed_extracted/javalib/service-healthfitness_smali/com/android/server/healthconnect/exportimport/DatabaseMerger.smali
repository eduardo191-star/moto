.class public final Lcom/android/server/healthconnect/exportimport/DatabaseMerger;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# static fields
.field public static final PHR_TABLES_TO_MERGE:Ljava/util/List;

.field public static final RECORD_TYPE_MIGRATION_ORDERING_OVERRIDES:Ljava/util/List;


# instance fields
.field public final mAppInfoHelper:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

.field public final mFitnessRecordReadHelper:Lcom/android/server/healthconnect/fitness/FitnessRecordReadHelper;

.field public final mFitnessRecordUpsertHelper:Lcom/android/server/healthconnect/fitness/FitnessRecordUpsertHelper;

.field public final mHealthConnectMappings:Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;

.field public final mHealthDataCategoryPriorityHelper:Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;

.field public final mInternalHealthConnectMappings:Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;

.field public final mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 1
    const/16 v0, 0x28

    .line 2
    .line 3
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    const/16 v1, 0x25

    .line 8
    .line 9
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 10
    .line 11
    .line 12
    move-result-object v1

    .line 13
    invoke-static {v0, v1}, Ljava/util/List;->of(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;

    .line 14
    .line 15
    .line 16
    move-result-object v0

    .line 17
    invoke-static {v0}, Ljava/util/List;->of(Ljava/lang/Object;)Ljava/util/List;

    .line 18
    .line 19
    .line 20
    move-result-object v0

    .line 21
    sput-object v0, Lcom/android/server/healthconnect/exportimport/DatabaseMerger;->RECORD_TYPE_MIGRATION_ORDERING_OVERRIDES:Ljava/util/List;

    .line 22
    .line 23
    sget-object v0, Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper;->UNIQUE_COLUMNS_INFO:Ljava/util/List;

    .line 24
    .line 25
    sget-object v0, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->sLastModifiedTimeInInnerQuery:Ljava/lang/String;

    .line 26
    .line 27
    const-string v0, "medical_resource_table"

    .line 28
    .line 29
    const-string v1, "medical_resource_indices_table"

    .line 30
    .line 31
    const-string v2, "medical_data_source_table"

    .line 32
    .line 33
    invoke-static {v2, v0, v1}, Ljava/util/List;->of(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;

    .line 34
    .line 35
    .line 36
    move-result-object v0

    .line 37
    sput-object v0, Lcom/android/server/healthconnect/exportimport/DatabaseMerger;->PHR_TABLES_TO_MERGE:Ljava/util/List;

    .line 38
    .line 39
    return-void
.end method

.method public constructor <init>(Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;Lcom/android/server/healthconnect/storage/TransactionManager;Lcom/android/server/healthconnect/fitness/FitnessRecordUpsertHelper;Lcom/android/server/healthconnect/fitness/FitnessRecordReadHelper;)V
    .registers 6

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p3, p0, Lcom/android/server/healthconnect/exportimport/DatabaseMerger;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 5
    .line 6
    iput-object p4, p0, Lcom/android/server/healthconnect/exportimport/DatabaseMerger;->mFitnessRecordUpsertHelper:Lcom/android/server/healthconnect/fitness/FitnessRecordUpsertHelper;

    .line 7
    .line 8
    iput-object p5, p0, Lcom/android/server/healthconnect/exportimport/DatabaseMerger;->mFitnessRecordReadHelper:Lcom/android/server/healthconnect/fitness/FitnessRecordReadHelper;

    .line 9
    .line 10
    iput-object p1, p0, Lcom/android/server/healthconnect/exportimport/DatabaseMerger;->mAppInfoHelper:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

    .line 11
    .line 12
    invoke-static {}, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;->getInstance()Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;

    .line 13
    .line 14
    .line 15
    move-result-object p1

    .line 16
    iput-object p1, p0, Lcom/android/server/healthconnect/exportimport/DatabaseMerger;->mHealthConnectMappings:Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;

    .line 17
    .line 18
    invoke-static {}, Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;->getInstance()Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;

    .line 19
    .line 20
    .line 21
    move-result-object p1

    .line 22
    iput-object p1, p0, Lcom/android/server/healthconnect/exportimport/DatabaseMerger;->mInternalHealthConnectMappings:Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;

    .line 23
    .line 24
    iput-object p2, p0, Lcom/android/server/healthconnect/exportimport/DatabaseMerger;->mHealthDataCategoryPriorityHelper:Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;

    .line 25
    .line 26
    return-void
.end method

.method public static mergeMedicalResourceAndIndices(Landroid/database/sqlite/SQLiteDatabase;Landroid/database/sqlite/SQLiteDatabase;Ljava/util/Map;)V
    .registers 13

    .line 1
    const/4 v0, 0x0

    .line 2
    move-object v1, v0

    .line 3
    :cond_2
    if-eqz v1, :cond_12

    .line 4
    .line 5
    sget-object v2, Lcom/android/server/healthconnect/phr/PhrPageTokenWrapper;->EMPTY_PAGE_TOKEN:Lcom/android/server/healthconnect/phr/PhrPageTokenWrapper;

    .line 6
    .line 7
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    .line 8
    .line 9
    .line 10
    move-result v2

    .line 11
    if-eqz v2, :cond_d

    .line 12
    .line 13
    goto :goto_12

    .line 14
    :cond_d
    invoke-static {v1}, Lcom/android/server/healthconnect/phr/PhrPageTokenWrapper;->from(Ljava/lang/String;)Lcom/android/server/healthconnect/phr/PhrPageTokenWrapper;

    .line 15
    .line 16
    .line 17
    move-result-object v1

    .line 18
    goto :goto_14

    .line 19
    :cond_12
    :goto_12
    sget-object v1, Lcom/android/server/healthconnect/phr/PhrPageTokenWrapper;->EMPTY_PAGE_TOKEN:Lcom/android/server/healthconnect/phr/PhrPageTokenWrapper;

    .line 20
    .line 21
    :goto_14
    const/16 v2, 0x3e8

    .line 22
    .line 23
    invoke-static {v1, v2}, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->getReadTableRequestUsingRequestFilters(Lcom/android/server/healthconnect/phr/PhrPageTokenWrapper;I)Lcom/android/server/healthconnect/storage/request/ReadTableRequest;

    .line 24
    .line 25
    .line 26
    move-result-object v3

    .line 27
    invoke-static {p0, v3, v1, v2}, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->getMedicalResources(Landroid/database/sqlite/SQLiteDatabase;Lcom/android/server/healthconnect/storage/request/ReadTableRequest;Lcom/android/server/healthconnect/phr/PhrPageTokenWrapper;I)Lcom/android/server/healthconnect/phr/ReadMedicalResourcesInternalResponse;

    .line 28
    .line 29
    .line 30
    move-result-object v1

    .line 31
    iget-object v2, v1, Lcom/android/server/healthconnect/phr/ReadMedicalResourcesInternalResponse;->mMedicalResources:Ljava/util/List;

    .line 32
    .line 33
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 34
    .line 35
    .line 36
    move-result-object v2

    .line 37
    :cond_24
    :goto_24
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 38
    .line 39
    .line 40
    move-result v3

    .line 41
    if-eqz v3, :cond_b0

    .line 42
    .line 43
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 44
    .line 45
    .line 46
    move-result-object v3

    .line 47
    check-cast v3, Landroid/health/connect/datatypes/MedicalResource;

    .line 48
    .line 49
    invoke-virtual {v3}, Landroid/health/connect/datatypes/MedicalResource;->getDataSourceId()Ljava/lang/String;

    .line 50
    .line 51
    .line 52
    move-result-object v4

    .line 53
    move-object v5, p2

    .line 54
    check-cast v5, Landroid/util/ArrayMap;

    .line 55
    .line 56
    invoke-virtual {v5, v4}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 57
    .line 58
    .line 59
    move-result-object v4

    .line 60
    check-cast v4, Ljava/lang/Long;

    .line 61
    .line 62
    if-eqz v4, :cond_aa

    .line 63
    .line 64
    invoke-virtual {v3}, Landroid/health/connect/datatypes/MedicalResource;->getLastModifiedTimestamp()J

    .line 65
    .line 66
    .line 67
    move-result-wide v5

    .line 68
    invoke-virtual {v3}, Landroid/health/connect/datatypes/MedicalResource;->getFhirResource()Landroid/health/connect/datatypes/FhirResource;

    .line 69
    .line 70
    .line 71
    move-result-object v7

    .line 72
    new-instance v8, Landroid/content/ContentValues;

    .line 73
    .line 74
    invoke-direct {v8}, Landroid/content/ContentValues;-><init>()V

    .line 75
    .line 76
    .line 77
    const-string v9, "data_source_id"

    .line 78
    .line 79
    invoke-virtual {v8, v9, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 80
    .line 81
    .line 82
    const-string v4, "fhir_data"

    .line 83
    .line 84
    invoke-virtual {v7}, Landroid/health/connect/datatypes/FhirResource;->getData()Ljava/lang/String;

    .line 85
    .line 86
    .line 87
    move-result-object v9

    .line 88
    invoke-virtual {v8, v4, v9}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 89
    .line 90
    .line 91
    invoke-virtual {v7}, Landroid/health/connect/datatypes/FhirResource;->getType()I

    .line 92
    .line 93
    .line 94
    move-result v4

    .line 95
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 96
    .line 97
    .line 98
    move-result-object v4

    .line 99
    const-string v9, "fhir_resource_type"

    .line 100
    .line 101
    invoke-virtual {v8, v9, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 102
    .line 103
    .line 104
    const-string v4, "fhir_resource_id"

    .line 105
    .line 106
    invoke-virtual {v7}, Landroid/health/connect/datatypes/FhirResource;->getId()Ljava/lang/String;

    .line 107
    .line 108
    .line 109
    move-result-object v7

    .line 110
    invoke-virtual {v8, v4, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 111
    .line 112
    .line 113
    const-string v4, "last_modified_time"

    .line 114
    .line 115
    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 116
    .line 117
    .line 118
    move-result-object v5

    .line 119
    invoke-virtual {v8, v4, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 120
    .line 121
    .line 122
    sget-object v4, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->sLastModifiedTimeInInnerQuery:Ljava/lang/String;

    .line 123
    .line 124
    const-string v4, "medical_resource_table"

    .line 125
    .line 126
    const/4 v5, 0x4

    .line 127
    invoke-virtual {p1, v4, v0, v8, v5}, Landroid/database/sqlite/SQLiteDatabase;->insertWithOnConflict(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;I)J

    .line 128
    .line 129
    .line 130
    move-result-wide v6

    .line 131
    const-wide/16 v8, -0x1

    .line 132
    .line 133
    cmp-long v4, v6, v8

    .line 134
    .line 135
    if-eqz v4, :cond_24

    .line 136
    .line 137
    invoke-virtual {v3}, Landroid/health/connect/datatypes/MedicalResource;->getType()I

    .line 138
    .line 139
    .line 140
    move-result v3

    .line 141
    new-instance v4, Landroid/content/ContentValues;

    .line 142
    .line 143
    invoke-direct {v4}, Landroid/content/ContentValues;-><init>()V

    .line 144
    .line 145
    .line 146
    const-string v8, "medical_resource_type"

    .line 147
    .line 148
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 149
    .line 150
    .line 151
    move-result-object v3

    .line 152
    invoke-virtual {v4, v8, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 153
    .line 154
    .line 155
    const-string v3, "medical_resource_id"

    .line 156
    .line 157
    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 158
    .line 159
    .line 160
    move-result-object v6

    .line 161
    invoke-virtual {v4, v3, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 162
    .line 163
    .line 164
    const-string v3, "medical_resource_indices_table"

    .line 165
    .line 166
    invoke-virtual {p1, v3, v0, v4, v5}, Landroid/database/sqlite/SQLiteDatabase;->insertWithOnConflict(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;I)J

    .line 167
    .line 168
    .line 169
    goto/16 :goto_24

    .line 170
    .line 171
    :cond_aa
    const-string p0, "DataSource UUID was not found"

    .line 172
    .line 173
    invoke-static {p0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    .line 174
    .line 175
    .line 176
    return-void

    .line 177
    :cond_b0
    iget-object v1, v1, Lcom/android/server/healthconnect/phr/ReadMedicalResourcesInternalResponse;->mPageToken:Ljava/lang/String;

    .line 178
    .line 179
    if-nez v1, :cond_2

    .line 180
    .line 181
    return-void
.end method


# virtual methods
.method public final deleteRecordsOfType(Lcom/android/server/healthconnect/storage/HealthConnectDatabase;I)V
    .registers 15

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/exportimport/DatabaseMerger;->mInternalHealthConnectMappings:Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;

    .line 2
    .line 3
    invoke-virtual {v0, p2}, Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;->getDescriptorFor(I)Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    iget-object v1, v0, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;->mRecordHelper:Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;

    .line 8
    .line 9
    invoke-virtual {p1}, Landroid/database/sqlite/SQLiteOpenHelper;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    .line 10
    .line 11
    .line 12
    move-result-object v0

    .line 13
    invoke-virtual {v1}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->getMainTableName()Ljava/lang/String;

    .line 14
    .line 15
    .line 16
    move-result-object v2

    .line 17
    invoke-static {v0, v2}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->checkTableExists(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;)Z

    .line 18
    .line 19
    .line 20
    move-result v0

    .line 21
    if-nez v0, :cond_17

    .line 22
    .line 23
    return-void

    .line 24
    :cond_17
    iget-object v0, p0, Lcom/android/server/healthconnect/exportimport/DatabaseMerger;->mHealthConnectMappings:Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;

    .line 25
    .line 26
    invoke-virtual {v0}, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;->getRecordIdToExternalRecordClassMap()Ljava/util/Map;

    .line 27
    .line 28
    .line 29
    move-result-object v0

    .line 30
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 31
    .line 32
    .line 33
    move-result-object p2

    .line 34
    invoke-interface {v0, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 35
    .line 36
    .line 37
    move-result-object p2

    .line 38
    check-cast p2, Ljava/lang/Class;

    .line 39
    .line 40
    new-instance v0, Ljava/lang/StringBuilder;

    .line 41
    .line 42
    const-string v2, "Deleting table for: "

    .line 43
    .line 44
    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 45
    .line 46
    .line 47
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 48
    .line 49
    .line 50
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 51
    .line 52
    .line 53
    move-result-object p2

    .line 54
    const-string v0, "HealthConnectDatabaseMerger"

    .line 55
    .line 56
    invoke-static {v0, p2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 57
    .line 58
    .line 59
    invoke-virtual {v1}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->getAllGranularWritePermissionsForHelper()Ljava/util/Set;

    .line 60
    .line 61
    .line 62
    move-result-object v10

    .line 63
    iget-object v11, p0, Lcom/android/server/healthconnect/exportimport/DatabaseMerger;->mAppInfoHelper:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

    .line 64
    .line 65
    const/4 v2, 0x0

    .line 66
    const-wide/16 v3, -0x1

    .line 67
    .line 68
    const-wide/16 v5, -0x1

    .line 69
    .line 70
    const/4 v7, 0x0

    .line 71
    const-wide/16 v8, -0x1

    .line 72
    .line 73
    invoke-virtual/range {v1 .. v11}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->getDeleteTableRequest(Ljava/util/List;JJZJLjava/util/Set;Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;)Lcom/android/server/healthconnect/fitness/RecordDeleteTableRequest;

    .line 74
    .line 75
    .line 76
    move-result-object p0

    .line 77
    invoke-virtual {p1}, Landroid/database/sqlite/SQLiteOpenHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    .line 78
    .line 79
    .line 80
    move-result-object p1

    .line 81
    iget-object p0, p0, Lcom/android/server/healthconnect/fitness/RecordDeleteTableRequest;->mDeleteTableRequest:Lcom/android/server/healthconnect/storage/request/DeleteTableRequest;

    .line 82
    .line 83
    invoke-virtual {p0}, Lcom/android/server/healthconnect/storage/request/DeleteTableRequest;->getDeleteCommand()Ljava/lang/String;

    .line 84
    .line 85
    .line 86
    move-result-object p0

    .line 87
    invoke-virtual {p1, p0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 88
    .line 89
    .line 90
    return-void
.end method

.method public final getRecordsToMerge(Lcom/android/server/healthconnect/storage/TransactionManager;Ljava/util/Map;Ljava/lang/Class;Landroid/health/connect/PageTokenWrapper;I)Landroid/util/Pair;
    .registers 7

    .line 1
    new-instance v0, Landroid/health/connect/ReadRecordsRequestUsingFilters$Builder;

    .line 2
    .line 3
    invoke-direct {v0, p3}, Landroid/health/connect/ReadRecordsRequestUsingFilters$Builder;-><init>(Ljava/lang/Class;)V

    .line 4
    .line 5
    .line 6
    invoke-virtual {v0, p5}, Landroid/health/connect/ReadRecordsRequestUsingFilters$Builder;->setPageSize(I)Landroid/health/connect/ReadRecordsRequestUsingFilters$Builder;

    .line 7
    .line 8
    .line 9
    move-result-object p3

    .line 10
    invoke-virtual {p4}, Landroid/health/connect/PageTokenWrapper;->encode()J

    .line 11
    .line 12
    .line 13
    move-result-wide p4

    .line 14
    invoke-virtual {p3, p4, p5}, Landroid/health/connect/ReadRecordsRequestUsingFilters$Builder;->setPageToken(J)Landroid/health/connect/ReadRecordsRequestUsingFilters$Builder;

    .line 15
    .line 16
    .line 17
    move-result-object p3

    .line 18
    invoke-virtual {p3}, Landroid/health/connect/ReadRecordsRequestUsingFilters$Builder;->build()Landroid/health/connect/ReadRecordsRequestUsingFilters;

    .line 19
    .line 20
    .line 21
    move-result-object p3

    .line 22
    iget-object p0, p0, Lcom/android/server/healthconnect/exportimport/DatabaseMerger;->mFitnessRecordReadHelper:Lcom/android/server/healthconnect/fitness/FitnessRecordReadHelper;

    .line 23
    .line 24
    invoke-virtual {p3}, Landroid/health/connect/ReadRecordsRequestUsingFilters;->toReadRecordsRequestParcel()Landroid/health/connect/aidl/ReadRecordsRequestParcel;

    .line 25
    .line 26
    .line 27
    move-result-object p3

    .line 28
    invoke-virtual {p0, p1, p3, p2}, Lcom/android/server/healthconnect/fitness/FitnessRecordReadHelper;->readRecordsUnrestricted(Lcom/android/server/healthconnect/storage/TransactionManager;Landroid/health/connect/aidl/ReadRecordsRequestParcel;Ljava/util/Map;)Landroid/util/Pair;

    .line 29
    .line 30
    .line 31
    move-result-object p0

    .line 32
    return-object p0
.end method

.method public final declared-synchronized merge(Lcom/android/server/healthconnect/storage/HealthConnectDatabase;)V
    .registers 9

    .line 1
    monitor-enter p0

    .line 2
    :try_start_1
    new-instance v0, Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 3
    .line 4
    invoke-direct {v0, p1}, Lcom/android/server/healthconnect/storage/TransactionManager;-><init>(Lcom/android/server/healthconnect/storage/HealthConnectDatabase;)V

    .line 5
    .line 6
    .line 7
    const-string v1, "HealthConnectDatabaseMerger"

    .line 8
    .line 9
    const-string v2, "Merging app info"

    .line 10
    .line 11
    invoke-static {v1, v2}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 12
    .line 13
    .line 14
    new-instance v1, Landroid/util/ArrayMap;

    .line 15
    .line 16
    invoke-direct {v1}, Landroid/util/ArrayMap;-><init>()V

    .line 17
    .line 18
    .line 19
    new-instance v2, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;

    .line 20
    .line 21
    const-string v3, "application_info_table"

    .line 22
    .line 23
    invoke-direct {v2, v3}, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;-><init>(Ljava/lang/String;)V

    .line 24
    .line 25
    .line 26
    monitor-enter p0
    :try_end_1a
    .catchall {:try_start_1 .. :try_end_1a} :catchall_6e

    .line 27
    :try_start_1a
    invoke-virtual {p1}, Landroid/database/sqlite/SQLiteOpenHelper;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    .line 28
    .line 29
    .line 30
    move-result-object v3

    .line 31
    const/4 v4, 0x0

    .line 32
    invoke-virtual {v2, v4}, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->getReadCommand(Z)Ljava/lang/String;

    .line 33
    .line 34
    .line 35
    move-result-object v2

    .line 36
    invoke-virtual {p0, v3, v2}, Lcom/android/server/healthconnect/exportimport/DatabaseMerger;->read(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;)Landroid/database/Cursor;

    .line 37
    .line 38
    .line 39
    move-result-object v2
    :try_end_27
    .catchall {:try_start_1a .. :try_end_27} :catchall_13b

    .line 40
    :try_start_27
    monitor-exit p0
    :try_end_28
    .catchall {:try_start_27 .. :try_end_28} :catchall_6e

    .line 41
    :goto_28
    :try_start_28
    invoke-interface {v2}, Landroid/database/Cursor;->moveToNext()Z

    .line 42
    .line 43
    .line 44
    move-result v3

    .line 45
    if-eqz v3, :cond_5c

    .line 46
    .line 47
    const-string v3, "row_id"

    .line 48
    .line 49
    invoke-interface {v2, v3}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 50
    .line 51
    .line 52
    move-result v3

    .line 53
    invoke-interface {v2, v3}, Landroid/database/Cursor;->getLong(I)J

    .line 54
    .line 55
    .line 56
    move-result-wide v3

    .line 57
    const-string v5, "package_name"

    .line 58
    .line 59
    invoke-interface {v2, v5}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 60
    .line 61
    .line 62
    move-result v5

    .line 63
    invoke-interface {v2, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    .line 64
    .line 65
    .line 66
    move-result-object v5

    .line 67
    const-string v6, "app_name"

    .line 68
    .line 69
    invoke-interface {v2, v6}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 70
    .line 71
    .line 72
    move-result v6

    .line 73
    invoke-interface {v2, v6}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    .line 74
    .line 75
    .line 76
    move-result-object v6

    .line 77
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 78
    .line 79
    .line 80
    move-result-object v3

    .line 81
    invoke-virtual {v1, v3, v5}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 82
    .line 83
    .line 84
    iget-object v3, p0, Lcom/android/server/healthconnect/exportimport/DatabaseMerger;->mAppInfoHelper:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

    .line 85
    .line 86
    invoke-virtual {v3, v5, v6}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->addAppInfoIfNoAppInfoEntryExists(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_58
    .catchall {:try_start_28 .. :try_end_58} :catchall_59

    .line 87
    .line 88
    .line 89
    goto :goto_28

    .line 90
    :catchall_59
    move-exception p1

    .line 91
    goto/16 :goto_132

    .line 92
    .line 93
    :cond_5c
    :try_start_5c
    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    .line 94
    .line 95
    .line 96
    const-string v2, "HealthConnectDatabaseMerger"

    .line 97
    .line 98
    const-string v3, "Merging PHR data"

    .line 99
    .line 100
    invoke-static {v2, v3}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_66
    .catchall {:try_start_5c .. :try_end_66} :catchall_6e

    .line 101
    .line 102
    .line 103
    :try_start_66
    invoke-virtual {p1}, Landroid/database/sqlite/SQLiteOpenHelper;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    .line 104
    .line 105
    .line 106
    move-result-object v2

    .line 107
    invoke-virtual {p0, v2}, Lcom/android/server/healthconnect/exportimport/DatabaseMerger;->mergePhrContent(Landroid/database/sqlite/SQLiteDatabase;)V
    :try_end_6d
    .catch Ljava/lang/Exception; {:try_start_66 .. :try_end_6d} :catch_71
    .catchall {:try_start_66 .. :try_end_6d} :catchall_6e

    .line 108
    .line 109
    .line 110
    goto :goto_79

    .line 111
    :catchall_6e
    move-exception p1

    .line 112
    goto/16 :goto_13e

    .line 113
    .line 114
    :catch_71
    move-exception v2

    .line 115
    :try_start_72
    const-string v3, "HealthConnectDatabaseMerger"

    .line 116
    .line 117
    const-string v4, "Failed to transfer PHR data from staged database"

    .line 118
    .line 119
    invoke-static {v3, v4, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 120
    .line 121
    .line 122
    :goto_79
    const-string v2, "HealthConnectDatabaseMerger"

    .line 123
    .line 124
    const-string v3, "Merging records"

    .line 125
    .line 126
    invoke-static {v2, v3}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 127
    .line 128
    .line 129
    sget-object v2, Lcom/android/server/healthconnect/exportimport/DatabaseMerger;->RECORD_TYPE_MIGRATION_ORDERING_OVERRIDES:Ljava/util/List;

    .line 130
    .line 131
    invoke-interface {v2}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    .line 132
    .line 133
    .line 134
    move-result-object v3

    .line 135
    new-instance v4, Lcom/android/server/healthconnect/backuprestore/CloudBackupDatabaseHelper$$ExternalSyntheticLambda0;

    .line 136
    .line 137
    const/4 v5, 0x1

    .line 138
    invoke-direct {v4, v5}, Lcom/android/server/healthconnect/backuprestore/CloudBackupDatabaseHelper$$ExternalSyntheticLambda0;-><init>(I)V

    .line 139
    .line 140
    .line 141
    invoke-interface {v3, v4}, Ljava/util/stream/Stream;->flatMap(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    .line 142
    .line 143
    .line 144
    move-result-object v3

    .line 145
    invoke-interface {v3}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    .line 146
    .line 147
    .line 148
    move-result-object v3

    .line 149
    iget-object v4, p0, Lcom/android/server/healthconnect/exportimport/DatabaseMerger;->mHealthConnectMappings:Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;

    .line 150
    .line 151
    invoke-virtual {v4}, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;->getRecordIdToExternalRecordClassMap()Ljava/util/Map;

    .line 152
    .line 153
    .line 154
    move-result-object v4

    .line 155
    invoke-interface {v4}, Ljava/util/Map;->keySet()Ljava/util/Set;

    .line 156
    .line 157
    .line 158
    move-result-object v4

    .line 159
    invoke-interface {v4}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    .line 160
    .line 161
    .line 162
    move-result-object v4

    .line 163
    new-instance v5, Lcom/android/server/healthconnect/exportimport/DatabaseMerger$$ExternalSyntheticLambda0;

    .line 164
    .line 165
    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    .line 166
    .line 167
    .line 168
    iput-object v3, v5, Lcom/android/server/healthconnect/exportimport/DatabaseMerger$$ExternalSyntheticLambda0;->f$0:Ljava/util/List;

    .line 169
    .line 170
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 171
    .line 172
    .line 173
    invoke-interface {v4, v5}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    .line 174
    .line 175
    .line 176
    move-result-object v3

    .line 177
    invoke-interface {v3}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    .line 178
    .line 179
    .line 180
    move-result-object v3

    .line 181
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 182
    .line 183
    .line 184
    move-result-object v2

    .line 185
    :cond_b8
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 186
    .line 187
    .line 188
    move-result v4

    .line 189
    if-eqz v4, :cond_f4

    .line 190
    .line 191
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 192
    .line 193
    .line 194
    move-result-object v4

    .line 195
    check-cast v4, Ljava/util/List;

    .line 196
    .line 197
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 198
    .line 199
    .line 200
    move-result-object v5

    .line 201
    :goto_c8
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    .line 202
    .line 203
    .line 204
    move-result v6

    .line 205
    if-eqz v6, :cond_dc

    .line 206
    .line 207
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 208
    .line 209
    .line 210
    move-result-object v6

    .line 211
    check-cast v6, Ljava/lang/Integer;

    .line 212
    .line 213
    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    .line 214
    .line 215
    .line 216
    move-result v6

    .line 217
    invoke-virtual {p0, v0, p1, v1, v6}, Lcom/android/server/healthconnect/exportimport/DatabaseMerger;->mergeRecordsOfType(Lcom/android/server/healthconnect/storage/TransactionManager;Lcom/android/server/healthconnect/storage/HealthConnectDatabase;Ljava/util/Map;I)V

    .line 218
    .line 219
    .line 220
    goto :goto_c8

    .line 221
    :cond_dc
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 222
    .line 223
    .line 224
    move-result-object v4

    .line 225
    :goto_e0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    .line 226
    .line 227
    .line 228
    move-result v5

    .line 229
    if-eqz v5, :cond_b8

    .line 230
    .line 231
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 232
    .line 233
    .line 234
    move-result-object v5

    .line 235
    check-cast v5, Ljava/lang/Integer;

    .line 236
    .line 237
    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    .line 238
    .line 239
    .line 240
    move-result v5

    .line 241
    invoke-virtual {p0, p1, v5}, Lcom/android/server/healthconnect/exportimport/DatabaseMerger;->deleteRecordsOfType(Lcom/android/server/healthconnect/storage/HealthConnectDatabase;I)V

    .line 242
    .line 243
    .line 244
    goto :goto_e0

    .line 245
    :cond_f4
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 246
    .line 247
    .line 248
    move-result-object v2

    .line 249
    :goto_f8
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 250
    .line 251
    .line 252
    move-result v3

    .line 253
    if-eqz v3, :cond_113

    .line 254
    .line 255
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 256
    .line 257
    .line 258
    move-result-object v3

    .line 259
    check-cast v3, Ljava/lang/Integer;

    .line 260
    .line 261
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    .line 262
    .line 263
    .line 264
    move-result v4

    .line 265
    invoke-virtual {p0, v0, p1, v1, v4}, Lcom/android/server/healthconnect/exportimport/DatabaseMerger;->mergeRecordsOfType(Lcom/android/server/healthconnect/storage/TransactionManager;Lcom/android/server/healthconnect/storage/HealthConnectDatabase;Ljava/util/Map;I)V

    .line 266
    .line 267
    .line 268
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    .line 269
    .line 270
    .line 271
    move-result v3

    .line 272
    invoke-virtual {p0, p1, v3}, Lcom/android/server/healthconnect/exportimport/DatabaseMerger;->deleteRecordsOfType(Lcom/android/server/healthconnect/storage/HealthConnectDatabase;I)V

    .line 273
    .line 274
    .line 275
    goto :goto_f8

    .line 276
    :cond_113
    const-string v0, "HealthConnectDatabaseMerger"

    .line 277
    .line 278
    const-string v2, "Syncing app info records after restored data merge"

    .line 279
    .line 280
    invoke-static {v0, v2}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 281
    .line 282
    .line 283
    iget-object v0, p0, Lcom/android/server/healthconnect/exportimport/DatabaseMerger;->mAppInfoHelper:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

    .line 284
    .line 285
    invoke-virtual {v0}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->syncAppInfoRecordTypesUsed()V

    .line 286
    .line 287
    .line 288
    const-string v0, "HealthConnectDatabaseMerger"

    .line 289
    .line 290
    const-string v2, "Merging priority list"

    .line 291
    .line 292
    invoke-static {v0, v2}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 293
    .line 294
    .line 295
    invoke-virtual {p0, p1, v1}, Lcom/android/server/healthconnect/exportimport/DatabaseMerger;->mergePriorityList(Lcom/android/server/healthconnect/storage/HealthConnectDatabase;Ljava/util/Map;)V

    .line 296
    .line 297
    .line 298
    const-string p1, "HealthConnectDatabaseMerger"

    .line 299
    .line 300
    const-string v0, "Merging done"

    .line 301
    .line 302
    invoke-static {p1, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_130
    .catchall {:try_start_72 .. :try_end_130} :catchall_6e

    .line 303
    .line 304
    .line 305
    monitor-exit p0

    .line 306
    return-void

    .line 307
    :goto_132
    :try_start_132
    invoke-interface {v2}, Landroid/database/Cursor;->close()V
    :try_end_135
    .catchall {:try_start_132 .. :try_end_135} :catchall_136

    .line 308
    .line 309
    .line 310
    goto :goto_13a

    .line 311
    :catchall_136
    move-exception v0

    .line 312
    :try_start_137
    invoke-virtual {p1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 313
    .line 314
    .line 315
    :goto_13a
    throw p1
    :try_end_13b
    .catchall {:try_start_137 .. :try_end_13b} :catchall_6e

    .line 316
    :catchall_13b
    move-exception p1

    .line 317
    :try_start_13c
    monitor-exit p0
    :try_end_13d
    .catchall {:try_start_13c .. :try_end_13d} :catchall_13b

    .line 318
    :try_start_13d
    throw p1

    .line 319
    :goto_13e
    monitor-exit p0
    :try_end_13f
    .catchall {:try_start_13d .. :try_end_13f} :catchall_6e

    .line 320
    throw p1
.end method

.method public final mergePhrContent(Landroid/database/sqlite/SQLiteDatabase;)V
    .registers 4

    .line 1
    sget-object v0, Lcom/android/server/healthconnect/exportimport/DatabaseMerger;->PHR_TABLES_TO_MERGE:Ljava/util/List;

    .line 2
    .line 3
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    :cond_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 8
    .line 9
    .line 10
    move-result v1

    .line 11
    if-eqz v1, :cond_19

    .line 12
    .line 13
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 14
    .line 15
    .line 16
    move-result-object v1

    .line 17
    check-cast v1, Ljava/lang/String;

    .line 18
    .line 19
    invoke-static {p1, v1}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->checkTableExists(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;)Z

    .line 20
    .line 21
    .line 22
    move-result v1

    .line 23
    if-nez v1, :cond_6

    .line 24
    .line 25
    return-void

    .line 26
    :cond_19
    new-instance v0, Lcom/android/server/healthconnect/exportimport/DatabaseMerger$$ExternalSyntheticLambda1;

    .line 27
    .line 28
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 29
    .line 30
    .line 31
    iput-object p0, v0, Lcom/android/server/healthconnect/exportimport/DatabaseMerger$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/healthconnect/exportimport/DatabaseMerger;

    .line 32
    .line 33
    iput-object p1, v0, Lcom/android/server/healthconnect/exportimport/DatabaseMerger$$ExternalSyntheticLambda1;->f$1:Landroid/database/sqlite/SQLiteDatabase;

    .line 34
    .line 35
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 36
    .line 37
    .line 38
    iget-object p0, p0, Lcom/android/server/healthconnect/exportimport/DatabaseMerger;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 39
    .line 40
    invoke-virtual {p0, v0}, Lcom/android/server/healthconnect/storage/TransactionManager;->runAsTransaction(Lcom/android/server/healthconnect/storage/TransactionManager$Runnable;)V

    .line 41
    .line 42
    .line 43
    return-void
.end method

.method public final mergePriorityList(Lcom/android/server/healthconnect/storage/HealthConnectDatabase;Ljava/util/Map;)V
    .registers 9

    .line 1
    new-instance v0, Ljava/util/HashMap;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 4
    .line 5
    .line 6
    new-instance v1, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;

    .line 7
    .line 8
    const-string v2, "health_data_category_priority_table"

    .line 9
    .line 10
    invoke-direct {v1, v2}, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;-><init>(Ljava/lang/String;)V

    .line 11
    .line 12
    .line 13
    monitor-enter p0

    .line 14
    :try_start_d
    invoke-virtual {p1}, Landroid/database/sqlite/SQLiteOpenHelper;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    .line 15
    .line 16
    .line 17
    move-result-object p1

    .line 18
    const/4 v2, 0x0

    .line 19
    invoke-virtual {v1, v2}, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->getReadCommand(Z)Ljava/lang/String;

    .line 20
    .line 21
    .line 22
    move-result-object v1

    .line 23
    invoke-virtual {p0, p1, v1}, Lcom/android/server/healthconnect/exportimport/DatabaseMerger;->read(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;)Landroid/database/Cursor;

    .line 24
    .line 25
    .line 26
    move-result-object p1
    :try_end_1a
    .catchall {:try_start_d .. :try_end_1a} :catchall_9b

    .line 27
    monitor-exit p0

    .line 28
    :goto_1b
    :try_start_1b
    invoke-interface {p1}, Landroid/database/Cursor;->moveToNext()Z

    .line 29
    .line 30
    .line 31
    move-result v1

    .line 32
    if-eqz v1, :cond_81

    .line 33
    .line 34
    const-string v1, "health_data_category"

    .line 35
    .line 36
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 37
    .line 38
    .line 39
    move-result v1

    .line 40
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getInt(I)I

    .line 41
    .line 42
    .line 43
    move-result v1

    .line 44
    const-string v2, "app_id_priority_order"

    .line 45
    .line 46
    invoke-static {p1, v2}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->getCursorLongList(Landroid/database/Cursor;Ljava/lang/String;)Ljava/util/List;

    .line 47
    .line 48
    .line 49
    move-result-object v2

    .line 50
    const-string v3, "HealthConnectDatabaseMerger"

    .line 51
    .line 52
    new-instance v4, Ljava/lang/StringBuilder;

    .line 53
    .line 54
    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    .line 55
    .line 56
    .line 57
    const-string v5, "Priority count for "

    .line 58
    .line 59
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 60
    .line 61
    .line 62
    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 63
    .line 64
    .line 65
    const-string v5, ": "

    .line 66
    .line 67
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 68
    .line 69
    .line 70
    invoke-interface {v2}, Ljava/util/List;->size()I

    .line 71
    .line 72
    .line 73
    move-result v5

    .line 74
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 75
    .line 76
    .line 77
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 78
    .line 79
    .line 80
    move-result-object v4

    .line 81
    invoke-static {v3, v4}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 82
    .line 83
    .line 84
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 85
    .line 86
    .line 87
    move-result-object v1

    .line 88
    new-instance v3, Ljava/util/ArrayList;

    .line 89
    .line 90
    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 91
    .line 92
    .line 93
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    .line 94
    .line 95
    .line 96
    move-result v4

    .line 97
    if-nez v4, :cond_7b

    .line 98
    .line 99
    move-object v4, p2

    .line 100
    check-cast v4, Landroid/util/ArrayMap;

    .line 101
    .line 102
    invoke-virtual {v4}, Landroid/util/ArrayMap;->isEmpty()Z

    .line 103
    .line 104
    .line 105
    move-result v4

    .line 106
    if-eqz v4, :cond_6c

    .line 107
    .line 108
    goto :goto_7b

    .line 109
    :cond_6c
    new-instance v4, Lcom/android/server/healthconnect/exportimport/DatabaseMerger$$ExternalSyntheticLambda4;

    .line 110
    .line 111
    invoke-direct {v4}, Ljava/lang/Object;-><init>()V

    .line 112
    .line 113
    .line 114
    iput-object p2, v4, Lcom/android/server/healthconnect/exportimport/DatabaseMerger$$ExternalSyntheticLambda4;->f$0:Ljava/util/Map;

    .line 115
    .line 116
    iput-object v3, v4, Lcom/android/server/healthconnect/exportimport/DatabaseMerger$$ExternalSyntheticLambda4;->f$1:Ljava/util/List;

    .line 117
    .line 118
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 119
    .line 120
    .line 121
    invoke-interface {v2, v4}, Ljava/util/List;->forEach(Ljava/util/function/Consumer;)V

    .line 122
    .line 123
    .line 124
    :cond_7b
    :goto_7b
    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_7e
    .catchall {:try_start_1b .. :try_end_7e} :catchall_7f

    .line 125
    .line 126
    .line 127
    goto :goto_1b

    .line 128
    :catchall_7f
    move-exception p0

    .line 129
    goto :goto_92

    .line 130
    :cond_81
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    .line 131
    .line 132
    .line 133
    new-instance p1, Lcom/android/server/healthconnect/exportimport/DatabaseMerger$$ExternalSyntheticLambda2;

    .line 134
    .line 135
    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    .line 136
    .line 137
    .line 138
    iput-object p0, p1, Lcom/android/server/healthconnect/exportimport/DatabaseMerger$$ExternalSyntheticLambda2;->f$0:Lcom/android/server/healthconnect/exportimport/DatabaseMerger;

    .line 139
    .line 140
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 141
    .line 142
    .line 143
    invoke-virtual {v0, p1}, Ljava/util/HashMap;->forEach(Ljava/util/function/BiConsumer;)V

    .line 144
    .line 145
    .line 146
    return-void

    .line 147
    :goto_92
    :try_start_92
    invoke-interface {p1}, Landroid/database/Cursor;->close()V
    :try_end_95
    .catchall {:try_start_92 .. :try_end_95} :catchall_96

    .line 148
    .line 149
    .line 150
    goto :goto_9a

    .line 151
    :catchall_96
    move-exception p1

    .line 152
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 153
    .line 154
    .line 155
    :goto_9a
    throw p0

    .line 156
    :catchall_9b
    move-exception p1

    .line 157
    :try_start_9c
    monitor-exit p0
    :try_end_9d
    .catchall {:try_start_9c .. :try_end_9d} :catchall_9b

    .line 158
    throw p1
.end method

.method public final mergeRecordsOfType(Lcom/android/server/healthconnect/storage/TransactionManager;Lcom/android/server/healthconnect/storage/HealthConnectDatabase;Ljava/util/Map;I)V
    .registers 14

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/exportimport/DatabaseMerger;->mInternalHealthConnectMappings:Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;

    .line 2
    .line 3
    invoke-virtual {v0, p4}, Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;->getDescriptorFor(I)Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    iget-object v0, v0, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;->mRecordHelper:Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;

    .line 8
    .line 9
    invoke-virtual {p2}, Landroid/database/sqlite/SQLiteOpenHelper;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    .line 10
    .line 11
    .line 12
    move-result-object p2

    .line 13
    invoke-virtual {v0}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->getMainTableName()Ljava/lang/String;

    .line 14
    .line 15
    .line 16
    move-result-object v0

    .line 17
    invoke-static {p2, v0}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->checkTableExists(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;)Z

    .line 18
    .line 19
    .line 20
    move-result p2

    .line 21
    if-nez p2, :cond_18

    .line 22
    .line 23
    goto/16 :goto_b0

    .line 24
    .line 25
    :cond_18
    iget-object p2, p0, Lcom/android/server/healthconnect/exportimport/DatabaseMerger;->mHealthConnectMappings:Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;

    .line 26
    .line 27
    invoke-virtual {p2}, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;->getRecordIdToExternalRecordClassMap()Ljava/util/Map;

    .line 28
    .line 29
    .line 30
    move-result-object p2

    .line 31
    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 32
    .line 33
    .line 34
    move-result-object v0

    .line 35
    invoke-interface {p2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 36
    .line 37
    .line 38
    move-result-object p2

    .line 39
    move-object v3, p2

    .line 40
    check-cast v3, Ljava/lang/Class;

    .line 41
    .line 42
    sget-object p2, Landroid/health/connect/PageTokenWrapper;->EMPTY_PAGE_TOKEN:Landroid/health/connect/PageTokenWrapper;

    .line 43
    .line 44
    move-object v4, p2

    .line 45
    :goto_2c
    invoke-static {v3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 46
    .line 47
    .line 48
    const/16 p2, 0x25

    .line 49
    .line 50
    if-ne p4, p2, :cond_3a

    .line 51
    .line 52
    const/16 p2, 0x14

    .line 53
    .line 54
    :goto_35
    move-object v0, p0

    .line 55
    move-object v1, p1

    .line 56
    move v5, p2

    .line 57
    move-object v2, p3

    .line 58
    goto :goto_3d

    .line 59
    :cond_3a
    const/16 p2, 0x3e8

    .line 60
    .line 61
    goto :goto_35

    .line 62
    :goto_3d
    invoke-virtual/range {v0 .. v5}, Lcom/android/server/healthconnect/exportimport/DatabaseMerger;->getRecordsToMerge(Lcom/android/server/healthconnect/storage/TransactionManager;Ljava/util/Map;Ljava/lang/Class;Landroid/health/connect/PageTokenWrapper;I)Landroid/util/Pair;

    .line 63
    .line 64
    .line 65
    move-result-object p0

    .line 66
    iget-object p1, p0, Landroid/util/Pair;->first:Ljava/lang/Object;

    .line 67
    .line 68
    check-cast p1, Ljava/util/List;

    .line 69
    .line 70
    iget-object p0, p0, Landroid/util/Pair;->second:Ljava/lang/Object;

    .line 71
    .line 72
    move-object v4, p0

    .line 73
    check-cast v4, Landroid/health/connect/PageTokenWrapper;

    .line 74
    .line 75
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    .line 76
    .line 77
    .line 78
    move-result p0

    .line 79
    const-string p2, "HealthConnectDatabaseMerger"

    .line 80
    .line 81
    if-eqz p0, :cond_64

    .line 82
    .line 83
    new-instance p0, Ljava/lang/StringBuilder;

    .line 84
    .line 85
    const-string p1, "No records to merge: "

    .line 86
    .line 87
    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 88
    .line 89
    .line 90
    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 91
    .line 92
    .line 93
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 94
    .line 95
    .line 96
    move-result-object p0

    .line 97
    invoke-static {p2, p0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 98
    .line 99
    .line 100
    return-void

    .line 101
    :cond_64
    new-instance p0, Ljava/lang/StringBuilder;

    .line 102
    .line 103
    const-string p3, "Found records to merge: "

    .line 104
    .line 105
    invoke-direct {p0, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 106
    .line 107
    .line 108
    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 109
    .line 110
    .line 111
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 112
    .line 113
    .line 114
    move-result-object p0

    .line 115
    invoke-static {p2, p0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 116
    .line 117
    .line 118
    const/16 p0, 0x28

    .line 119
    .line 120
    if-ne p4, p0, :cond_81

    .line 121
    .line 122
    new-instance p0, Lcom/android/server/healthconnect/exportimport/DatabaseMerger$$ExternalSyntheticLambda3;

    .line 123
    .line 124
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 125
    .line 126
    .line 127
    invoke-interface {p1, p0}, Ljava/util/List;->forEach(Ljava/util/function/Consumer;)V

    .line 128
    .line 129
    .line 130
    :cond_81
    invoke-static {}, Lcom/android/healthfitness/flags/AconfigFlagHelper;->isCloudBackupRestoreEnabled()Z

    .line 131
    .line 132
    .line 133
    move-result p0

    .line 134
    iget-object p2, v0, Lcom/android/server/healthconnect/exportimport/DatabaseMerger;->mFitnessRecordUpsertHelper:Lcom/android/server/healthconnect/fitness/FitnessRecordUpsertHelper;

    .line 135
    .line 136
    if-eqz p0, :cond_a6

    .line 137
    .line 138
    iget-object p0, v0, Lcom/android/server/healthconnect/exportimport/DatabaseMerger;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 139
    .line 140
    invoke-virtual {p0}, Lcom/android/server/healthconnect/storage/TransactionManager;->getReadableDb()Landroid/database/sqlite/SQLiteDatabase;

    .line 141
    .line 142
    .line 143
    move-result-object p3

    .line 144
    const-string v5, "change_log_request_table"

    .line 145
    .line 146
    invoke-static {p3, v5}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->checkTableExists(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;)Z

    .line 147
    .line 148
    .line 149
    move-result p3

    .line 150
    if-eqz p3, :cond_a6

    .line 151
    .line 152
    invoke-virtual {p0, v5}, Lcom/android/server/healthconnect/storage/TransactionManager;->queryNumEntries(Ljava/lang/String;)J

    .line 153
    .line 154
    .line 155
    move-result-wide v5

    .line 156
    const-wide/16 v7, 0x0

    .line 157
    .line 158
    cmp-long p0, v5, v7

    .line 159
    .line 160
    if-eqz p0, :cond_a6

    .line 161
    .line 162
    const/4 p0, 0x1

    .line 163
    invoke-virtual {p2, p1, p0}, Lcom/android/server/healthconnect/fitness/FitnessRecordUpsertHelper;->insertRecordsUnrestricted(Ljava/util/List;Z)Ljava/util/List;

    .line 164
    .line 165
    .line 166
    goto :goto_aa

    .line 167
    :cond_a6
    const/4 p0, 0x0

    .line 168
    invoke-virtual {p2, p1, p0}, Lcom/android/server/healthconnect/fitness/FitnessRecordUpsertHelper;->insertRecordsUnrestricted(Ljava/util/List;Z)Ljava/util/List;

    .line 169
    .line 170
    .line 171
    :goto_aa
    invoke-virtual {v4}, Landroid/health/connect/PageTokenWrapper;->isEmpty()Z

    .line 172
    .line 173
    .line 174
    move-result p0

    .line 175
    if-eqz p0, :cond_b1

    .line 176
    .line 177
    :goto_b0
    return-void

    .line 178
    :cond_b1
    move-object p0, v0

    .line 179
    move-object p1, v1

    .line 180
    move-object p3, v2

    .line 181
    goto/16 :goto_2c
.end method

.method public final declared-synchronized read(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;)Landroid/database/Cursor;
    .registers 7

    .line 1
    const-string v0, "Cursor count: "

    .line 2
    .line 3
    const-string v1, "Running command: "

    .line 4
    .line 5
    monitor-enter p0

    .line 6
    :try_start_5
    const-string v2, "HealthConnectDatabaseMerger"

    .line 7
    .line 8
    new-instance v3, Ljava/lang/StringBuilder;

    .line 9
    .line 10
    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 11
    .line 12
    .line 13
    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 14
    .line 15
    .line 16
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 17
    .line 18
    .line 19
    move-result-object v1

    .line 20
    invoke-static {v2, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 21
    .line 22
    .line 23
    const/4 v1, 0x0

    .line 24
    invoke-virtual {p1, p2, v1}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    .line 25
    .line 26
    .line 27
    move-result-object p1

    .line 28
    const-string p2, "HealthConnectDatabaseMerger"

    .line 29
    .line 30
    new-instance v1, Ljava/lang/StringBuilder;

    .line 31
    .line 32
    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 33
    .line 34
    .line 35
    invoke-interface {p1}, Landroid/database/Cursor;->getCount()I

    .line 36
    .line 37
    .line 38
    move-result v0

    .line 39
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 40
    .line 41
    .line 42
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 43
    .line 44
    .line 45
    move-result-object v0

    .line 46
    invoke-static {p2, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_30
    .catchall {:try_start_5 .. :try_end_30} :catchall_32

    .line 47
    .line 48
    .line 49
    monitor-exit p0

    .line 50
    return-object p1

    .line 51
    :catchall_32
    move-exception p1

    .line 52
    :try_start_33
    monitor-exit p0
    :try_end_34
    .catchall {:try_start_33 .. :try_end_34} :catchall_32

    .line 53
    throw p1
.end method
