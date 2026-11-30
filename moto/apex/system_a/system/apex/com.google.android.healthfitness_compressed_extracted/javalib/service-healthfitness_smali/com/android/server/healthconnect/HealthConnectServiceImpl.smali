.class public final Lcom/android/server/healthconnect/HealthConnectServiceImpl;
.super Landroid/health/connect/aidl/IHealthConnectService$Stub;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# static fields
.field public static final NON_SENSITIVE_RECORD_TYPES:Ljava/util/Set;


# instance fields
.field public mAccessLogsHelper:Lcom/android/server/healthconnect/common/accesslog/AccessLogsHelper;

.field public mAggregationTypeIdMapper:Landroid/health/connect/internal/datatypes/utils/AggregationTypeIdMapper;

.field public mAppInfoHelper:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

.field public mAppOpsManagerLocal:Lcom/android/server/appop/AppOpsManagerLocal;

.field public mBackupRestore:Lcom/android/server/healthconnect/backuprestore/BackupRestore;

.field public mChangeLogsHelper:Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper;

.field public mChangeLogsRequestHelper:Lcom/android/server/healthconnect/common/changelog/ChangeLogsRequestHelper;

.field public mCloudBackupManager:Lcom/android/server/healthconnect/backuprestore/CloudBackupManager;

.field public mCloudRestoreManager:Lcom/android/server/healthconnect/backuprestore/CloudRestoreManager;

.field public mContext:Landroid/content/Context;

.field public volatile mCurrentForegroundUser:Landroid/os/UserHandle;

.field public mDataPermissionEnforcer:Lcom/android/server/healthconnect/permission/DataPermissionEnforcer;

.field public mDatabaseHelpers:Lcom/android/server/healthconnect/storage/DatabaseHelper$DatabaseHelpers;

.field public mDeviceDataProviderManager:Lcom/android/server/healthconnect/device/DeviceDataProviderManager;

.field public mDeviceDataSourcesHelper:Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper;

.field public mDeviceInfoHelper:Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper;

.field public mExportImportSettingsStorage:Lcom/android/server/healthconnect/exportimport/ExportImportSettingsStorage;

.field public mExportManager:Lcom/android/server/healthconnect/exportimport/ExportManager;

.field public mFhirResourceValidatorWeakReference:Ljava/lang/ref/WeakReference;

.field public mFirstGrantTimeManager:Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;

.field public mFitnessRecordAggregateHelper:Lcom/android/server/healthconnect/fitness/aggregation/FitnessRecordAggregateHelper;

.field public mFitnessRecordDeleteHelper:Lcom/android/server/healthconnect/fitness/FitnessRecordDeleteHelper;

.field public mFitnessRecordReadHelper:Lcom/android/server/healthconnect/fitness/FitnessRecordReadHelper;

.field public mFitnessRecordUpsertHelper:Lcom/android/server/healthconnect/fitness/FitnessRecordUpsertHelper;

.field public mHealthConnectMappings:Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;

.field public mHealthDataCategoryPriorityHelper:Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;

.field public mImportManager:Lcom/android/server/healthconnect/exportimport/ImportManager;

.field public mInternalHealthConnectMappings:Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;

.field public mMatchmakingManager:Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingManager;

.field public mMedicalDataPermissionEnforcer:Lcom/android/server/healthconnect/permission/MedicalDataPermissionEnforcer;

.field public mMedicalDataSourceHelper:Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper;

.field public mMedicalResourceHelper:Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;

.field public mMigrationEntityHelper:Lcom/android/server/healthconnect/migration/MigrationEntityHelper;

.field public mMigrationStateManager:Lcom/android/server/healthconnect/migration/MigrationStateManager;

.field public mMigrationUiStateManager:Lcom/android/server/healthconnect/migration/MigrationUiStateManager;

.field public mOnboardingStateManager:Lcom/android/server/healthconnect/onboarding/OnboardingStateManager;

.field public mPermissionHelper:Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;

.field public mPreferenceHelper:Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;

.field public mPreferencesManager:Lcom/android/server/healthconnect/common/preferences/PreferencesManager;

.field public mPriorityMigrationHelper:Lcom/android/server/healthconnect/migration/PriorityMigrationHelper;

.field public mRateLimiter:Landroid/health/connect/ratelimiter/RateLimiter;

.field public mRecordDateHelper:Lcom/android/server/healthconnect/fitness/helpers/RecordDateHelper;

.field public mStatsLog:Landroid/health/HealthFitnessStatsLog;

.field public mThreadScheduler:Lcom/android/server/healthconnect/HealthConnectThreadScheduler;

.field public mTimeSource:Lcom/android/server/healthconnect/utils/TimeSourceImpl;

.field public mTrackerManager:Lcom/android/server/healthconnect/device/tracker/TrackerManagerImpl;

.field public mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;


# direct methods
.method public static synthetic $r8$lambda$YUGFrcr9bxvWypQ1Wx-aPJ0YhsQ(Landroid/health/connect/UpsertMedicalResourceRequest;)J
    .registers 3

    .line 1
    invoke-virtual {p0}, Landroid/health/connect/UpsertMedicalResourceRequest;->getDataSize()J

    .line 2
    .line 3
    .line 4
    move-result-wide v0

    .line 5
    return-wide v0
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 1
    const/4 v0, 0x1

    .line 2
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 3
    .line 4
    .line 5
    move-result-object v0

    .line 6
    invoke-static {v0}, Ljava/util/Set;->of(Ljava/lang/Object;)Ljava/util/Set;

    .line 7
    .line 8
    .line 9
    move-result-object v0

    .line 10
    sput-object v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->NON_SENSITIVE_RECORD_TYPES:Ljava/util/Set;

    .line 11
    .line 12
    return-void
.end method

.method public static varargs checkParamsNonNull([Ljava/lang/Object;)V
    .registers 4

    .line 1
    array-length v0, p0

    .line 2
    const/4 v1, 0x0

    .line 3
    :goto_2
    if-ge v1, v0, :cond_c

    .line 4
    .line 5
    aget-object v2, p0, v1

    .line 6
    .line 7
    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 8
    .line 9
    .line 10
    add-int/lit8 v1, v1, 0x1

    .line 11
    .line 12
    goto :goto_2

    .line 13
    :cond_c
    return-void
.end method

.method public static getErrorCode(Ljava/lang/Exception;)I
    .registers 3

    .line 1
    const/4 v0, 0x0

    .line 2
    const/4 v1, 0x7

    .line 3
    invoke-static {v0, v1}, Ljava/util/Objects;->checkIndex(II)I

    .line 4
    .line 5
    .line 6
    instance-of v0, p0, Lorg/json/JSONException;

    .line 7
    .line 8
    const/4 v1, 0x4

    .line 9
    if-eqz v0, :cond_d

    .line 10
    .line 11
    check-cast p0, Lorg/json/JSONException;

    .line 12
    .line 13
    return v1

    .line 14
    :cond_d
    instance-of v0, p0, Landroid/database/sqlite/SQLiteException;

    .line 15
    .line 16
    if-eqz v0, :cond_14

    .line 17
    .line 18
    check-cast p0, Landroid/database/sqlite/SQLiteException;

    .line 19
    .line 20
    return v1

    .line 21
    :cond_14
    instance-of v0, p0, Ljava/lang/SecurityException;

    .line 22
    .line 23
    if-eqz v0, :cond_1a

    .line 24
    .line 25
    const/4 p0, 0x5

    .line 26
    return p0

    .line 27
    :cond_1a
    instance-of v0, p0, Ljava/lang/IllegalArgumentException;

    .line 28
    .line 29
    if-eqz v0, :cond_20

    .line 30
    .line 31
    const/4 p0, 0x3

    .line 32
    return p0

    .line 33
    :cond_20
    instance-of v0, p0, Landroid/health/connect/HealthConnectException;

    .line 34
    .line 35
    if-eqz v0, :cond_2b

    .line 36
    .line 37
    check-cast p0, Landroid/health/connect/HealthConnectException;

    .line 38
    .line 39
    invoke-virtual {p0}, Landroid/health/connect/HealthConnectException;->getErrorCode()I

    .line 40
    .line 41
    .line 42
    move-result p0

    .line 43
    return p0

    .line 44
    :cond_2b
    instance-of p0, p0, Ljava/lang/UnsupportedOperationException;

    .line 45
    .line 46
    if-eqz p0, :cond_32

    .line 47
    .line 48
    const/16 p0, 0x9

    .line 49
    .line 50
    return p0

    .line 51
    :cond_32
    const/4 p0, 0x2

    .line 52
    return p0
.end method

.method public static getPopulatedMedicalResourceTypesWithReadPermissions(Ljava/util/Set;)Ljava/util/Set;
    .registers 3

    .line 1
    invoke-interface {p0}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    new-instance v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda108;

    .line 6
    .line 7
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 8
    .line 9
    .line 10
    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    .line 11
    .line 12
    .line 13
    move-result-object p0

    .line 14
    new-instance v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda40;

    .line 15
    .line 16
    const/4 v1, 0x4

    .line 17
    invoke-direct {v0, v1}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda40;-><init>(I)V

    .line 18
    .line 19
    .line 20
    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    .line 21
    .line 22
    .line 23
    move-result-object p0

    .line 24
    invoke-static {}, Ljava/util/stream/Collectors;->toSet()Ljava/util/stream/Collector;

    .line 25
    .line 26
    .line 27
    move-result-object v0

    .line 28
    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    .line 29
    .line 30
    .line 31
    move-result-object p0

    .line 32
    check-cast p0, Ljava/util/Set;

    .line 33
    .line 34
    return-object p0
.end method

.method public static maybeEnforceOnlyCallingPackageDataRequested(Ljava/util/List;Ljava/lang/String;ZLjava/lang/String;)V
    .registers 5

    .line 1
    if-eqz p2, :cond_30

    .line 2
    .line 3
    invoke-interface {p0}, Ljava/util/List;->size()I

    .line 4
    .line 5
    .line 6
    move-result p2

    .line 7
    const/4 v0, 0x1

    .line 8
    if-ne p2, v0, :cond_17

    .line 9
    .line 10
    const/4 p2, 0x0

    .line 11
    invoke-interface {p0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 12
    .line 13
    .line 14
    move-result-object p0

    .line 15
    check-cast p0, Ljava/lang/String;

    .line 16
    .line 17
    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 18
    .line 19
    .line 20
    move-result p0

    .line 21
    if-eqz p0, :cond_17

    .line 22
    .line 23
    goto :goto_30

    .line 24
    :cond_17
    new-instance p0, Ljava/lang/SecurityException;

    .line 25
    .line 26
    new-instance p1, Ljava/lang/StringBuilder;

    .line 27
    .line 28
    const-string p2, "Caller does not have permission to read data for the following ("

    .line 29
    .line 30
    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 31
    .line 32
    .line 33
    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 34
    .line 35
    .line 36
    const-string p2, ") from other applications."

    .line 37
    .line 38
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 39
    .line 40
    .line 41
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 42
    .line 43
    .line 44
    move-result-object p1

    .line 45
    invoke-direct {p0, p1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    .line 46
    .line 47
    .line 48
    throw p0

    .line 49
    :cond_30
    :goto_30
    return-void
.end method

.method public static tryAndReturnResult(Landroid/health/connect/aidl/IEmptyResponseCallback;Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;)V
    .registers 4

    .line 26
    :try_start_0
    invoke-interface {p0}, Landroid/health/connect/aidl/IEmptyResponseCallback;->onResult()V

    const/4 p0, 0x1

    .line 27
    iput p0, p1, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->mHealthDataServiceApiStatus:I
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_6} :catch_7

    return-void

    :catch_7
    move-exception p0

    .line 28
    const-string v0, "HealthConnectService"

    const-string v1, "Remote call failed"

    invoke-static {v0, v1, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 p0, 0x2

    .line 29
    invoke-virtual {p1, p0}, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->setHealthDataServiceApiStatusError(I)V

    return-void
.end method

.method public static tryAndReturnResult(Landroid/health/connect/aidl/IInsertRecordsResponseCallback;Ljava/util/List;Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;)V
    .registers 4

    .line 1
    :try_start_0
    new-instance v0, Landroid/health/connect/aidl/InsertRecordsResponseParcel;

    .line 2
    .line 3
    invoke-direct {v0, p1}, Landroid/health/connect/aidl/InsertRecordsResponseParcel;-><init>(Ljava/util/List;)V

    .line 4
    .line 5
    .line 6
    invoke-interface {p0, v0}, Landroid/health/connect/aidl/IInsertRecordsResponseCallback;->onResult(Landroid/health/connect/aidl/InsertRecordsResponseParcel;)V

    .line 7
    .line 8
    .line 9
    const/4 p0, 0x1

    .line 10
    iput p0, p2, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->mHealthDataServiceApiStatus:I
    :try_end_b
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_b} :catch_c

    .line 11
    .line 12
    return-void

    .line 13
    :catch_c
    move-exception p0

    .line 14
    const-string p1, "HealthConnectService"

    .line 15
    .line 16
    const-string v0, "Remote call failed"

    .line 17
    .line 18
    invoke-static {p1, v0, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 19
    .line 20
    .line 21
    const/4 p0, 0x2

    .line 22
    invoke-virtual {p2, p0}, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->setHealthDataServiceApiStatusError(I)V

    .line 23
    .line 24
    .line 25
    return-void
.end method

.method public static tryAndThrowException(Landroid/health/connect/aidl/IMigrationCallback;Ljava/lang/Exception;ILjava/lang/String;)V
    .registers 5

    .line 28
    :try_start_0
    new-instance v0, Landroid/health/connect/migration/MigrationException;

    .line 29
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1, p2, p3}, Landroid/health/connect/migration/MigrationException;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    .line 30
    invoke-interface {p0, v0}, Landroid/health/connect/aidl/IMigrationCallback;->onError(Landroid/health/connect/migration/MigrationException;)V
    :try_end_c
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_c} :catch_d

    return-void

    :catch_d
    move-exception p0

    .line 31
    const-string p1, "HealthConnectService"

    const-string p2, "Unable to send result to the callback"

    invoke-static {p1, p2, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method public static tryAndThrowException(Lcom/android/server/healthconnect/HealthConnectServiceImpl$ErrorCallback;Ljava/lang/Exception;I)V
    .registers 5

    .line 1
    :try_start_0
    new-instance v0, Landroid/health/connect/aidl/HealthConnectExceptionParcel;

    .line 2
    .line 3
    new-instance v1, Landroid/health/connect/HealthConnectException;

    .line 4
    .line 5
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 6
    .line 7
    .line 8
    move-result-object p1

    .line 9
    invoke-direct {v1, p2, p1}, Landroid/health/connect/HealthConnectException;-><init>(ILjava/lang/String;)V

    .line 10
    .line 11
    .line 12
    invoke-direct {v0, v1}, Landroid/health/connect/aidl/HealthConnectExceptionParcel;-><init>(Landroid/health/connect/HealthConnectException;)V

    .line 13
    .line 14
    .line 15
    invoke-interface {p0, v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$ErrorCallback;->onError(Landroid/health/connect/aidl/HealthConnectExceptionParcel;)V
    :try_end_11
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_11} :catch_12

    .line 16
    .line 17
    .line 18
    return-void

    .line 19
    :catch_12
    move-exception p0

    .line 20
    const-string p1, "HealthConnectService"

    .line 21
    .line 22
    const-string p2, "Unable to send result to the callback"

    .line 23
    .line 24
    invoke-static {p1, p2, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 25
    .line 26
    .line 27
    return-void
.end method


# virtual methods
.method public final advertiseDeviceDataSources(Landroid/content/AttributionSource;Ljava/util/List;Landroid/health/connect/aidl/IEmptyResponseCallback;)V
    .registers 12

    .line 1
    filled-new-array {p1, p2, p3}, [Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-static {v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->checkParamsNonNull([Ljava/lang/Object;)V

    .line 6
    .line 7
    .line 8
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 9
    .line 10
    .line 11
    new-instance v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;

    .line 12
    .line 13
    const/4 v0, 0x0

    .line 14
    invoke-direct {v4, v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;-><init>(I)V

    .line 15
    .line 16
    .line 17
    iput-object p3, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;->f$0:Ljava/lang/Object;

    .line 18
    .line 19
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 20
    .line 21
    .line 22
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    .line 23
    .line 24
    .line 25
    move-result v5

    .line 26
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    .line 27
    .line 28
    .line 29
    move-result v1

    .line 30
    invoke-static {}, Landroid/os/Binder;->getCallingUserHandle()Landroid/os/UserHandle;

    .line 31
    .line 32
    .line 33
    move-result-object v2

    .line 34
    invoke-virtual {p1}, Landroid/content/AttributionSource;->getPackageName()Ljava/lang/String;

    .line 35
    .line 36
    .line 37
    move-result-object v3

    .line 38
    invoke-static {v3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 39
    .line 40
    .line 41
    move-object v6, v3

    .line 42
    new-instance v3, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;

    .line 43
    .line 44
    invoke-direct {v3, v0, v0}, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;-><init>(IZ)V

    .line 45
    .line 46
    .line 47
    iget-object v7, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mStatsLog:Landroid/health/HealthFitnessStatsLog;

    .line 48
    .line 49
    iput-object v7, v3, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->mStatsLog:Landroid/health/HealthFitnessStatsLog;

    .line 50
    .line 51
    invoke-virtual {v3, v6}, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->setPackageName(Ljava/lang/String;)V

    .line 52
    .line 53
    .line 54
    invoke-interface {p2}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    .line 55
    .line 56
    .line 57
    move-result-object p2

    .line 58
    new-instance v7, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda2;

    .line 59
    .line 60
    invoke-direct {v7, v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda2;-><init>(I)V

    .line 61
    .line 62
    .line 63
    iput-object p0, v7, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda2;->f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

    .line 64
    .line 65
    iput-object v6, v7, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda2;->f$1:Ljava/lang/String;

    .line 66
    .line 67
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 68
    .line 69
    .line 70
    invoke-interface {p2, v7}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    .line 71
    .line 72
    .line 73
    move-result-object p2

    .line 74
    invoke-interface {p2}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    .line 75
    .line 76
    .line 77
    move-result-object p2

    .line 78
    move-object v7, v2

    .line 79
    new-instance v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda3;

    .line 80
    .line 81
    invoke-direct {v2, v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda3;-><init>(I)V

    .line 82
    .line 83
    .line 84
    iput-object p0, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda3;->f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

    .line 85
    .line 86
    iput-object v7, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda3;->f$1:Landroid/os/UserHandle;

    .line 87
    .line 88
    iput v5, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda3;->f$2:I

    .line 89
    .line 90
    iput-object p1, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda3;->f$3:Landroid/content/AttributionSource;

    .line 91
    .line 92
    iput-object v6, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda3;->f$4:Ljava/lang/String;

    .line 93
    .line 94
    iput v1, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda3;->f$5:I

    .line 95
    .line 96
    iput-object p2, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda3;->f$6:Ljava/lang/Object;

    .line 97
    .line 98
    iput-object p3, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda3;->f$7:Ljava/lang/Object;

    .line 99
    .line 100
    iput-object v3, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda3;->f$8:Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;

    .line 101
    .line 102
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 103
    .line 104
    .line 105
    const/4 v6, 0x0

    .line 106
    move-object v1, p0

    .line 107
    invoke-virtual/range {v1 .. v6}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->scheduleLoggingHealthDataApiErrors(Lcom/android/server/healthconnect/HealthConnectServiceImpl$Task;Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;Lcom/android/server/healthconnect/HealthConnectServiceImpl$ErrorCallback;IZ)V

    .line 108
    .line 109
    .line 110
    return-void
.end method

.method public final aggregateRecords(Landroid/content/AttributionSource;Landroid/health/connect/aidl/AggregateDataRequestParcel;Landroid/health/connect/aidl/IAggregateRecordsResponseCallback;)V
    .registers 11

    .line 1
    filled-new-array {p1, p2, p3}, [Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-static {v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->checkParamsNonNull([Ljava/lang/Object;)V

    .line 6
    .line 7
    .line 8
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    .line 9
    .line 10
    .line 11
    move-result v5

    .line 12
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    .line 13
    .line 14
    .line 15
    move-result v0

    .line 16
    invoke-static {}, Landroid/os/Binder;->getCallingUserHandle()Landroid/os/UserHandle;

    .line 17
    .line 18
    .line 19
    move-result-object v1

    .line 20
    const-string v2, "android.permission.MANAGE_HEALTH_DATA"

    .line 21
    .line 22
    invoke-virtual {p0, v2, v5, v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->isPermissionGranted(Ljava/lang/String;II)Z

    .line 23
    .line 24
    .line 25
    move-result v6

    .line 26
    new-instance v3, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;

    .line 27
    .line 28
    const/4 v2, 0x6

    .line 29
    invoke-direct {v3, v2, v6}, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;-><init>(IZ)V

    .line 30
    .line 31
    .line 32
    iget-object v2, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mStatsLog:Landroid/health/HealthFitnessStatsLog;

    .line 33
    .line 34
    iput-object v2, v3, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->mStatsLog:Landroid/health/HealthFitnessStatsLog;

    .line 35
    .line 36
    invoke-virtual {p1}, Landroid/content/AttributionSource;->getPackageName()Ljava/lang/String;

    .line 37
    .line 38
    .line 39
    move-result-object v2

    .line 40
    invoke-virtual {v3, v2}, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->setPackageName(Ljava/lang/String;)V

    .line 41
    .line 42
    .line 43
    invoke-virtual {p1}, Landroid/content/AttributionSource;->getPackageName()Ljava/lang/String;

    .line 44
    .line 45
    .line 46
    move-result-object v2

    .line 47
    invoke-virtual {p0, v2}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->getUnmaskingFunction(Ljava/lang/String;)Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda73;

    .line 48
    .line 49
    .line 50
    move-result-object v2

    .line 51
    invoke-virtual {p2, v2}, Landroid/health/connect/aidl/AggregateDataRequestParcel;->toUnmasked(Ljava/util/function/Function;)Landroid/health/connect/aidl/AggregateDataRequestParcel;

    .line 52
    .line 53
    .line 54
    move-result-object p2

    .line 55
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 56
    .line 57
    .line 58
    new-instance v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;

    .line 59
    .line 60
    const/16 v2, 0x11

    .line 61
    .line 62
    invoke-direct {v4, v2}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;-><init>(I)V

    .line 63
    .line 64
    .line 65
    iput-object p3, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;->f$0:Ljava/lang/Object;

    .line 66
    .line 67
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 68
    .line 69
    .line 70
    new-instance v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda6;

    .line 71
    .line 72
    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    .line 73
    .line 74
    .line 75
    iput-object p0, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda6;->f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

    .line 76
    .line 77
    iput-object v1, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda6;->f$1:Landroid/os/UserHandle;

    .line 78
    .line 79
    iput v5, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda6;->f$2:I

    .line 80
    .line 81
    iput-object p1, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda6;->f$3:Landroid/content/AttributionSource;

    .line 82
    .line 83
    iput-object v3, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda6;->f$4:Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;

    .line 84
    .line 85
    iput-object p2, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda6;->f$5:Landroid/health/connect/aidl/AggregateDataRequestParcel;

    .line 86
    .line 87
    iput-boolean v6, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda6;->f$6:Z

    .line 88
    .line 89
    iput v0, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda6;->f$7:I

    .line 90
    .line 91
    iput-object p3, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda6;->f$8:Landroid/health/connect/aidl/IAggregateRecordsResponseCallback;

    .line 92
    .line 93
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 94
    .line 95
    .line 96
    move-object v1, p0

    .line 97
    invoke-virtual/range {v1 .. v6}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->scheduleLoggingHealthDataApiErrors(Lcom/android/server/healthconnect/HealthConnectServiceImpl$Task;Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;Lcom/android/server/healthconnect/HealthConnectServiceImpl$ErrorCallback;IZ)V

    .line 98
    .line 99
    .line 100
    return-void
.end method

.method public final canRestore(ILandroid/health/connect/aidl/ICanRestoreResponseCallback;)V
    .registers 9

    .line 1
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    filled-new-array {v0}, [Ljava/lang/Object;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    invoke-static {v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->checkParamsNonNull([Ljava/lang/Object;)V

    .line 10
    .line 11
    .line 12
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    .line 13
    .line 14
    .line 15
    move-result v0

    .line 16
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    .line 17
    .line 18
    .line 19
    move-result v1

    .line 20
    invoke-static {}, Landroid/os/Binder;->getCallingUserHandle()Landroid/os/UserHandle;

    .line 21
    .line 22
    .line 23
    move-result-object v2

    .line 24
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 25
    .line 26
    .line 27
    new-instance v3, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;

    .line 28
    .line 29
    const/16 v4, 0x14

    .line 30
    .line 31
    invoke-direct {v3, v4}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;-><init>(I)V

    .line 32
    .line 33
    .line 34
    iput-object p2, v3, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;->f$0:Ljava/lang/Object;

    .line 35
    .line 36
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 37
    .line 38
    .line 39
    new-instance v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda74;

    .line 40
    .line 41
    const/4 v5, 0x1

    .line 42
    invoke-direct {v4, v5}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda74;-><init>(I)V

    .line 43
    .line 44
    .line 45
    iput-object p0, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda74;->f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

    .line 46
    .line 47
    iput-object v2, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda74;->f$1:Landroid/os/UserHandle;

    .line 48
    .line 49
    iput v1, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda74;->f$2:I

    .line 50
    .line 51
    iput v0, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda74;->f$3:I

    .line 52
    .line 53
    iput-object p2, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda74;->f$5:Ljava/lang/Object;

    .line 54
    .line 55
    iput p1, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda74;->f$4:I

    .line 56
    .line 57
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 58
    .line 59
    .line 60
    invoke-virtual {p0, v4, v3}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->scheduleControllerTaskWithExceptionHandling(Lcom/android/server/healthconnect/HealthConnectServiceImpl$Task;Lcom/android/server/healthconnect/HealthConnectServiceImpl$ErrorCallback;)V

    .line 61
    .line 62
    .line 63
    return-void
.end method

.method public final configureScheduledExport(Landroid/health/connect/exportimport/ScheduledExportSettings;Landroid/os/UserHandle;)V
    .registers 7

    .line 1
    const-string v0, "HealthConnectService"

    .line 2
    .line 3
    filled-new-array {p2}, [Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object p2

    .line 7
    invoke-static {p2}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->checkParamsNonNull([Ljava/lang/Object;)V

    .line 8
    .line 9
    .line 10
    invoke-static {}, Landroid/os/Binder;->getCallingUserHandle()Landroid/os/UserHandle;

    .line 11
    .line 12
    .line 13
    move-result-object p2

    .line 14
    invoke-virtual {p0, p2}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->enforceIsForegroundUser(Landroid/os/UserHandle;)V

    .line 15
    .line 16
    .line 17
    invoke-virtual {p0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->throwExceptionIfDataSyncInProgress()V

    .line 18
    .line 19
    .line 20
    :try_start_13
    iget-object v1, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mContext:Landroid/content/Context;

    .line 21
    .line 22
    const-string v2, "android.permission.MANAGE_HEALTH_DATA"

    .line 23
    .line 24
    const/4 v3, 0x0

    .line 25
    invoke-virtual {v1, v2, v3}, Landroid/content/Context;->enforceCallingPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 26
    .line 27
    .line 28
    iget-object v1, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mExportImportSettingsStorage:Lcom/android/server/healthconnect/exportimport/ExportImportSettingsStorage;

    .line 29
    .line 30
    invoke-virtual {v1, p1}, Lcom/android/server/healthconnect/exportimport/ExportImportSettingsStorage;->configure(Landroid/health/connect/exportimport/ScheduledExportSettings;)V

    .line 31
    .line 32
    .line 33
    if-eqz p1, :cond_3c

    .line 34
    .line 35
    invoke-virtual {p1}, Landroid/health/connect/exportimport/ScheduledExportSettings;->getPeriodInDays()I

    .line 36
    .line 37
    .line 38
    move-result p1

    .line 39
    if-lez p1, :cond_3c

    .line 40
    .line 41
    iget-object p1, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mThreadScheduler:Lcom/android/server/healthconnect/HealthConnectThreadScheduler;

    .line 42
    .line 43
    new-instance v1, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda70;

    .line 44
    .line 45
    const/4 v2, 0x0

    .line 46
    invoke-direct {v1, p0, p2, v2}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda70;-><init>(Lcom/android/server/healthconnect/HealthConnectServiceImpl;Landroid/os/UserHandle;I)V

    .line 47
    .line 48
    .line 49
    invoke-virtual {p1, v1}, Lcom/android/server/healthconnect/HealthConnectThreadScheduler;->scheduleInternalTask(Ljava/lang/Runnable;)V

    .line 50
    .line 51
    .line 52
    goto :goto_3c

    .line 53
    :catch_34
    move-exception p0

    .line 54
    goto :goto_48

    .line 55
    :catch_36
    move-exception p0

    .line 56
    goto :goto_58

    .line 57
    :catch_38
    move-exception p0

    .line 58
    goto :goto_6b

    .line 59
    :catch_3a
    move-exception p0

    .line 60
    goto :goto_7b

    .line 61
    :cond_3c
    :goto_3c
    iget-object p1, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mThreadScheduler:Lcom/android/server/healthconnect/HealthConnectThreadScheduler;

    .line 62
    .line 63
    new-instance v1, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda70;

    .line 64
    .line 65
    const/4 v2, 0x1

    .line 66
    invoke-direct {v1, p0, p2, v2}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda70;-><init>(Lcom/android/server/healthconnect/HealthConnectServiceImpl;Landroid/os/UserHandle;I)V

    .line 67
    .line 68
    .line 69
    invoke-virtual {p1, v1}, Lcom/android/server/healthconnect/HealthConnectThreadScheduler;->scheduleInternalTask(Ljava/lang/Runnable;)V
    :try_end_47
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_13 .. :try_end_47} :catch_3a
    .catch Ljava/lang/SecurityException; {:try_start_13 .. :try_end_47} :catch_38
    .catch Landroid/health/connect/HealthConnectException; {:try_start_13 .. :try_end_47} :catch_36
    .catch Ljava/lang/Exception; {:try_start_13 .. :try_end_47} :catch_34

    .line 70
    .line 71
    .line 72
    return-void

    .line 73
    :goto_48
    const-string p1, "Exception: "

    .line 74
    .line 75
    invoke-static {v0, p1, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 76
    .line 77
    .line 78
    new-instance p1, Landroid/health/connect/HealthConnectException;

    .line 79
    .line 80
    const/4 p2, 0x2

    .line 81
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 82
    .line 83
    .line 84
    move-result-object p0

    .line 85
    invoke-direct {p1, p2, p0}, Landroid/health/connect/HealthConnectException;-><init>(ILjava/lang/String;)V

    .line 86
    .line 87
    .line 88
    throw p1

    .line 89
    :goto_58
    const-string p1, "HealthConnectException: "

    .line 90
    .line 91
    invoke-static {v0, p1, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 92
    .line 93
    .line 94
    new-instance p1, Landroid/health/connect/HealthConnectException;

    .line 95
    .line 96
    invoke-virtual {p0}, Landroid/health/connect/HealthConnectException;->getErrorCode()I

    .line 97
    .line 98
    .line 99
    move-result p2

    .line 100
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 101
    .line 102
    .line 103
    move-result-object p0

    .line 104
    invoke-direct {p1, p2, p0}, Landroid/health/connect/HealthConnectException;-><init>(ILjava/lang/String;)V

    .line 105
    .line 106
    .line 107
    throw p1

    .line 108
    :goto_6b
    const-string p1, "SecurityException: "

    .line 109
    .line 110
    invoke-static {v0, p1, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 111
    .line 112
    .line 113
    new-instance p1, Landroid/health/connect/HealthConnectException;

    .line 114
    .line 115
    const/4 p2, 0x5

    .line 116
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 117
    .line 118
    .line 119
    move-result-object p0

    .line 120
    invoke-direct {p1, p2, p0}, Landroid/health/connect/HealthConnectException;-><init>(ILjava/lang/String;)V

    .line 121
    .line 122
    .line 123
    throw p1

    .line 124
    :goto_7b
    const-string p1, "SQLiteException: "

    .line 125
    .line 126
    invoke-static {v0, p1, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 127
    .line 128
    .line 129
    new-instance p1, Landroid/health/connect/HealthConnectException;

    .line 130
    .line 131
    const/4 p2, 0x4

    .line 132
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 133
    .line 134
    .line 135
    move-result-object p0

    .line 136
    invoke-direct {p1, p2, p0}, Landroid/health/connect/HealthConnectException;-><init>(ILjava/lang/String;)V

    .line 137
    .line 138
    .line 139
    throw p1
.end method

.method public final createMedicalDataSource(Landroid/content/AttributionSource;Landroid/health/connect/CreateMedicalDataSourceRequest;Landroid/health/connect/aidl/IMedicalDataSourceResponseCallback;)V
    .registers 12

    .line 1
    filled-new-array {p1, p2, p3}, [Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-static {v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->checkParamsNonNull([Ljava/lang/Object;)V

    .line 6
    .line 7
    .line 8
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 9
    .line 10
    .line 11
    new-instance v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;

    .line 12
    .line 13
    const/16 v0, 0x13

    .line 14
    .line 15
    invoke-direct {v4, v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;-><init>(I)V

    .line 16
    .line 17
    .line 18
    iput-object p3, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;->f$0:Ljava/lang/Object;

    .line 19
    .line 20
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 21
    .line 22
    .line 23
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    .line 24
    .line 25
    .line 26
    move-result v5

    .line 27
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    .line 28
    .line 29
    .line 30
    move-result v0

    .line 31
    invoke-static {}, Landroid/os/Binder;->getCallingUserHandle()Landroid/os/UserHandle;

    .line 32
    .line 33
    .line 34
    move-result-object v1

    .line 35
    const-string v2, "android.permission.MANAGE_HEALTH_DATA"

    .line 36
    .line 37
    invoke-virtual {p0, v2, v5, v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->isPermissionGranted(Ljava/lang/String;II)Z

    .line 38
    .line 39
    .line 40
    move-result v6

    .line 41
    invoke-virtual {p1}, Landroid/content/AttributionSource;->getPackageName()Ljava/lang/String;

    .line 42
    .line 43
    .line 44
    move-result-object v0

    .line 45
    new-instance v3, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;

    .line 46
    .line 47
    const/16 v2, 0xa

    .line 48
    .line 49
    invoke-direct {v3, v2, v6}, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;-><init>(IZ)V

    .line 50
    .line 51
    .line 52
    iget-object v2, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mStatsLog:Landroid/health/HealthFitnessStatsLog;

    .line 53
    .line 54
    iput-object v2, v3, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->mStatsLog:Landroid/health/HealthFitnessStatsLog;

    .line 55
    .line 56
    invoke-virtual {v3, v0}, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->setPackageName(Ljava/lang/String;)V

    .line 57
    .line 58
    .line 59
    new-instance v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;

    .line 60
    .line 61
    const/4 v7, 0x4

    .line 62
    invoke-direct {v2, v7}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;-><init>(I)V

    .line 63
    .line 64
    .line 65
    iput-object p0, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;->f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

    .line 66
    .line 67
    iput-object v1, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;->f$4:Landroid/os/UserHandle;

    .line 68
    .line 69
    iput v5, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;->f$5:I

    .line 70
    .line 71
    iput-object p1, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;->f$6:Landroid/content/AttributionSource;

    .line 72
    .line 73
    iput-boolean v6, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;->f$7:Z

    .line 74
    .line 75
    iput-object p2, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;->f$1:Ljava/lang/Object;

    .line 76
    .line 77
    iput-object v3, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;->f$2:Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;

    .line 78
    .line 79
    iput-object v0, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;->f$8:Ljava/lang/String;

    .line 80
    .line 81
    iput-object p3, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;->f$3:Ljava/lang/Object;

    .line 82
    .line 83
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 84
    .line 85
    .line 86
    move-object v1, p0

    .line 87
    invoke-virtual/range {v1 .. v6}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->scheduleLoggingHealthDataApiErrors(Lcom/android/server/healthconnect/HealthConnectServiceImpl$Task;Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;Lcom/android/server/healthconnect/HealthConnectServiceImpl$ErrorCallback;IZ)V

    .line 88
    .line 89
    .line 90
    return-void
.end method

.method public final deleteAllStagedRemoteData(Landroid/os/UserHandle;)V
    .registers 11

    .line 1
    filled-new-array {p1}, [Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-static {v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->checkParamsNonNull([Ljava/lang/Object;)V

    .line 6
    .line 7
    .line 8
    iget-object v0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mContext:Landroid/content/Context;

    .line 9
    .line 10
    const-string v1, "android.permission.DELETE_STAGED_HEALTH_CONNECT_REMOTE_DATA"

    .line 11
    .line 12
    const/4 v2, 0x0

    .line 13
    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 14
    .line 15
    .line 16
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    .line 17
    .line 18
    .line 19
    move-result v0

    .line 20
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    .line 21
    .line 22
    .line 23
    move-result-wide v1

    .line 24
    :try_start_17
    iget-object v3, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mBackupRestore:Lcom/android/server/healthconnect/backuprestore/BackupRestore;

    .line 25
    .line 26
    invoke-virtual {v3, p1}, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->deleteAndResetEverything(Landroid/os/UserHandle;)V

    .line 27
    .line 28
    .line 29
    iget-object v3, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mMigrationStateManager:Lcom/android/server/healthconnect/migration/MigrationStateManager;

    .line 30
    .line 31
    iget-object v4, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mContext:Landroid/content/Context;

    .line 32
    .line 33
    iget-object v5, v3, Lcom/android/server/healthconnect/migration/MigrationStateManager;->mLock:Ljava/lang/Object;

    .line 34
    .line 35
    monitor-enter v5
    :try_end_23
    .catchall {:try_start_17 .. :try_end_23} :catchall_74

    .line 36
    const/4 v6, 0x0

    .line 37
    :try_start_24
    invoke-virtual {v3, v4, v6, v6}, Lcom/android/server/healthconnect/migration/MigrationStateManager;->updateMigrationStatePreference(Landroid/content/Context;IZ)V

    .line 38
    .line 39
    .line 40
    iget-object v4, v3, Lcom/android/server/healthconnect/migration/MigrationStateManager;->mPreferenceHelper:Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;

    .line 41
    .line 42
    const-string v7, "migration_starts_count"

    .line 43
    .line 44
    invoke-static {v6}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 45
    .line 46
    .line 47
    move-result-object v8

    .line 48
    invoke-virtual {v4, v7, v8}, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->insertOrReplacePreference(Ljava/lang/String;Ljava/lang/String;)V

    .line 49
    .line 50
    .line 51
    iget-object v3, v3, Lcom/android/server/healthconnect/migration/MigrationStateManager;->mPreferenceHelper:Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;

    .line 52
    .line 53
    const-string v4, "allowed_state_start_time"

    .line 54
    .line 55
    invoke-virtual {v3, v4}, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->removeKey(Ljava/lang/String;)V

    .line 56
    .line 57
    .line 58
    monitor-exit v5
    :try_end_3a
    .catchall {:try_start_24 .. :try_end_3a} :catchall_81

    .line 59
    :try_start_3a
    iget-object v3, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mDatabaseHelpers:Lcom/android/server/healthconnect/storage/DatabaseHelper$DatabaseHelpers;

    .line 60
    .line 61
    iget-object v4, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 62
    .line 63
    iget-object v3, v3, Lcom/android/server/healthconnect/storage/DatabaseHelper$DatabaseHelpers;->mDatabaseHelpers:Ljava/util/List;

    .line 64
    .line 65
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 66
    .line 67
    .line 68
    move-result-object v3

    .line 69
    :goto_44
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    .line 70
    .line 71
    .line 72
    move-result v5

    .line 73
    if-eqz v5, :cond_54

    .line 74
    .line 75
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 76
    .line 77
    .line 78
    move-result-object v5

    .line 79
    check-cast v5, Lcom/android/server/healthconnect/storage/DatabaseHelper;

    .line 80
    .line 81
    invoke-virtual {v5, v4}, Lcom/android/server/healthconnect/storage/DatabaseHelper;->clearData(Lcom/android/server/healthconnect/storage/TransactionManager;)V

    .line 82
    .line 83
    .line 84
    goto :goto_44

    .line 85
    :cond_54
    iget-object v3, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mRateLimiter:Landroid/health/connect/ratelimiter/RateLimiter;

    .line 86
    .line 87
    invoke-virtual {v3}, Landroid/health/connect/ratelimiter/RateLimiter;->clearCache()V

    .line 88
    .line 89
    .line 90
    iget-object v3, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mContext:Landroid/content/Context;

    .line 91
    .line 92
    invoke-virtual {v3}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    .line 93
    .line 94
    .line 95
    move-result-object v3

    .line 96
    invoke-virtual {v3, v0}, Landroid/content/pm/PackageManager;->getPackagesForUid(I)[Ljava/lang/String;

    .line 97
    .line 98
    .line 99
    move-result-object v0

    .line 100
    array-length v3, v0

    .line 101
    :goto_64
    if-ge v6, v3, :cond_76

    .line 102
    .line 103
    aget-object v4, v0, v6

    .line 104
    .line 105
    iget-object v5, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mFirstGrantTimeManager:Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;

    .line 106
    .line 107
    invoke-static {}, Ljava/time/Instant;->now()Ljava/time/Instant;

    .line 108
    .line 109
    .line 110
    move-result-object v7

    .line 111
    invoke-virtual {v5, v4, v7, p1}, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;->setFirstGrantTime(Ljava/lang/String;Ljava/time/Instant;Landroid/os/UserHandle;)V

    .line 112
    .line 113
    .line 114
    add-int/lit8 v6, v6, 0x1

    .line 115
    .line 116
    goto :goto_64

    .line 117
    :catchall_74
    move-exception p0

    .line 118
    goto :goto_84

    .line 119
    :cond_76
    iget-object p0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mDeviceDataProviderManager:Lcom/android/server/healthconnect/device/DeviceDataProviderManager;

    .line 120
    .line 121
    if-eqz p0, :cond_7d

    .line 122
    .line 123
    invoke-virtual {p0}, Lcom/android/server/healthconnect/device/DeviceDataProviderManager;->initializeOrRefreshCurrentDeviceIds()V
    :try_end_7d
    .catchall {:try_start_3a .. :try_end_7d} :catchall_74

    .line 124
    .line 125
    .line 126
    :cond_7d
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 127
    .line 128
    .line 129
    return-void

    .line 130
    :catchall_81
    move-exception p0

    .line 131
    :try_start_82
    monitor-exit v5
    :try_end_83
    .catchall {:try_start_82 .. :try_end_83} :catchall_81

    .line 132
    :try_start_83
    throw p0
    :try_end_84
    .catchall {:try_start_83 .. :try_end_84} :catchall_74

    .line 133
    :goto_84
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 134
    .line 135
    .line 136
    throw p0
.end method

.method public final deleteDeviceRecords(Landroid/content/AttributionSource;Ljava/lang/String;Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;Landroid/health/connect/aidl/IEmptyResponseCallback;)V
    .registers 14

    .line 1
    filled-new-array {p1, p3, p4}, [Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-static {v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->checkParamsNonNull([Ljava/lang/Object;)V

    .line 6
    .line 7
    .line 8
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    .line 9
    .line 10
    .line 11
    move-result v5

    .line 12
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    .line 13
    .line 14
    .line 15
    move-result v0

    .line 16
    invoke-static {}, Landroid/os/Binder;->getCallingUserHandle()Landroid/os/UserHandle;

    .line 17
    .line 18
    .line 19
    move-result-object v1

    .line 20
    const-string v2, "android.permission.MANAGE_HEALTH_DATA"

    .line 21
    .line 22
    invoke-virtual {p0, v2, v5, v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->isPermissionGranted(Ljava/lang/String;II)Z

    .line 23
    .line 24
    .line 25
    move-result v6

    .line 26
    invoke-virtual {p1}, Landroid/content/AttributionSource;->getPackageName()Ljava/lang/String;

    .line 27
    .line 28
    .line 29
    move-result-object v2

    .line 30
    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 31
    .line 32
    .line 33
    new-instance v3, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;

    .line 34
    .line 35
    const/4 v4, 0x0

    .line 36
    invoke-direct {v3, v4, v4}, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;-><init>(IZ)V

    .line 37
    .line 38
    .line 39
    iget-object v7, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mStatsLog:Landroid/health/HealthFitnessStatsLog;

    .line 40
    .line 41
    iput-object v7, v3, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->mStatsLog:Landroid/health/HealthFitnessStatsLog;

    .line 42
    .line 43
    invoke-virtual {v3, v2}, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->setPackageName(Ljava/lang/String;)V

    .line 44
    .line 45
    .line 46
    invoke-virtual {p0, v2}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->getUnmaskingFunction(Ljava/lang/String;)Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda73;

    .line 47
    .line 48
    .line 49
    move-object v7, v2

    .line 50
    new-instance v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda26;

    .line 51
    .line 52
    const/4 v8, 0x1

    .line 53
    invoke-direct {v2, v8}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda26;-><init>(I)V

    .line 54
    .line 55
    .line 56
    iput-object p0, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda26;->f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

    .line 57
    .line 58
    iput-object v1, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda26;->f$1:Landroid/os/UserHandle;

    .line 59
    .line 60
    iput v5, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda26;->f$2:I

    .line 61
    .line 62
    iput-object p1, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda26;->f$3:Landroid/content/AttributionSource;

    .line 63
    .line 64
    iput-object v7, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda26;->f$6:Ljava/lang/String;

    .line 65
    .line 66
    iput v0, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda26;->f$7:I

    .line 67
    .line 68
    iput-object p2, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda26;->f$8:Ljava/lang/String;

    .line 69
    .line 70
    iput-object p3, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda26;->f$4:Ljava/lang/Object;

    .line 71
    .line 72
    iput-object p4, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda26;->f$9:Ljava/lang/Object;

    .line 73
    .line 74
    iput-object v3, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda26;->f$5:Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;

    .line 75
    .line 76
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 77
    .line 78
    .line 79
    invoke-static {p4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 80
    .line 81
    .line 82
    move p1, v4

    .line 83
    new-instance v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;

    .line 84
    .line 85
    invoke-direct {v4, p1}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;-><init>(I)V

    .line 86
    .line 87
    .line 88
    iput-object p4, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;->f$0:Ljava/lang/Object;

    .line 89
    .line 90
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 91
    .line 92
    .line 93
    move-object v1, p0

    .line 94
    invoke-virtual/range {v1 .. v6}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->scheduleLoggingHealthDataApiErrors(Lcom/android/server/healthconnect/HealthConnectServiceImpl$Task;Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;Lcom/android/server/healthconnect/HealthConnectServiceImpl$ErrorCallback;IZ)V

    .line 95
    .line 96
    .line 97
    return-void
.end method

.method public final deleteMedicalDataSourceWithData(Landroid/content/AttributionSource;Ljava/lang/String;Landroid/health/connect/aidl/IEmptyResponseCallback;)V
    .registers 11

    .line 1
    filled-new-array {p1, p2, p3}, [Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-static {v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->checkParamsNonNull([Ljava/lang/Object;)V

    .line 6
    .line 7
    .line 8
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 9
    .line 10
    .line 11
    new-instance v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;

    .line 12
    .line 13
    const/4 v0, 0x0

    .line 14
    invoke-direct {v4, v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;-><init>(I)V

    .line 15
    .line 16
    .line 17
    iput-object p3, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;->f$0:Ljava/lang/Object;

    .line 18
    .line 19
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 20
    .line 21
    .line 22
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    .line 23
    .line 24
    .line 25
    move-result v5

    .line 26
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    .line 27
    .line 28
    .line 29
    move-result v0

    .line 30
    invoke-static {}, Landroid/os/Binder;->getCallingUserHandle()Landroid/os/UserHandle;

    .line 31
    .line 32
    .line 33
    move-result-object v1

    .line 34
    const-string v2, "android.permission.MANAGE_HEALTH_DATA"

    .line 35
    .line 36
    invoke-virtual {p0, v2, v5, v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->isPermissionGranted(Ljava/lang/String;II)Z

    .line 37
    .line 38
    .line 39
    move-result v6

    .line 40
    invoke-virtual {p1}, Landroid/content/AttributionSource;->getPackageName()Ljava/lang/String;

    .line 41
    .line 42
    .line 43
    move-result-object v0

    .line 44
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 45
    .line 46
    .line 47
    new-instance v3, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;

    .line 48
    .line 49
    const/16 v2, 0xd

    .line 50
    .line 51
    invoke-direct {v3, v2, v6}, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;-><init>(IZ)V

    .line 52
    .line 53
    .line 54
    iget-object v2, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mStatsLog:Landroid/health/HealthFitnessStatsLog;

    .line 55
    .line 56
    iput-object v2, v3, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->mStatsLog:Landroid/health/HealthFitnessStatsLog;

    .line 57
    .line 58
    invoke-virtual {v3, v0}, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->setPackageName(Ljava/lang/String;)V

    .line 59
    .line 60
    .line 61
    new-instance v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;

    .line 62
    .line 63
    const/4 v0, 0x3

    .line 64
    invoke-direct {v2, v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;-><init>(I)V

    .line 65
    .line 66
    .line 67
    iput-object p0, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;->f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

    .line 68
    .line 69
    iput-object p2, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;->f$8:Ljava/lang/String;

    .line 70
    .line 71
    iput-object v4, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;->f$1:Ljava/lang/Object;

    .line 72
    .line 73
    iput-object v1, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;->f$4:Landroid/os/UserHandle;

    .line 74
    .line 75
    iput v5, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;->f$5:I

    .line 76
    .line 77
    iput-object p1, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;->f$6:Landroid/content/AttributionSource;

    .line 78
    .line 79
    iput-boolean v6, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;->f$7:Z

    .line 80
    .line 81
    iput-object v3, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;->f$2:Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;

    .line 82
    .line 83
    iput-object p3, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;->f$3:Ljava/lang/Object;

    .line 84
    .line 85
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 86
    .line 87
    .line 88
    move-object v1, p0

    .line 89
    invoke-virtual/range {v1 .. v6}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->scheduleLoggingHealthDataApiErrors(Lcom/android/server/healthconnect/HealthConnectServiceImpl$Task;Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;Lcom/android/server/healthconnect/HealthConnectServiceImpl$ErrorCallback;IZ)V

    .line 90
    .line 91
    .line 92
    return-void
.end method

.method public final deleteMedicalResourcesByIds(Landroid/content/AttributionSource;Ljava/util/List;Landroid/health/connect/aidl/IEmptyResponseCallback;)V
    .registers 12

    .line 1
    filled-new-array {p1, p2, p3}, [Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-static {v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->checkParamsNonNull([Ljava/lang/Object;)V

    .line 6
    .line 7
    .line 8
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 9
    .line 10
    .line 11
    new-instance v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;

    .line 12
    .line 13
    const/4 v0, 0x0

    .line 14
    invoke-direct {v4, v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;-><init>(I)V

    .line 15
    .line 16
    .line 17
    iput-object p3, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;->f$0:Ljava/lang/Object;

    .line 18
    .line 19
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 20
    .line 21
    .line 22
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    .line 23
    .line 24
    .line 25
    move-result v5

    .line 26
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    .line 27
    .line 28
    .line 29
    move-result v0

    .line 30
    invoke-static {}, Landroid/os/Binder;->getCallingUserHandle()Landroid/os/UserHandle;

    .line 31
    .line 32
    .line 33
    move-result-object v1

    .line 34
    const-string v2, "android.permission.MANAGE_HEALTH_DATA"

    .line 35
    .line 36
    invoke-virtual {p0, v2, v5, v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->isPermissionGranted(Ljava/lang/String;II)Z

    .line 37
    .line 38
    .line 39
    move-result v6

    .line 40
    invoke-virtual {p1}, Landroid/content/AttributionSource;->getPackageName()Ljava/lang/String;

    .line 41
    .line 42
    .line 43
    move-result-object v0

    .line 44
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 45
    .line 46
    .line 47
    new-instance v3, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;

    .line 48
    .line 49
    const/16 v2, 0x11

    .line 50
    .line 51
    invoke-direct {v3, v2, v6}, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;-><init>(IZ)V

    .line 52
    .line 53
    .line 54
    iget-object v2, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mStatsLog:Landroid/health/HealthFitnessStatsLog;

    .line 55
    .line 56
    iput-object v2, v3, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->mStatsLog:Landroid/health/HealthFitnessStatsLog;

    .line 57
    .line 58
    invoke-virtual {v3, v0}, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->setPackageName(Ljava/lang/String;)V

    .line 59
    .line 60
    .line 61
    new-instance v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;

    .line 62
    .line 63
    const/4 v7, 0x2

    .line 64
    invoke-direct {v2, v7}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;-><init>(I)V

    .line 65
    .line 66
    .line 67
    iput-object p0, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;->f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

    .line 68
    .line 69
    iput-object p2, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;->f$1:Ljava/lang/Object;

    .line 70
    .line 71
    iput-object p3, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;->f$3:Ljava/lang/Object;

    .line 72
    .line 73
    iput-object v3, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;->f$2:Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;

    .line 74
    .line 75
    iput-object v1, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;->f$4:Landroid/os/UserHandle;

    .line 76
    .line 77
    iput v5, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;->f$5:I

    .line 78
    .line 79
    iput-object p1, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;->f$6:Landroid/content/AttributionSource;

    .line 80
    .line 81
    iput-boolean v6, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;->f$7:Z

    .line 82
    .line 83
    iput-object v0, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;->f$8:Ljava/lang/String;

    .line 84
    .line 85
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 86
    .line 87
    .line 88
    move-object v1, p0

    .line 89
    invoke-virtual/range {v1 .. v6}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->scheduleLoggingHealthDataApiErrors(Lcom/android/server/healthconnect/HealthConnectServiceImpl$Task;Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;Lcom/android/server/healthconnect/HealthConnectServiceImpl$ErrorCallback;IZ)V

    .line 90
    .line 91
    .line 92
    return-void
.end method

.method public final deleteMedicalResourcesByRequest(Landroid/content/AttributionSource;Landroid/health/connect/DeleteMedicalResourcesRequest;Landroid/health/connect/aidl/IEmptyResponseCallback;)V
    .registers 12

    .line 1
    filled-new-array {p1, p2, p3}, [Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-static {v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->checkParamsNonNull([Ljava/lang/Object;)V

    .line 6
    .line 7
    .line 8
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 9
    .line 10
    .line 11
    new-instance v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;

    .line 12
    .line 13
    const/4 v0, 0x0

    .line 14
    invoke-direct {v4, v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;-><init>(I)V

    .line 15
    .line 16
    .line 17
    iput-object p3, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;->f$0:Ljava/lang/Object;

    .line 18
    .line 19
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 20
    .line 21
    .line 22
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    .line 23
    .line 24
    .line 25
    move-result v5

    .line 26
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    .line 27
    .line 28
    .line 29
    move-result v1

    .line 30
    invoke-static {}, Landroid/os/Binder;->getCallingUserHandle()Landroid/os/UserHandle;

    .line 31
    .line 32
    .line 33
    move-result-object v2

    .line 34
    const-string v3, "android.permission.MANAGE_HEALTH_DATA"

    .line 35
    .line 36
    invoke-virtual {p0, v3, v5, v1}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->isPermissionGranted(Ljava/lang/String;II)Z

    .line 37
    .line 38
    .line 39
    move-result v6

    .line 40
    invoke-virtual {p1}, Landroid/content/AttributionSource;->getPackageName()Ljava/lang/String;

    .line 41
    .line 42
    .line 43
    move-result-object v1

    .line 44
    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 45
    .line 46
    .line 47
    new-instance v3, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;

    .line 48
    .line 49
    const/16 v7, 0x12

    .line 50
    .line 51
    invoke-direct {v3, v7, v6}, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;-><init>(IZ)V

    .line 52
    .line 53
    .line 54
    iget-object v7, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mStatsLog:Landroid/health/HealthFitnessStatsLog;

    .line 55
    .line 56
    iput-object v7, v3, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->mStatsLog:Landroid/health/HealthFitnessStatsLog;

    .line 57
    .line 58
    invoke-virtual {v3, v1}, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->setPackageName(Ljava/lang/String;)V

    .line 59
    .line 60
    .line 61
    move-object v7, v2

    .line 62
    new-instance v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;

    .line 63
    .line 64
    invoke-direct {v2, v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;-><init>(I)V

    .line 65
    .line 66
    .line 67
    iput-object p0, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;->f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

    .line 68
    .line 69
    iput-object p2, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;->f$1:Ljava/lang/Object;

    .line 70
    .line 71
    iput-object v3, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;->f$2:Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;

    .line 72
    .line 73
    iput-object p3, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;->f$3:Ljava/lang/Object;

    .line 74
    .line 75
    iput-object v7, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;->f$4:Landroid/os/UserHandle;

    .line 76
    .line 77
    iput v5, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;->f$5:I

    .line 78
    .line 79
    iput-object p1, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;->f$6:Landroid/content/AttributionSource;

    .line 80
    .line 81
    iput-boolean v6, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;->f$7:Z

    .line 82
    .line 83
    iput-object v1, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;->f$8:Ljava/lang/String;

    .line 84
    .line 85
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 86
    .line 87
    .line 88
    move-object v1, p0

    .line 89
    invoke-virtual/range {v1 .. v6}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->scheduleLoggingHealthDataApiErrors(Lcom/android/server/healthconnect/HealthConnectServiceImpl$Task;Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;Lcom/android/server/healthconnect/HealthConnectServiceImpl$ErrorCallback;IZ)V

    .line 90
    .line 91
    .line 92
    return-void
.end method

.method public final deleteUsingFilters(Landroid/content/AttributionSource;Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;Landroid/health/connect/aidl/IEmptyResponseCallback;)V
    .registers 11

    .line 1
    filled-new-array {p1, p2, p3}, [Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-static {v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->checkParamsNonNull([Ljava/lang/Object;)V

    .line 6
    .line 7
    .line 8
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 9
    .line 10
    .line 11
    new-instance v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;

    .line 12
    .line 13
    const/4 v0, 0x0

    .line 14
    invoke-direct {v4, v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;-><init>(I)V

    .line 15
    .line 16
    .line 17
    iput-object p3, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;->f$0:Ljava/lang/Object;

    .line 18
    .line 19
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 20
    .line 21
    .line 22
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    .line 23
    .line 24
    .line 25
    move-result v5

    .line 26
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    .line 27
    .line 28
    .line 29
    move-result v0

    .line 30
    const-string v1, "android.permission.MANAGE_HEALTH_DATA"

    .line 31
    .line 32
    invoke-virtual {p0, v1, v5, v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->isPermissionGranted(Ljava/lang/String;II)Z

    .line 33
    .line 34
    .line 35
    move-result v6

    .line 36
    new-instance v3, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;

    .line 37
    .line 38
    const/4 v0, 0x1

    .line 39
    invoke-direct {v3, v0, v6}, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;-><init>(IZ)V

    .line 40
    .line 41
    .line 42
    iget-object v0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mStatsLog:Landroid/health/HealthFitnessStatsLog;

    .line 43
    .line 44
    iput-object v0, v3, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->mStatsLog:Landroid/health/HealthFitnessStatsLog;

    .line 45
    .line 46
    invoke-virtual {p1}, Landroid/content/AttributionSource;->getPackageName()Ljava/lang/String;

    .line 47
    .line 48
    .line 49
    move-result-object v0

    .line 50
    invoke-virtual {v3, v0}, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->setPackageName(Ljava/lang/String;)V

    .line 51
    .line 52
    .line 53
    new-instance v0, Lcom/android/server/healthconnect/common/RequestContext;

    .line 54
    .line 55
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    .line 56
    .line 57
    .line 58
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    .line 59
    .line 60
    .line 61
    invoke-static {}, Landroid/os/Binder;->getCallingUserHandle()Landroid/os/UserHandle;

    .line 62
    .line 63
    .line 64
    move-result-object v1

    .line 65
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 66
    .line 67
    .line 68
    iput-object v1, v0, Lcom/android/server/healthconnect/common/RequestContext;->mCallingUser:Landroid/os/UserHandle;

    .line 69
    .line 70
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 71
    .line 72
    .line 73
    invoke-virtual {p1}, Landroid/content/AttributionSource;->getPackageName()Ljava/lang/String;

    .line 74
    .line 75
    .line 76
    move-result-object v1

    .line 77
    invoke-virtual {p0, v1}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->getUnmaskingFunction(Ljava/lang/String;)Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda73;

    .line 78
    .line 79
    .line 80
    move-result-object v1

    .line 81
    invoke-virtual {p2, v1}, Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;->toUnmasked(Ljava/util/function/Function;)Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;

    .line 82
    .line 83
    .line 84
    move-result-object p2

    .line 85
    new-instance v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda9;

    .line 86
    .line 87
    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    .line 88
    .line 89
    .line 90
    iput-object p0, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda9;->f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

    .line 91
    .line 92
    iput-object v0, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda9;->f$1:Lcom/android/server/healthconnect/common/RequestContext;

    .line 93
    .line 94
    iput v5, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda9;->f$2:I

    .line 95
    .line 96
    iput-object p1, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda9;->f$3:Landroid/content/AttributionSource;

    .line 97
    .line 98
    iput-object p2, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda9;->f$4:Landroid/health/connect/aidl/DeleteUsingFiltersRequestParcel;

    .line 99
    .line 100
    iput-boolean v6, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda9;->f$5:Z

    .line 101
    .line 102
    iput-object v3, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda9;->f$6:Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;

    .line 103
    .line 104
    iput-object p3, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda9;->f$7:Landroid/health/connect/aidl/IEmptyResponseCallback;

    .line 105
    .line 106
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 107
    .line 108
    .line 109
    move-object v1, p0

    .line 110
    invoke-virtual/range {v1 .. v6}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->scheduleLoggingHealthDataApiErrors(Lcom/android/server/healthconnect/HealthConnectServiceImpl$Task;Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;Lcom/android/server/healthconnect/HealthConnectServiceImpl$ErrorCallback;IZ)V

    .line 111
    .line 112
    .line 113
    return-void
.end method

.method public final dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 8

    .line 1
    iget-object p1, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mContext:Landroid/content/Context;

    .line 2
    .line 3
    const-string p3, "android.permission.DUMP"

    .line 4
    .line 5
    invoke-virtual {p1, p3}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    .line 6
    .line 7
    .line 8
    move-result p1

    .line 9
    if-eqz p1, :cond_31

    .line 10
    .line 11
    new-instance p0, Ljava/lang/StringBuilder;

    .line 12
    .line 13
    const-string p1, "Permission Denial: can\'t dump health connect from pid="

    .line 14
    .line 15
    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 16
    .line 17
    .line 18
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    .line 19
    .line 20
    .line 21
    move-result p1

    .line 22
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 23
    .line 24
    .line 25
    const-string p1, ", uid="

    .line 26
    .line 27
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 28
    .line 29
    .line 30
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    .line 31
    .line 32
    .line 33
    move-result p1

    .line 34
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 35
    .line 36
    .line 37
    const-string p1, " without permission android.permission.DUMP"

    .line 38
    .line 39
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 40
    .line 41
    .line 42
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 43
    .line 44
    .line 45
    move-result-object p0

    .line 46
    invoke-virtual {p2, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 47
    .line 48
    .line 49
    return-void

    .line 50
    :cond_31
    const-string p1, "Health Connect Storage Status"

    .line 51
    .line 52
    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 53
    .line 54
    .line 55
    iget-object p1, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 56
    .line 57
    invoke-virtual {p1}, Lcom/android/server/healthconnect/storage/TransactionManager;->getReadableDb()Landroid/database/sqlite/SQLiteDatabase;

    .line 58
    .line 59
    .line 60
    move-result-object p1

    .line 61
    invoke-virtual {p1}, Landroid/database/sqlite/SQLiteDatabase;->getVersion()I

    .line 62
    .line 63
    .line 64
    move-result p1

    .line 65
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 66
    .line 67
    .line 68
    move-result-object p1

    .line 69
    iget-object p3, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 70
    .line 71
    iget-object p3, p3, Lcom/android/server/healthconnect/storage/TransactionManager;->mHealthConnectDatabase:Lcom/android/server/healthconnect/storage/HealthConnectDatabase;

    .line 72
    .line 73
    iget-object v0, p3, Lcom/android/server/healthconnect/storage/HealthConnectDatabase;->mContext:Lcom/android/server/healthconnect/storage/HealthConnectContext;

    .line 74
    .line 75
    invoke-virtual {p3}, Landroid/database/sqlite/SQLiteOpenHelper;->getDatabaseName()Ljava/lang/String;

    .line 76
    .line 77
    .line 78
    move-result-object p3

    .line 79
    invoke-virtual {v0, p3}, Lcom/android/server/healthconnect/storage/HealthConnectContext;->getDatabasePath(Ljava/lang/String;)Ljava/io/File;

    .line 80
    .line 81
    .line 82
    move-result-object p3

    .line 83
    invoke-virtual {p3}, Ljava/io/File;->length()J

    .line 84
    .line 85
    .line 86
    move-result-wide v0

    .line 87
    const-wide/16 v2, 0x400

    .line 88
    .line 89
    div-long/2addr v0, v2

    .line 90
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 91
    .line 92
    .line 93
    move-result-object p3

    .line 94
    filled-new-array {p1, p3}, [Ljava/lang/Object;

    .line 95
    .line 96
    .line 97
    move-result-object p1

    .line 98
    const-string p3, "Database Version : %d, Database Size : %d kb \n\n"

    .line 99
    .line 100
    invoke-virtual {p2, p3, p1}, Ljava/io/PrintWriter;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    .line 101
    .line 102
    .line 103
    const-string p1, "Health Connect Backup Status"

    .line 104
    .line 105
    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 106
    .line 107
    .line 108
    iget-object p1, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mBackupRestore:Lcom/android/server/healthconnect/backuprestore/BackupRestore;

    .line 109
    .line 110
    invoke-virtual {p1}, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->getInternalRestoreState()I

    .line 111
    .line 112
    .line 113
    move-result p3

    .line 114
    invoke-virtual {p1}, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->getDataDownloadState()I

    .line 115
    .line 116
    .line 117
    move-result p1

    .line 118
    if-nez p3, :cond_7a

    .line 119
    .line 120
    if-nez p1, :cond_7a

    .line 121
    .line 122
    goto :goto_7d

    .line 123
    :cond_7a
    const/4 p1, 0x6

    .line 124
    if-ne p3, p1, :cond_7f

    .line 125
    .line 126
    :goto_7d
    const/4 p1, 0x0

    .line 127
    goto :goto_85

    .line 128
    :cond_7f
    const/4 p1, 0x4

    .line 129
    if-ne p3, p1, :cond_84

    .line 130
    .line 131
    const/4 p1, 0x2

    .line 132
    goto :goto_85

    .line 133
    :cond_84
    const/4 p1, 0x1

    .line 134
    :goto_85
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 135
    .line 136
    .line 137
    move-result-object p1

    .line 138
    iget-object p0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mBackupRestore:Lcom/android/server/healthconnect/backuprestore/BackupRestore;

    .line 139
    .line 140
    invoke-virtual {p0}, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->getDataRestoreError()I

    .line 141
    .line 142
    .line 143
    move-result p0

    .line 144
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 145
    .line 146
    .line 147
    move-result-object p0

    .line 148
    filled-new-array {p1, p0}, [Ljava/lang/Object;

    .line 149
    .line 150
    .line 151
    move-result-object p0

    .line 152
    const-string p1, "Data Restore State : %d, Data Restore Error : %d \n\n"

    .line 153
    .line 154
    invoke-virtual {p2, p1, p0}, Ljava/io/PrintWriter;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    .line 155
    .line 156
    .line 157
    return-void
.end method

.method public final enforceIsForegroundUser(Landroid/os/UserHandle;)V
    .registers 5

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mCurrentForegroundUser:Landroid/os/UserHandle;

    .line 2
    .line 3
    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-eqz v0, :cond_9

    .line 8
    .line 9
    return-void

    .line 10
    :cond_9
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 11
    .line 12
    invoke-virtual {p1}, Landroid/os/UserHandle;->getIdentifier()I

    .line 13
    .line 14
    .line 15
    move-result p1

    .line 16
    iget-object p0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mCurrentForegroundUser:Landroid/os/UserHandle;

    .line 17
    .line 18
    invoke-virtual {p0}, Landroid/os/UserHandle;->getIdentifier()I

    .line 19
    .line 20
    .line 21
    move-result p0

    .line 22
    new-instance v1, Ljava/lang/StringBuilder;

    .line 23
    .line 24
    const-string v2, "Calling user: "

    .line 25
    .line 26
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 27
    .line 28
    .line 29
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 30
    .line 31
    .line 32
    const-string p1, "is not the current foreground user: "

    .line 33
    .line 34
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 35
    .line 36
    .line 37
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 38
    .line 39
    .line 40
    const-string p0, ". HC request must be called from the current foreground user."

    .line 41
    .line 42
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 43
    .line 44
    .line 45
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 46
    .line 47
    .line 48
    move-result-object p0

    .line 49
    invoke-direct {v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 50
    .line 51
    .line 52
    throw v0
.end method

.method public final enforceMemoryRateLimit(Ljava/util/List;J)V
    .registers 6

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mRateLimiter:Landroid/health/connect/ratelimiter/RateLimiter;

    .line 2
    .line 3
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    new-instance v1, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda107;

    .line 7
    .line 8
    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    .line 9
    .line 10
    .line 11
    iput-object v0, v1, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda107;->f$0:Landroid/health/connect/ratelimiter/RateLimiter;

    .line 12
    .line 13
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 14
    .line 15
    .line 16
    invoke-interface {p1, v1}, Ljava/util/List;->forEach(Ljava/util/function/Consumer;)V

    .line 17
    .line 18
    .line 19
    iget-object p0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mRateLimiter:Landroid/health/connect/ratelimiter/RateLimiter;

    .line 20
    .line 21
    invoke-virtual {p0, p2, p3}, Landroid/health/connect/ratelimiter/RateLimiter;->checkMaxChunkMemoryUsage(J)V

    .line 22
    .line 23
    .line 24
    return-void
.end method

.method public final enforceShowMigrationInfoIntent(Ljava/lang/String;I)V
    .registers 5

    .line 1
    :try_start_0
    iget-object v0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mContext:Landroid/content/Context;

    .line 2
    .line 3
    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    const/4 v1, 0x0

    .line 8
    invoke-virtual {v0, p1, v1}, Landroid/content/pm/PackageManager;->getPackageUid(Ljava/lang/String;I)I

    .line 9
    .line 10
    .line 11
    move-result v0
    :try_end_b
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_b} :catch_65

    .line 12
    invoke-static {v0}, Landroid/os/UserHandle;->getAppId(I)I

    .line 13
    .line 14
    .line 15
    move-result v0

    .line 16
    invoke-static {p2}, Landroid/os/UserHandle;->getAppId(I)I

    .line 17
    .line 18
    .line 19
    move-result v1

    .line 20
    if-ne v0, v1, :cond_4b

    .line 21
    .line 22
    new-instance p2, Landroid/content/Intent;

    .line 23
    .line 24
    const-string v0, "android.health.connect.action.SHOW_MIGRATION_INFO"

    .line 25
    .line 26
    invoke-direct {p2, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 27
    .line 28
    .line 29
    invoke-virtual {p2, p1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 30
    .line 31
    .line 32
    move-result-object p2

    .line 33
    iget-object p0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mContext:Landroid/content/Context;

    .line 34
    .line 35
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    .line 36
    .line 37
    .line 38
    move-result-object p0

    .line 39
    const-wide/32 v0, 0x20000

    .line 40
    .line 41
    .line 42
    invoke-static {v0, v1}, Landroid/content/pm/PackageManager$ResolveInfoFlags;->of(J)Landroid/content/pm/PackageManager$ResolveInfoFlags;

    .line 43
    .line 44
    .line 45
    move-result-object v0

    .line 46
    invoke-virtual {p0, p2, v0}, Landroid/content/pm/PackageManager;->resolveActivity(Landroid/content/Intent;Landroid/content/pm/PackageManager$ResolveInfoFlags;)Landroid/content/pm/ResolveInfo;

    .line 47
    .line 48
    .line 49
    move-result-object p0

    .line 50
    if-eqz p0, :cond_34

    .line 51
    .line 52
    return-void

    .line 53
    :cond_34
    new-instance p0, Ljava/lang/IllegalArgumentException;

    .line 54
    .line 55
    new-instance p2, Ljava/lang/StringBuilder;

    .line 56
    .line 57
    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    .line 58
    .line 59
    .line 60
    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 61
    .line 62
    .line 63
    const-string p1, " does not handle intent android.health.connect.action.SHOW_MIGRATION_INFO"

    .line 64
    .line 65
    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 66
    .line 67
    .line 68
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 69
    .line 70
    .line 71
    move-result-object p1

    .line 72
    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 73
    .line 74
    .line 75
    throw p0

    .line 76
    :cond_4b
    new-instance p0, Ljava/lang/SecurityException;

    .line 77
    .line 78
    new-instance v0, Ljava/lang/StringBuilder;

    .line 79
    .line 80
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 81
    .line 82
    .line 83
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 84
    .line 85
    .line 86
    const-string p1, " does not belong to uid "

    .line 87
    .line 88
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 89
    .line 90
    .line 91
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 92
    .line 93
    .line 94
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 95
    .line 96
    .line 97
    move-result-object p1

    .line 98
    invoke-direct {p0, p1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    .line 99
    .line 100
    .line 101
    throw p0

    .line 102
    :catch_65
    new-instance p0, Ljava/lang/IllegalStateException;

    .line 103
    .line 104
    new-instance p2, Ljava/lang/StringBuilder;

    .line 105
    .line 106
    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    .line 107
    .line 108
    .line 109
    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 110
    .line 111
    .line 112
    const-string p1, " not found"

    .line 113
    .line 114
    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 115
    .line 116
    .line 117
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 118
    .line 119
    .line 120
    move-result-object p1

    .line 121
    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 122
    .line 123
    .line 124
    throw p0
.end method

.method public final finishMigration(Ljava/lang/String;Landroid/health/connect/aidl/IMigrationCallback;)V
    .registers 9

    .line 1
    filled-new-array {p1, p2}, [Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-static {v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->checkParamsNonNull([Ljava/lang/Object;)V

    .line 6
    .line 7
    .line 8
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    .line 9
    .line 10
    .line 11
    move-result v0

    .line 12
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    .line 13
    .line 14
    .line 15
    move-result v1

    .line 16
    invoke-static {}, Landroid/os/Binder;->getCallingUserHandle()Landroid/os/UserHandle;

    .line 17
    .line 18
    .line 19
    move-result-object v2

    .line 20
    iget-object v3, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mThreadScheduler:Lcom/android/server/healthconnect/HealthConnectThreadScheduler;

    .line 21
    .line 22
    new-instance v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda35;

    .line 23
    .line 24
    const/4 v5, 0x1

    .line 25
    invoke-direct {v4, v5}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda35;-><init>(I)V

    .line 26
    .line 27
    .line 28
    iput-object p0, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda35;->f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

    .line 29
    .line 30
    iput-object v2, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda35;->f$1:Landroid/os/UserHandle;

    .line 31
    .line 32
    iput v1, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda35;->f$2:I

    .line 33
    .line 34
    iput v0, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda35;->f$3:I

    .line 35
    .line 36
    iput-object p1, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda35;->f$4:Ljava/lang/String;

    .line 37
    .line 38
    iput-object p2, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda35;->f$5:Landroid/health/connect/aidl/IMigrationCallback;

    .line 39
    .line 40
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 41
    .line 42
    .line 43
    invoke-virtual {v3, v4}, Lcom/android/server/healthconnect/HealthConnectThreadScheduler;->scheduleInternalTask(Ljava/lang/Runnable;)V

    .line 44
    .line 45
    .line 46
    return-void
.end method

.method public final getActivityDates(Landroid/health/connect/aidl/ActivityDatesRequestParcel;Landroid/health/connect/aidl/IActivityDatesResponseCallback;)V
    .registers 9

    .line 1
    filled-new-array {p1, p2}, [Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-static {v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->checkParamsNonNull([Ljava/lang/Object;)V

    .line 6
    .line 7
    .line 8
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 9
    .line 10
    .line 11
    new-instance v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;

    .line 12
    .line 13
    const/16 v1, 0x10

    .line 14
    .line 15
    invoke-direct {v0, v1}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;-><init>(I)V

    .line 16
    .line 17
    .line 18
    iput-object p2, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;->f$0:Ljava/lang/Object;

    .line 19
    .line 20
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 21
    .line 22
    .line 23
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    .line 24
    .line 25
    .line 26
    move-result v1

    .line 27
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    .line 28
    .line 29
    .line 30
    move-result v2

    .line 31
    invoke-static {}, Landroid/os/Binder;->getCallingUserHandle()Landroid/os/UserHandle;

    .line 32
    .line 33
    .line 34
    move-result-object v3

    .line 35
    new-instance v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda27;

    .line 36
    .line 37
    const/4 v5, 0x5

    .line 38
    invoke-direct {v4, v5}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda27;-><init>(I)V

    .line 39
    .line 40
    .line 41
    iput-object p0, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda27;->f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

    .line 42
    .line 43
    iput-object v3, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda27;->f$1:Landroid/os/UserHandle;

    .line 44
    .line 45
    iput v2, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda27;->f$2:I

    .line 46
    .line 47
    iput v1, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda27;->f$3:I

    .line 48
    .line 49
    iput-object p1, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda27;->f$4:Ljava/lang/Object;

    .line 50
    .line 51
    iput-object p2, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda27;->f$5:Ljava/lang/Object;

    .line 52
    .line 53
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 54
    .line 55
    .line 56
    invoke-virtual {p0, v4, v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->scheduleControllerTaskWithExceptionHandling(Lcom/android/server/healthconnect/HealthConnectServiceImpl$Task;Lcom/android/server/healthconnect/HealthConnectServiceImpl$ErrorCallback;)V

    .line 57
    .line 58
    .line 59
    return-void
.end method

.method public final getAllBackupFileNames(Z)Landroid/health/connect/restore/BackupFileNamesSet;
    .registers 5

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mContext:Landroid/content/Context;

    .line 2
    .line 3
    const-string v1, "android.permission.HEALTH_CONNECT_BACKUP_INTER_AGENT"

    .line 4
    .line 5
    const/4 v2, 0x0

    .line 6
    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 7
    .line 8
    .line 9
    iget-object p0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mBackupRestore:Lcom/android/server/healthconnect/backuprestore/BackupRestore;

    .line 10
    .line 11
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 12
    .line 13
    .line 14
    new-instance p0, Ljava/lang/StringBuilder;

    .line 15
    .line 16
    const-string v0, "getAllBackupFileNames, forDeviceToDevice = "

    .line 17
    .line 18
    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 19
    .line 20
    .line 21
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 22
    .line 23
    .line 24
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 25
    .line 26
    .line 27
    move-result-object p0

    .line 28
    const-string v0, "HealthConnectBackupRestore"

    .line 29
    .line 30
    invoke-static {v0, p0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 31
    .line 32
    .line 33
    new-instance p0, Landroid/util/ArraySet;

    .line 34
    .line 35
    invoke-direct {p0}, Landroid/util/ArraySet;-><init>()V

    .line 36
    .line 37
    .line 38
    if-eqz p1, :cond_2c

    .line 39
    .line 40
    const-string p1, "healthconnect_staged.db"

    .line 41
    .line 42
    invoke-virtual {p0, p1}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 43
    .line 44
    .line 45
    :cond_2c
    const-string p1, "health-permissions-first-grant-times.xml"

    .line 46
    .line 47
    invoke-virtual {p0, p1}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 48
    .line 49
    .line 50
    new-instance p1, Landroid/health/connect/restore/BackupFileNamesSet;

    .line 51
    .line 52
    invoke-direct {p1, p0}, Landroid/health/connect/restore/BackupFileNamesSet;-><init>(Ljava/util/Set;)V

    .line 53
    .line 54
    .line 55
    return-object p1
.end method

.method public final getAllDataForBackup(Landroid/health/connect/restore/StageRemoteDataRequest;Landroid/os/UserHandle;)V
    .registers 6

    .line 1
    filled-new-array {p1, p2}, [Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-static {v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->checkParamsNonNull([Ljava/lang/Object;)V

    .line 6
    .line 7
    .line 8
    iget-object v0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mContext:Landroid/content/Context;

    .line 9
    .line 10
    const-string v1, "android.permission.HEALTH_CONNECT_BACKUP_INTER_AGENT"

    .line 11
    .line 12
    const/4 v2, 0x0

    .line 13
    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 14
    .line 15
    .line 16
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    .line 17
    .line 18
    .line 19
    move-result-wide v0

    .line 20
    :try_start_13
    iget-object p0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mBackupRestore:Lcom/android/server/healthconnect/backuprestore/BackupRestore;

    .line 21
    .line 22
    invoke-virtual {p0, p1, p2}, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->getAllDataForBackup(Landroid/health/connect/restore/StageRemoteDataRequest;Landroid/os/UserHandle;)V
    :try_end_18
    .catchall {:try_start_13 .. :try_end_18} :catchall_1c

    .line 23
    .line 24
    .line 25
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 26
    .line 27
    .line 28
    return-void

    .line 29
    :catchall_1c
    move-exception p0

    .line 30
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 31
    .line 32
    .line 33
    throw p0
.end method

.method public final getChangeLogToken(Landroid/content/AttributionSource;Landroid/health/connect/changelog/ChangeLogTokenRequest;Landroid/health/connect/aidl/IGetChangeLogTokenCallback;)V
    .registers 11

    .line 1
    filled-new-array {p1, p2, p3}, [Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-static {v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->checkParamsNonNull([Ljava/lang/Object;)V

    .line 6
    .line 7
    .line 8
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 9
    .line 10
    .line 11
    new-instance v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;

    .line 12
    .line 13
    const/4 v0, 0x3

    .line 14
    invoke-direct {v4, v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;-><init>(I)V

    .line 15
    .line 16
    .line 17
    iput-object p3, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;->f$0:Ljava/lang/Object;

    .line 18
    .line 19
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 20
    .line 21
    .line 22
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    .line 23
    .line 24
    .line 25
    move-result v5

    .line 26
    invoke-static {}, Landroid/os/Binder;->getCallingUserHandle()Landroid/os/UserHandle;

    .line 27
    .line 28
    .line 29
    move-result-object v1

    .line 30
    new-instance v3, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;

    .line 31
    .line 32
    const/4 v2, 0x0

    .line 33
    invoke-direct {v3, v0, v2}, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;-><init>(IZ)V

    .line 34
    .line 35
    .line 36
    iget-object v0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mStatsLog:Landroid/health/HealthFitnessStatsLog;

    .line 37
    .line 38
    iput-object v0, v3, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->mStatsLog:Landroid/health/HealthFitnessStatsLog;

    .line 39
    .line 40
    invoke-virtual {p1}, Landroid/content/AttributionSource;->getPackageName()Ljava/lang/String;

    .line 41
    .line 42
    .line 43
    move-result-object v0

    .line 44
    invoke-virtual {v3, v0}, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->setPackageName(Ljava/lang/String;)V

    .line 45
    .line 46
    .line 47
    invoke-virtual {p1}, Landroid/content/AttributionSource;->getPackageName()Ljava/lang/String;

    .line 48
    .line 49
    .line 50
    move-result-object v0

    .line 51
    invoke-virtual {p0, v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->getUnmaskingFunction(Ljava/lang/String;)Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda73;

    .line 52
    .line 53
    .line 54
    move-result-object v0

    .line 55
    invoke-virtual {p2, v0}, Landroid/health/connect/changelog/ChangeLogTokenRequest;->toUnmasked(Ljava/util/function/Function;)Landroid/health/connect/changelog/ChangeLogTokenRequest;

    .line 56
    .line 57
    .line 58
    move-result-object p2

    .line 59
    new-instance v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda16;

    .line 60
    .line 61
    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    .line 62
    .line 63
    .line 64
    iput-object p0, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda16;->f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

    .line 65
    .line 66
    iput-object v1, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda16;->f$1:Landroid/os/UserHandle;

    .line 67
    .line 68
    iput v5, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda16;->f$2:I

    .line 69
    .line 70
    iput-object p1, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda16;->f$3:Landroid/content/AttributionSource;

    .line 71
    .line 72
    iput-object v3, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda16;->f$4:Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;

    .line 73
    .line 74
    iput-object p2, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda16;->f$5:Landroid/health/connect/changelog/ChangeLogTokenRequest;

    .line 75
    .line 76
    iput-object p3, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda16;->f$6:Landroid/health/connect/aidl/IGetChangeLogTokenCallback;

    .line 77
    .line 78
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 79
    .line 80
    .line 81
    const/4 v6, 0x0

    .line 82
    move-object v1, p0

    .line 83
    invoke-virtual/range {v1 .. v6}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->scheduleLoggingHealthDataApiErrors(Lcom/android/server/healthconnect/HealthConnectServiceImpl$Task;Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;Lcom/android/server/healthconnect/HealthConnectServiceImpl$ErrorCallback;IZ)V

    .line 84
    .line 85
    .line 86
    return-void
.end method

.method public final getChangeLogs(Landroid/content/AttributionSource;Landroid/health/connect/changelog/ChangeLogsRequest;Landroid/health/connect/aidl/IChangeLogsResponseCallback;)V
    .registers 12

    .line 1
    filled-new-array {p1, p2, p3}, [Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-static {v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->checkParamsNonNull([Ljava/lang/Object;)V

    .line 6
    .line 7
    .line 8
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 9
    .line 10
    .line 11
    new-instance v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;

    .line 12
    .line 13
    const/4 v0, 0x2

    .line 14
    invoke-direct {v4, v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;-><init>(I)V

    .line 15
    .line 16
    .line 17
    iput-object p3, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;->f$0:Ljava/lang/Object;

    .line 18
    .line 19
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 20
    .line 21
    .line 22
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    .line 23
    .line 24
    .line 25
    move-result v5

    .line 26
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    .line 27
    .line 28
    .line 29
    move-result v1

    .line 30
    invoke-static {}, Landroid/os/Binder;->getCallingUserHandle()Landroid/os/UserHandle;

    .line 31
    .line 32
    .line 33
    move-result-object v2

    .line 34
    invoke-virtual {p1}, Landroid/content/AttributionSource;->getPackageName()Ljava/lang/String;

    .line 35
    .line 36
    .line 37
    move-result-object v3

    .line 38
    invoke-static {v3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 39
    .line 40
    .line 41
    move-object v6, v3

    .line 42
    new-instance v3, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;

    .line 43
    .line 44
    const/4 v7, 0x0

    .line 45
    invoke-direct {v3, v0, v7}, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;-><init>(IZ)V

    .line 46
    .line 47
    .line 48
    iget-object v0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mStatsLog:Landroid/health/HealthFitnessStatsLog;

    .line 49
    .line 50
    iput-object v0, v3, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->mStatsLog:Landroid/health/HealthFitnessStatsLog;

    .line 51
    .line 52
    invoke-virtual {v3, v6}, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->setPackageName(Ljava/lang/String;)V

    .line 53
    .line 54
    .line 55
    move-object v0, v2

    .line 56
    new-instance v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda3;

    .line 57
    .line 58
    const/4 v7, 0x1

    .line 59
    invoke-direct {v2, v7}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda3;-><init>(I)V

    .line 60
    .line 61
    .line 62
    iput-object p0, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda3;->f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

    .line 63
    .line 64
    iput-object v0, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda3;->f$1:Landroid/os/UserHandle;

    .line 65
    .line 66
    iput v5, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda3;->f$2:I

    .line 67
    .line 68
    iput-object p1, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda3;->f$3:Landroid/content/AttributionSource;

    .line 69
    .line 70
    iput-object v3, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda3;->f$8:Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;

    .line 71
    .line 72
    iput v1, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda3;->f$5:I

    .line 73
    .line 74
    iput-object v6, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda3;->f$4:Ljava/lang/String;

    .line 75
    .line 76
    iput-object p2, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda3;->f$6:Ljava/lang/Object;

    .line 77
    .line 78
    iput-object p3, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda3;->f$7:Ljava/lang/Object;

    .line 79
    .line 80
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 81
    .line 82
    .line 83
    const/4 v6, 0x0

    .line 84
    move-object v1, p0

    .line 85
    invoke-virtual/range {v1 .. v6}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->scheduleLoggingHealthDataApiErrors(Lcom/android/server/healthconnect/HealthConnectServiceImpl$Task;Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;Lcom/android/server/healthconnect/HealthConnectServiceImpl$ErrorCallback;IZ)V

    .line 86
    .line 87
    .line 88
    return-void
.end method

.method public final getChangesForBackup(Ljava/lang/String;Landroid/health/connect/aidl/IGetChangesForBackupResponseCallback;)V
    .registers 9

    .line 1
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    .line 6
    .line 7
    .line 8
    move-result v1

    .line 9
    invoke-static {}, Landroid/os/Binder;->getCallingUserHandle()Landroid/os/UserHandle;

    .line 10
    .line 11
    .line 12
    move-result-object v2

    .line 13
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 14
    .line 15
    .line 16
    new-instance v3, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;

    .line 17
    .line 18
    const/16 v4, 0xb

    .line 19
    .line 20
    invoke-direct {v3, v4}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;-><init>(I)V

    .line 21
    .line 22
    .line 23
    iput-object p2, v3, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;->f$0:Ljava/lang/Object;

    .line 24
    .line 25
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 26
    .line 27
    .line 28
    new-instance v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda27;

    .line 29
    .line 30
    const/4 v5, 0x3

    .line 31
    invoke-direct {v4, v5}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda27;-><init>(I)V

    .line 32
    .line 33
    .line 34
    iput-object p0, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda27;->f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

    .line 35
    .line 36
    iput-object v2, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda27;->f$1:Landroid/os/UserHandle;

    .line 37
    .line 38
    iput v1, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda27;->f$2:I

    .line 39
    .line 40
    iput v0, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda27;->f$3:I

    .line 41
    .line 42
    iput-object p2, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda27;->f$4:Ljava/lang/Object;

    .line 43
    .line 44
    iput-object p1, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda27;->f$5:Ljava/lang/Object;

    .line 45
    .line 46
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 47
    .line 48
    .line 49
    invoke-virtual {p0, v4, v3}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->scheduleControllerTaskWithExceptionHandling(Lcom/android/server/healthconnect/HealthConnectServiceImpl$Task;Lcom/android/server/healthconnect/HealthConnectServiceImpl$ErrorCallback;)V

    .line 50
    .line 51
    .line 52
    return-void
.end method

.method public final getContributorApplicationsInfo(Landroid/content/AttributionSource;Landroid/health/connect/aidl/IApplicationInfoResponseCallback;)V
    .registers 10

    .line 1
    filled-new-array {p2}, [Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-static {v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->checkParamsNonNull([Ljava/lang/Object;)V

    .line 6
    .line 7
    .line 8
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 9
    .line 10
    .line 11
    new-instance v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;

    .line 12
    .line 13
    const/16 v1, 0xe

    .line 14
    .line 15
    invoke-direct {v0, v1}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;-><init>(I)V

    .line 16
    .line 17
    .line 18
    iput-object p2, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;->f$0:Ljava/lang/Object;

    .line 19
    .line 20
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 21
    .line 22
    .line 23
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    .line 24
    .line 25
    .line 26
    move-result v1

    .line 27
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    .line 28
    .line 29
    .line 30
    move-result v2

    .line 31
    invoke-static {}, Landroid/os/Binder;->getCallingUserHandle()Landroid/os/UserHandle;

    .line 32
    .line 33
    .line 34
    move-result-object v3

    .line 35
    invoke-virtual {p1}, Landroid/content/AttributionSource;->getPackageName()Ljava/lang/String;

    .line 36
    .line 37
    .line 38
    move-result-object v4

    .line 39
    invoke-static {v4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 40
    .line 41
    .line 42
    new-instance v5, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda11;

    .line 43
    .line 44
    const/4 v6, 0x1

    .line 45
    invoke-direct {v5, v6}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda11;-><init>(I)V

    .line 46
    .line 47
    .line 48
    iput-object p0, v5, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda11;->f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

    .line 49
    .line 50
    iput-object v3, v5, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda11;->f$1:Landroid/os/UserHandle;

    .line 51
    .line 52
    iput v1, v5, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda11;->f$2:I

    .line 53
    .line 54
    iput-object p1, v5, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda11;->f$3:Landroid/content/AttributionSource;

    .line 55
    .line 56
    iput v2, v5, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda11;->f$4:I

    .line 57
    .line 58
    iput-object v4, v5, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda11;->f$6:Ljava/lang/Object;

    .line 59
    .line 60
    iput-object p2, v5, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda11;->f$5:Ljava/lang/Object;

    .line 61
    .line 62
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 63
    .line 64
    .line 65
    invoke-virtual {p0, v5, v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->scheduleControllerTaskWithExceptionHandling(Lcom/android/server/healthconnect/HealthConnectServiceImpl$Task;Lcom/android/server/healthconnect/HealthConnectServiceImpl$ErrorCallback;)V

    .line 66
    .line 67
    .line 68
    return-void
.end method

.method public final getCurrentDeviceId(Landroid/content/AttributionSource;)Ljava/lang/String;
    .registers 7

    .line 1
    filled-new-array {p1}, [Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-static {v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->checkParamsNonNull([Ljava/lang/Object;)V

    .line 6
    .line 7
    .line 8
    invoke-static {}, Landroid/os/Binder;->getCallingUserHandle()Landroid/os/UserHandle;

    .line 9
    .line 10
    .line 11
    move-result-object v0

    .line 12
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    .line 13
    .line 14
    .line 15
    move-result v1

    .line 16
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    .line 17
    .line 18
    .line 19
    move-result v2

    .line 20
    invoke-virtual {p1}, Landroid/content/AttributionSource;->getPackageName()Ljava/lang/String;

    .line 21
    .line 22
    .line 23
    move-result-object v3

    .line 24
    invoke-static {v3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 25
    .line 26
    .line 27
    :try_start_1a
    invoke-static {}, Lcom/android/healthfitness/flags/AconfigFlagHelper;->isDeviceDataProvidersEnabled()Z

    .line 28
    .line 29
    .line 30
    move-result v4

    .line 31
    if-eqz v4, :cond_4b

    .line 32
    .line 33
    invoke-virtual {p0, v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->enforceIsForegroundUser(Landroid/os/UserHandle;)V

    .line 34
    .line 35
    .line 36
    invoke-virtual {p0, v1, p1}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->verifyPackageNameFromUid(ILandroid/content/AttributionSource;)V

    .line 37
    .line 38
    .line 39
    iget-object p1, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mDeviceDataProviderManager:Lcom/android/server/healthconnect/device/DeviceDataProviderManager;

    .line 40
    .line 41
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 42
    .line 43
    .line 44
    invoke-virtual {p1, v3, v1, v2}, Lcom/android/server/healthconnect/device/DeviceDataProviderManager;->isPermittedToProvideDeviceData(Ljava/lang/String;II)Z

    .line 45
    .line 46
    .line 47
    move-result v1

    .line 48
    if-eqz v1, :cond_43

    .line 49
    .line 50
    invoke-virtual {p0, v3}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->getMaskingFunction(Ljava/lang/String;)Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda73;

    .line 51
    .line 52
    .line 53
    iget-object p0, p1, Lcom/android/server/healthconnect/device/DeviceDataProviderManager;->mRuntimeCurrentDeviceId:Ljava/lang/String;

    .line 54
    .line 55
    if-eqz p0, :cond_39

    .line 56
    .line 57
    return-object p0

    .line 58
    :cond_39
    new-instance p0, Ljava/lang/IllegalStateException;

    .line 59
    .line 60
    const-string p1, "Current device id has not been initialized yet.Ensure to call initializeOrRefreshCurrentDeviceIds before calling this method."

    .line 61
    .line 62
    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 63
    .line 64
    .line 65
    throw p0

    .line 66
    :catch_41
    move-exception p0

    .line 67
    goto :goto_53

    .line 68
    :cond_43
    new-instance p0, Ljava/lang/SecurityException;

    .line 69
    .line 70
    const-string p1, "Caller does not have permission to call getCurrentDeviceId."

    .line 71
    .line 72
    invoke-direct {p0, p1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    .line 73
    .line 74
    .line 75
    throw p0

    .line 76
    :cond_4b
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    .line 77
    .line 78
    const-string p1, "getCurrentDeviceId is not supported.Make sure to turn on the respective DDP flags."

    .line 79
    .line 80
    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    .line 81
    .line 82
    .line 83
    throw p0
    :try_end_53
    .catch Ljava/lang/Exception; {:try_start_1a .. :try_end_53} :catch_41

    .line 84
    :goto_53
    new-instance p1, Ljava/lang/StringBuilder;

    .line 85
    .line 86
    const-string v1, "Unable to get current device id for "

    .line 87
    .line 88
    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 89
    .line 90
    .line 91
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 92
    .line 93
    .line 94
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 95
    .line 96
    .line 97
    move-result-object p1

    .line 98
    const-string v0, "HealthConnectService"

    .line 99
    .line 100
    invoke-static {v0, p1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 101
    .line 102
    .line 103
    instance-of p1, p0, Landroid/database/sqlite/SQLiteException;

    .line 104
    .line 105
    if-nez p1, :cond_79

    .line 106
    .line 107
    instance-of p1, p0, Ljava/lang/UnsupportedOperationException;

    .line 108
    .line 109
    if-nez p1, :cond_79

    .line 110
    .line 111
    instance-of p1, p0, Ljava/lang/SecurityException;

    .line 112
    .line 113
    if-eqz p1, :cond_73

    .line 114
    .line 115
    goto :goto_79

    .line 116
    :cond_73
    new-instance p0, Ljava/lang/RuntimeException;

    .line 117
    .line 118
    invoke-direct {p0}, Ljava/lang/RuntimeException;-><init>()V

    .line 119
    .line 120
    .line 121
    throw p0

    .line 122
    :cond_79
    :goto_79
    throw p0
.end method

.method public final getCurrentPriority(Landroid/content/AttributionSource;ILandroid/health/connect/aidl/IGetPriorityResponseCallback;)V
    .registers 10

    .line 1
    filled-new-array {p3}, [Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-static {v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->checkParamsNonNull([Ljava/lang/Object;)V

    .line 6
    .line 7
    .line 8
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 9
    .line 10
    .line 11
    new-instance v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;

    .line 12
    .line 13
    const/16 v1, 0x17

    .line 14
    .line 15
    invoke-direct {v0, v1}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;-><init>(I)V

    .line 16
    .line 17
    .line 18
    iput-object p3, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;->f$0:Ljava/lang/Object;

    .line 19
    .line 20
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 21
    .line 22
    .line 23
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    .line 24
    .line 25
    .line 26
    move-result v1

    .line 27
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    .line 28
    .line 29
    .line 30
    move-result v2

    .line 31
    invoke-static {}, Landroid/os/Binder;->getCallingUserHandle()Landroid/os/UserHandle;

    .line 32
    .line 33
    .line 34
    move-result-object v3

    .line 35
    invoke-virtual {p1}, Landroid/content/AttributionSource;->getPackageName()Ljava/lang/String;

    .line 36
    .line 37
    .line 38
    move-result-object v4

    .line 39
    invoke-static {v4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 40
    .line 41
    .line 42
    new-instance v5, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda83;

    .line 43
    .line 44
    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    .line 45
    .line 46
    .line 47
    iput-object p0, v5, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda83;->f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

    .line 48
    .line 49
    iput-object v3, v5, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda83;->f$1:Landroid/os/UserHandle;

    .line 50
    .line 51
    iput v1, v5, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda83;->f$2:I

    .line 52
    .line 53
    iput-object p1, v5, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda83;->f$3:Landroid/content/AttributionSource;

    .line 54
    .line 55
    iput v2, v5, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda83;->f$4:I

    .line 56
    .line 57
    iput p2, v5, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda83;->f$5:I

    .line 58
    .line 59
    iput-object v4, v5, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda83;->f$6:Ljava/lang/String;

    .line 60
    .line 61
    iput-object p3, v5, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda83;->f$7:Landroid/health/connect/aidl/IGetPriorityResponseCallback;

    .line 62
    .line 63
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 64
    .line 65
    .line 66
    invoke-virtual {p0, v5, v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->scheduleControllerTaskWithExceptionHandling(Lcom/android/server/healthconnect/HealthConnectServiceImpl$Task;Lcom/android/server/healthconnect/HealthConnectServiceImpl$ErrorCallback;)V

    .line 67
    .line 68
    .line 69
    return-void
.end method

.method public final getDataMigrationManager(Landroid/os/UserHandle;)Lcom/android/server/healthconnect/migration/DataMigrationManager;
    .registers 11

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mContext:Landroid/content/Context;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-virtual {v0, p1, v1}, Landroid/content/Context;->createContextAsUser(Landroid/os/UserHandle;I)Landroid/content/Context;

    .line 5
    .line 6
    .line 7
    move-result-object p1

    .line 8
    new-instance v0, Lcom/android/server/healthconnect/migration/DataMigrationManager;

    .line 9
    .line 10
    iget-object v1, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 11
    .line 12
    iget-object v2, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mPermissionHelper:Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;

    .line 13
    .line 14
    iget-object v3, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mFirstGrantTimeManager:Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;

    .line 15
    .line 16
    iget-object v4, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mDeviceInfoHelper:Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper;

    .line 17
    .line 18
    iget-object v5, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mAppInfoHelper:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

    .line 19
    .line 20
    iget-object v6, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mHealthDataCategoryPriorityHelper:Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;

    .line 21
    .line 22
    iget-object v7, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mPriorityMigrationHelper:Lcom/android/server/healthconnect/migration/PriorityMigrationHelper;

    .line 23
    .line 24
    iget-object v8, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mMigrationEntityHelper:Lcom/android/server/healthconnect/migration/MigrationEntityHelper;

    .line 25
    .line 26
    iget-object p0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mPreferencesManager:Lcom/android/server/healthconnect/common/preferences/PreferencesManager;

    .line 27
    .line 28
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 29
    .line 30
    .line 31
    iput-object p1, v0, Lcom/android/server/healthconnect/migration/DataMigrationManager;->mUserContext:Landroid/content/Context;

    .line 32
    .line 33
    iput-object v1, v0, Lcom/android/server/healthconnect/migration/DataMigrationManager;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 34
    .line 35
    iput-object v2, v0, Lcom/android/server/healthconnect/migration/DataMigrationManager;->mPermissionHelper:Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;

    .line 36
    .line 37
    iput-object v3, v0, Lcom/android/server/healthconnect/migration/DataMigrationManager;->mFirstGrantTimeManager:Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;

    .line 38
    .line 39
    iput-object v4, v0, Lcom/android/server/healthconnect/migration/DataMigrationManager;->mDeviceInfoHelper:Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper;

    .line 40
    .line 41
    iput-object v5, v0, Lcom/android/server/healthconnect/migration/DataMigrationManager;->mAppInfoHelper:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

    .line 42
    .line 43
    iput-object v6, v0, Lcom/android/server/healthconnect/migration/DataMigrationManager;->mHealthDataCategoryPriorityHelper:Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;

    .line 44
    .line 45
    iput-object v7, v0, Lcom/android/server/healthconnect/migration/DataMigrationManager;->mPriorityMigrationHelper:Lcom/android/server/healthconnect/migration/PriorityMigrationHelper;

    .line 46
    .line 47
    iput-object v8, v0, Lcom/android/server/healthconnect/migration/DataMigrationManager;->mMigrationEntityHelper:Lcom/android/server/healthconnect/migration/MigrationEntityHelper;

    .line 48
    .line 49
    iput-object p0, v0, Lcom/android/server/healthconnect/migration/DataMigrationManager;->mPreferencesManager:Lcom/android/server/healthconnect/common/preferences/PreferencesManager;

    .line 50
    .line 51
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 52
    .line 53
    .line 54
    return-object v0
.end method

.method public final getDeviceDataSourceCapabilities(Landroid/content/AttributionSource;Landroid/health/connect/aidl/IDeviceDataSourceCapabilitiesCallback;)V
    .registers 10

    .line 1
    filled-new-array {p2}, [Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-static {v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->checkParamsNonNull([Ljava/lang/Object;)V

    .line 6
    .line 7
    .line 8
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 9
    .line 10
    .line 11
    new-instance v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;

    .line 12
    .line 13
    const/16 v0, 0xf

    .line 14
    .line 15
    invoke-direct {v4, v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;-><init>(I)V

    .line 16
    .line 17
    .line 18
    iput-object p2, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;->f$0:Ljava/lang/Object;

    .line 19
    .line 20
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 21
    .line 22
    .line 23
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    .line 24
    .line 25
    .line 26
    move-result v5

    .line 27
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    .line 28
    .line 29
    .line 30
    move-result v0

    .line 31
    invoke-static {}, Landroid/os/Binder;->getCallingUserHandle()Landroid/os/UserHandle;

    .line 32
    .line 33
    .line 34
    move-result-object v1

    .line 35
    const-string v2, "android.permission.MANAGE_HEALTH_DATA"

    .line 36
    .line 37
    invoke-virtual {p0, v2, v5, v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->isPermissionGranted(Ljava/lang/String;II)Z

    .line 38
    .line 39
    .line 40
    move-result v6

    .line 41
    new-instance v3, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;

    .line 42
    .line 43
    const/4 v0, 0x0

    .line 44
    invoke-direct {v3, v0, v6}, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;-><init>(IZ)V

    .line 45
    .line 46
    .line 47
    iget-object v0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mStatsLog:Landroid/health/HealthFitnessStatsLog;

    .line 48
    .line 49
    iput-object v0, v3, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->mStatsLog:Landroid/health/HealthFitnessStatsLog;

    .line 50
    .line 51
    invoke-virtual {p1}, Landroid/content/AttributionSource;->getPackageName()Ljava/lang/String;

    .line 52
    .line 53
    .line 54
    move-result-object v0

    .line 55
    invoke-virtual {v3, v0}, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->setPackageName(Ljava/lang/String;)V

    .line 56
    .line 57
    .line 58
    new-instance v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda56;

    .line 59
    .line 60
    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    .line 61
    .line 62
    .line 63
    iput-object p0, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda56;->f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

    .line 64
    .line 65
    iput-object v1, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda56;->f$1:Landroid/os/UserHandle;

    .line 66
    .line 67
    iput v5, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda56;->f$2:I

    .line 68
    .line 69
    iput-object p1, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda56;->f$3:Landroid/content/AttributionSource;

    .line 70
    .line 71
    iput-object v3, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda56;->f$4:Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;

    .line 72
    .line 73
    iput-object p2, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda56;->f$5:Landroid/health/connect/aidl/IDeviceDataSourceCapabilitiesCallback;

    .line 74
    .line 75
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 76
    .line 77
    .line 78
    move-object v1, p0

    .line 79
    invoke-virtual/range {v1 .. v6}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->scheduleLoggingHealthDataApiErrors(Lcom/android/server/healthconnect/HealthConnectServiceImpl$Task;Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;Lcom/android/server/healthconnect/HealthConnectServiceImpl$ErrorCallback;IZ)V

    .line 80
    .line 81
    .line 82
    return-void
.end method

.method public final getDeviceDataSourceInfos(Landroid/content/AttributionSource;Landroid/health/connect/aidl/IGetDeviceDataSourceInfosCallback;)V
    .registers 8

    .line 1
    filled-new-array {p1, p2}, [Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-static {v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->checkParamsNonNull([Ljava/lang/Object;)V

    .line 6
    .line 7
    .line 8
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    .line 9
    .line 10
    .line 11
    move-result v0

    .line 12
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    .line 13
    .line 14
    .line 15
    move-result v1

    .line 16
    invoke-static {}, Landroid/os/Binder;->getCallingUserHandle()Landroid/os/UserHandle;

    .line 17
    .line 18
    .line 19
    move-result-object v2

    .line 20
    new-instance v3, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda27;

    .line 21
    .line 22
    const/4 v4, 0x2

    .line 23
    invoke-direct {v3, v4}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda27;-><init>(I)V

    .line 24
    .line 25
    .line 26
    iput-object p0, v3, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda27;->f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

    .line 27
    .line 28
    iput-object v2, v3, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda27;->f$1:Landroid/os/UserHandle;

    .line 29
    .line 30
    iput v1, v3, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda27;->f$2:I

    .line 31
    .line 32
    iput v0, v3, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda27;->f$3:I

    .line 33
    .line 34
    iput-object p2, v3, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda27;->f$4:Ljava/lang/Object;

    .line 35
    .line 36
    iput-object p1, v3, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda27;->f$5:Ljava/lang/Object;

    .line 37
    .line 38
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 39
    .line 40
    .line 41
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 42
    .line 43
    .line 44
    new-instance p1, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;

    .line 45
    .line 46
    const/16 v0, 0x9

    .line 47
    .line 48
    invoke-direct {p1, v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;-><init>(I)V

    .line 49
    .line 50
    .line 51
    iput-object p2, p1, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;->f$0:Ljava/lang/Object;

    .line 52
    .line 53
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 54
    .line 55
    .line 56
    invoke-virtual {p0, v3, p1}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->scheduleControllerTaskWithExceptionHandling(Lcom/android/server/healthconnect/HealthConnectServiceImpl$Task;Lcom/android/server/healthconnect/HealthConnectServiceImpl$ErrorCallback;)V

    .line 57
    .line 58
    .line 59
    return-void
.end method

.method public final getGrantedHealthPermissions(Ljava/lang/String;Landroid/os/UserHandle;)Ljava/util/List;
    .registers 4

    .line 1
    filled-new-array {p1, p2}, [Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-static {v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->checkParamsNonNull([Ljava/lang/Object;)V

    .line 6
    .line 7
    .line 8
    invoke-virtual {p0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->throwIllegalStateExceptionIfDataSyncInProgress()V

    .line 9
    .line 10
    .line 11
    iget-object p0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mPermissionHelper:Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;

    .line 12
    .line 13
    invoke-virtual {p0, p1, p2}, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;->getGrantedHealthPermissions(Ljava/lang/String;Landroid/os/UserHandle;)Ljava/util/List;

    .line 14
    .line 15
    .line 16
    move-result-object p0

    .line 17
    return-object p0
.end method

.method public final getHealthConnectDataState(Landroid/health/connect/aidl/IGetHealthConnectDataStateCallback;)V
    .registers 8

    .line 1
    filled-new-array {p1}, [Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-static {v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->checkParamsNonNull([Ljava/lang/Object;)V

    .line 6
    .line 7
    .line 8
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    .line 9
    .line 10
    .line 11
    move-result v0

    .line 12
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    .line 13
    .line 14
    .line 15
    move-result v1

    .line 16
    const-string v2, "android.permission.MANAGE_HEALTH_DATA"

    .line 17
    .line 18
    invoke-virtual {p0, v2, v0, v1}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->isPermissionGranted(Ljava/lang/String;II)Z

    .line 19
    .line 20
    .line 21
    move-result v1

    .line 22
    :try_start_15
    iget-object v3, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mDataPermissionEnforcer:Lcom/android/server/healthconnect/permission/DataPermissionEnforcer;

    .line 23
    .line 24
    const-string v4, "android.permission.MIGRATE_HEALTH_CONNECT_DATA"

    .line 25
    .line 26
    filled-new-array {v2, v4}, [Ljava/lang/String;

    .line 27
    .line 28
    .line 29
    move-result-object v2

    .line 30
    invoke-virtual {v3, v2}, Lcom/android/server/healthconnect/permission/DataPermissionEnforcer;->enforceAnyOfPermissions([Ljava/lang/String;)V

    .line 31
    .line 32
    .line 33
    invoke-static {}, Landroid/os/Binder;->getCallingUserHandle()Landroid/os/UserHandle;

    .line 34
    .line 35
    .line 36
    move-result-object v2

    .line 37
    invoke-virtual {p0, v2}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->enforceIsForegroundUser(Landroid/os/UserHandle;)V

    .line 38
    .line 39
    .line 40
    iget-object v2, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mThreadScheduler:Lcom/android/server/healthconnect/HealthConnectThreadScheduler;

    .line 41
    .line 42
    iget-object v3, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mContext:Landroid/content/Context;

    .line 43
    .line 44
    new-instance v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda77;

    .line 45
    .line 46
    const/4 v5, 0x0

    .line 47
    invoke-direct {v4, v5}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda77;-><init>(I)V

    .line 48
    .line 49
    .line 50
    iput-object p0, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda77;->f$0:Ljava/lang/Object;

    .line 51
    .line 52
    iput-object p1, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda77;->f$1:Ljava/lang/Object;

    .line 53
    .line 54
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 55
    .line 56
    .line 57
    invoke-virtual {v2, v3, v4, v0, v1}, Lcom/android/server/healthconnect/HealthConnectThreadScheduler;->schedule(Landroid/content/Context;Ljava/lang/Runnable;IZ)V
    :try_end_3b
    .catch Ljava/lang/SecurityException; {:try_start_15 .. :try_end_3b} :catch_3c
    .catch Ljava/lang/IllegalStateException; {:try_start_15 .. :try_end_3b} :catch_3c

    .line 58
    .line 59
    .line 60
    return-void

    .line 61
    :catch_3c
    move-exception p0

    .line 62
    const-string v0, "getHealthConnectDataState: Exception encountered"

    .line 63
    .line 64
    const-string v1, "HealthConnectService"

    .line 65
    .line 66
    invoke-static {v1, v0, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 67
    .line 68
    .line 69
    instance-of v0, p0, Ljava/lang/SecurityException;

    .line 70
    .line 71
    if-eqz v0, :cond_4a

    .line 72
    .line 73
    const/4 v0, 0x5

    .line 74
    goto :goto_4b

    .line 75
    :cond_4a
    const/4 v0, 0x2

    .line 76
    :goto_4b
    :try_start_4b
    new-instance v2, Landroid/health/connect/aidl/HealthConnectExceptionParcel;

    .line 77
    .line 78
    new-instance v3, Landroid/health/connect/HealthConnectException;

    .line 79
    .line 80
    invoke-virtual {p0}, Ljava/lang/RuntimeException;->getMessage()Ljava/lang/String;

    .line 81
    .line 82
    .line 83
    move-result-object v4

    .line 84
    invoke-direct {v3, v0, v4}, Landroid/health/connect/HealthConnectException;-><init>(ILjava/lang/String;)V

    .line 85
    .line 86
    .line 87
    invoke-direct {v2, v3}, Landroid/health/connect/aidl/HealthConnectExceptionParcel;-><init>(Landroid/health/connect/HealthConnectException;)V

    .line 88
    .line 89
    .line 90
    invoke-interface {p1, v2}, Landroid/health/connect/aidl/IGetHealthConnectDataStateCallback;->onError(Landroid/health/connect/aidl/HealthConnectExceptionParcel;)V
    :try_end_5c
    .catch Landroid/os/RemoteException; {:try_start_4b .. :try_end_5c} :catch_5d

    .line 91
    .line 92
    .line 93
    goto :goto_62

    .line 94
    :catch_5d
    const-string p1, "getHealthConnectDataState error could not be sent"

    .line 95
    .line 96
    invoke-static {v1, p1, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 97
    .line 98
    .line 99
    :goto_62
    return-void
.end method

.method public final getHealthConnectMigrationUiState(Landroid/health/connect/aidl/IGetHealthConnectMigrationUiStateCallback;)V
    .registers 7

    .line 1
    filled-new-array {p1}, [Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-static {v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->checkParamsNonNull([Ljava/lang/Object;)V

    .line 6
    .line 7
    .line 8
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    .line 9
    .line 10
    .line 11
    move-result v0

    .line 12
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    .line 13
    .line 14
    .line 15
    move-result v1

    .line 16
    invoke-static {}, Landroid/os/Binder;->getCallingUserHandle()Landroid/os/UserHandle;

    .line 17
    .line 18
    .line 19
    move-result-object v2

    .line 20
    iget-object v3, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mThreadScheduler:Lcom/android/server/healthconnect/HealthConnectThreadScheduler;

    .line 21
    .line 22
    new-instance v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda81;

    .line 23
    .line 24
    invoke-direct {v4}, Ljava/lang/Object;-><init>()V

    .line 25
    .line 26
    .line 27
    iput-object p0, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda81;->f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

    .line 28
    .line 29
    iput-object v2, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda81;->f$1:Landroid/os/UserHandle;

    .line 30
    .line 31
    iput v1, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda81;->f$2:I

    .line 32
    .line 33
    iput v0, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda81;->f$3:I

    .line 34
    .line 35
    iput-object p1, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda81;->f$4:Landroid/health/connect/aidl/IGetHealthConnectMigrationUiStateCallback;

    .line 36
    .line 37
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 38
    .line 39
    .line 40
    iget-object p0, v3, Lcom/android/server/healthconnect/HealthConnectThreadScheduler;->mControllerExecutor:Ljava/util/concurrent/ThreadPoolExecutor;

    .line 41
    .line 42
    invoke-static {v4}, Lcom/android/server/healthconnect/HealthConnectThreadScheduler;->getSafeRunnable(Ljava/lang/Runnable;)Lcom/android/server/healthconnect/HealthConnectThreadScheduler$$ExternalSyntheticLambda2;

    .line 43
    .line 44
    .line 45
    move-result-object p1

    .line 46
    invoke-static {p0, p1}, Lcom/android/server/healthconnect/HealthConnectThreadScheduler;->safeExecute(Ljava/util/concurrent/ThreadPoolExecutor;Ljava/lang/Runnable;)V

    .line 47
    .line 48
    .line 49
    return-void
.end method

.method public final getHealthConnectOnboardingState(Landroid/health/connect/aidl/IGetHealthConnectOnboardingStateCallback;)V
    .registers 8

    .line 1
    filled-new-array {p1}, [Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-static {v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->checkParamsNonNull([Ljava/lang/Object;)V

    .line 6
    .line 7
    .line 8
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    .line 9
    .line 10
    .line 11
    move-result v0

    .line 12
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    .line 13
    .line 14
    .line 15
    move-result v1

    .line 16
    invoke-static {}, Landroid/os/Binder;->getCallingUserHandle()Landroid/os/UserHandle;

    .line 17
    .line 18
    .line 19
    move-result-object v2

    .line 20
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 21
    .line 22
    .line 23
    new-instance v3, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;

    .line 24
    .line 25
    const/16 v4, 0xa

    .line 26
    .line 27
    invoke-direct {v3, v4}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;-><init>(I)V

    .line 28
    .line 29
    .line 30
    iput-object p1, v3, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;->f$0:Ljava/lang/Object;

    .line 31
    .line 32
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 33
    .line 34
    .line 35
    new-instance v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda4;

    .line 36
    .line 37
    const/4 v5, 0x4

    .line 38
    invoke-direct {v4, v5}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda4;-><init>(I)V

    .line 39
    .line 40
    .line 41
    iput-object p0, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda4;->f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

    .line 42
    .line 43
    iput-object v2, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda4;->f$1:Landroid/os/UserHandle;

    .line 44
    .line 45
    iput v1, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda4;->f$2:I

    .line 46
    .line 47
    iput v0, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda4;->f$3:I

    .line 48
    .line 49
    iput-object p1, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda4;->f$4:Ljava/lang/Object;

    .line 50
    .line 51
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 52
    .line 53
    .line 54
    invoke-virtual {p0, v4, v3}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->scheduleControllerTaskWithExceptionHandling(Lcom/android/server/healthconnect/HealthConnectServiceImpl$Task;Lcom/android/server/healthconnect/HealthConnectServiceImpl$ErrorCallback;)V

    .line 55
    .line 56
    .line 57
    return-void
.end method

.method public final getHealthPermissionsFlags(Ljava/lang/String;Landroid/os/UserHandle;Ljava/util/List;)Ljava/util/Map;
    .registers 5

    .line 1
    filled-new-array {p1, p2}, [Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-static {v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->checkParamsNonNull([Ljava/lang/Object;)V

    .line 6
    .line 7
    .line 8
    invoke-virtual {p0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->throwIllegalStateExceptionIfDataSyncInProgress()V

    .line 9
    .line 10
    .line 11
    iget-object p0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mPermissionHelper:Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;

    .line 12
    .line 13
    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;->getHealthPermissionsFlags(Ljava/lang/String;Landroid/os/UserHandle;Ljava/util/List;)Ljava/util/Map;

    .line 14
    .line 15
    .line 16
    move-result-object p0

    .line 17
    return-object p0
.end method

.method public final getHistoricalAccessStartDateInMilliseconds(Ljava/lang/String;Landroid/os/UserHandle;)J
    .registers 4

    .line 1
    filled-new-array {p1, p2}, [Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-static {v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->checkParamsNonNull([Ljava/lang/Object;)V

    .line 6
    .line 7
    .line 8
    invoke-virtual {p0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->throwIllegalStateExceptionIfDataSyncInProgress()V

    .line 9
    .line 10
    .line 11
    iget-object p0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mPermissionHelper:Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;

    .line 12
    .line 13
    invoke-virtual {p0, p1, p2}, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;->getHealthDataStartDateAccess(Ljava/lang/String;Landroid/os/UserHandle;)Ljava/util/Optional;

    .line 14
    .line 15
    .line 16
    move-result-object p0

    .line 17
    new-instance p1, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda40;

    .line 18
    .line 19
    const/4 p2, 0x7

    .line 20
    invoke-direct {p1, p2}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda40;-><init>(I)V

    .line 21
    .line 22
    .line 23
    invoke-virtual {p0, p1}, Ljava/util/Optional;->map(Ljava/util/function/Function;)Ljava/util/Optional;

    .line 24
    .line 25
    .line 26
    move-result-object p0

    .line 27
    const-wide/16 p1, -0x1

    .line 28
    .line 29
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 30
    .line 31
    .line 32
    move-result-object p1

    .line 33
    invoke-virtual {p0, p1}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    .line 34
    .line 35
    .line 36
    move-result-object p0

    .line 37
    check-cast p0, Ljava/lang/Long;

    .line 38
    .line 39
    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    .line 40
    .line 41
    .line 42
    move-result-wide p0

    .line 43
    return-wide p0
.end method

.method public final getImportStatus(Landroid/os/UserHandle;Landroid/health/connect/exportimport/IImportStatusCallback;)V
    .registers 8

    .line 1
    filled-new-array {p1, p2}, [Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    invoke-static {p1}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->checkParamsNonNull([Ljava/lang/Object;)V

    .line 6
    .line 7
    .line 8
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 9
    .line 10
    .line 11
    new-instance p1, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;

    .line 12
    .line 13
    const/4 v0, 0x4

    .line 14
    invoke-direct {p1, v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;-><init>(I)V

    .line 15
    .line 16
    .line 17
    iput-object p2, p1, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;->f$0:Ljava/lang/Object;

    .line 18
    .line 19
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 20
    .line 21
    .line 22
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    .line 23
    .line 24
    .line 25
    move-result v0

    .line 26
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    .line 27
    .line 28
    .line 29
    move-result v1

    .line 30
    invoke-static {}, Landroid/os/Binder;->getCallingUserHandle()Landroid/os/UserHandle;

    .line 31
    .line 32
    .line 33
    move-result-object v2

    .line 34
    new-instance v3, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda4;

    .line 35
    .line 36
    const/4 v4, 0x1

    .line 37
    invoke-direct {v3, v4}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda4;-><init>(I)V

    .line 38
    .line 39
    .line 40
    iput-object p0, v3, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda4;->f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

    .line 41
    .line 42
    iput-object v2, v3, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda4;->f$1:Landroid/os/UserHandle;

    .line 43
    .line 44
    iput v1, v3, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda4;->f$2:I

    .line 45
    .line 46
    iput v0, v3, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda4;->f$3:I

    .line 47
    .line 48
    iput-object p2, v3, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda4;->f$4:Ljava/lang/Object;

    .line 49
    .line 50
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 51
    .line 52
    .line 53
    invoke-virtual {p0, v3, p1}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->scheduleControllerTaskWithExceptionHandling(Lcom/android/server/healthconnect/HealthConnectServiceImpl$Task;Lcom/android/server/healthconnect/HealthConnectServiceImpl$ErrorCallback;)V

    .line 54
    .line 55
    .line 56
    return-void
.end method

.method public final getLatestMetadataForBackup(Landroid/health/connect/aidl/IGetLatestMetadataForBackupResponseCallback;)V
    .registers 8

    .line 1
    filled-new-array {p1}, [Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-static {v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->checkParamsNonNull([Ljava/lang/Object;)V

    .line 6
    .line 7
    .line 8
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    .line 9
    .line 10
    .line 11
    move-result v0

    .line 12
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    .line 13
    .line 14
    .line 15
    move-result v1

    .line 16
    invoke-static {}, Landroid/os/Binder;->getCallingUserHandle()Landroid/os/UserHandle;

    .line 17
    .line 18
    .line 19
    move-result-object v2

    .line 20
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 21
    .line 22
    .line 23
    new-instance v3, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;

    .line 24
    .line 25
    const/16 v4, 0xc

    .line 26
    .line 27
    invoke-direct {v3, v4}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;-><init>(I)V

    .line 28
    .line 29
    .line 30
    iput-object p1, v3, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;->f$0:Ljava/lang/Object;

    .line 31
    .line 32
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 33
    .line 34
    .line 35
    new-instance v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda4;

    .line 36
    .line 37
    const/4 v5, 0x5

    .line 38
    invoke-direct {v4, v5}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda4;-><init>(I)V

    .line 39
    .line 40
    .line 41
    iput-object p0, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda4;->f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

    .line 42
    .line 43
    iput-object v2, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda4;->f$1:Landroid/os/UserHandle;

    .line 44
    .line 45
    iput v1, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda4;->f$2:I

    .line 46
    .line 47
    iput v0, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda4;->f$3:I

    .line 48
    .line 49
    iput-object p1, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda4;->f$4:Ljava/lang/Object;

    .line 50
    .line 51
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 52
    .line 53
    .line 54
    invoke-virtual {p0, v4, v3}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->scheduleControllerTaskWithExceptionHandling(Lcom/android/server/healthconnect/HealthConnectServiceImpl$Task;Lcom/android/server/healthconnect/HealthConnectServiceImpl$ErrorCallback;)V

    .line 55
    .line 56
    .line 57
    return-void
.end method

.method public final getMaskingFunction(Ljava/lang/String;)Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda73;
    .registers 3

    .line 1
    new-instance p1, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda73;

    .line 2
    .line 3
    const/4 v0, 0x0

    .line 4
    invoke-direct {p1, v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda73;-><init>(I)V

    .line 5
    .line 6
    .line 7
    iput-object p0, p1, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda73;->f$0:Ljava/lang/Object;

    .line 8
    .line 9
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 10
    .line 11
    .line 12
    return-object p1
.end method

.method public final getMatchingDataSources(Landroid/content/AttributionSource;Landroid/health/connect/MatchmakingRequest;Landroid/health/connect/aidl/IGetMatchingDataSourcesCallback;)V
    .registers 12

    .line 1
    filled-new-array {p1, p2, p3}, [Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-static {v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->checkParamsNonNull([Ljava/lang/Object;)V

    .line 6
    .line 7
    .line 8
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    .line 9
    .line 10
    .line 11
    move-result v5

    .line 12
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    .line 13
    .line 14
    .line 15
    move-result v0

    .line 16
    invoke-static {}, Landroid/os/Binder;->getCallingUserHandle()Landroid/os/UserHandle;

    .line 17
    .line 18
    .line 19
    move-result-object v1

    .line 20
    const-string v2, "android.permission.MANAGE_HEALTH_DATA"

    .line 21
    .line 22
    invoke-virtual {p0, v2, v5, v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->isPermissionGranted(Ljava/lang/String;II)Z

    .line 23
    .line 24
    .line 25
    move-result v6

    .line 26
    invoke-virtual {p1}, Landroid/content/AttributionSource;->getPackageName()Ljava/lang/String;

    .line 27
    .line 28
    .line 29
    move-result-object v0

    .line 30
    new-instance v3, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;

    .line 31
    .line 32
    const/16 v2, 0x13

    .line 33
    .line 34
    invoke-direct {v3, v2, v6}, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;-><init>(IZ)V

    .line 35
    .line 36
    .line 37
    iget-object v2, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mStatsLog:Landroid/health/HealthFitnessStatsLog;

    .line 38
    .line 39
    iput-object v2, v3, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->mStatsLog:Landroid/health/HealthFitnessStatsLog;

    .line 40
    .line 41
    invoke-virtual {v3, v0}, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->setPackageName(Ljava/lang/String;)V

    .line 42
    .line 43
    .line 44
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 45
    .line 46
    .line 47
    new-instance v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;

    .line 48
    .line 49
    const/16 v2, 0x8

    .line 50
    .line 51
    invoke-direct {v4, v2}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;-><init>(I)V

    .line 52
    .line 53
    .line 54
    iput-object p3, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;->f$0:Ljava/lang/Object;

    .line 55
    .line 56
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 57
    .line 58
    .line 59
    new-instance v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;

    .line 60
    .line 61
    const/4 v7, 0x1

    .line 62
    invoke-direct {v2, v7}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;-><init>(I)V

    .line 63
    .line 64
    .line 65
    iput-object p0, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;->f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

    .line 66
    .line 67
    iput-object v1, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;->f$4:Landroid/os/UserHandle;

    .line 68
    .line 69
    iput-object p2, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;->f$1:Ljava/lang/Object;

    .line 70
    .line 71
    iput-boolean v6, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;->f$7:Z

    .line 72
    .line 73
    iput-object v0, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;->f$8:Ljava/lang/String;

    .line 74
    .line 75
    iput v5, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;->f$5:I

    .line 76
    .line 77
    iput-object p1, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;->f$6:Landroid/content/AttributionSource;

    .line 78
    .line 79
    iput-object v3, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;->f$2:Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;

    .line 80
    .line 81
    iput-object p3, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;->f$3:Ljava/lang/Object;

    .line 82
    .line 83
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 84
    .line 85
    .line 86
    move-object v1, p0

    .line 87
    invoke-virtual/range {v1 .. v6}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->scheduleLoggingHealthDataApiErrors(Lcom/android/server/healthconnect/HealthConnectServiceImpl$Task;Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;Lcom/android/server/healthconnect/HealthConnectServiceImpl$ErrorCallback;IZ)V

    .line 88
    .line 89
    .line 90
    return-void
.end method

.method public final getMedicalDataSourcesByIds(Landroid/content/AttributionSource;Ljava/util/List;Landroid/health/connect/aidl/IMedicalDataSourcesResponseCallback;)V
    .registers 13

    .line 1
    filled-new-array {p1, p2, p3}, [Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-static {v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->checkParamsNonNull([Ljava/lang/Object;)V

    .line 6
    .line 7
    .line 8
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 9
    .line 10
    .line 11
    new-instance v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;

    .line 12
    .line 13
    const/16 v0, 0xd

    .line 14
    .line 15
    invoke-direct {v4, v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;-><init>(I)V

    .line 16
    .line 17
    .line 18
    iput-object p3, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;->f$0:Ljava/lang/Object;

    .line 19
    .line 20
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 21
    .line 22
    .line 23
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    .line 24
    .line 25
    .line 26
    move-result v5

    .line 27
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    .line 28
    .line 29
    .line 30
    move-result v0

    .line 31
    invoke-static {}, Landroid/os/Binder;->getCallingUserHandle()Landroid/os/UserHandle;

    .line 32
    .line 33
    .line 34
    move-result-object v1

    .line 35
    const-string v2, "android.permission.MANAGE_HEALTH_DATA"

    .line 36
    .line 37
    invoke-virtual {p0, v2, v5, v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->isPermissionGranted(Ljava/lang/String;II)Z

    .line 38
    .line 39
    .line 40
    move-result v6

    .line 41
    invoke-virtual {p1}, Landroid/content/AttributionSource;->getPackageName()Ljava/lang/String;

    .line 42
    .line 43
    .line 44
    move-result-object v2

    .line 45
    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 46
    .line 47
    .line 48
    new-instance v3, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;

    .line 49
    .line 50
    const/16 v7, 0xb

    .line 51
    .line 52
    invoke-direct {v3, v7, v6}, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;-><init>(IZ)V

    .line 53
    .line 54
    .line 55
    iget-object v7, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mStatsLog:Landroid/health/HealthFitnessStatsLog;

    .line 56
    .line 57
    iput-object v7, v3, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->mStatsLog:Landroid/health/HealthFitnessStatsLog;

    .line 58
    .line 59
    invoke-virtual {v3, v2}, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->setPackageName(Ljava/lang/String;)V

    .line 60
    .line 61
    .line 62
    move-object v7, v2

    .line 63
    new-instance v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda52;

    .line 64
    .line 65
    const/4 v8, 0x0

    .line 66
    invoke-direct {v2, v8}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda52;-><init>(I)V

    .line 67
    .line 68
    .line 69
    iput-object p0, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda52;->f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

    .line 70
    .line 71
    iput-object p2, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda52;->f$1:Ljava/util/List;

    .line 72
    .line 73
    iput-object v4, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda52;->f$2:Ljava/lang/Object;

    .line 74
    .line 75
    iput-object v1, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda52;->f$3:Landroid/os/UserHandle;

    .line 76
    .line 77
    iput v5, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda52;->f$4:I

    .line 78
    .line 79
    iput-object p1, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda52;->f$5:Landroid/content/AttributionSource;

    .line 80
    .line 81
    iput-boolean v6, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda52;->f$6:Z

    .line 82
    .line 83
    iput-object v3, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda52;->f$7:Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;

    .line 84
    .line 85
    iput v0, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda52;->f$8:I

    .line 86
    .line 87
    iput-object v7, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda52;->f$9:Ljava/lang/String;

    .line 88
    .line 89
    iput-object p3, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda52;->f$10:Ljava/lang/Object;

    .line 90
    .line 91
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 92
    .line 93
    .line 94
    move-object v1, p0

    .line 95
    invoke-virtual/range {v1 .. v6}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->scheduleLoggingHealthDataApiErrors(Lcom/android/server/healthconnect/HealthConnectServiceImpl$Task;Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;Lcom/android/server/healthconnect/HealthConnectServiceImpl$ErrorCallback;IZ)V

    .line 96
    .line 97
    .line 98
    return-void
.end method

.method public final getMedicalDataSourcesByRequest(Landroid/content/AttributionSource;Landroid/health/connect/GetMedicalDataSourcesRequest;Landroid/health/connect/aidl/IMedicalDataSourcesResponseCallback;)V
    .registers 13

    .line 1
    filled-new-array {p1, p2, p3}, [Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-static {v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->checkParamsNonNull([Ljava/lang/Object;)V

    .line 6
    .line 7
    .line 8
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 9
    .line 10
    .line 11
    new-instance v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;

    .line 12
    .line 13
    const/16 v0, 0xd

    .line 14
    .line 15
    invoke-direct {v4, v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;-><init>(I)V

    .line 16
    .line 17
    .line 18
    iput-object p3, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;->f$0:Ljava/lang/Object;

    .line 19
    .line 20
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 21
    .line 22
    .line 23
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    .line 24
    .line 25
    .line 26
    move-result v5

    .line 27
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    .line 28
    .line 29
    .line 30
    move-result v0

    .line 31
    invoke-static {}, Landroid/os/Binder;->getCallingUserHandle()Landroid/os/UserHandle;

    .line 32
    .line 33
    .line 34
    move-result-object v1

    .line 35
    const-string v2, "android.permission.MANAGE_HEALTH_DATA"

    .line 36
    .line 37
    invoke-virtual {p0, v2, v5, v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->isPermissionGranted(Ljava/lang/String;II)Z

    .line 38
    .line 39
    .line 40
    move-result v6

    .line 41
    invoke-virtual {p1}, Landroid/content/AttributionSource;->getPackageName()Ljava/lang/String;

    .line 42
    .line 43
    .line 44
    move-result-object v2

    .line 45
    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 46
    .line 47
    .line 48
    new-instance v3, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;

    .line 49
    .line 50
    const/16 v7, 0xc

    .line 51
    .line 52
    invoke-direct {v3, v7, v6}, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;-><init>(IZ)V

    .line 53
    .line 54
    .line 55
    iget-object v7, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mStatsLog:Landroid/health/HealthFitnessStatsLog;

    .line 56
    .line 57
    iput-object v7, v3, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->mStatsLog:Landroid/health/HealthFitnessStatsLog;

    .line 58
    .line 59
    invoke-virtual {v3, v2}, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->setPackageName(Ljava/lang/String;)V

    .line 60
    .line 61
    .line 62
    move-object v7, v2

    .line 63
    new-instance v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda8;

    .line 64
    .line 65
    const/4 v8, 0x2

    .line 66
    invoke-direct {v2, v8}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda8;-><init>(I)V

    .line 67
    .line 68
    .line 69
    iput-object p0, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda8;->f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

    .line 70
    .line 71
    iput-object v1, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda8;->f$1:Landroid/os/UserHandle;

    .line 72
    .line 73
    iput v5, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda8;->f$2:I

    .line 74
    .line 75
    iput-object p1, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda8;->f$3:Landroid/content/AttributionSource;

    .line 76
    .line 77
    iput-boolean v6, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda8;->f$6:Z

    .line 78
    .line 79
    iput-object p2, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda8;->f$4:Ljava/lang/Object;

    .line 80
    .line 81
    iput-object v3, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda8;->f$5:Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;

    .line 82
    .line 83
    iput v0, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda8;->f$7:I

    .line 84
    .line 85
    iput-object v7, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda8;->f$8:Ljava/lang/String;

    .line 86
    .line 87
    iput-object p3, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda8;->f$9:Ljava/lang/Object;

    .line 88
    .line 89
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 90
    .line 91
    .line 92
    move-object v1, p0

    .line 93
    invoke-virtual/range {v1 .. v6}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->scheduleLoggingHealthDataApiErrors(Lcom/android/server/healthconnect/HealthConnectServiceImpl$Task;Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;Lcom/android/server/healthconnect/HealthConnectServiceImpl$ErrorCallback;IZ)V

    .line 94
    .line 95
    .line 96
    return-void
.end method

.method public final getPopulatedMedicalResourceTypeInfos()Ljava/util/List;
    .registers 4

    .line 1
    iget-object p0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mMedicalResourceHelper:Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;

    .line 2
    .line 3
    iget-object v0, p0, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 4
    .line 5
    new-instance v1, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper$$ExternalSyntheticLambda5;

    .line 6
    .line 7
    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    .line 8
    .line 9
    .line 10
    iput-object p0, v1, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper$$ExternalSyntheticLambda5;->f$0:Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;

    .line 11
    .line 12
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 13
    .line 14
    .line 15
    invoke-virtual {v0, v1}, Lcom/android/server/healthconnect/storage/TransactionManager;->runAsTransaction(Lcom/android/server/healthconnect/storage/TransactionManager$RunnableWithReturn;)Ljava/lang/Object;

    .line 16
    .line 17
    .line 18
    move-result-object p0

    .line 19
    check-cast p0, Ljava/util/Map;

    .line 20
    .line 21
    sget-object v0, Landroid/health/connect/datatypes/MedicalResource;->VALID_TYPES:Ljava/util/Set;

    .line 22
    .line 23
    invoke-interface {v0}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    .line 24
    .line 25
    .line 26
    move-result-object v0

    .line 27
    new-instance v1, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda73;

    .line 28
    .line 29
    const/4 v2, 0x1

    .line 30
    invoke-direct {v1, v2}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda73;-><init>(I)V

    .line 31
    .line 32
    .line 33
    iput-object p0, v1, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda73;->f$0:Ljava/lang/Object;

    .line 34
    .line 35
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 36
    .line 37
    .line 38
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    .line 39
    .line 40
    .line 41
    move-result-object p0

    .line 42
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    .line 43
    .line 44
    .line 45
    move-result-object v0

    .line 46
    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    .line 47
    .line 48
    .line 49
    move-result-object p0

    .line 50
    check-cast p0, Ljava/util/List;

    .line 51
    .line 52
    return-object p0
.end method

.method public final getRecordRetentionPeriodInDays(Landroid/os/UserHandle;)I
    .registers 5

    .line 1
    filled-new-array {p1}, [Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-static {v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->checkParamsNonNull([Ljava/lang/Object;)V

    .line 6
    .line 7
    .line 8
    invoke-static {}, Landroid/health/connect/aidl/IHealthConnectService$Stub;->getCallingUserHandle()Landroid/os/UserHandle;

    .line 9
    .line 10
    .line 11
    move-result-object v0

    .line 12
    invoke-virtual {p0, v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->enforceIsForegroundUser(Landroid/os/UserHandle;)V

    .line 13
    .line 14
    .line 15
    invoke-virtual {p0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->throwExceptionIfDataSyncInProgress()V

    .line 16
    .line 17
    .line 18
    :try_start_11
    iget-object v0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mContext:Landroid/content/Context;

    .line 19
    .line 20
    const-string v1, "android.permission.MANAGE_HEALTH_DATA"

    .line 21
    .line 22
    const/4 v2, 0x0

    .line 23
    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 24
    .line 25
    .line 26
    iget-object p0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mPreferencesManager:Lcom/android/server/healthconnect/common/preferences/PreferencesManager;

    .line 27
    .line 28
    iget-object p0, p0, Lcom/android/server/healthconnect/common/preferences/PreferencesManager;->mPreferenceHelper:Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;

    .line 29
    .line 30
    const-string v0, "auto_delete_duration_records_key"

    .line 31
    .line 32
    invoke-virtual {p0, v0}, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->getPreference(Ljava/lang/String;)Ljava/lang/String;

    .line 33
    .line 34
    .line 35
    move-result-object p0

    .line 36
    if-nez p0, :cond_27

    .line 37
    .line 38
    const/4 p0, 0x0

    .line 39
    return p0

    .line 40
    :cond_27
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 41
    .line 42
    .line 43
    move-result p0
    :try_end_2b
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_2b} :catch_2c

    .line 44
    return p0

    .line 45
    :catch_2c
    move-exception p0

    .line 46
    instance-of v0, p0, Ljava/lang/SecurityException;

    .line 47
    .line 48
    if-eqz v0, :cond_32

    .line 49
    .line 50
    throw p0

    .line 51
    :cond_32
    new-instance p0, Ljava/lang/StringBuilder;

    .line 52
    .line 53
    const-string v0, "Unable to get record retention period for "

    .line 54
    .line 55
    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 56
    .line 57
    .line 58
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 59
    .line 60
    .line 61
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 62
    .line 63
    .line 64
    move-result-object p0

    .line 65
    const-string p1, "HealthConnectService"

    .line 66
    .line 67
    invoke-static {p1, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 68
    .line 69
    .line 70
    new-instance p0, Ljava/lang/RuntimeException;

    .line 71
    .line 72
    invoke-direct {p0}, Ljava/lang/RuntimeException;-><init>()V

    .line 73
    .line 74
    .line 75
    throw p0
.end method

.method public final getScheduledExportPeriodInDays(Landroid/os/UserHandle;)I
    .registers 5

    .line 1
    filled-new-array {p1}, [Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-static {v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->checkParamsNonNull([Ljava/lang/Object;)V

    .line 6
    .line 7
    .line 8
    invoke-static {}, Landroid/health/connect/aidl/IHealthConnectService$Stub;->getCallingUserHandle()Landroid/os/UserHandle;

    .line 9
    .line 10
    .line 11
    move-result-object v0

    .line 12
    invoke-virtual {p0, v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->enforceIsForegroundUser(Landroid/os/UserHandle;)V

    .line 13
    .line 14
    .line 15
    invoke-virtual {p0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->throwExceptionIfDataSyncInProgress()V

    .line 16
    .line 17
    .line 18
    :try_start_11
    iget-object v0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mContext:Landroid/content/Context;

    .line 19
    .line 20
    const-string v1, "android.permission.MANAGE_HEALTH_DATA"

    .line 21
    .line 22
    const/4 v2, 0x0

    .line 23
    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 24
    .line 25
    .line 26
    iget-object p0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mExportImportSettingsStorage:Lcom/android/server/healthconnect/exportimport/ExportImportSettingsStorage;

    .line 27
    .line 28
    iget-object p0, p0, Lcom/android/server/healthconnect/exportimport/ExportImportSettingsStorage;->mPreferenceHelper:Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;

    .line 29
    .line 30
    const-string v0, "export_period_key"

    .line 31
    .line 32
    invoke-virtual {p0, v0}, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->getPreference(Ljava/lang/String;)Ljava/lang/String;

    .line 33
    .line 34
    .line 35
    move-result-object p0

    .line 36
    if-nez p0, :cond_27

    .line 37
    .line 38
    const/4 p0, 0x0

    .line 39
    return p0

    .line 40
    :cond_27
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 41
    .line 42
    .line 43
    move-result p0
    :try_end_2b
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_2b} :catch_2c

    .line 44
    return p0

    .line 45
    :catch_2c
    move-exception p0

    .line 46
    instance-of v0, p0, Ljava/lang/SecurityException;

    .line 47
    .line 48
    if-eqz v0, :cond_32

    .line 49
    .line 50
    throw p0

    .line 51
    :cond_32
    new-instance p0, Ljava/lang/StringBuilder;

    .line 52
    .line 53
    const-string v0, "Unable to get period between scheduled exports for "

    .line 54
    .line 55
    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 56
    .line 57
    .line 58
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 59
    .line 60
    .line 61
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 62
    .line 63
    .line 64
    move-result-object p0

    .line 65
    const-string p1, "HealthConnectService"

    .line 66
    .line 67
    invoke-static {p1, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 68
    .line 69
    .line 70
    new-instance p0, Ljava/lang/RuntimeException;

    .line 71
    .line 72
    invoke-direct {p0}, Ljava/lang/RuntimeException;-><init>()V

    .line 73
    .line 74
    .line 75
    throw p0
.end method

.method public final getScheduledExportStatus(Landroid/os/UserHandle;Landroid/health/connect/exportimport/IScheduledExportStatusCallback;)V
    .registers 8

    .line 1
    filled-new-array {p1, p2}, [Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    invoke-static {p1}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->checkParamsNonNull([Ljava/lang/Object;)V

    .line 6
    .line 7
    .line 8
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 9
    .line 10
    .line 11
    new-instance p1, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;

    .line 12
    .line 13
    const/4 v0, 0x6

    .line 14
    invoke-direct {p1, v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;-><init>(I)V

    .line 15
    .line 16
    .line 17
    iput-object p2, p1, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;->f$0:Ljava/lang/Object;

    .line 18
    .line 19
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 20
    .line 21
    .line 22
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    .line 23
    .line 24
    .line 25
    move-result v0

    .line 26
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    .line 27
    .line 28
    .line 29
    move-result v1

    .line 30
    invoke-static {}, Landroid/os/Binder;->getCallingUserHandle()Landroid/os/UserHandle;

    .line 31
    .line 32
    .line 33
    move-result-object v2

    .line 34
    new-instance v3, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda4;

    .line 35
    .line 36
    const/4 v4, 0x3

    .line 37
    invoke-direct {v3, v4}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda4;-><init>(I)V

    .line 38
    .line 39
    .line 40
    iput-object p0, v3, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda4;->f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

    .line 41
    .line 42
    iput-object v2, v3, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda4;->f$1:Landroid/os/UserHandle;

    .line 43
    .line 44
    iput v1, v3, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda4;->f$2:I

    .line 45
    .line 46
    iput v0, v3, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda4;->f$3:I

    .line 47
    .line 48
    iput-object p2, v3, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda4;->f$4:Ljava/lang/Object;

    .line 49
    .line 50
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 51
    .line 52
    .line 53
    invoke-virtual {p0, v3, p1}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->scheduleControllerTaskWithExceptionHandling(Lcom/android/server/healthconnect/HealthConnectServiceImpl$Task;Lcom/android/server/healthconnect/HealthConnectServiceImpl$ErrorCallback;)V

    .line 54
    .line 55
    .line 56
    return-void
.end method

.method public final getUnmaskingFunction(Ljava/lang/String;)Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda73;
    .registers 3

    .line 1
    new-instance p1, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda73;

    .line 2
    .line 3
    const/4 v0, 0x0

    .line 4
    invoke-direct {p1, v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda73;-><init>(I)V

    .line 5
    .line 6
    .line 7
    iput-object p0, p1, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda73;->f$0:Ljava/lang/Object;

    .line 8
    .line 9
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 10
    .line 11
    .line 12
    return-object p1
.end method

.method public final grantHealthPermission(Ljava/lang/String;Ljava/lang/String;Landroid/os/UserHandle;)V
    .registers 5

    .line 1
    filled-new-array {p1, p2, p3}, [Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-static {v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->checkParamsNonNull([Ljava/lang/Object;)V

    .line 6
    .line 7
    .line 8
    invoke-virtual {p0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->throwIllegalStateExceptionIfDataSyncInProgress()V

    .line 9
    .line 10
    .line 11
    iget-object p0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mPermissionHelper:Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;

    .line 12
    .line 13
    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;->grantHealthPermission(Ljava/lang/String;Ljava/lang/String;Landroid/os/UserHandle;)V

    .line 14
    .line 15
    .line 16
    return-void
.end method

.method public final insertDeviceRecords(Landroid/content/AttributionSource;Ljava/lang/String;Landroid/health/connect/aidl/RecordsParcel;Landroid/health/connect/aidl/IInsertRecordsResponseCallback;)V
    .registers 13

    .line 1
    filled-new-array {p1, p3, p4}, [Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-static {v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->checkParamsNonNull([Ljava/lang/Object;)V

    .line 6
    .line 7
    .line 8
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    .line 9
    .line 10
    .line 11
    move-result v5

    .line 12
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    .line 13
    .line 14
    .line 15
    move-result v0

    .line 16
    invoke-static {}, Landroid/os/Binder;->getCallingUserHandle()Landroid/os/UserHandle;

    .line 17
    .line 18
    .line 19
    move-result-object v1

    .line 20
    invoke-virtual {p1}, Landroid/content/AttributionSource;->getPackageName()Ljava/lang/String;

    .line 21
    .line 22
    .line 23
    move-result-object v2

    .line 24
    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 25
    .line 26
    .line 27
    new-instance v3, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;

    .line 28
    .line 29
    const/4 v4, 0x0

    .line 30
    invoke-direct {v3, v4, v4}, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;-><init>(IZ)V

    .line 31
    .line 32
    .line 33
    iget-object v6, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mStatsLog:Landroid/health/HealthFitnessStatsLog;

    .line 34
    .line 35
    iput-object v6, v3, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->mStatsLog:Landroid/health/HealthFitnessStatsLog;

    .line 36
    .line 37
    invoke-virtual {v3, v2}, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->setPackageName(Ljava/lang/String;)V

    .line 38
    .line 39
    .line 40
    invoke-static {p4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 41
    .line 42
    .line 43
    move v6, v4

    .line 44
    new-instance v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;

    .line 45
    .line 46
    const/4 v7, 0x7

    .line 47
    invoke-direct {v4, v7}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;-><init>(I)V

    .line 48
    .line 49
    .line 50
    iput-object p4, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;->f$0:Ljava/lang/Object;

    .line 51
    .line 52
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 53
    .line 54
    .line 55
    invoke-virtual {p0, v2}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->getUnmaskingFunction(Ljava/lang/String;)Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda73;

    .line 56
    .line 57
    .line 58
    move-object v7, v2

    .line 59
    new-instance v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda26;

    .line 60
    .line 61
    invoke-direct {v2, v6}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda26;-><init>(I)V

    .line 62
    .line 63
    .line 64
    iput-object p0, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda26;->f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

    .line 65
    .line 66
    iput-object v1, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda26;->f$1:Landroid/os/UserHandle;

    .line 67
    .line 68
    iput v5, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda26;->f$2:I

    .line 69
    .line 70
    iput-object p1, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda26;->f$3:Landroid/content/AttributionSource;

    .line 71
    .line 72
    iput-object p3, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda26;->f$4:Ljava/lang/Object;

    .line 73
    .line 74
    iput-object v3, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda26;->f$5:Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;

    .line 75
    .line 76
    iput-object v7, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda26;->f$6:Ljava/lang/String;

    .line 77
    .line 78
    iput v0, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda26;->f$7:I

    .line 79
    .line 80
    iput-object p2, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda26;->f$8:Ljava/lang/String;

    .line 81
    .line 82
    iput-object p4, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda26;->f$9:Ljava/lang/Object;

    .line 83
    .line 84
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 85
    .line 86
    .line 87
    const/4 v6, 0x0

    .line 88
    move-object v1, p0

    .line 89
    invoke-virtual/range {v1 .. v6}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->scheduleLoggingHealthDataApiErrors(Lcom/android/server/healthconnect/HealthConnectServiceImpl$Task;Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;Lcom/android/server/healthconnect/HealthConnectServiceImpl$ErrorCallback;IZ)V

    .line 90
    .line 91
    .line 92
    return-void
.end method

.method public final insertMinDataMigrationSdkExtensionVersion(Ljava/lang/String;ILandroid/health/connect/aidl/IMigrationCallback;)V
    .registers 9

    .line 1
    filled-new-array {p1, p3}, [Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-static {v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->checkParamsNonNull([Ljava/lang/Object;)V

    .line 6
    .line 7
    .line 8
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    .line 9
    .line 10
    .line 11
    move-result v0

    .line 12
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    .line 13
    .line 14
    .line 15
    move-result v1

    .line 16
    invoke-static {}, Landroid/os/Binder;->getCallingUserHandle()Landroid/os/UserHandle;

    .line 17
    .line 18
    .line 19
    move-result-object v2

    .line 20
    iget-object v3, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mThreadScheduler:Lcom/android/server/healthconnect/HealthConnectThreadScheduler;

    .line 21
    .line 22
    new-instance v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda80;

    .line 23
    .line 24
    invoke-direct {v4}, Ljava/lang/Object;-><init>()V

    .line 25
    .line 26
    .line 27
    iput-object p0, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda80;->f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

    .line 28
    .line 29
    iput-object v2, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda80;->f$1:Landroid/os/UserHandle;

    .line 30
    .line 31
    iput v1, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda80;->f$2:I

    .line 32
    .line 33
    iput v0, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda80;->f$3:I

    .line 34
    .line 35
    iput-object p1, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda80;->f$4:Ljava/lang/String;

    .line 36
    .line 37
    iput p2, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda80;->f$5:I

    .line 38
    .line 39
    iput-object p3, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda80;->f$6:Landroid/health/connect/aidl/IMigrationCallback;

    .line 40
    .line 41
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 42
    .line 43
    .line 44
    invoke-virtual {v3, v4}, Lcom/android/server/healthconnect/HealthConnectThreadScheduler;->scheduleInternalTask(Ljava/lang/Runnable;)V

    .line 45
    .line 46
    .line 47
    return-void
.end method

.method public final insertRecords(Landroid/content/AttributionSource;Landroid/health/connect/aidl/RecordsParcel;Landroid/health/connect/aidl/IInsertRecordsResponseCallback;)V
    .registers 11

    .line 1
    filled-new-array {p1, p2, p3}, [Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-static {v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->checkParamsNonNull([Ljava/lang/Object;)V

    .line 6
    .line 7
    .line 8
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    .line 9
    .line 10
    .line 11
    move-result v5

    .line 12
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    .line 13
    .line 14
    .line 15
    move-result v0

    .line 16
    invoke-static {}, Landroid/os/Binder;->getCallingUserHandle()Landroid/os/UserHandle;

    .line 17
    .line 18
    .line 19
    move-result-object v1

    .line 20
    new-instance v3, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;

    .line 21
    .line 22
    const/4 v2, 0x5

    .line 23
    const/4 v4, 0x0

    .line 24
    invoke-direct {v3, v2, v4}, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;-><init>(IZ)V

    .line 25
    .line 26
    .line 27
    iget-object v2, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mStatsLog:Landroid/health/HealthFitnessStatsLog;

    .line 28
    .line 29
    iput-object v2, v3, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->mStatsLog:Landroid/health/HealthFitnessStatsLog;

    .line 30
    .line 31
    invoke-virtual {p1}, Landroid/content/AttributionSource;->getPackageName()Ljava/lang/String;

    .line 32
    .line 33
    .line 34
    move-result-object v2

    .line 35
    invoke-virtual {v3, v2}, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->setPackageName(Ljava/lang/String;)V

    .line 36
    .line 37
    .line 38
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 39
    .line 40
    .line 41
    move v2, v4

    .line 42
    new-instance v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;

    .line 43
    .line 44
    const/4 v6, 0x7

    .line 45
    invoke-direct {v4, v6}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;-><init>(I)V

    .line 46
    .line 47
    .line 48
    iput-object p3, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;->f$0:Ljava/lang/Object;

    .line 49
    .line 50
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 51
    .line 52
    .line 53
    move v6, v2

    .line 54
    new-instance v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda36;

    .line 55
    .line 56
    invoke-direct {v2, v6}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda36;-><init>(I)V

    .line 57
    .line 58
    .line 59
    iput-object p0, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda36;->f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

    .line 60
    .line 61
    iput-object v1, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda36;->f$1:Landroid/os/UserHandle;

    .line 62
    .line 63
    iput v5, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda36;->f$2:I

    .line 64
    .line 65
    iput-object p1, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda36;->f$3:Landroid/content/AttributionSource;

    .line 66
    .line 67
    iput v0, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda36;->f$4:I

    .line 68
    .line 69
    iput-object p2, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda36;->f$5:Ljava/lang/Object;

    .line 70
    .line 71
    iput-object v3, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda36;->f$6:Ljava/lang/Object;

    .line 72
    .line 73
    iput-object p3, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda36;->f$7:Ljava/lang/Object;

    .line 74
    .line 75
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 76
    .line 77
    .line 78
    const/4 v6, 0x0

    .line 79
    move-object v1, p0

    .line 80
    invoke-virtual/range {v1 .. v6}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->scheduleLoggingHealthDataApiErrors(Lcom/android/server/healthconnect/HealthConnectServiceImpl$Task;Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;Lcom/android/server/healthconnect/HealthConnectServiceImpl$ErrorCallback;IZ)V

    .line 81
    .line 82
    .line 83
    return-void
.end method

.method public final isBackgroundPermissionFromSplit(Landroid/content/AttributionSource;)Z
    .registers 7

    .line 1
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 2
    .line 3
    const/16 v1, 0x24

    .line 4
    .line 5
    const/4 v2, 0x0

    .line 6
    if-lt v0, v1, :cond_37

    .line 7
    .line 8
    invoke-virtual {p1}, Landroid/content/AttributionSource;->getPackageName()Ljava/lang/String;

    .line 9
    .line 10
    .line 11
    move-result-object v0

    .line 12
    if-nez v0, :cond_e

    .line 13
    .line 14
    goto :goto_37

    .line 15
    :cond_e
    invoke-virtual {p1}, Landroid/content/AttributionSource;->getUid()I

    .line 16
    .line 17
    .line 18
    move-result p1

    .line 19
    invoke-static {p1}, Landroid/os/UserHandle;->getUserHandleForUid(I)Landroid/os/UserHandle;

    .line 20
    .line 21
    .line 22
    move-result-object p1

    .line 23
    iget-object v1, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mContext:Landroid/content/Context;

    .line 24
    .line 25
    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    .line 26
    .line 27
    .line 28
    move-result-object v1

    .line 29
    const-string v3, "android.permission.health.READ_HEALTH_DATA_IN_BACKGROUND"

    .line 30
    .line 31
    invoke-virtual {v1, v3, v0, p1}, Landroid/content/pm/PackageManager;->getPermissionFlags(Ljava/lang/String;Ljava/lang/String;Landroid/os/UserHandle;)I

    .line 32
    .line 33
    .line 34
    move-result v1

    .line 35
    const-wide/16 v3, 0x0

    .line 36
    .line 37
    :try_start_24
    invoke-static {v3, v4}, Landroid/content/pm/PackageManager$PackageInfoFlags;->of(J)Landroid/content/pm/PackageManager$PackageInfoFlags;

    .line 38
    .line 39
    .line 40
    move-result-object v3

    .line 41
    iget-object p0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mContext:Landroid/content/Context;

    .line 42
    .line 43
    invoke-static {v0, p1, v3, p0}, Lcom/android/server/healthconnect/permission/PackageInfoUtils;->getPackageInfoUnchecked(Ljava/lang/String;Landroid/os/UserHandle;Landroid/content/pm/PackageManager$PackageInfoFlags;Landroid/content/Context;)Landroid/content/pm/PackageInfo;

    .line 44
    .line 45
    .line 46
    move-result-object p0

    .line 47
    iget-object p0, p0, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    .line 48
    .line 49
    iget p0, p0, Landroid/content/pm/ApplicationInfo;->targetSdkVersion:I
    :try_end_32
    .catch Ljava/lang/Exception; {:try_start_24 .. :try_end_32} :catch_37

    .line 50
    .line 51
    invoke-static {v1, p0}, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;->isFromSplitPermission(II)Z

    .line 52
    .line 53
    .line 54
    move-result p0

    .line 55
    return p0

    .line 56
    :catch_37
    :cond_37
    :goto_37
    return v2
.end method

.method public final isMatchmakingPossible(Landroid/content/AttributionSource;Landroid/health/connect/MatchmakingRequest;Landroid/health/connect/aidl/IIsMatchmakingPossibleCallback;)V
    .registers 5

    .line 1
    filled-new-array {p1, p2, p3}, [Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-static {v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->checkParamsNonNull([Ljava/lang/Object;)V

    .line 6
    .line 7
    .line 8
    new-instance v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$1;

    .line 9
    .line 10
    invoke-direct {v0, p3}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$1;-><init>(Landroid/health/connect/aidl/IIsMatchmakingPossibleCallback;)V

    .line 11
    .line 12
    .line 13
    invoke-virtual {p0, p1, p2, v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->getMatchingDataSources(Landroid/content/AttributionSource;Landroid/health/connect/MatchmakingRequest;Landroid/health/connect/aidl/IGetMatchingDataSourcesCallback;)V

    .line 14
    .line 15
    .line 16
    return-void
.end method

.method public final isPermissionGranted(Ljava/lang/String;II)Z
    .registers 4

    .line 1
    iget-object p0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mContext:Landroid/content/Context;

    .line 2
    .line 3
    invoke-virtual {p0, p1, p3, p2}, Landroid/content/Context;->checkPermission(Ljava/lang/String;II)I

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    if-nez p0, :cond_a

    .line 8
    .line 9
    const/4 p0, 0x1

    .line 10
    return p0

    .line 11
    :cond_a
    const/4 p0, 0x0

    .line 12
    return p0
.end method

.method public final isTrackingEnabled(Ljava/util/List;)Ljava/util/Map;
    .registers 7

    .line 1
    filled-new-array {p1}, [Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-static {v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->checkParamsNonNull([Ljava/lang/Object;)V

    .line 6
    .line 7
    .line 8
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    .line 9
    .line 10
    .line 11
    move-result v0

    .line 12
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    .line 13
    .line 14
    .line 15
    move-result v1

    .line 16
    invoke-static {}, Landroid/os/Binder;->getCallingUserHandle()Landroid/os/UserHandle;

    .line 17
    .line 18
    .line 19
    move-result-object v2

    .line 20
    invoke-virtual {p0, v2}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->enforceIsForegroundUser(Landroid/os/UserHandle;)V

    .line 21
    .line 22
    .line 23
    iget-object v2, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mContext:Landroid/content/Context;

    .line 24
    .line 25
    const-string v3, "android.permission.MANAGE_HEALTH_DATA"

    .line 26
    .line 27
    const/4 v4, 0x0

    .line 28
    invoke-virtual {v2, v3, v1, v0, v4}, Landroid/content/Context;->enforcePermission(Ljava/lang/String;IILjava/lang/String;)V

    .line 29
    .line 30
    .line 31
    new-instance v0, Landroid/util/ArrayMap;

    .line 32
    .line 33
    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    .line 34
    .line 35
    .line 36
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 37
    .line 38
    .line 39
    move-result-object p1

    .line 40
    :goto_27
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 41
    .line 42
    .line 43
    move-result v1

    .line 44
    if-eqz v1, :cond_4d

    .line 45
    .line 46
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 47
    .line 48
    .line 49
    move-result-object v1

    .line 50
    check-cast v1, Ljava/lang/String;

    .line 51
    .line 52
    iget-object v2, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mPreferenceHelper:Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;

    .line 53
    .line 54
    invoke-virtual {v2, v1}, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->getPreference(Ljava/lang/String;)Ljava/lang/String;

    .line 55
    .line 56
    .line 57
    move-result-object v2

    .line 58
    if-nez v2, :cond_41

    .line 59
    .line 60
    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 61
    .line 62
    invoke-virtual {v0, v1, v2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 63
    .line 64
    .line 65
    goto :goto_27

    .line 66
    :cond_41
    invoke-static {v2}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    .line 67
    .line 68
    .line 69
    move-result v2

    .line 70
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 71
    .line 72
    .line 73
    move-result-object v2

    .line 74
    invoke-virtual {v0, v1, v2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 75
    .line 76
    .line 77
    goto :goto_27

    .line 78
    :cond_4d
    return-object v0
.end method

.method public final synthetic lambda$advertiseDeviceDataSources$60(Ljava/lang/String;Landroid/health/connect/device/DeviceDataAdvertisement;)Landroid/health/connect/device/DeviceDataAdvertisement;
    .registers 3

    .line 1
    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->getUnmaskingFunction(Ljava/lang/String;)Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda73;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    invoke-virtual {p2, p0}, Landroid/health/connect/device/DeviceDataAdvertisement;->toUnmasked(Ljava/util/function/Function;)Landroid/health/connect/device/DeviceDataAdvertisement;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    return-object p0
.end method

.method public final lambda$aggregateRecords$1(Landroid/os/UserHandle;ILandroid/content/AttributionSource;Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;Landroid/health/connect/aidl/AggregateDataRequestParcel;ZILandroid/health/connect/aidl/IAggregateRecordsResponseCallback;)V
    .registers 25

    move-object/from16 v0, p0

    move/from16 v1, p2

    move-object/from16 v2, p3

    move-object/from16 v3, p4

    move/from16 v4, p7

    .line 1
    invoke-virtual/range {p0 .. p1}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->enforceIsForegroundUser(Landroid/os/UserHandle;)V

    .line 2
    invoke-virtual {v0, v1, v2}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->verifyPackageNameFromUid(ILandroid/content/AttributionSource;)V

    .line 3
    invoke-virtual/range {p5 .. p5}, Landroid/health/connect/aidl/AggregateDataRequestParcel;->getAggregateIds()[I

    move-result-object v5

    array-length v5, v5

    .line 4
    iput v5, v3, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->mNumberOfRecords:I

    .line 5
    invoke-virtual {v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->throwExceptionIfDataSyncInProgress()V

    .line 6
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 7
    invoke-virtual/range {p5 .. p5}, Landroid/health/connect/aidl/AggregateDataRequestParcel;->getAggregateIds()[I

    move-result-object v6

    array-length v7, v6

    const/4 v8, 0x0

    move v9, v8

    :goto_26
    if-ge v9, v7, :cond_3e

    aget v10, v6, v9

    .line 8
    iget-object v11, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mAggregationTypeIdMapper:Landroid/health/connect/internal/datatypes/utils/AggregationTypeIdMapper;

    .line 9
    invoke-virtual {v11, v10}, Landroid/health/connect/internal/datatypes/utils/AggregationTypeIdMapper;->getAggregationTypeFor(I)Landroid/health/connect/datatypes/AggregationType;

    move-result-object v10

    .line 10
    invoke-virtual {v10}, Landroid/health/connect/datatypes/AggregationType;->getApplicableRecordTypeId()I

    move-result v10

    .line 11
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    .line 12
    invoke-interface {v5, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v9, v9, 0x1

    goto :goto_26

    .line 13
    :cond_3e
    invoke-virtual/range {p5 .. p5}, Landroid/health/connect/aidl/AggregateDataRequestParcel;->getStartTime()J

    move-result-wide v6

    if-nez p6, :cond_f0

    .line 14
    iget-object v9, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mAppOpsManagerLocal:Lcom/android/server/appop/AppOpsManagerLocal;

    invoke-interface {v9, v1}, Lcom/android/server/appop/AppOpsManagerLocal;->isUidInForeground(I)Z

    move-result v9

    .line 15
    invoke-virtual {v3, v9}, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->setCallerForegroundState(Z)V

    if-nez v9, :cond_7a

    .line 16
    iget-object v10, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mContext:Landroid/content/Context;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    .line 17
    invoke-virtual {v2}, Landroid/content/AttributionSource;->getPackageName()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, "must be in foreground to call aggregate method"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    .line 18
    const-string v12, "android.permission.health.READ_HEALTH_DATA_IN_BACKGROUND"

    invoke-virtual {v10, v12, v4, v1, v11}, Landroid/content/Context;->enforcePermission(Ljava/lang/String;IILjava/lang/String;)V

    .line 19
    invoke-virtual {v0, v2}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->isBackgroundPermissionFromSplit(Landroid/content/AttributionSource;)Z

    move-result v10

    if-nez v10, :cond_72

    goto :goto_7a

    .line 20
    :cond_72
    new-instance v0, Ljava/lang/SecurityException;

    const-string v1, "READ_HEALTH_DATA_IN_BACKGROUND is from split permission, must be explicitly requested and granted"

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_7a
    :goto_7a
    const/4 v10, 0x2

    .line 21
    invoke-virtual {v0, v1, v10, v9, v3}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->tryAcquireApiCallQuota(IIZLcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;)V

    .line 22
    iget-object v9, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mDataPermissionEnforcer:Lcom/android/server/healthconnect/permission/DataPermissionEnforcer;

    .line 23
    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 24
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v10

    move v11, v8

    :goto_88
    if-ge v11, v10, :cond_9c

    invoke-virtual {v5, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v12

    add-int/lit8 v11, v11, 0x1

    check-cast v12, Ljava/lang/Integer;

    invoke-virtual {v12}, Ljava/lang/Integer;->intValue()I

    move-result v12

    .line 25
    invoke-virtual {v9, v12, v2}, Lcom/android/server/healthconnect/permission/DataPermissionEnforcer;->enforceReadAccessAndGetEnforceSelfRead(ILandroid/content/AttributionSource;)Z

    move-result v12

    or-int/2addr v8, v12

    goto :goto_88

    .line 26
    :cond_9c
    const-string v9, "android.permission.health.READ_HEALTH_DATA_HISTORY"

    invoke-virtual {v0, v9, v1, v4}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->isPermissionGranted(Ljava/lang/String;II)Z

    move-result v1

    if-nez v1, :cond_b4

    .line 27
    iget-object v1, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mPermissionHelper:Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;

    .line 28
    invoke-virtual {v2}, Landroid/content/AttributionSource;->getPackageName()Ljava/lang/String;

    move-result-object v4

    move-object/from16 v6, p1

    .line 29
    invoke-virtual {v1, v4, v6}, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;->getHealthDataStartDateAccessOrThrow(Ljava/lang/String;Landroid/os/UserHandle;)Ljava/time/Instant;

    move-result-object v1

    .line 30
    invoke-virtual {v1}, Ljava/time/Instant;->toEpochMilli()J

    move-result-wide v6

    .line 31
    :cond_b4
    invoke-virtual/range {p5 .. p5}, Landroid/health/connect/aidl/AggregateDataRequestParcel;->getPackageFilters()Ljava/util/List;

    move-result-object v1

    .line 32
    invoke-virtual {v2}, Landroid/content/AttributionSource;->getPackageName()Ljava/lang/String;

    move-result-object v4

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "aggregationTypes: "

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 33
    invoke-virtual/range {p5 .. p5}, Landroid/health/connect/aidl/AggregateDataRequestParcel;->getAggregateIds()[I

    move-result-object v10

    invoke-static {v10}, Ljava/util/Arrays;->stream([I)Ljava/util/stream/IntStream;

    move-result-object v10

    iget-object v11, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mAggregationTypeIdMapper:Landroid/health/connect/internal/datatypes/utils/AggregationTypeIdMapper;

    .line 34
    invoke-static {v11}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v12, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda106;

    invoke-direct {v12}, Ljava/lang/Object;-><init>()V

    iput-object v11, v12, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda106;->f$0:Landroid/health/connect/internal/datatypes/utils/AggregationTypeIdMapper;

    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 35
    invoke-interface {v10, v12}, Ljava/util/stream/IntStream;->mapToObj(Ljava/util/function/IntFunction;)Ljava/util/stream/Stream;

    move-result-object v10

    .line 36
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object v11

    invoke-interface {v10, v11}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 37
    invoke-static {v1, v4, v8, v9}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->maybeEnforceOnlyCallingPackageDataRequested(Ljava/util/List;Ljava/lang/String;ZLjava/lang/String;)V

    :cond_f0
    move-wide v13, v6

    const/4 v1, 0x1

    xor-int/lit8 v15, p6, 0x1

    .line 38
    iget-object v10, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mFitnessRecordAggregateHelper:Lcom/android/server/healthconnect/fitness/aggregation/FitnessRecordAggregateHelper;

    .line 39
    invoke-virtual {v2}, Landroid/content/AttributionSource;->getPackageName()Ljava/lang/String;

    move-result-object v11

    move-object/from16 v12, p5

    .line 40
    invoke-virtual/range {v10 .. v15}, Lcom/android/server/healthconnect/fitness/aggregation/FitnessRecordAggregateHelper;->aggregateRecords(Ljava/lang/String;Landroid/health/connect/aidl/AggregateDataRequestParcel;JZ)Landroid/health/connect/aidl/AggregateDataResponseParcel;

    move-result-object v4

    .line 41
    invoke-virtual {v2}, Landroid/content/AttributionSource;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->getMaskingFunction(Ljava/lang/String;)Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda73;

    move-result-object v0

    .line 42
    invoke-virtual {v4, v0}, Landroid/health/connect/aidl/AggregateDataResponseParcel;->toMasked(Ljava/util/function/Function;)Landroid/health/connect/aidl/AggregateDataResponseParcel;

    move-result-object v0

    move-object/from16 v2, p8

    .line 43
    invoke-interface {v2, v0}, Landroid/health/connect/aidl/IAggregateRecordsResponseCallback;->onResult(Landroid/health/connect/aidl/AggregateDataResponseParcel;)V

    .line 44
    invoke-virtual {v3, v5}, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->setDataTypesFromRecordTypes(Ljava/util/List;)V

    .line 45
    iput v1, v3, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->mHealthDataServiceApiStatus:I

    return-void
.end method

.method public final lambda$createMedicalDataSource$40(Landroid/os/UserHandle;ILandroid/content/AttributionSource;ZLandroid/health/connect/CreateMedicalDataSourceRequest;Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;Ljava/lang/String;Landroid/health/connect/aidl/IMedicalDataSourceResponseCallback;)V
    .registers 15

    .line 1
    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->enforceIsForegroundUser(Landroid/os/UserHandle;)V

    .line 2
    .line 3
    .line 4
    invoke-virtual {p0, p2, p3}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->verifyPackageNameFromUid(ILandroid/content/AttributionSource;)V

    .line 5
    .line 6
    .line 7
    if-nez p4, :cond_82

    .line 8
    .line 9
    invoke-virtual {p5}, Landroid/health/connect/CreateMedicalDataSourceRequest;->getDataSize()J

    .line 10
    .line 11
    .line 12
    move-result-wide v0

    .line 13
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 14
    .line 15
    .line 16
    move-result-object p1

    .line 17
    invoke-static {p1}, Ljava/util/List;->of(Ljava/lang/Object;)Ljava/util/List;

    .line 18
    .line 19
    .line 20
    move-result-object p1

    .line 21
    invoke-virtual {p5}, Landroid/health/connect/CreateMedicalDataSourceRequest;->getDataSize()J

    .line 22
    .line 23
    .line 24
    move-result-wide v0

    .line 25
    invoke-virtual {p0, p1, v0, v1}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->enforceMemoryRateLimit(Ljava/util/List;J)V

    .line 26
    .line 27
    .line 28
    invoke-virtual {p0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->throwExceptionIfDataSyncInProgress()V

    .line 29
    .line 30
    .line 31
    iget-object p1, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mAppOpsManagerLocal:Lcom/android/server/appop/AppOpsManagerLocal;

    .line 32
    .line 33
    invoke-interface {p1, p2}, Lcom/android/server/appop/AppOpsManagerLocal;->isUidInForeground(I)Z

    .line 34
    .line 35
    .line 36
    move-result v2

    .line 37
    invoke-virtual {p5}, Landroid/health/connect/CreateMedicalDataSourceRequest;->getDataSize()J

    .line 38
    .line 39
    .line 40
    move-result-wide v4

    .line 41
    move-object v0, p0

    .line 42
    move v1, p2

    .line 43
    move-object v3, p6

    .line 44
    invoke-virtual/range {v0 .. v5}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->tryAcquireApiCallQuota(IZLcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;J)V

    .line 45
    .line 46
    .line 47
    iget-object p0, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mMedicalDataPermissionEnforcer:Lcom/android/server/healthconnect/permission/MedicalDataPermissionEnforcer;

    .line 48
    .line 49
    invoke-virtual {p0, p3}, Lcom/android/server/healthconnect/permission/MedicalDataPermissionEnforcer;->enforceWriteMedicalDataPermission(Landroid/content/AttributionSource;)V

    .line 50
    .line 51
    .line 52
    iget-object p0, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mMedicalDataSourceHelper:Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper;

    .line 53
    .line 54
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 55
    .line 56
    .line 57
    :try_start_38
    iget-object p1, p0, Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper;->mAppInfoHelper:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

    .line 58
    .line 59
    invoke-virtual {p1, p7}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->getOrInsertAppInfoId(Ljava/lang/String;)J

    .line 60
    .line 61
    .line 62
    move-result-wide p1

    .line 63
    iget-object p3, p0, Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 64
    .line 65
    new-instance p4, Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper$$ExternalSyntheticLambda2;

    .line 66
    .line 67
    invoke-direct {p4}, Ljava/lang/Object;-><init>()V

    .line 68
    .line 69
    .line 70
    iput-object p0, p4, Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper$$ExternalSyntheticLambda2;->f$0:Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper;

    .line 71
    .line 72
    iput-object p5, p4, Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper$$ExternalSyntheticLambda2;->f$1:Landroid/health/connect/CreateMedicalDataSourceRequest;

    .line 73
    .line 74
    iput-wide p1, p4, Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper$$ExternalSyntheticLambda2;->f$2:J

    .line 75
    .line 76
    iput-object p7, p4, Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper$$ExternalSyntheticLambda2;->f$3:Ljava/lang/String;

    .line 77
    .line 78
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 79
    .line 80
    .line 81
    invoke-virtual {p3, p4}, Lcom/android/server/healthconnect/storage/TransactionManager;->runAsTransaction(Lcom/android/server/healthconnect/storage/TransactionManager$RunnableWithReturn;)Ljava/lang/Object;

    .line 82
    .line 83
    .line 84
    move-result-object p0

    .line 85
    check-cast p0, Landroid/health/connect/datatypes/MedicalDataSource;
    :try_end_56
    .catch Landroid/database/sqlite/SQLiteConstraintException; {:try_start_38 .. :try_end_56} :catch_6b

    .line 86
    .line 87
    :try_start_56
    invoke-interface {p8, p0}, Landroid/health/connect/aidl/IMedicalDataSourceResponseCallback;->onResult(Landroid/health/connect/datatypes/MedicalDataSource;)V

    .line 88
    .line 89
    .line 90
    const/4 p0, 0x1

    .line 91
    iput p0, v3, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->mHealthDataServiceApiStatus:I
    :try_end_5c
    .catch Landroid/os/RemoteException; {:try_start_56 .. :try_end_5c} :catch_5d

    .line 92
    .line 93
    return-void

    .line 94
    :catch_5d
    move-exception v0

    .line 95
    move-object p0, v0

    .line 96
    const-string p1, "HealthConnectService"

    .line 97
    .line 98
    const-string p2, "Remote call failed when returning MedicalDataSource response"

    .line 99
    .line 100
    invoke-static {p1, p2, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 101
    .line 102
    .line 103
    const/4 p0, 0x2

    .line 104
    invoke-virtual {v3, p0}, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->setHealthDataServiceApiStatusError(I)V

    .line 105
    .line 106
    .line 107
    return-void

    .line 108
    :catch_6b
    move-exception v0

    .line 109
    move-object p0, v0

    .line 110
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteConstraintException;->getMessage()Ljava/lang/String;

    .line 111
    .line 112
    .line 113
    move-result-object p1

    .line 114
    if-eqz p1, :cond_81

    .line 115
    .line 116
    const-string p2, "display_name"

    .line 117
    .line 118
    invoke-virtual {p1, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    .line 119
    .line 120
    .line 121
    move-result p1

    .line 122
    if-eqz p1, :cond_81

    .line 123
    .line 124
    const-string p0, "display name should be unique per calling app"

    .line 125
    .line 126
    invoke-static {p0}, Lcom/android/server/healthconnect/proto/Kind$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    .line 127
    .line 128
    .line 129
    return-void

    .line 130
    :cond_81
    throw p0

    .line 131
    :cond_82
    new-instance p0, Ljava/lang/SecurityException;

    .line 132
    .line 133
    const-string p1, "Apps with android.permission.MANAGE_HEALTH_DATA permission are not allowed to insert data"

    .line 134
    .line 135
    invoke-direct {p0, p1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    .line 136
    .line 137
    .line 138
    throw p0
.end method

.method public final lambda$deleteMedicalDataSourceWithData$43(Ljava/lang/String;Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;Landroid/os/UserHandle;ILandroid/content/AttributionSource;ZLcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;Landroid/health/connect/aidl/IEmptyResponseCallback;)V
    .registers 11

    .line 1
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    const/4 v1, 0x3

    .line 10
    if-eqz v0, :cond_16

    .line 11
    .line 12
    new-instance p0, Ljava/lang/IllegalArgumentException;

    .line 13
    .line 14
    const-string p1, "Empty datasource id"

    .line 15
    .line 16
    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 17
    .line 18
    .line 19
    invoke-static {p2, p0, v1}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->tryAndThrowException(Lcom/android/server/healthconnect/HealthConnectServiceImpl$ErrorCallback;Ljava/lang/Exception;I)V

    .line 20
    .line 21
    .line 22
    return-void

    .line 23
    :cond_16
    invoke-static {p1}, Ljava/util/Set;->of(Ljava/lang/Object;)Ljava/util/Set;

    .line 24
    .line 25
    .line 26
    move-result-object p2

    .line 27
    invoke-static {p2}, Landroid/health/connect/datatypes/MedicalDataSource;->validateMedicalDataSourceIds(Ljava/util/Set;)Ljava/util/Set;

    .line 28
    .line 29
    .line 30
    invoke-static {p1}, Ljava/util/UUID;->fromString(Ljava/lang/String;)Ljava/util/UUID;

    .line 31
    .line 32
    .line 33
    move-result-object p1

    .line 34
    invoke-virtual {p0, p3}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->enforceIsForegroundUser(Landroid/os/UserHandle;)V

    .line 35
    .line 36
    .line 37
    invoke-virtual {p0, p4, p5}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->verifyPackageNameFromUid(ILandroid/content/AttributionSource;)V

    .line 38
    .line 39
    .line 40
    invoke-virtual {p0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->throwExceptionIfDataSyncInProgress()V

    .line 41
    .line 42
    .line 43
    if-eqz p6, :cond_33

    .line 44
    .line 45
    iget-object p0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mMedicalDataSourceHelper:Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper;

    .line 46
    .line 47
    const/4 p2, 0x0

    .line 48
    invoke-virtual {p0, p1, p2}, Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper;->deleteMedicalDataSource(Ljava/util/UUID;Ljava/lang/String;)V

    .line 49
    .line 50
    .line 51
    goto :goto_53

    .line 52
    :cond_33
    iget-object p2, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mAppOpsManagerLocal:Lcom/android/server/appop/AppOpsManagerLocal;

    .line 53
    .line 54
    invoke-interface {p2, p4}, Lcom/android/server/appop/AppOpsManagerLocal;->isUidInForeground(I)Z

    .line 55
    .line 56
    .line 57
    move-result p2

    .line 58
    invoke-virtual {p7, p2}, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->setCallerForegroundState(Z)V

    .line 59
    .line 60
    .line 61
    invoke-virtual {p0, p4, v1, p2, p7}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->tryAcquireApiCallQuota(IIZLcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;)V

    .line 62
    .line 63
    .line 64
    iget-object p2, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mMedicalDataPermissionEnforcer:Lcom/android/server/healthconnect/permission/MedicalDataPermissionEnforcer;

    .line 65
    .line 66
    invoke-virtual {p2, p5}, Lcom/android/server/healthconnect/permission/MedicalDataPermissionEnforcer;->enforceWriteMedicalDataPermission(Landroid/content/AttributionSource;)V

    .line 67
    .line 68
    .line 69
    iget-object p0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mMedicalDataSourceHelper:Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper;

    .line 70
    .line 71
    invoke-virtual {p5}, Landroid/content/AttributionSource;->getPackageName()Ljava/lang/String;

    .line 72
    .line 73
    .line 74
    move-result-object p2

    .line 75
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 76
    .line 77
    .line 78
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 79
    .line 80
    .line 81
    invoke-virtual {p0, p1, p2}, Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper;->deleteMedicalDataSource(Ljava/util/UUID;Ljava/lang/String;)V

    .line 82
    .line 83
    .line 84
    :goto_53
    invoke-static {p8, p7}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->tryAndReturnResult(Landroid/health/connect/aidl/IEmptyResponseCallback;Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;)V

    .line 85
    .line 86
    .line 87
    return-void
.end method

.method public final lambda$getChangeLogToken$7(Landroid/os/UserHandle;ILandroid/content/AttributionSource;Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;Landroid/health/connect/changelog/ChangeLogTokenRequest;Landroid/health/connect/aidl/IGetChangeLogTokenCallback;)V
    .registers 9

    .line 1
    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->enforceIsForegroundUser(Landroid/os/UserHandle;)V

    .line 2
    .line 3
    .line 4
    invoke-virtual {p0, p2, p3}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->verifyPackageNameFromUid(ILandroid/content/AttributionSource;)V

    .line 5
    .line 6
    .line 7
    iget-object p1, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mAppOpsManagerLocal:Lcom/android/server/appop/AppOpsManagerLocal;

    .line 8
    .line 9
    invoke-interface {p1, p2}, Lcom/android/server/appop/AppOpsManagerLocal;->isUidInForeground(I)Z

    .line 10
    .line 11
    .line 12
    move-result p1

    .line 13
    const/4 v0, 0x2

    .line 14
    invoke-virtual {p0, p2, v0, p1, p4}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->tryAcquireApiCallQuota(IIZLcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;)V

    .line 15
    .line 16
    .line 17
    invoke-virtual {p0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->throwExceptionIfDataSyncInProgress()V

    .line 18
    .line 19
    .line 20
    invoke-static {}, Lcom/android/healthfitness/flags/AconfigFlagHelper;->isPhrChangeLogsEnabled()Z

    .line 21
    .line 22
    .line 23
    move-result p1

    .line 24
    if-eqz p1, :cond_3f

    .line 25
    .line 26
    invoke-virtual {p5}, Landroid/health/connect/changelog/ChangeLogTokenRequest;->getRecordTypeIds()Ljava/util/Set;

    .line 27
    .line 28
    .line 29
    move-result-object p1

    .line 30
    invoke-interface {p1}, Ljava/util/Set;->isEmpty()Z

    .line 31
    .line 32
    .line 33
    move-result p1

    .line 34
    invoke-virtual {p5}, Landroid/health/connect/changelog/ChangeLogTokenRequest;->getMedicalResourceTypes()Ljava/util/Set;

    .line 35
    .line 36
    .line 37
    move-result-object p2

    .line 38
    invoke-interface {p2}, Ljava/util/Set;->isEmpty()Z

    .line 39
    .line 40
    .line 41
    move-result p2

    .line 42
    if-eqz p1, :cond_34

    .line 43
    .line 44
    if-nez p2, :cond_2e

    .line 45
    .line 46
    goto :goto_34

    .line 47
    :cond_2e
    const-string p0, "At least one Record type or Medical Resource type must be set"

    .line 48
    .line 49
    invoke-static {p0}, Lcom/android/server/healthconnect/proto/Kind$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    .line 50
    .line 51
    .line 52
    return-void

    .line 53
    :cond_34
    :goto_34
    if-nez p1, :cond_49

    .line 54
    .line 55
    if-eqz p2, :cond_39

    .line 56
    .line 57
    goto :goto_49

    .line 58
    :cond_39
    const-string p0, "Record types and Medical Resource types can\'t both be set"

    .line 59
    .line 60
    invoke-static {p0}, Lcom/android/server/healthconnect/proto/Kind$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    .line 61
    .line 62
    .line 63
    return-void

    .line 64
    :cond_3f
    invoke-virtual {p5}, Landroid/health/connect/changelog/ChangeLogTokenRequest;->getRecordTypeIds()Ljava/util/Set;

    .line 65
    .line 66
    .line 67
    move-result-object p1

    .line 68
    invoke-interface {p1}, Ljava/util/Set;->isEmpty()Z

    .line 69
    .line 70
    .line 71
    move-result p1

    .line 72
    if-nez p1, :cond_ac

    .line 73
    .line 74
    :cond_49
    :goto_49
    iget-object p1, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mDataPermissionEnforcer:Lcom/android/server/healthconnect/permission/DataPermissionEnforcer;

    .line 75
    .line 76
    invoke-virtual {p5}, Landroid/health/connect/changelog/ChangeLogTokenRequest;->getRecordTypeIds()Ljava/util/Set;

    .line 77
    .line 78
    .line 79
    move-result-object p2

    .line 80
    invoke-virtual {p1, p2, p3}, Lcom/android/server/healthconnect/permission/DataPermissionEnforcer;->enforceRecordIdsReadPermissions(Ljava/util/Collection;Landroid/content/AttributionSource;)V

    .line 81
    .line 82
    .line 83
    invoke-static {}, Lcom/android/healthfitness/flags/AconfigFlagHelper;->isPhrChangeLogsEnabled()Z

    .line 84
    .line 85
    .line 86
    move-result p1

    .line 87
    if-eqz p1, :cond_70

    .line 88
    .line 89
    iget-object p1, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mMedicalDataPermissionEnforcer:Lcom/android/server/healthconnect/permission/MedicalDataPermissionEnforcer;

    .line 90
    .line 91
    invoke-virtual {p5}, Landroid/health/connect/changelog/ChangeLogTokenRequest;->getMedicalResourceTypes()Ljava/util/Set;

    .line 92
    .line 93
    .line 94
    move-result-object p2

    .line 95
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 96
    .line 97
    .line 98
    new-instance v0, Lcom/android/server/healthconnect/permission/MedicalDataPermissionEnforcer$$ExternalSyntheticLambda0;

    .line 99
    .line 100
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 101
    .line 102
    .line 103
    iput-object p1, v0, Lcom/android/server/healthconnect/permission/MedicalDataPermissionEnforcer$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/healthconnect/permission/MedicalDataPermissionEnforcer;

    .line 104
    .line 105
    iput-object p3, v0, Lcom/android/server/healthconnect/permission/MedicalDataPermissionEnforcer$$ExternalSyntheticLambda0;->f$1:Landroid/content/AttributionSource;

    .line 106
    .line 107
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 108
    .line 109
    .line 110
    invoke-interface {p2, v0}, Ljava/util/Collection;->forEach(Ljava/util/function/Consumer;)V

    .line 111
    .line 112
    .line 113
    :cond_70
    new-instance p1, Landroid/health/connect/changelog/ChangeLogTokenResponse;

    .line 114
    .line 115
    iget-object p2, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mChangeLogsRequestHelper:Lcom/android/server/healthconnect/common/changelog/ChangeLogsRequestHelper;

    .line 116
    .line 117
    iget-object p0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mChangeLogsHelper:Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper;

    .line 118
    .line 119
    invoke-virtual {p0}, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper;->getLatestRowId()J

    .line 120
    .line 121
    .line 122
    move-result-wide v0

    .line 123
    invoke-virtual {p3}, Landroid/content/AttributionSource;->getPackageName()Ljava/lang/String;

    .line 124
    .line 125
    .line 126
    move-result-object p0

    .line 127
    invoke-virtual {p2, v0, v1, p0, p5}, Lcom/android/server/healthconnect/common/changelog/ChangeLogsRequestHelper;->getToken(JLjava/lang/String;Landroid/health/connect/changelog/ChangeLogTokenRequest;)Ljava/lang/String;

    .line 128
    .line 129
    .line 130
    move-result-object p0

    .line 131
    invoke-direct {p1, p0}, Landroid/health/connect/changelog/ChangeLogTokenResponse;-><init>(Ljava/lang/String;)V

    .line 132
    .line 133
    .line 134
    invoke-interface {p6, p1}, Landroid/health/connect/aidl/IGetChangeLogTokenCallback;->onResult(Landroid/health/connect/changelog/ChangeLogTokenResponse;)V

    .line 135
    .line 136
    .line 137
    const/4 p0, 0x1

    .line 138
    iput p0, p4, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->mHealthDataServiceApiStatus:I

    .line 139
    .line 140
    invoke-virtual {p5}, Landroid/health/connect/changelog/ChangeLogTokenRequest;->getRecordTypeIds()Ljava/util/Set;

    .line 141
    .line 142
    .line 143
    move-result-object p0

    .line 144
    invoke-interface {p0}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    .line 145
    .line 146
    .line 147
    move-result-object p0

    .line 148
    invoke-interface {p0}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    .line 149
    .line 150
    .line 151
    move-result-object p0

    .line 152
    invoke-virtual {p4, p0}, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->setDataTypesFromRecordTypes(Ljava/util/List;)V

    .line 153
    .line 154
    .line 155
    invoke-static {}, Lcom/android/healthfitness/flags/AconfigFlagHelper;->isPhrChangeLogsEnabled()Z

    .line 156
    .line 157
    .line 158
    move-result p0

    .line 159
    if-eqz p0, :cond_ab

    .line 160
    .line 161
    invoke-virtual {p5}, Landroid/health/connect/changelog/ChangeLogTokenRequest;->getMedicalResourceTypes()Ljava/util/Set;

    .line 162
    .line 163
    .line 164
    move-result-object p0

    .line 165
    new-instance p1, Ljava/util/HashSet;

    .line 166
    .line 167
    invoke-direct {p1, p0}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 168
    .line 169
    .line 170
    iput-object p1, p4, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->mMedicalResourceTypes:Ljava/util/Set;

    .line 171
    .line 172
    :cond_ab
    return-void

    .line 173
    :cond_ac
    const-string p0, "Requested record types must not be empty."

    .line 174
    .line 175
    invoke-static {p0}, Lcom/android/server/healthconnect/proto/Kind$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    .line 176
    .line 177
    .line 178
    return-void
.end method

.method public final lambda$getChangeLogs$11(Landroid/os/UserHandle;ILandroid/content/AttributionSource;Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;ILjava/lang/String;Landroid/health/connect/changelog/ChangeLogsRequest;Landroid/health/connect/aidl/IChangeLogsResponseCallback;)V
    .registers 26

    move-object/from16 v0, p0

    move/from16 v1, p2

    move-object/from16 v2, p3

    move-object/from16 v3, p4

    move/from16 v4, p5

    move-object/from16 v6, p6

    .line 1
    invoke-virtual/range {p0 .. p1}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->enforceIsForegroundUser(Landroid/os/UserHandle;)V

    .line 2
    invoke-virtual {v0, v1, v2}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->verifyPackageNameFromUid(ILandroid/content/AttributionSource;)V

    .line 3
    invoke-virtual {v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->throwExceptionIfDataSyncInProgress()V

    .line 4
    iget-object v5, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mAppOpsManagerLocal:Lcom/android/server/appop/AppOpsManagerLocal;

    invoke-interface {v5, v1}, Lcom/android/server/appop/AppOpsManagerLocal;->isUidInForeground(I)Z

    move-result v12

    .line 5
    invoke-virtual {v3, v12}, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->setCallerForegroundState(Z)V

    if-nez v12, :cond_3c

    .line 6
    iget-object v5, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mContext:Landroid/content/Context;

    const-string v7, "must be in foreground to call getChangeLogs method"

    invoke-virtual {v6, v7}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v8, "android.permission.health.READ_HEALTH_DATA_IN_BACKGROUND"

    invoke-virtual {v5, v8, v4, v1, v7}, Landroid/content/Context;->enforcePermission(Ljava/lang/String;IILjava/lang/String;)V

    .line 7
    invoke-virtual {v0, v2}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->isBackgroundPermissionFromSplit(Landroid/content/AttributionSource;)Z

    move-result v5

    if-nez v5, :cond_34

    goto :goto_3c

    .line 8
    :cond_34
    new-instance v0, Ljava/lang/SecurityException;

    const-string v1, "READ_HEALTH_DATA_IN_BACKGROUND is from split permission, must be explicitly requested and granted"

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_3c
    :goto_3c
    const/4 v14, 0x2

    .line 9
    invoke-virtual {v0, v1, v14, v12, v3}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->tryAcquireApiCallQuota(IIZLcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;)V

    .line 10
    iget-object v5, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mChangeLogsRequestHelper:Lcom/android/server/healthconnect/common/changelog/ChangeLogsRequestHelper;

    .line 11
    invoke-virtual/range {p7 .. p7}, Landroid/health/connect/changelog/ChangeLogsRequest;->getToken()Ljava/lang/String;

    move-result-object v7

    .line 12
    invoke-virtual {v5, v6, v7}, Lcom/android/server/healthconnect/common/changelog/ChangeLogsRequestHelper;->getRequest(Ljava/lang/String;Ljava/lang/String;)Lcom/android/server/healthconnect/common/changelog/ChangeLogsRequestHelper$TokenRequest;

    move-result-object v5

    .line 13
    invoke-static {}, Lcom/android/healthfitness/flags/AconfigFlagHelper;->isPhrChangeLogsEnabled()Z

    move-result v7

    .line 14
    iget-object v8, v5, Lcom/android/server/healthconnect/common/changelog/ChangeLogsRequestHelper$TokenRequest;->mRecordTypes:Ljava/util/List;

    if-eqz v7, :cond_72

    .line 15
    invoke-interface {v8}, Ljava/util/List;->isEmpty()Z

    move-result v7

    .line 16
    iget-object v8, v5, Lcom/android/server/healthconnect/common/changelog/ChangeLogsRequestHelper$TokenRequest;->mMedicalResourceTypes:Ljava/util/List;

    .line 17
    invoke-interface {v8}, Ljava/util/List;->isEmpty()Z

    move-result v8

    if-eqz v7, :cond_67

    if-nez v8, :cond_61

    goto :goto_67

    .line 18
    :cond_61
    const-string v0, "At least one Record type or Medical Resource type must be set"

    invoke-static {v0}, Lcom/android/server/healthconnect/proto/Kind$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void

    :cond_67
    :goto_67
    if-nez v7, :cond_78

    if-eqz v8, :cond_6c

    goto :goto_78

    .line 19
    :cond_6c
    const-string v0, "Record types and Medical Resource types can\'t both be set"

    invoke-static {v0}, Lcom/android/server/healthconnect/proto/Kind$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void

    .line 20
    :cond_72
    invoke-interface {v8}, Ljava/util/List;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_1d5

    .line 21
    :cond_78
    :goto_78
    iget-object v7, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mDataPermissionEnforcer:Lcom/android/server/healthconnect/permission/DataPermissionEnforcer;

    .line 22
    iget-object v8, v5, Lcom/android/server/healthconnect/common/changelog/ChangeLogsRequestHelper$TokenRequest;->mRecordTypes:Ljava/util/List;

    .line 23
    invoke-virtual {v7, v8, v2}, Lcom/android/server/healthconnect/permission/DataPermissionEnforcer;->enforceRecordIdsReadPermissions(Ljava/util/Collection;Landroid/content/AttributionSource;)V

    .line 24
    invoke-static {}, Lcom/android/healthfitness/flags/AconfigFlagHelper;->isPhrChangeLogsEnabled()Z

    move-result v7

    if-eqz v7, :cond_9b

    .line 25
    iget-object v7, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mMedicalDataPermissionEnforcer:Lcom/android/server/healthconnect/permission/MedicalDataPermissionEnforcer;

    .line 26
    iget-object v8, v5, Lcom/android/server/healthconnect/common/changelog/ChangeLogsRequestHelper$TokenRequest;->mMedicalResourceTypes:Ljava/util/List;

    .line 27
    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 28
    new-instance v9, Lcom/android/server/healthconnect/permission/MedicalDataPermissionEnforcer$$ExternalSyntheticLambda0;

    invoke-direct {v9}, Ljava/lang/Object;-><init>()V

    iput-object v7, v9, Lcom/android/server/healthconnect/permission/MedicalDataPermissionEnforcer$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/healthconnect/permission/MedicalDataPermissionEnforcer;

    iput-object v2, v9, Lcom/android/server/healthconnect/permission/MedicalDataPermissionEnforcer$$ExternalSyntheticLambda0;->f$1:Landroid/content/AttributionSource;

    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    invoke-interface {v8, v9}, Ljava/util/Collection;->forEach(Ljava/util/function/Consumer;)V

    .line 29
    :cond_9b
    iget-object v7, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mChangeLogsHelper:Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper;

    iget-object v8, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mAppInfoHelper:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

    iget-object v9, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mChangeLogsRequestHelper:Lcom/android/server/healthconnect/common/changelog/ChangeLogsRequestHelper;

    move-object/from16 v10, p7

    .line 30
    invoke-virtual {v7, v8, v5, v10, v9}, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper;->getChangeLogs(Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;Lcom/android/server/healthconnect/common/changelog/ChangeLogsRequestHelper$TokenRequest;Landroid/health/connect/changelog/ChangeLogsRequest;Lcom/android/server/healthconnect/common/changelog/ChangeLogsRequestHelper;)Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsResponse;

    move-result-object v15

    .line 31
    sget-object v16, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    .line 32
    iget-object v7, v15, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsResponse;->mRecordTypeToUpsertedUuids:Ljava/util/Map;

    .line 33
    invoke-interface {v7}, Ljava/util/Map;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_121

    .line 34
    const-string v5, "android.permission.health.READ_HEALTH_DATA_HISTORY"

    invoke-virtual {v0, v5, v1, v4}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->isPermissionGranted(Ljava/lang/String;II)Z

    move-result v1

    if-eqz v1, :cond_bd

    const-wide/16 v4, -0x1

    :goto_bb
    move-wide v10, v4

    goto :goto_ca

    .line 35
    :cond_bd
    iget-object v1, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mPermissionHelper:Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;

    move-object/from16 v4, p1

    .line 36
    invoke-virtual {v1, v6, v4}, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;->getHealthDataStartDateAccessOrThrow(Ljava/lang/String;Landroid/os/UserHandle;)Ljava/time/Instant;

    move-result-object v1

    .line 37
    invoke-virtual {v1}, Ljava/time/Instant;->toEpochMilli()J

    move-result-wide v4

    goto :goto_bb

    .line 38
    :goto_ca
    iget-object v1, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mDataPermissionEnforcer:Lcom/android/server/healthconnect/permission/DataPermissionEnforcer;

    .line 39
    invoke-interface {v7}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v4

    .line 40
    invoke-virtual {v1, v4, v2}, Lcom/android/server/healthconnect/permission/DataPermissionEnforcer;->collectGrantedExtraReadPermissions(Ljava/util/Set;Landroid/content/AttributionSource;)Ljava/util/Set;

    move-result-object v8

    .line 41
    invoke-interface {v7}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    move-result-object v1

    iget-object v4, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mInternalHealthConnectMappings:Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;

    .line 42
    invoke-static {v4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v5, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda73;

    const/4 v9, 0x3

    invoke-direct {v5, v9}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda73;-><init>(I)V

    iput-object v4, v5, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda73;->f$0:Ljava/lang/Object;

    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    invoke-interface {v1, v5}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v1

    new-instance v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda40;

    const/16 v5, 0x8

    invoke-direct {v4, v5}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda40;-><init>(I)V

    .line 43
    invoke-interface {v1, v4}, Ljava/util/stream/Stream;->flatMap(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v1

    new-instance v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda91;

    const/4 v5, 0x0

    invoke-direct {v4, v5}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda91;-><init>(I)V

    iput-object v0, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda91;->f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

    iput-object v2, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda91;->f$1:Landroid/content/AttributionSource;

    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 44
    invoke-interface {v1, v4}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v1

    .line 45
    invoke-static {}, Ljava/util/stream/Collectors;->toSet()Ljava/util/stream/Collector;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v1

    move-object v9, v1

    check-cast v9, Ljava/util/Set;

    .line 46
    iget-object v4, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mFitnessRecordReadHelper:Lcom/android/server/healthconnect/fitness/FitnessRecordReadHelper;

    iget-object v5, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    const/4 v13, 0x1

    .line 47
    invoke-virtual/range {v4 .. v13}, Lcom/android/server/healthconnect/fitness/FitnessRecordReadHelper;->readRecords(Lcom/android/server/healthconnect/storage/TransactionManager;Ljava/lang/String;Ljava/util/Map;Ljava/util/Set;Ljava/util/Set;JZZ)Ljava/util/List;

    move-result-object v1

    goto :goto_123

    :cond_121
    move-object/from16 v1, v16

    .line 48
    :goto_123
    iget-object v2, v15, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsResponse;->mDeletedLogs:Ljava/util/List;

    .line 49
    iget-object v4, v15, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsResponse;->mUpsertedMedicalResourceIds:Ljava/util/List;

    .line 50
    invoke-static {}, Lcom/android/healthfitness/flags/AconfigFlagHelper;->isPhrChangeLogsEnabled()Z

    move-result v5

    if-eqz v5, :cond_13c

    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_13c

    .line 51
    iget-object v5, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mMedicalResourceHelper:Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;

    const/4 v7, 0x0

    .line 52
    invoke-virtual {v5, v4, v7}, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->readMedicalResourcesByIds(Ljava/util/List;Ljava/lang/Long;)Ljava/util/List;

    move-result-object v4

    move-object v7, v4

    goto :goto_13e

    :cond_13c
    move-object/from16 v7, v16

    .line 53
    :goto_13e
    invoke-static {}, Lcom/android/healthfitness/flags/AconfigFlagHelper;->isPhrChangeLogsEnabled()Z

    move-result v4

    if-eqz v4, :cond_148

    .line 54
    iget-object v4, v15, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsResponse;->mDeletedMedicalResources:Ljava/util/List;

    move-object v8, v4

    goto :goto_14a

    :cond_148
    move-object/from16 v8, v16

    .line 55
    :goto_14a
    invoke-interface {v1}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v4

    new-instance v5, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda2;

    invoke-direct {v5, v14}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda2;-><init>(I)V

    iput-object v0, v5, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda2;->f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

    iput-object v6, v5, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda2;->f$1:Ljava/lang/String;

    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 56
    invoke-interface {v4, v5}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda40;

    const/16 v5, 0x9

    invoke-direct {v4, v5}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda40;-><init>(I)V

    .line 57
    invoke-interface {v0, v4}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v0

    .line 58
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Ljava/util/List;

    .line 59
    new-instance v4, Landroid/health/connect/changelog/ChangeLogsResponse;

    .line 60
    iget-object v9, v15, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsResponse;->mNextPageToken:Ljava/lang/String;

    .line 61
    iget-boolean v10, v15, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsResponse;->mHasMorePages:Z

    move-object v6, v2

    .line 62
    invoke-direct/range {v4 .. v10}, Landroid/health/connect/changelog/ChangeLogsResponse;-><init>(Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/lang/String;Z)V

    move-object/from16 v0, p8

    .line 63
    invoke-interface {v0, v4}, Landroid/health/connect/aidl/IChangeLogsResponseCallback;->onResult(Landroid/health/connect/changelog/ChangeLogsResponse;)V

    .line 64
    invoke-static {}, Lcom/android/healthfitness/flags/AconfigFlagHelper;->isPhrChangeLogsEnabled()Z

    move-result v0

    if-eqz v0, :cond_19d

    .line 65
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v0

    .line 66
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v2

    add-int/2addr v2, v0

    .line 67
    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v0

    add-int/2addr v0, v2

    .line 68
    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v2

    :goto_19b
    add-int/2addr v2, v0

    goto :goto_1a6

    .line 69
    :cond_19d
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v0

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v2

    goto :goto_19b

    :goto_1a6
    const/4 v0, 0x1

    .line 70
    iput v0, v3, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->mHealthDataServiceApiStatus:I

    .line 71
    iput v2, v3, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->mNumberOfRecords:I

    .line 72
    invoke-virtual {v3, v1}, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->setDataTypesFromRecordInternals(Ljava/util/List;)V

    .line 73
    invoke-static {}, Lcom/android/healthfitness/flags/AconfigFlagHelper;->isPhrChangeLogsEnabled()Z

    move-result v0

    if-eqz v0, :cond_1d4

    .line 74
    invoke-interface {v7}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda40;

    const/16 v2, 0xa

    invoke-direct {v1, v2}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda40;-><init>(I)V

    .line 75
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v0

    .line 76
    invoke-static {}, Ljava/util/stream/Collectors;->toSet()Ljava/util/stream/Collector;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Set;

    .line 77
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1, v0}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    iput-object v1, v3, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->mMedicalResourceTypes:Ljava/util/Set;

    :cond_1d4
    return-void

    .line 78
    :cond_1d5
    const-string v0, "Requested record types must not be empty."

    invoke-static {v0}, Lcom/android/server/healthconnect/proto/Kind$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void
.end method

.method public final lambda$getCurrentPriority$17(Landroid/os/UserHandle;ILandroid/content/AttributionSource;IILjava/lang/String;Landroid/health/connect/aidl/IGetPriorityResponseCallback;)V
    .registers 9

    .line 1
    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->enforceIsForegroundUser(Landroid/os/UserHandle;)V

    .line 2
    .line 3
    .line 4
    invoke-virtual {p0, p2, p3}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->verifyPackageNameFromUid(ILandroid/content/AttributionSource;)V

    .line 5
    .line 6
    .line 7
    iget-object p1, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mContext:Landroid/content/Context;

    .line 8
    .line 9
    const-string p3, "android.permission.MANAGE_HEALTH_DATA"

    .line 10
    .line 11
    const/4 v0, 0x0

    .line 12
    invoke-virtual {p1, p3, p4, p2, v0}, Landroid/content/Context;->enforcePermission(Ljava/lang/String;IILjava/lang/String;)V

    .line 13
    .line 14
    .line 15
    invoke-virtual {p0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->throwExceptionIfDataSyncInProgress()V

    .line 16
    .line 17
    .line 18
    iget-object p1, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mHealthDataCategoryPriorityHelper:Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;

    .line 19
    .line 20
    invoke-virtual {p1}, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;->reSyncHealthDataPriorityTable()V

    .line 21
    .line 22
    .line 23
    iget-object p2, p1, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;->mAppInfoHelper:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

    .line 24
    .line 25
    invoke-virtual {p1, p5}, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;->getAppIdPriorityOrder(I)Ljava/util/List;

    .line 26
    .line 27
    .line 28
    move-result-object p1

    .line 29
    invoke-virtual {p2, p1}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->getPackageNames(Ljava/util/List;)Ljava/util/List;

    .line 30
    .line 31
    .line 32
    move-result-object p1

    .line 33
    invoke-interface {p1}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    .line 34
    .line 35
    .line 36
    move-result-object p1

    .line 37
    new-instance p2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda40;

    .line 38
    .line 39
    const/4 p3, 0x5

    .line 40
    invoke-direct {p2, p3}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda40;-><init>(I)V

    .line 41
    .line 42
    .line 43
    invoke-interface {p1, p2}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    .line 44
    .line 45
    .line 46
    move-result-object p1

    .line 47
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    .line 48
    .line 49
    .line 50
    move-result-object p2

    .line 51
    invoke-interface {p1, p2}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    .line 52
    .line 53
    .line 54
    move-result-object p1

    .line 55
    check-cast p1, Ljava/util/List;

    .line 56
    .line 57
    new-instance p2, Landroid/health/connect/aidl/GetPriorityResponseParcel;

    .line 58
    .line 59
    new-instance p3, Landroid/health/connect/FetchDataOriginsPriorityOrderResponse;

    .line 60
    .line 61
    invoke-direct {p3, p1}, Landroid/health/connect/FetchDataOriginsPriorityOrderResponse;-><init>(Ljava/util/List;)V

    .line 62
    .line 63
    .line 64
    invoke-direct {p2, p3}, Landroid/health/connect/aidl/GetPriorityResponseParcel;-><init>(Landroid/health/connect/FetchDataOriginsPriorityOrderResponse;)V

    .line 65
    .line 66
    .line 67
    invoke-virtual {p0, p6}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->getMaskingFunction(Ljava/lang/String;)Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda73;

    .line 68
    .line 69
    .line 70
    move-result-object p0

    .line 71
    invoke-virtual {p2, p0}, Landroid/health/connect/aidl/GetPriorityResponseParcel;->toMasked(Ljava/util/function/Function;)Landroid/health/connect/aidl/GetPriorityResponseParcel;

    .line 72
    .line 73
    .line 74
    move-result-object p0

    .line 75
    invoke-interface {p7, p0}, Landroid/health/connect/aidl/IGetPriorityResponseCallback;->onResult(Landroid/health/connect/aidl/GetPriorityResponseParcel;)V

    .line 76
    .line 77
    .line 78
    return-void
.end method

.method public final lambda$getDeviceDataSourceInfos$32(Landroid/os/UserHandle;IILandroid/health/connect/aidl/IGetDeviceDataSourceInfosCallback;Landroid/content/AttributionSource;)V
    .registers 15

    .line 1
    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->enforceIsForegroundUser(Landroid/os/UserHandle;)V

    .line 2
    .line 3
    .line 4
    iget-object p1, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mContext:Landroid/content/Context;

    .line 5
    .line 6
    const-string v0, "android.permission.MANAGE_HEALTH_DATA"

    .line 7
    .line 8
    const/4 v1, 0x0

    .line 9
    invoke-virtual {p1, v0, p2, p3, v1}, Landroid/content/Context;->enforcePermission(Ljava/lang/String;IILjava/lang/String;)V

    .line 10
    .line 11
    .line 12
    invoke-static {}, Lcom/android/healthfitness/flags/AconfigFlagHelper;->isDeviceDataProvidersEnabled()Z

    .line 13
    .line 14
    .line 15
    move-result p1

    .line 16
    if-nez p1, :cond_17

    .line 17
    .line 18
    sget-object p0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    .line 19
    .line 20
    invoke-interface {p4, p0}, Landroid/health/connect/aidl/IGetDeviceDataSourceInfosCallback;->onResult(Ljava/util/List;)V

    .line 21
    .line 22
    .line 23
    return-void

    .line 24
    :cond_17
    iget-object p1, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mDeviceDataProviderManager:Lcom/android/server/healthconnect/device/DeviceDataProviderManager;

    .line 25
    .line 26
    const-string p2, "DeviceDataProviderManager"

    .line 27
    .line 28
    iget-object p3, p1, Lcom/android/server/healthconnect/device/DeviceDataProviderManager;->mDeviceDataSourcesHelper:Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper;

    .line 29
    .line 30
    new-instance v0, Ljava/util/HashMap;

    .line 31
    .line 32
    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 33
    .line 34
    .line 35
    invoke-virtual {p3}, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper;->getDdpMap()Ljava/util/concurrent/ConcurrentHashMap;

    .line 36
    .line 37
    .line 38
    move-result-object v2

    .line 39
    invoke-virtual {v2}, Ljava/util/concurrent/ConcurrentHashMap;->entrySet()Ljava/util/Set;

    .line 40
    .line 41
    .line 42
    move-result-object v2

    .line 43
    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 44
    .line 45
    .line 46
    move-result-object v2

    .line 47
    :goto_2e
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 48
    .line 49
    .line 50
    move-result v3

    .line 51
    if-eqz v3, :cond_ad

    .line 52
    .line 53
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 54
    .line 55
    .line 56
    move-result-object v3

    .line 57
    check-cast v3, Ljava/util/Map$Entry;

    .line 58
    .line 59
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 60
    .line 61
    .line 62
    move-result-object v4

    .line 63
    check-cast v4, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper$DeviceDataProviderKey;

    .line 64
    .line 65
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 66
    .line 67
    .line 68
    move-result-object v3

    .line 69
    check-cast v3, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper$DeviceDataProviderInfo;

    .line 70
    .line 71
    invoke-virtual {v4}, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper$DeviceDataProviderKey;->appInfoId()J

    .line 72
    .line 73
    .line 74
    move-result-wide v5

    .line 75
    invoke-virtual {v4}, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper$DeviceDataProviderKey;->sourcePackageName()Ljava/lang/String;

    .line 76
    .line 77
    .line 78
    move-result-object v7

    .line 79
    invoke-virtual {v4}, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper$DeviceDataProviderKey;->dataType()I

    .line 80
    .line 81
    .line 82
    move-result v4

    .line 83
    iget-object v8, p3, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper;->mHealthConnectMappings:Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;

    .line 84
    .line 85
    invoke-virtual {v8}, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;->getRecordIdToExternalRecordClassMap()Ljava/util/Map;

    .line 86
    .line 87
    .line 88
    move-result-object v8

    .line 89
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 90
    .line 91
    .line 92
    move-result-object v4

    .line 93
    invoke-interface {v8, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 94
    .line 95
    .line 96
    move-result-object v4

    .line 97
    check-cast v4, Ljava/lang/Class;

    .line 98
    .line 99
    if-nez v4, :cond_6c

    .line 100
    .line 101
    const-string v3, "DeviceDataSourcesHelper"

    .line 102
    .line 103
    const-string v4, "Encountered unrecognised record type"

    .line 104
    .line 105
    invoke-static {v3, v4}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 106
    .line 107
    .line 108
    goto :goto_2e

    .line 109
    :cond_6c
    new-instance v8, Landroid/health/connect/device/DeviceDataTypeAdvertisement$Builder;

    .line 110
    .line 111
    invoke-direct {v8, v4}, Landroid/health/connect/device/DeviceDataTypeAdvertisement$Builder;-><init>(Ljava/lang/Class;)V

    .line 112
    .line 113
    .line 114
    invoke-virtual {v3}, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper$DeviceDataProviderInfo;->isAvailable()Z

    .line 115
    .line 116
    .line 117
    move-result v4

    .line 118
    invoke-virtual {v8, v4}, Landroid/health/connect/device/DeviceDataTypeAdvertisement$Builder;->setAvailable(Z)Landroid/health/connect/device/DeviceDataTypeAdvertisement$Builder;

    .line 119
    .line 120
    .line 121
    move-result-object v4

    .line 122
    invoke-virtual {v3}, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper$DeviceDataProviderInfo;->isUserEnabled()Z

    .line 123
    .line 124
    .line 125
    move-result v8

    .line 126
    invoke-virtual {v4, v8}, Landroid/health/connect/device/DeviceDataTypeAdvertisement$Builder;->setUserEnabled(Z)Landroid/health/connect/device/DeviceDataTypeAdvertisement$Builder;

    .line 127
    .line 128
    .line 129
    move-result-object v4

    .line 130
    invoke-virtual {v3}, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper$DeviceDataProviderInfo;->isVisibleByDefaultInMatchmaking()Z

    .line 131
    .line 132
    .line 133
    move-result v3

    .line 134
    invoke-virtual {v4, v3}, Landroid/health/connect/device/DeviceDataTypeAdvertisement$Builder;->setVisibleByDefaultInMatchmaking(Z)Landroid/health/connect/device/DeviceDataTypeAdvertisement$Builder;

    .line 135
    .line 136
    .line 137
    move-result-object v3

    .line 138
    invoke-virtual {v3}, Landroid/health/connect/device/DeviceDataTypeAdvertisement$Builder;->build()Landroid/health/connect/device/DeviceDataTypeAdvertisement;

    .line 139
    .line 140
    .line 141
    move-result-object v3

    .line 142
    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 143
    .line 144
    .line 145
    move-result-object v4

    .line 146
    new-instance v5, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper$$ExternalSyntheticLambda4;

    .line 147
    .line 148
    const/4 v6, 0x2

    .line 149
    invoke-direct {v5, v6}, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper$$ExternalSyntheticLambda4;-><init>(I)V

    .line 150
    .line 151
    .line 152
    invoke-virtual {v0, v4, v5}, Ljava/util/HashMap;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    .line 153
    .line 154
    .line 155
    move-result-object v4

    .line 156
    check-cast v4, Ljava/util/Map;

    .line 157
    .line 158
    new-instance v5, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper$$ExternalSyntheticLambda4;

    .line 159
    .line 160
    const/4 v6, 0x3

    .line 161
    invoke-direct {v5, v6}, Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper$$ExternalSyntheticLambda4;-><init>(I)V

    .line 162
    .line 163
    .line 164
    invoke-interface {v4, v7, v5}, Ljava/util/Map;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    .line 165
    .line 166
    .line 167
    move-result-object v4

    .line 168
    check-cast v4, Ljava/util/List;

    .line 169
    .line 170
    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 171
    .line 172
    .line 173
    goto :goto_2e

    .line 174
    :cond_ad
    new-instance p3, Ljava/util/ArrayList;

    .line 175
    .line 176
    invoke-direct {p3}, Ljava/util/ArrayList;-><init>()V

    .line 177
    .line 178
    .line 179
    invoke-virtual {v0}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    .line 180
    .line 181
    .line 182
    move-result-object v0

    .line 183
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 184
    .line 185
    .line 186
    move-result-object v0

    .line 187
    :goto_ba
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 188
    .line 189
    .line 190
    move-result v2

    .line 191
    if-eqz v2, :cond_179

    .line 192
    .line 193
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 194
    .line 195
    .line 196
    move-result-object v2

    .line 197
    check-cast v2, Ljava/util/Map$Entry;

    .line 198
    .line 199
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 200
    .line 201
    .line 202
    move-result-object v3

    .line 203
    check-cast v3, Ljava/lang/Long;

    .line 204
    .line 205
    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    .line 206
    .line 207
    .line 208
    move-result-wide v3

    .line 209
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 210
    .line 211
    .line 212
    move-result-object v2

    .line 213
    check-cast v2, Ljava/util/Map;

    .line 214
    .line 215
    :try_start_d6
    invoke-virtual {p1, v3, v4}, Lcom/android/server/healthconnect/device/DeviceDataProviderManager;->getOrThrowSyntheticPackageName(J)Ljava/lang/String;

    .line 216
    .line 217
    .line 218
    move-result-object v3

    .line 219
    invoke-virtual {p1, v3}, Lcom/android/server/healthconnect/device/DeviceDataProviderManager;->getOrThrowAppInfo(Ljava/lang/String;)Landroid/health/connect/internal/datatypes/AppInfoInternal;

    .line 220
    .line 221
    .line 222
    move-result-object v4

    .line 223
    invoke-virtual {v4}, Landroid/health/connect/internal/datatypes/AppInfoInternal;->getDeviceInfoId()Ljava/lang/Long;

    .line 224
    .line 225
    .line 226
    move-result-object v4

    .line 227
    invoke-static {v4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 228
    .line 229
    .line 230
    iget-object v5, p1, Lcom/android/server/healthconnect/device/DeviceDataProviderManager;->mDeviceInfoHelper:Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper;

    .line 231
    .line 232
    invoke-virtual {v5}, Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper;->getIdDeviceInfoMap()Ljava/util/Map;

    .line 233
    .line 234
    .line 235
    move-result-object v5

    .line 236
    invoke-interface {v5, v4, v1}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 237
    .line 238
    .line 239
    move-result-object v4

    .line 240
    check-cast v4, Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper$DeviceInfo;

    .line 241
    .line 242
    invoke-static {v4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 243
    .line 244
    .line 245
    new-instance v5, Landroid/health/connect/datatypes/DataOrigin$Builder;

    .line 246
    .line 247
    invoke-direct {v5}, Landroid/health/connect/datatypes/DataOrigin$Builder;-><init>()V

    .line 248
    .line 249
    .line 250
    invoke-virtual {v5, v3}, Landroid/health/connect/datatypes/DataOrigin$Builder;->setPackageName(Ljava/lang/String;)Landroid/health/connect/datatypes/DataOrigin$Builder;

    .line 251
    .line 252
    .line 253
    move-result-object v5

    .line 254
    invoke-virtual {v5}, Landroid/health/connect/datatypes/DataOrigin$Builder;->build()Landroid/health/connect/datatypes/DataOrigin;

    .line 255
    .line 256
    .line 257
    move-result-object v5

    .line 258
    new-instance v6, Landroid/health/connect/datatypes/Device$Builder;

    .line 259
    .line 260
    invoke-direct {v6}, Landroid/health/connect/datatypes/Device$Builder;-><init>()V

    .line 261
    .line 262
    .line 263
    iget-object v7, v4, Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper$DeviceInfo;->mManufacturer:Ljava/lang/String;

    .line 264
    .line 265
    invoke-virtual {v6, v7}, Landroid/health/connect/datatypes/Device$Builder;->setManufacturer(Ljava/lang/String;)Landroid/health/connect/datatypes/Device$Builder;

    .line 266
    .line 267
    .line 268
    move-result-object v6

    .line 269
    iget-object v7, v4, Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper$DeviceInfo;->mModel:Ljava/lang/String;

    .line 270
    .line 271
    invoke-virtual {v6, v7}, Landroid/health/connect/datatypes/Device$Builder;->setModel(Ljava/lang/String;)Landroid/health/connect/datatypes/Device$Builder;

    .line 272
    .line 273
    .line 274
    move-result-object v6

    .line 275
    iget v7, v4, Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper$DeviceInfo;->mDeviceType:I

    .line 276
    .line 277
    invoke-virtual {v6, v7}, Landroid/health/connect/datatypes/Device$Builder;->setType(I)Landroid/health/connect/datatypes/Device$Builder;

    .line 278
    .line 279
    .line 280
    move-result-object v6

    .line 281
    iget-object v7, v4, Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper$DeviceInfo;->mDisplayName:Ljava/lang/String;

    .line 282
    .line 283
    invoke-virtual {v6, v7}, Landroid/health/connect/datatypes/Device$Builder;->setDisplayName(Ljava/lang/String;)Landroid/health/connect/datatypes/Device$Builder;

    .line 284
    .line 285
    .line 286
    move-result-object v6

    .line 287
    invoke-virtual {v6}, Landroid/health/connect/datatypes/Device$Builder;->build()Landroid/health/connect/datatypes/Device;

    .line 288
    .line 289
    .line 290
    move-result-object v6

    .line 291
    iget-object v4, v4, Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper$DeviceInfo;->mDeviceId:Ljava/lang/String;

    .line 292
    .line 293
    if-eqz v4, :cond_163

    .line 294
    .line 295
    iget-object v7, p1, Lcom/android/server/healthconnect/device/DeviceDataProviderManager;->mStableCurrentDeviceId:Ljava/lang/String;
    :try_end_128
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_d6 .. :try_end_128} :catch_155
    .catch Ljava/lang/IllegalStateException; {:try_start_d6 .. :try_end_128} :catch_153

    .line 296
    .line 297
    const-string v8, "Current device id has not been initialized yet.Ensure to call initializeOrRefreshCurrentDeviceIds before calling this method."

    .line 298
    .line 299
    if-eqz v7, :cond_15d

    .line 300
    .line 301
    :try_start_12c
    invoke-virtual {v4, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 302
    .line 303
    .line 304
    move-result v7

    .line 305
    if-eqz v7, :cond_13d

    .line 306
    .line 307
    iget-object v4, p1, Lcom/android/server/healthconnect/device/DeviceDataProviderManager;->mRuntimeCurrentDeviceId:Ljava/lang/String;

    .line 308
    .line 309
    if-eqz v4, :cond_137

    .line 310
    .line 311
    goto :goto_13d

    .line 312
    :cond_137
    new-instance v2, Ljava/lang/IllegalStateException;

    .line 313
    .line 314
    invoke-direct {v2, v8}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 315
    .line 316
    .line 317
    throw v2

    .line 318
    :cond_13d
    :goto_13d
    invoke-virtual {p1, v4, v2}, Lcom/android/server/healthconnect/device/DeviceDataProviderManager;->getDeviceDataProviderInfos(Ljava/lang/String;Ljava/util/Map;)Ljava/util/List;

    .line 319
    .line 320
    .line 321
    move-result-object v2

    .line 322
    iget-object v4, p1, Lcom/android/server/healthconnect/device/DeviceDataProviderManager;->mStableCurrentDeviceId:Ljava/lang/String;

    .line 323
    .line 324
    if-eqz v4, :cond_157

    .line 325
    .line 326
    invoke-virtual {v4, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 327
    .line 328
    .line 329
    move-result v3

    .line 330
    new-instance v4, Landroid/health/connect/DeviceDataSourceInfo;

    .line 331
    .line 332
    invoke-direct {v4, v5, v6, v3, v2}, Landroid/health/connect/DeviceDataSourceInfo;-><init>(Landroid/health/connect/datatypes/DataOrigin;Landroid/health/connect/datatypes/Device;ZLjava/util/List;)V

    .line 333
    .line 334
    .line 335
    invoke-interface {p3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 336
    .line 337
    .line 338
    goto/16 :goto_ba

    .line 339
    .line 340
    :catch_153
    move-exception v2

    .line 341
    goto :goto_16b

    .line 342
    :catch_155
    move-exception v2

    .line 343
    goto :goto_172

    .line 344
    :cond_157
    new-instance v2, Ljava/lang/IllegalStateException;

    .line 345
    .line 346
    invoke-direct {v2, v8}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 347
    .line 348
    .line 349
    throw v2

    .line 350
    :cond_15d
    new-instance v2, Ljava/lang/IllegalStateException;

    .line 351
    .line 352
    invoke-direct {v2, v8}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 353
    .line 354
    .line 355
    throw v2

    .line 356
    :cond_163
    new-instance v2, Ljava/lang/IllegalStateException;

    .line 357
    .line 358
    const-string v3, "DDP device encountered with unexpected null device ID"

    .line 359
    .line 360
    invoke-direct {v2, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 361
    .line 362
    .line 363
    throw v2
    :try_end_16b
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_12c .. :try_end_16b} :catch_155
    .catch Ljava/lang/IllegalStateException; {:try_start_12c .. :try_end_16b} :catch_153

    .line 364
    :goto_16b
    const-string v3, "Failed to retrieve device data source info"

    .line 365
    .line 366
    invoke-static {p2, v3, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 367
    .line 368
    .line 369
    goto/16 :goto_ba

    .line 370
    .line 371
    :goto_172
    const-string v3, "Device data provider package was unexpectedly not found"

    .line 372
    .line 373
    invoke-static {p2, v3, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 374
    .line 375
    .line 376
    goto/16 :goto_ba

    .line 377
    .line 378
    :cond_179
    invoke-virtual {p5}, Landroid/content/AttributionSource;->getPackageName()Ljava/lang/String;

    .line 379
    .line 380
    .line 381
    move-result-object p1

    .line 382
    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->getMaskingFunction(Ljava/lang/String;)Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda73;

    .line 383
    .line 384
    .line 385
    move-result-object p0

    .line 386
    new-instance p1, Ljava/util/ArrayList;

    .line 387
    .line 388
    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 389
    .line 390
    .line 391
    invoke-virtual {p3}, Ljava/util/ArrayList;->size()I

    .line 392
    .line 393
    .line 394
    move-result p2

    .line 395
    const/4 p5, 0x0

    .line 396
    :goto_18b
    if-ge p5, p2, :cond_19d

    .line 397
    .line 398
    invoke-virtual {p3, p5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 399
    .line 400
    .line 401
    move-result-object v0

    .line 402
    add-int/lit8 p5, p5, 0x1

    .line 403
    .line 404
    check-cast v0, Landroid/health/connect/DeviceDataSourceInfo;

    .line 405
    .line 406
    invoke-virtual {v0, p0}, Landroid/health/connect/DeviceDataSourceInfo;->toMasked(Ljava/util/function/Function;)Landroid/health/connect/DeviceDataSourceInfo;

    .line 407
    .line 408
    .line 409
    move-result-object v0

    .line 410
    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 411
    .line 412
    .line 413
    goto :goto_18b

    .line 414
    :cond_19d
    invoke-interface {p4, p1}, Landroid/health/connect/aidl/IGetDeviceDataSourceInfosCallback;->onResult(Ljava/util/List;)V

    .line 415
    .line 416
    .line 417
    return-void
.end method

.method public final lambda$getHealthConnectDataState$30(Landroid/health/connect/aidl/IGetHealthConnectDataStateCallback;)V
    .registers 7

    .line 1
    const-string v0, "HealthConnectService"

    .line 2
    .line 3
    const/4 v1, 0x4

    .line 4
    :try_start_3
    iget-object v2, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mBackupRestore:Lcom/android/server/healthconnect/backuprestore/BackupRestore;

    .line 5
    .line 6
    invoke-virtual {v2}, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->getDataRestoreError()I

    .line 7
    .line 8
    .line 9
    move-result v2

    .line 10
    iget-object v3, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mBackupRestore:Lcom/android/server/healthconnect/backuprestore/BackupRestore;

    .line 11
    .line 12
    invoke-virtual {v3}, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->getInternalRestoreState()I

    .line 13
    .line 14
    .line 15
    move-result v4

    .line 16
    invoke-virtual {v3}, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->getDataDownloadState()I

    .line 17
    .line 18
    .line 19
    move-result v3
    :try_end_13
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_13} :catch_31

    .line 20
    if-nez v4, :cond_18

    .line 21
    .line 22
    if-nez v3, :cond_18

    .line 23
    .line 24
    goto :goto_1b

    .line 25
    :cond_18
    const/4 v3, 0x6

    .line 26
    if-ne v4, v3, :cond_1d

    .line 27
    .line 28
    :goto_1b
    const/4 v3, 0x0

    .line 29
    goto :goto_22

    .line 30
    :cond_1d
    if-ne v4, v1, :cond_21

    .line 31
    .line 32
    const/4 v3, 0x2

    .line 33
    goto :goto_22

    .line 34
    :cond_21
    const/4 v3, 0x1

    .line 35
    :goto_22
    :try_start_22
    new-instance v4, Landroid/health/connect/HealthConnectDataState;

    .line 36
    .line 37
    iget-object p0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mMigrationStateManager:Lcom/android/server/healthconnect/migration/MigrationStateManager;

    .line 38
    .line 39
    invoke-virtual {p0}, Lcom/android/server/healthconnect/migration/MigrationStateManager;->getMigrationState()I

    .line 40
    .line 41
    .line 42
    move-result p0

    .line 43
    invoke-direct {v4, v3, v2, p0}, Landroid/health/connect/HealthConnectDataState;-><init>(III)V

    .line 44
    .line 45
    .line 46
    invoke-interface {p1, v4}, Landroid/health/connect/aidl/IGetHealthConnectDataStateCallback;->onResult(Landroid/health/connect/HealthConnectDataState;)V
    :try_end_30
    .catch Landroid/os/RemoteException; {:try_start_22 .. :try_end_30} :catch_33
    .catch Ljava/lang/RuntimeException; {:try_start_22 .. :try_end_30} :catch_31

    .line 47
    .line 48
    .line 49
    goto :goto_52

    .line 50
    :catch_31
    move-exception p0

    .line 51
    goto :goto_3a

    .line 52
    :catch_33
    move-exception p0

    .line 53
    :try_start_34
    const-string v2, "HealthConnectDataState could not be sent to the caller."

    .line 54
    .line 55
    invoke-static {v0, v2, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_39
    .catch Ljava/lang/RuntimeException; {:try_start_34 .. :try_end_39} :catch_31

    .line 56
    .line 57
    .line 58
    goto :goto_52

    .line 59
    :goto_3a
    :try_start_3a
    new-instance v2, Landroid/health/connect/aidl/HealthConnectExceptionParcel;

    .line 60
    .line 61
    new-instance v3, Landroid/health/connect/HealthConnectException;

    .line 62
    .line 63
    invoke-virtual {p0}, Ljava/lang/RuntimeException;->getMessage()Ljava/lang/String;

    .line 64
    .line 65
    .line 66
    move-result-object p0

    .line 67
    invoke-direct {v3, v1, p0}, Landroid/health/connect/HealthConnectException;-><init>(ILjava/lang/String;)V

    .line 68
    .line 69
    .line 70
    invoke-direct {v2, v3}, Landroid/health/connect/aidl/HealthConnectExceptionParcel;-><init>(Landroid/health/connect/HealthConnectException;)V

    .line 71
    .line 72
    .line 73
    invoke-interface {p1, v2}, Landroid/health/connect/aidl/IGetHealthConnectDataStateCallback;->onError(Landroid/health/connect/aidl/HealthConnectExceptionParcel;)V
    :try_end_4b
    .catch Landroid/os/RemoteException; {:try_start_3a .. :try_end_4b} :catch_4c

    .line 74
    .line 75
    .line 76
    goto :goto_52

    .line 77
    :catch_4c
    move-exception p0

    .line 78
    const-string p1, "Exception for getHealthConnectDataState could not be sent to the caller."

    .line 79
    .line 80
    invoke-static {v0, p1, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 81
    .line 82
    .line 83
    :goto_52
    return-void
.end method

.method public final synthetic lambda$getHealthConnectMigrationUiState$31(Landroid/os/UserHandle;IILandroid/health/connect/aidl/IGetHealthConnectMigrationUiStateCallback;)V
    .registers 9

    .line 1
    const-string v0, "Exception for HealthConnectMigrationUiState could not be sent to the caller."

    .line 2
    .line 3
    const-string v1, "HealthConnectService"

    .line 4
    .line 5
    :try_start_4
    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->enforceIsForegroundUser(Landroid/os/UserHandle;)V

    .line 6
    .line 7
    .line 8
    iget-object p1, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mContext:Landroid/content/Context;

    .line 9
    .line 10
    const-string v2, "android.permission.MANAGE_HEALTH_DATA"

    .line 11
    .line 12
    const/4 v3, 0x0

    .line 13
    invoke-virtual {p1, v2, p2, p3, v3}, Landroid/content/Context;->enforcePermission(Ljava/lang/String;IILjava/lang/String;)V
    :try_end_f
    .catch Ljava/lang/SecurityException; {:try_start_4 .. :try_end_f} :catch_20
    .catch Ljava/lang/RuntimeException; {:try_start_4 .. :try_end_f} :catch_1e

    .line 14
    .line 15
    .line 16
    :try_start_f
    new-instance p1, Landroid/health/connect/migration/HealthConnectMigrationUiState;

    .line 17
    .line 18
    iget-object p0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mMigrationUiStateManager:Lcom/android/server/healthconnect/migration/MigrationUiStateManager;

    .line 19
    .line 20
    invoke-virtual {p0}, Lcom/android/server/healthconnect/migration/MigrationUiStateManager;->getHealthConnectMigrationUiState()I

    .line 21
    .line 22
    .line 23
    move-result p0

    .line 24
    invoke-direct {p1, p0}, Landroid/health/connect/migration/HealthConnectMigrationUiState;-><init>(I)V

    .line 25
    .line 26
    .line 27
    invoke-interface {p4, p1}, Landroid/health/connect/aidl/IGetHealthConnectMigrationUiStateCallback;->onResult(Landroid/health/connect/migration/HealthConnectMigrationUiState;)V
    :try_end_1d
    .catch Landroid/os/RemoteException; {:try_start_f .. :try_end_1d} :catch_22
    .catch Ljava/lang/SecurityException; {:try_start_f .. :try_end_1d} :catch_20
    .catch Ljava/lang/RuntimeException; {:try_start_f .. :try_end_1d} :catch_1e

    .line 28
    .line 29
    .line 30
    goto :goto_58

    .line 31
    :catch_1e
    move-exception p0

    .line 32
    goto :goto_29

    .line 33
    :catch_20
    move-exception p0

    .line 34
    goto :goto_41

    .line 35
    :catch_22
    move-exception p0

    .line 36
    :try_start_23
    const-string p1, "HealthConnectMigrationUiState could not be sent to the caller."

    .line 37
    .line 38
    invoke-static {v1, p1, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_28
    .catch Ljava/lang/SecurityException; {:try_start_23 .. :try_end_28} :catch_20
    .catch Ljava/lang/RuntimeException; {:try_start_23 .. :try_end_28} :catch_1e

    .line 39
    .line 40
    .line 41
    goto :goto_58

    .line 42
    :goto_29
    :try_start_29
    new-instance p1, Landroid/health/connect/aidl/HealthConnectExceptionParcel;

    .line 43
    .line 44
    new-instance p2, Landroid/health/connect/HealthConnectException;

    .line 45
    .line 46
    invoke-virtual {p0}, Ljava/lang/RuntimeException;->getMessage()Ljava/lang/String;

    .line 47
    .line 48
    .line 49
    move-result-object p0

    .line 50
    const/4 p3, 0x4

    .line 51
    invoke-direct {p2, p3, p0}, Landroid/health/connect/HealthConnectException;-><init>(ILjava/lang/String;)V

    .line 52
    .line 53
    .line 54
    invoke-direct {p1, p2}, Landroid/health/connect/aidl/HealthConnectExceptionParcel;-><init>(Landroid/health/connect/HealthConnectException;)V

    .line 55
    .line 56
    .line 57
    invoke-interface {p4, p1}, Landroid/health/connect/aidl/IGetHealthConnectMigrationUiStateCallback;->onError(Landroid/health/connect/aidl/HealthConnectExceptionParcel;)V
    :try_end_3b
    .catch Landroid/os/RemoteException; {:try_start_29 .. :try_end_3b} :catch_3c

    .line 58
    .line 59
    .line 60
    goto :goto_58

    .line 61
    :catch_3c
    move-exception p0

    .line 62
    invoke-static {v1, v0, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 63
    .line 64
    .line 65
    goto :goto_58

    .line 66
    :goto_41
    :try_start_41
    new-instance p1, Landroid/health/connect/aidl/HealthConnectExceptionParcel;

    .line 67
    .line 68
    new-instance p2, Landroid/health/connect/HealthConnectException;

    .line 69
    .line 70
    invoke-virtual {p0}, Ljava/lang/SecurityException;->getMessage()Ljava/lang/String;

    .line 71
    .line 72
    .line 73
    move-result-object p0

    .line 74
    const/4 p3, 0x5

    .line 75
    invoke-direct {p2, p3, p0}, Landroid/health/connect/HealthConnectException;-><init>(ILjava/lang/String;)V

    .line 76
    .line 77
    .line 78
    invoke-direct {p1, p2}, Landroid/health/connect/aidl/HealthConnectExceptionParcel;-><init>(Landroid/health/connect/HealthConnectException;)V

    .line 79
    .line 80
    .line 81
    invoke-interface {p4, p1}, Landroid/health/connect/aidl/IGetHealthConnectMigrationUiStateCallback;->onError(Landroid/health/connect/aidl/HealthConnectExceptionParcel;)V
    :try_end_53
    .catch Landroid/os/RemoteException; {:try_start_41 .. :try_end_53} :catch_54

    .line 82
    .line 83
    .line 84
    goto :goto_58

    .line 85
    :catch_54
    move-exception p0

    .line 86
    invoke-static {v1, v0, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 87
    .line 88
    .line 89
    :goto_58
    return-void
.end method

.method public final lambda$getMatchingDataSources$56(Landroid/os/UserHandle;Landroid/health/connect/MatchmakingRequest;ZLjava/lang/String;ILandroid/content/AttributionSource;Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;Landroid/health/connect/aidl/IGetMatchingDataSourcesCallback;)V
    .registers 12

    .line 1
    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->enforceIsForegroundUser(Landroid/os/UserHandle;)V

    .line 2
    .line 3
    .line 4
    invoke-virtual {p0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->throwExceptionIfDataSyncInProgress()V

    .line 5
    .line 6
    .line 7
    invoke-virtual {p2}, Landroid/health/connect/MatchmakingRequest;->getCallingPackageName()Ljava/lang/String;

    .line 8
    .line 9
    .line 10
    move-result-object p1

    .line 11
    const/4 v0, 0x0

    .line 12
    const/4 v1, 0x1

    .line 13
    if-eqz p3, :cond_17

    .line 14
    .line 15
    if-eqz p1, :cond_11

    .line 16
    .line 17
    move v0, v1

    .line 18
    :cond_11
    const-string p5, "package name must be provided"

    .line 19
    .line 20
    invoke-static {v0, p5}, Lcom/android/internal/util/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    .line 21
    .line 22
    .line 23
    goto :goto_32

    .line 24
    :cond_17
    if-eqz p1, :cond_1f

    .line 25
    .line 26
    invoke-virtual {p1, p4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 27
    .line 28
    .line 29
    move-result v2

    .line 30
    if-eqz v2, :cond_20

    .line 31
    .line 32
    :cond_1f
    move v0, v1

    .line 33
    :cond_20
    const-string v2, "invalid package name provided"

    .line 34
    .line 35
    invoke-static {v0, v2}, Lcom/android/internal/util/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    .line 36
    .line 37
    .line 38
    invoke-virtual {p0, p5, p6}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->verifyPackageNameFromUid(ILandroid/content/AttributionSource;)V

    .line 39
    .line 40
    .line 41
    iget-object p6, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mAppOpsManagerLocal:Lcom/android/server/appop/AppOpsManagerLocal;

    .line 42
    .line 43
    invoke-interface {p6, p5}, Lcom/android/server/appop/AppOpsManagerLocal;->isUidInForeground(I)Z

    .line 44
    .line 45
    .line 46
    move-result p6

    .line 47
    const/4 v0, 0x2

    .line 48
    invoke-virtual {p0, p5, v0, p6, p7}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->tryAcquireApiCallQuota(IIZLcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;)V

    .line 49
    .line 50
    .line 51
    :goto_32
    if-eqz p3, :cond_35

    .line 52
    .line 53
    move-object p4, p1

    .line 54
    :cond_35
    invoke-virtual {p2}, Landroid/health/connect/MatchmakingRequest;->getRecordTypes()Ljava/util/Set;

    .line 55
    .line 56
    .line 57
    move-result-object p1

    .line 58
    iget-object p2, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mMatchmakingManager:Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingManager;

    .line 59
    .line 60
    monitor-enter p2

    .line 61
    :try_start_3c
    invoke-virtual {p2, p1, p4}, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingManager;->getWritePermissionsToMatch(Ljava/util/Set;Ljava/lang/String;)Ljava/util/Set;

    .line 62
    .line 63
    .line 64
    move-result-object p1

    .line 65
    invoke-interface {p1}, Ljava/util/Set;->isEmpty()Z

    .line 66
    .line 67
    .line 68
    move-result p3

    .line 69
    if-eqz p3, :cond_4c

    .line 70
    .line 71
    sget-object p1, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    .line 72
    .line 73
    monitor-exit p2

    .line 74
    goto :goto_51

    .line 75
    :catchall_4a
    move-exception p0

    .line 76
    goto :goto_64

    .line 77
    :cond_4c
    invoke-virtual {p2, p1, p4}, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingManager;->getAllAvailableWritingApps(Ljava/util/Set;Ljava/lang/String;)Ljava/util/Map;

    .line 78
    .line 79
    .line 80
    move-result-object p1

    .line 81
    monitor-exit p2
    :try_end_51
    .catchall {:try_start_3c .. :try_end_51} :catchall_4a

    .line 82
    :goto_51
    new-instance p2, Landroid/health/connect/GetMatchingDataSourcesResponse;

    .line 83
    .line 84
    invoke-direct {p2, p1}, Landroid/health/connect/GetMatchingDataSourcesResponse;-><init>(Ljava/util/Map;)V

    .line 85
    .line 86
    .line 87
    invoke-virtual {p0, p4}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->getMaskingFunction(Ljava/lang/String;)Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda73;

    .line 88
    .line 89
    .line 90
    move-result-object p0

    .line 91
    invoke-virtual {p2, p0}, Landroid/health/connect/GetMatchingDataSourcesResponse;->toMasked(Ljava/util/function/Function;)Landroid/health/connect/GetMatchingDataSourcesResponse;

    .line 92
    .line 93
    .line 94
    move-result-object p0

    .line 95
    iput v1, p7, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->mHealthDataServiceApiStatus:I

    .line 96
    .line 97
    invoke-interface {p8, p0}, Landroid/health/connect/aidl/IGetMatchingDataSourcesCallback;->onResult(Landroid/health/connect/GetMatchingDataSourcesResponse;)V

    .line 98
    .line 99
    .line 100
    return-void

    .line 101
    :goto_64
    :try_start_64
    monitor-exit p2
    :try_end_65
    .catchall {:try_start_64 .. :try_end_65} :catchall_4a

    .line 102
    throw p0
.end method

.method public final lambda$getMedicalDataSourcesByIds$41(Ljava/util/List;Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;Landroid/os/UserHandle;ILandroid/content/AttributionSource;ZLcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;ILjava/lang/String;Landroid/health/connect/aidl/IMedicalDataSourcesResponseCallback;)V
    .registers 15

    .line 1
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    const/16 v1, 0x1388

    .line 6
    .line 7
    if-le v0, v1, :cond_18

    .line 8
    .line 9
    new-instance p0, Landroid/health/connect/HealthConnectException;

    .line 10
    .line 11
    const/4 p1, 0x3

    .line 12
    const-string p3, "The number of requested IDs must be <= 5000"

    .line 13
    .line 14
    invoke-direct {p0, p1, p3}, Landroid/health/connect/HealthConnectException;-><init>(ILjava/lang/String;)V

    .line 15
    .line 16
    .line 17
    invoke-virtual {p0}, Landroid/health/connect/HealthConnectException;->getErrorCode()I

    .line 18
    .line 19
    .line 20
    move-result p1

    .line 21
    invoke-static {p2, p0, p1}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->tryAndThrowException(Lcom/android/server/healthconnect/HealthConnectServiceImpl$ErrorCallback;Ljava/lang/Exception;I)V

    .line 22
    .line 23
    .line 24
    return-void

    .line 25
    :cond_18
    invoke-interface {p1}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    .line 26
    .line 27
    .line 28
    move-result-object p1

    .line 29
    invoke-static {}, Ljava/util/stream/Collectors;->toSet()Ljava/util/stream/Collector;

    .line 30
    .line 31
    .line 32
    move-result-object p2

    .line 33
    invoke-interface {p1, p2}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    .line 34
    .line 35
    .line 36
    move-result-object p1

    .line 37
    check-cast p1, Ljava/util/Set;

    .line 38
    .line 39
    invoke-static {p1}, Landroid/health/connect/datatypes/MedicalDataSource;->validateMedicalDataSourceIds(Ljava/util/Set;)Ljava/util/Set;

    .line 40
    .line 41
    .line 42
    move-result-object p1

    .line 43
    invoke-interface {p1}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    .line 44
    .line 45
    .line 46
    move-result-object p1

    .line 47
    invoke-interface {p1}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    .line 48
    .line 49
    .line 50
    move-result-object p1

    .line 51
    invoke-virtual {p0, p3}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->enforceIsForegroundUser(Landroid/os/UserHandle;)V

    .line 52
    .line 53
    .line 54
    invoke-virtual {p0, p4, p5}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->verifyPackageNameFromUid(ILandroid/content/AttributionSource;)V

    .line 55
    .line 56
    .line 57
    invoke-virtual {p0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->throwExceptionIfDataSyncInProgress()V

    .line 58
    .line 59
    .line 60
    const/4 p2, 0x1

    .line 61
    const/4 p3, 0x2

    .line 62
    if-eqz p6, :cond_68

    .line 63
    .line 64
    iget-object p0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mMedicalDataSourceHelper:Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper;

    .line 65
    .line 66
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 67
    .line 68
    .line 69
    const/4 p4, 0x0

    .line 70
    invoke-static {p1, p4, p4}, Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper;->getReadQueryForDataSourcesFilterOnIdsAndAppIdsAndResourceTypes(Ljava/util/List;Ljava/util/Set;Ljava/util/Set;)Ljava/lang/String;

    .line 71
    .line 72
    .line 73
    move-result-object p1

    .line 74
    iget-object p0, p0, Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 75
    .line 76
    invoke-virtual {p0}, Lcom/android/server/healthconnect/storage/TransactionManager;->getReadableDb()Landroid/database/sqlite/SQLiteDatabase;

    .line 77
    .line 78
    .line 79
    move-result-object p0

    .line 80
    invoke-virtual {p0, p1, p4}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    .line 81
    .line 82
    .line 83
    move-result-object p0

    .line 84
    :try_start_53
    invoke-static {p0}, Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper;->getMedicalDataSources(Landroid/database/Cursor;)Ljava/util/List;

    .line 85
    .line 86
    .line 87
    move-result-object p1
    :try_end_57
    .catchall {:try_start_53 .. :try_end_57} :catchall_5c

    .line 88
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    .line 89
    .line 90
    .line 91
    goto/16 :goto_e4

    .line 92
    .line 93
    :catchall_5c
    move-exception p1

    .line 94
    if-eqz p0, :cond_67

    .line 95
    .line 96
    :try_start_5f
    invoke-interface {p0}, Landroid/database/Cursor;->close()V
    :try_end_62
    .catchall {:try_start_5f .. :try_end_62} :catchall_63

    .line 97
    .line 98
    .line 99
    goto :goto_67

    .line 100
    :catchall_63
    move-exception p0

    .line 101
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 102
    .line 103
    .line 104
    :cond_67
    :goto_67
    throw p1

    .line 105
    :cond_68
    iget-object p6, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mAppOpsManagerLocal:Lcom/android/server/appop/AppOpsManagerLocal;

    .line 106
    .line 107
    invoke-interface {p6, p4}, Lcom/android/server/appop/AppOpsManagerLocal;->isUidInForeground(I)Z

    .line 108
    .line 109
    .line 110
    move-result p6

    .line 111
    invoke-virtual {p7, p6}, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->setCallerForegroundState(Z)V

    .line 112
    .line 113
    .line 114
    invoke-virtual {p0, p4, p3, p6, p7}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->tryAcquireApiCallQuota(IIZLcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;)V

    .line 115
    .line 116
    .line 117
    iget-object v0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mMedicalDataPermissionEnforcer:Lcom/android/server/healthconnect/permission/MedicalDataPermissionEnforcer;

    .line 118
    .line 119
    invoke-virtual {v0, p5}, Lcom/android/server/healthconnect/permission/MedicalDataPermissionEnforcer;->getGrantedMedicalPermissionsForPreflight(Landroid/content/AttributionSource;)Ljava/util/Set;

    .line 120
    .line 121
    .line 122
    move-result-object v0

    .line 123
    move-object v1, v0

    .line 124
    check-cast v1, Landroid/util/ArraySet;

    .line 125
    .line 126
    invoke-virtual {v1}, Landroid/util/ArraySet;->isEmpty()Z

    .line 127
    .line 128
    .line 129
    move-result v2

    .line 130
    if-nez v2, :cond_fc

    .line 131
    .line 132
    if-nez p6, :cond_8d

    .line 133
    .line 134
    invoke-virtual {p0, p4, p8, p5}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->shouldEnforceSelfRead(IILandroid/content/AttributionSource;)Z

    .line 135
    .line 136
    .line 137
    move-result p4

    .line 138
    if-eqz p4, :cond_8d

    .line 139
    .line 140
    move p4, p2

    .line 141
    goto :goto_8e

    .line 142
    :cond_8d
    const/4 p4, 0x0

    .line 143
    :goto_8e
    iget-object p5, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mMedicalDataSourceHelper:Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper;

    .line 144
    .line 145
    invoke-static {v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->getPopulatedMedicalResourceTypesWithReadPermissions(Ljava/util/Set;)Ljava/util/Set;

    .line 146
    .line 147
    .line 148
    move-result-object p6

    .line 149
    const-string p8, "android.permission.health.WRITE_MEDICAL_DATA"

    .line 150
    .line 151
    invoke-virtual {v1, p8}, Landroid/util/ArraySet;->contains(Ljava/lang/Object;)Z

    .line 152
    .line 153
    .line 154
    move-result p8

    .line 155
    iget-object p0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mAppInfoHelper:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

    .line 156
    .line 157
    invoke-virtual {p5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 158
    .line 159
    .line 160
    if-nez p8, :cond_ae

    .line 161
    .line 162
    invoke-interface {p6}, Ljava/util/Set;->isEmpty()Z

    .line 163
    .line 164
    .line 165
    move-result v0

    .line 166
    if-nez v0, :cond_a8

    .line 167
    .line 168
    goto :goto_ae

    .line 169
    :cond_a8
    const-string p0, "no read or write permission"

    .line 170
    .line 171
    invoke-static {p0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    .line 172
    .line 173
    .line 174
    return-void

    .line 175
    :cond_ae
    :goto_ae
    invoke-virtual {p0, p9}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->getAppInfoId(Ljava/lang/String;)J

    .line 176
    .line 177
    .line 178
    move-result-wide v0

    .line 179
    const-wide/16 v2, -0x1

    .line 180
    .line 181
    cmp-long p0, v0, v2

    .line 182
    .line 183
    if-nez p0, :cond_c5

    .line 184
    .line 185
    invoke-interface {p6}, Ljava/util/Set;->isEmpty()Z

    .line 186
    .line 187
    .line 188
    move-result p0

    .line 189
    if-nez p0, :cond_bf

    .line 190
    .line 191
    goto :goto_c5

    .line 192
    :cond_bf
    const-string p0, "app has not written any data and does not have any read permission"

    .line 193
    .line 194
    invoke-static {p0}, Lcom/android/server/healthconnect/proto/Kind$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    .line 195
    .line 196
    .line 197
    return-void

    .line 198
    :cond_c5
    :goto_c5
    iget-object p0, p5, Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 199
    .line 200
    new-instance v2, Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper$$ExternalSyntheticLambda0;

    .line 201
    .line 202
    invoke-direct {v2, p2}, Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper$$ExternalSyntheticLambda0;-><init>(I)V

    .line 203
    .line 204
    .line 205
    iput-object p5, v2, Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper;

    .line 206
    .line 207
    iput-object p1, v2, Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper$$ExternalSyntheticLambda0;->f$1:Ljava/util/List;

    .line 208
    .line 209
    iput-object p6, v2, Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper$$ExternalSyntheticLambda0;->f$2:Ljava/util/Set;

    .line 210
    .line 211
    iput-wide v0, v2, Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper$$ExternalSyntheticLambda0;->f$3:J

    .line 212
    .line 213
    iput-boolean p8, v2, Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper$$ExternalSyntheticLambda0;->f$4:Z

    .line 214
    .line 215
    iput-boolean p4, v2, Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper$$ExternalSyntheticLambda0;->f$5:Z

    .line 216
    .line 217
    iput-object p9, v2, Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper$$ExternalSyntheticLambda0;->f$6:Ljava/lang/String;

    .line 218
    .line 219
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 220
    .line 221
    .line 222
    invoke-virtual {p0, v2}, Lcom/android/server/healthconnect/storage/TransactionManager;->runAsTransaction(Lcom/android/server/healthconnect/storage/TransactionManager$RunnableWithReturn;)Ljava/lang/Object;

    .line 223
    .line 224
    .line 225
    move-result-object p0

    .line 226
    move-object p1, p0

    .line 227
    check-cast p1, Ljava/util/List;

    .line 228
    .line 229
    :goto_e4
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 230
    .line 231
    .line 232
    move-result p0

    .line 233
    iput p0, p7, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->mNumberOfRecords:I

    .line 234
    .line 235
    :try_start_ea
    invoke-interface {p10, p1}, Landroid/health/connect/aidl/IMedicalDataSourcesResponseCallback;->onResult(Ljava/util/List;)V

    .line 236
    .line 237
    .line 238
    iput p2, p7, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->mHealthDataServiceApiStatus:I
    :try_end_ef
    .catch Landroid/os/RemoteException; {:try_start_ea .. :try_end_ef} :catch_f0

    .line 239
    .line 240
    return-void

    .line 241
    :catch_f0
    move-exception p0

    .line 242
    const-string p1, "HealthConnectService"

    .line 243
    .line 244
    const-string p2, "Remote call failed when returning GetMedicalDataSources response"

    .line 245
    .line 246
    invoke-static {p1, p2, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 247
    .line 248
    .line 249
    invoke-virtual {p7, p3}, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->setHealthDataServiceApiStatusError(I)V

    .line 250
    .line 251
    .line 252
    return-void

    .line 253
    :cond_fc
    new-instance p0, Ljava/lang/SecurityException;

    .line 254
    .line 255
    const-string p1, "Caller doesn\'t have permission to read or write medical data"

    .line 256
    .line 257
    invoke-direct {p0, p1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    .line 258
    .line 259
    .line 260
    throw p0
.end method

.method public final lambda$readMedicalResourcesByIds$45(Ljava/util/List;Landroid/health/connect/aidl/IReadMedicalResourcesResponseCallback;Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;Landroid/os/UserHandle;ILandroid/content/AttributionSource;ZLcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;ILjava/lang/String;)V
    .registers 25

    .line 1
    move-object/from16 v1, p2

    .line 2
    .line 3
    move/from16 v2, p5

    .line 4
    .line 5
    move-object/from16 v3, p6

    .line 6
    .line 7
    move-object/from16 v4, p8

    .line 8
    .line 9
    iget-object v5, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mPreferencesManager:Lcom/android/server/healthconnect/common/preferences/PreferencesManager;

    .line 10
    .line 11
    iget-object v6, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mTimeSource:Lcom/android/server/healthconnect/utils/TimeSourceImpl;

    .line 12
    .line 13
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 14
    .line 15
    .line 16
    invoke-static {}, Ljava/time/Instant;->now()Ljava/time/Instant;

    .line 17
    .line 18
    .line 19
    move-result-object v6

    .line 20
    iget-object v5, v5, Lcom/android/server/healthconnect/common/preferences/PreferencesManager;->mPreferenceHelper:Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;

    .line 21
    .line 22
    invoke-virtual {v6}, Ljava/time/Instant;->toEpochMilli()J

    .line 23
    .line 24
    .line 25
    move-result-wide v6

    .line 26
    invoke-static {v6, v7}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    .line 27
    .line 28
    .line 29
    move-result-object v6

    .line 30
    const-string v7, "phr_last_read_medical_resources_api"

    .line 31
    .line 32
    invoke-virtual {v5, v7, v6}, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->insertOrReplacePreference(Ljava/lang/String;Ljava/lang/String;)V

    .line 33
    .line 34
    .line 35
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    .line 36
    .line 37
    .line 38
    move-result v5

    .line 39
    const/4 v6, 0x0

    .line 40
    const/4 v7, 0x0

    .line 41
    if-eqz v5, :cond_35

    .line 42
    .line 43
    new-instance v0, Landroid/health/connect/ReadMedicalResourcesResponse;

    .line 44
    .line 45
    sget-object v2, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    .line 46
    .line 47
    invoke-direct {v0, v2, v7, v6}, Landroid/health/connect/ReadMedicalResourcesResponse;-><init>(Ljava/util/List;Ljava/lang/String;I)V

    .line 48
    .line 49
    .line 50
    invoke-interface {v1, v0}, Landroid/health/connect/aidl/IReadMedicalResourcesResponseCallback;->onResult(Landroid/health/connect/ReadMedicalResourcesResponse;)V

    .line 51
    .line 52
    .line 53
    return-void

    .line 54
    :cond_35
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 55
    .line 56
    .line 57
    move-result v5

    .line 58
    const/16 v8, 0x1388

    .line 59
    .line 60
    if-le v5, v8, :cond_4f

    .line 61
    .line 62
    new-instance v0, Landroid/health/connect/HealthConnectException;

    .line 63
    .line 64
    const/4 v1, 0x3

    .line 65
    const-string v2, "The number of requested IDs must be <= 5000"

    .line 66
    .line 67
    invoke-direct {v0, v1, v2}, Landroid/health/connect/HealthConnectException;-><init>(ILjava/lang/String;)V

    .line 68
    .line 69
    .line 70
    invoke-virtual {v0}, Landroid/health/connect/HealthConnectException;->getErrorCode()I

    .line 71
    .line 72
    .line 73
    move-result v1

    .line 74
    move-object/from16 v2, p3

    .line 75
    .line 76
    invoke-static {v2, v0, v1}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->tryAndThrowException(Lcom/android/server/healthconnect/HealthConnectServiceImpl$ErrorCallback;Ljava/lang/Exception;I)V

    .line 77
    .line 78
    .line 79
    return-void

    .line 80
    :cond_4f
    move-object/from16 v5, p4

    .line 81
    .line 82
    invoke-virtual {p0, v5}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->enforceIsForegroundUser(Landroid/os/UserHandle;)V

    .line 83
    .line 84
    .line 85
    invoke-virtual {p0, v2, v3}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->verifyPackageNameFromUid(ILandroid/content/AttributionSource;)V

    .line 86
    .line 87
    .line 88
    invoke-virtual {p0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->throwExceptionIfDataSyncInProgress()V

    .line 89
    .line 90
    .line 91
    const/4 v5, 0x1

    .line 92
    if-eqz p7, :cond_64

    .line 93
    .line 94
    iget-object v0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mMedicalResourceHelper:Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;

    .line 95
    .line 96
    invoke-virtual {v0, p1, v7}, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->readMedicalResourcesByIds(Ljava/util/List;Ljava/lang/Long;)Ljava/util/List;

    .line 97
    .line 98
    .line 99
    move-result-object v0

    .line 100
    goto :goto_a1

    .line 101
    :cond_64
    iget-object v8, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mAppOpsManagerLocal:Lcom/android/server/appop/AppOpsManagerLocal;

    .line 102
    .line 103
    invoke-interface {v8, v2}, Lcom/android/server/appop/AppOpsManagerLocal;->isUidInForeground(I)Z

    .line 104
    .line 105
    .line 106
    move-result v8

    .line 107
    invoke-virtual {v4, v8}, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->setCallerForegroundState(Z)V

    .line 108
    .line 109
    .line 110
    const/4 v9, 0x2

    .line 111
    invoke-virtual {p0, v2, v9, v8, v4}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->tryAcquireApiCallQuota(IIZLcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;)V

    .line 112
    .line 113
    .line 114
    iget-object v9, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mMedicalDataPermissionEnforcer:Lcom/android/server/healthconnect/permission/MedicalDataPermissionEnforcer;

    .line 115
    .line 116
    invoke-virtual {v9, v3}, Lcom/android/server/healthconnect/permission/MedicalDataPermissionEnforcer;->getGrantedMedicalPermissionsForPreflight(Landroid/content/AttributionSource;)Ljava/util/Set;

    .line 117
    .line 118
    .line 119
    move-result-object v9

    .line 120
    move-object v11, v9

    .line 121
    check-cast v11, Landroid/util/ArraySet;

    .line 122
    .line 123
    invoke-virtual {v11}, Landroid/util/ArraySet;->isEmpty()Z

    .line 124
    .line 125
    .line 126
    move-result v12

    .line 127
    if-nez v12, :cond_b2

    .line 128
    .line 129
    if-nez v8, :cond_8c

    .line 130
    .line 131
    move/from16 v8, p9

    .line 132
    .line 133
    invoke-virtual {p0, v2, v8, v3}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->shouldEnforceSelfRead(IILandroid/content/AttributionSource;)Z

    .line 134
    .line 135
    .line 136
    move-result v2

    .line 137
    if-eqz v2, :cond_8c

    .line 138
    .line 139
    move v13, v5

    .line 140
    goto :goto_8d

    .line 141
    :cond_8c
    move v13, v6

    .line 142
    :goto_8d
    iget-object v8, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mMedicalResourceHelper:Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;

    .line 143
    .line 144
    invoke-static {v9}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->getPopulatedMedicalResourceTypesWithReadPermissions(Ljava/util/Set;)Ljava/util/Set;

    .line 145
    .line 146
    .line 147
    move-result-object v0

    .line 148
    const-string v2, "android.permission.health.WRITE_MEDICAL_DATA"

    .line 149
    .line 150
    invoke-virtual {v11, v2}, Landroid/util/ArraySet;->contains(Ljava/lang/Object;)Z

    .line 151
    .line 152
    .line 153
    move-result v12

    .line 154
    move-object v10, p1

    .line 155
    move-object/from16 v9, p10

    .line 156
    .line 157
    move-object v11, v0

    .line 158
    invoke-virtual/range {v8 .. v13}, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->readMedicalResourcesByIdsWithPermissionChecks(Ljava/lang/String;Ljava/util/List;Ljava/util/Set;ZZ)Ljava/util/List;

    .line 159
    .line 160
    .line 161
    move-result-object v0

    .line 162
    :goto_a1
    invoke-interface {v0}, Ljava/util/List;->size()I

    .line 163
    .line 164
    .line 165
    move-result v2

    .line 166
    iput v2, v4, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->mNumberOfRecords:I

    .line 167
    .line 168
    new-instance v2, Landroid/health/connect/ReadMedicalResourcesResponse;

    .line 169
    .line 170
    invoke-direct {v2, v0, v7, v6}, Landroid/health/connect/ReadMedicalResourcesResponse;-><init>(Ljava/util/List;Ljava/lang/String;I)V

    .line 171
    .line 172
    .line 173
    invoke-interface {v1, v2}, Landroid/health/connect/aidl/IReadMedicalResourcesResponseCallback;->onResult(Landroid/health/connect/ReadMedicalResourcesResponse;)V

    .line 174
    .line 175
    .line 176
    iput v5, v4, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->mHealthDataServiceApiStatus:I

    .line 177
    .line 178
    return-void

    .line 179
    :cond_b2
    new-instance v0, Ljava/lang/SecurityException;

    .line 180
    .line 181
    const-string v1, "Caller doesn\'t have permission to read or write medical data"

    .line 182
    .line 183
    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    .line 184
    .line 185
    .line 186
    throw v0
.end method

.method public final synthetic lambda$recordMatchmakingDenial$58(Landroid/os/UserHandle;ILandroid/content/AttributionSource;ILjava/lang/String;Ljava/util/Map;Landroid/health/connect/aidl/IEmptyResponseCallback;)V
    .registers 9

    .line 1
    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->enforceIsForegroundUser(Landroid/os/UserHandle;)V

    .line 2
    .line 3
    .line 4
    invoke-virtual {p0, p2, p3}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->verifyPackageNameFromUid(ILandroid/content/AttributionSource;)V

    .line 5
    .line 6
    .line 7
    iget-object p1, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mContext:Landroid/content/Context;

    .line 8
    .line 9
    const-string p3, "android.permission.MANAGE_HEALTH_DATA"

    .line 10
    .line 11
    const/4 v0, 0x0

    .line 12
    invoke-virtual {p1, p3, p4, p2, v0}, Landroid/content/Context;->enforcePermission(Ljava/lang/String;IILjava/lang/String;)V

    .line 13
    .line 14
    .line 15
    invoke-virtual {p5}, Ljava/lang/String;->isEmpty()Z

    .line 16
    .line 17
    .line 18
    move-result p1

    .line 19
    if-nez p1, :cond_20

    .line 20
    .line 21
    invoke-virtual {p0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->throwExceptionIfDataSyncInProgress()V

    .line 22
    .line 23
    .line 24
    iget-object p0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mMatchmakingManager:Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingManager;

    .line 25
    .line 26
    invoke-virtual {p0, p5, p6}, Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingManager;->recordMatchmakingDenial(Ljava/lang/String;Ljava/util/Map;)V

    .line 27
    .line 28
    .line 29
    invoke-interface {p7}, Landroid/health/connect/aidl/IEmptyResponseCallback;->onResult()V

    .line 30
    .line 31
    .line 32
    return-void

    .line 33
    :cond_20
    new-instance p0, Landroid/health/connect/HealthConnectException;

    .line 34
    .line 35
    const/4 p1, 0x3

    .line 36
    const-string p2, "Calling package name can\'t be empty."

    .line 37
    .line 38
    invoke-direct {p0, p1, p2}, Landroid/health/connect/HealthConnectException;-><init>(ILjava/lang/String;)V

    .line 39
    .line 40
    .line 41
    throw p0
.end method

.method public final logRecordTypeSpecificReadMetrics(Ljava/lang/String;Ljava/util/List;)V
    .registers 6

    .line 1
    filled-new-array {p2, p1}, [Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-static {v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->checkParamsNonNull([Ljava/lang/Object;)V

    .line 6
    .line 7
    .line 8
    invoke-interface {p2}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    .line 9
    .line 10
    .line 11
    move-result-object p2

    .line 12
    new-instance v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda40;

    .line 13
    .line 14
    const/16 v1, 0xb

    .line 15
    .line 16
    invoke-direct {v0, v1}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda40;-><init>(I)V

    .line 17
    .line 18
    .line 19
    invoke-static {v0}, Ljava/util/stream/Collectors;->groupingBy(Ljava/util/function/Function;)Ljava/util/stream/Collector;

    .line 20
    .line 21
    .line 22
    move-result-object v0

    .line 23
    invoke-interface {p2, v0}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    .line 24
    .line 25
    .line 26
    move-result-object p2

    .line 27
    check-cast p2, Ljava/util/Map;

    .line 28
    .line 29
    invoke-interface {p2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    .line 30
    .line 31
    .line 32
    move-result-object p2

    .line 33
    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 34
    .line 35
    .line 36
    move-result-object p2

    .line 37
    :goto_24
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    .line 38
    .line 39
    .line 40
    move-result v0

    .line 41
    if-eqz v0, :cond_4e

    .line 42
    .line 43
    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 44
    .line 45
    .line 46
    move-result-object v0

    .line 47
    check-cast v0, Ljava/util/Map$Entry;

    .line 48
    .line 49
    iget-object v1, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mInternalHealthConnectMappings:Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;

    .line 50
    .line 51
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 52
    .line 53
    .line 54
    move-result-object v2

    .line 55
    check-cast v2, Ljava/lang/Integer;

    .line 56
    .line 57
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    .line 58
    .line 59
    .line 60
    move-result v2

    .line 61
    invoke-virtual {v1, v2}, Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;->getDescriptorFor(I)Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;

    .line 62
    .line 63
    .line 64
    move-result-object v1

    .line 65
    iget-object v1, v1, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;->mRecordHelper:Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;

    .line 66
    .line 67
    iget-object v2, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mStatsLog:Landroid/health/HealthFitnessStatsLog;

    .line 68
    .line 69
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 70
    .line 71
    .line 72
    move-result-object v0

    .line 73
    check-cast v0, Ljava/util/List;

    .line 74
    .line 75
    invoke-virtual {v1, v2, v0, p1}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->logReadMetrics(Landroid/health/HealthFitnessStatsLog;Ljava/util/List;Ljava/lang/String;)V

    .line 76
    .line 77
    .line 78
    goto :goto_24

    .line 79
    :cond_4e
    return-void
.end method

.method public final logRecordTypeSpecificUpsertMetrics(Ljava/lang/String;Ljava/util/List;)V
    .registers 6

    .line 1
    filled-new-array {p2, p1}, [Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-static {v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->checkParamsNonNull([Ljava/lang/Object;)V

    .line 6
    .line 7
    .line 8
    invoke-interface {p2}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    .line 9
    .line 10
    .line 11
    move-result-object p2

    .line 12
    new-instance v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda40;

    .line 13
    .line 14
    const/16 v1, 0xb

    .line 15
    .line 16
    invoke-direct {v0, v1}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda40;-><init>(I)V

    .line 17
    .line 18
    .line 19
    invoke-static {v0}, Ljava/util/stream/Collectors;->groupingBy(Ljava/util/function/Function;)Ljava/util/stream/Collector;

    .line 20
    .line 21
    .line 22
    move-result-object v0

    .line 23
    invoke-interface {p2, v0}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    .line 24
    .line 25
    .line 26
    move-result-object p2

    .line 27
    check-cast p2, Ljava/util/Map;

    .line 28
    .line 29
    invoke-interface {p2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    .line 30
    .line 31
    .line 32
    move-result-object p2

    .line 33
    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 34
    .line 35
    .line 36
    move-result-object p2

    .line 37
    :goto_24
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    .line 38
    .line 39
    .line 40
    move-result v0

    .line 41
    if-eqz v0, :cond_4e

    .line 42
    .line 43
    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 44
    .line 45
    .line 46
    move-result-object v0

    .line 47
    check-cast v0, Ljava/util/Map$Entry;

    .line 48
    .line 49
    iget-object v1, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mInternalHealthConnectMappings:Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;

    .line 50
    .line 51
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 52
    .line 53
    .line 54
    move-result-object v2

    .line 55
    check-cast v2, Ljava/lang/Integer;

    .line 56
    .line 57
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    .line 58
    .line 59
    .line 60
    move-result v2

    .line 61
    invoke-virtual {v1, v2}, Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;->getDescriptorFor(I)Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;

    .line 62
    .line 63
    .line 64
    move-result-object v1

    .line 65
    iget-object v1, v1, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;->mRecordHelper:Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;

    .line 66
    .line 67
    iget-object v2, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mStatsLog:Landroid/health/HealthFitnessStatsLog;

    .line 68
    .line 69
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 70
    .line 71
    .line 72
    move-result-object v0

    .line 73
    check-cast v0, Ljava/util/List;

    .line 74
    .line 75
    invoke-virtual {v1, v2, v0, p1}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->logUpsertMetrics(Landroid/health/HealthFitnessStatsLog;Ljava/util/List;Ljava/lang/String;)V

    .line 76
    .line 77
    .line 78
    goto :goto_24

    .line 79
    :cond_4e
    return-void
.end method

.method public final queryAccessLogs(Ljava/lang/String;Landroid/health/connect/aidl/IAccessLogsResponseCallback;)V
    .registers 8

    .line 1
    filled-new-array {p1, p2}, [Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    invoke-static {p1}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->checkParamsNonNull([Ljava/lang/Object;)V

    .line 6
    .line 7
    .line 8
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 9
    .line 10
    .line 11
    new-instance p1, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;

    .line 12
    .line 13
    const/16 v0, 0x12

    .line 14
    .line 15
    invoke-direct {p1, v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;-><init>(I)V

    .line 16
    .line 17
    .line 18
    iput-object p2, p1, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;->f$0:Ljava/lang/Object;

    .line 19
    .line 20
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 21
    .line 22
    .line 23
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    .line 24
    .line 25
    .line 26
    move-result v0

    .line 27
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    .line 28
    .line 29
    .line 30
    move-result v1

    .line 31
    invoke-static {}, Landroid/os/Binder;->getCallingUserHandle()Landroid/os/UserHandle;

    .line 32
    .line 33
    .line 34
    move-result-object v2

    .line 35
    new-instance v3, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda4;

    .line 36
    .line 37
    const/4 v4, 0x6

    .line 38
    invoke-direct {v3, v4}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda4;-><init>(I)V

    .line 39
    .line 40
    .line 41
    iput-object p0, v3, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda4;->f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

    .line 42
    .line 43
    iput-object v2, v3, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda4;->f$1:Landroid/os/UserHandle;

    .line 44
    .line 45
    iput v1, v3, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda4;->f$2:I

    .line 46
    .line 47
    iput v0, v3, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda4;->f$3:I

    .line 48
    .line 49
    iput-object p2, v3, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda4;->f$4:Ljava/lang/Object;

    .line 50
    .line 51
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 52
    .line 53
    .line 54
    invoke-virtual {p0, v3, p1}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->scheduleControllerTaskWithExceptionHandling(Lcom/android/server/healthconnect/HealthConnectServiceImpl$Task;Lcom/android/server/healthconnect/HealthConnectServiceImpl$ErrorCallback;)V

    .line 55
    .line 56
    .line 57
    return-void
.end method

.method public final queryAllMedicalResourceTypeInfos(Landroid/health/connect/aidl/IMedicalResourceTypeInfosCallback;)V
    .registers 8

    .line 1
    filled-new-array {p1}, [Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-static {v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->checkParamsNonNull([Ljava/lang/Object;)V

    .line 6
    .line 7
    .line 8
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 9
    .line 10
    .line 11
    new-instance v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;

    .line 12
    .line 13
    const/16 v1, 0x15

    .line 14
    .line 15
    invoke-direct {v0, v1}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;-><init>(I)V

    .line 16
    .line 17
    .line 18
    iput-object p1, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;->f$0:Ljava/lang/Object;

    .line 19
    .line 20
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 21
    .line 22
    .line 23
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    .line 24
    .line 25
    .line 26
    move-result v1

    .line 27
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    .line 28
    .line 29
    .line 30
    move-result v2

    .line 31
    invoke-static {}, Landroid/os/Binder;->getCallingUserHandle()Landroid/os/UserHandle;

    .line 32
    .line 33
    .line 34
    move-result-object v3

    .line 35
    new-instance v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda4;

    .line 36
    .line 37
    const/4 v5, 0x7

    .line 38
    invoke-direct {v4, v5}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda4;-><init>(I)V

    .line 39
    .line 40
    .line 41
    iput-object p0, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda4;->f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

    .line 42
    .line 43
    iput-object v3, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda4;->f$1:Landroid/os/UserHandle;

    .line 44
    .line 45
    iput v2, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda4;->f$2:I

    .line 46
    .line 47
    iput v1, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda4;->f$3:I

    .line 48
    .line 49
    iput-object p1, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda4;->f$4:Ljava/lang/Object;

    .line 50
    .line 51
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 52
    .line 53
    .line 54
    invoke-virtual {p0, v4, v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->scheduleControllerTaskWithExceptionHandling(Lcom/android/server/healthconnect/HealthConnectServiceImpl$Task;Lcom/android/server/healthconnect/HealthConnectServiceImpl$ErrorCallback;)V

    .line 55
    .line 56
    .line 57
    return-void
.end method

.method public final queryAllRecordTypesInfo(Landroid/content/AttributionSource;Landroid/health/connect/aidl/IRecordTypeInfoResponseCallback;)V
    .registers 10

    .line 1
    filled-new-array {p2}, [Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-static {v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->checkParamsNonNull([Ljava/lang/Object;)V

    .line 6
    .line 7
    .line 8
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 9
    .line 10
    .line 11
    new-instance v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;

    .line 12
    .line 13
    const/4 v1, 0x1

    .line 14
    invoke-direct {v0, v1}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;-><init>(I)V

    .line 15
    .line 16
    .line 17
    iput-object p2, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;->f$0:Ljava/lang/Object;

    .line 18
    .line 19
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 20
    .line 21
    .line 22
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    .line 23
    .line 24
    .line 25
    move-result v1

    .line 26
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    .line 27
    .line 28
    .line 29
    move-result v2

    .line 30
    invoke-static {}, Landroid/os/Binder;->getCallingUserHandle()Landroid/os/UserHandle;

    .line 31
    .line 32
    .line 33
    move-result-object v3

    .line 34
    invoke-virtual {p1}, Landroid/content/AttributionSource;->getPackageName()Ljava/lang/String;

    .line 35
    .line 36
    .line 37
    move-result-object v4

    .line 38
    invoke-static {v4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 39
    .line 40
    .line 41
    new-instance v5, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda11;

    .line 42
    .line 43
    const/4 v6, 0x0

    .line 44
    invoke-direct {v5, v6}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda11;-><init>(I)V

    .line 45
    .line 46
    .line 47
    iput-object p0, v5, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda11;->f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

    .line 48
    .line 49
    iput-object v3, v5, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda11;->f$1:Landroid/os/UserHandle;

    .line 50
    .line 51
    iput v1, v5, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda11;->f$2:I

    .line 52
    .line 53
    iput-object p1, v5, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda11;->f$3:Landroid/content/AttributionSource;

    .line 54
    .line 55
    iput v2, v5, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda11;->f$4:I

    .line 56
    .line 57
    iput-object p2, v5, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda11;->f$5:Ljava/lang/Object;

    .line 58
    .line 59
    iput-object v4, v5, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda11;->f$6:Ljava/lang/Object;

    .line 60
    .line 61
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 62
    .line 63
    .line 64
    invoke-virtual {p0, v5, v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->scheduleControllerTaskWithExceptionHandling(Lcom/android/server/healthconnect/HealthConnectServiceImpl$Task;Lcom/android/server/healthconnect/HealthConnectServiceImpl$ErrorCallback;)V

    .line 65
    .line 66
    .line 67
    return-void
.end method

.method public final queryDocumentProviders(Landroid/os/UserHandle;Landroid/health/connect/exportimport/IQueryDocumentProvidersCallback;)V
    .registers 8

    .line 1
    filled-new-array {p1, p2}, [Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    invoke-static {p1}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->checkParamsNonNull([Ljava/lang/Object;)V

    .line 6
    .line 7
    .line 8
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 9
    .line 10
    .line 11
    new-instance p1, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;

    .line 12
    .line 13
    const/4 v0, 0x5

    .line 14
    invoke-direct {p1, v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;-><init>(I)V

    .line 15
    .line 16
    .line 17
    iput-object p2, p1, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;->f$0:Ljava/lang/Object;

    .line 18
    .line 19
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 20
    .line 21
    .line 22
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    .line 23
    .line 24
    .line 25
    move-result v0

    .line 26
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    .line 27
    .line 28
    .line 29
    move-result v1

    .line 30
    invoke-static {}, Landroid/os/Binder;->getCallingUserHandle()Landroid/os/UserHandle;

    .line 31
    .line 32
    .line 33
    move-result-object v2

    .line 34
    new-instance v3, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda4;

    .line 35
    .line 36
    const/4 v4, 0x2

    .line 37
    invoke-direct {v3, v4}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda4;-><init>(I)V

    .line 38
    .line 39
    .line 40
    iput-object p0, v3, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda4;->f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

    .line 41
    .line 42
    iput-object v2, v3, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda4;->f$1:Landroid/os/UserHandle;

    .line 43
    .line 44
    iput v1, v3, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda4;->f$2:I

    .line 45
    .line 46
    iput v0, v3, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda4;->f$3:I

    .line 47
    .line 48
    iput-object p2, v3, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda4;->f$4:Ljava/lang/Object;

    .line 49
    .line 50
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 51
    .line 52
    .line 53
    invoke-virtual {p0, v3, p1}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->scheduleControllerTaskWithExceptionHandling(Lcom/android/server/healthconnect/HealthConnectServiceImpl$Task;Lcom/android/server/healthconnect/HealthConnectServiceImpl$ErrorCallback;)V

    .line 54
    .line 55
    .line 56
    return-void
.end method

.method public final readDeviceRecords(Landroid/content/AttributionSource;Landroid/health/connect/aidl/ReadRecordsRequestParcel;Landroid/health/connect/aidl/IReadRecordsResponseCallback;)V
    .registers 12

    .line 1
    filled-new-array {p1, p2, p3}, [Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-static {v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->checkParamsNonNull([Ljava/lang/Object;)V

    .line 6
    .line 7
    .line 8
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    .line 9
    .line 10
    .line 11
    move-result v5

    .line 12
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    .line 13
    .line 14
    .line 15
    move-result v0

    .line 16
    invoke-static {}, Landroid/os/Binder;->getCallingUserHandle()Landroid/os/UserHandle;

    .line 17
    .line 18
    .line 19
    move-result-object v1

    .line 20
    const-string v2, "android.permission.MANAGE_HEALTH_DATA"

    .line 21
    .line 22
    invoke-virtual {p0, v2, v5, v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->isPermissionGranted(Ljava/lang/String;II)Z

    .line 23
    .line 24
    .line 25
    move-result v6

    .line 26
    invoke-virtual {p1}, Landroid/content/AttributionSource;->getPackageName()Ljava/lang/String;

    .line 27
    .line 28
    .line 29
    move-result-object v2

    .line 30
    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 31
    .line 32
    .line 33
    new-instance v3, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;

    .line 34
    .line 35
    const/4 v4, 0x0

    .line 36
    invoke-direct {v3, v4, v4}, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;-><init>(IZ)V

    .line 37
    .line 38
    .line 39
    iget-object v4, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mStatsLog:Landroid/health/HealthFitnessStatsLog;

    .line 40
    .line 41
    iput-object v4, v3, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->mStatsLog:Landroid/health/HealthFitnessStatsLog;

    .line 42
    .line 43
    invoke-virtual {v3, v2}, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->setPackageName(Ljava/lang/String;)V

    .line 44
    .line 45
    .line 46
    invoke-virtual {p0, v2}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->getUnmaskingFunction(Ljava/lang/String;)Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda73;

    .line 47
    .line 48
    .line 49
    move-result-object v4

    .line 50
    invoke-virtual {p2, v4}, Landroid/health/connect/aidl/ReadRecordsRequestParcel;->toUnmasked(Ljava/util/function/Function;)Landroid/health/connect/aidl/ReadRecordsRequestParcel;

    .line 51
    .line 52
    .line 53
    move-result-object p2

    .line 54
    move-object v4, v2

    .line 55
    new-instance v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda3;

    .line 56
    .line 57
    const/4 v7, 0x2

    .line 58
    invoke-direct {v2, v7}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda3;-><init>(I)V

    .line 59
    .line 60
    .line 61
    iput-object p0, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda3;->f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

    .line 62
    .line 63
    iput-object v1, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda3;->f$1:Landroid/os/UserHandle;

    .line 64
    .line 65
    iput v5, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda3;->f$2:I

    .line 66
    .line 67
    iput-object p1, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda3;->f$3:Landroid/content/AttributionSource;

    .line 68
    .line 69
    iput-object v4, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda3;->f$4:Ljava/lang/String;

    .line 70
    .line 71
    iput v0, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda3;->f$5:I

    .line 72
    .line 73
    iput-object p2, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda3;->f$6:Ljava/lang/Object;

    .line 74
    .line 75
    iput-object v3, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda3;->f$8:Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;

    .line 76
    .line 77
    iput-object p3, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda3;->f$7:Ljava/lang/Object;

    .line 78
    .line 79
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 80
    .line 81
    .line 82
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 83
    .line 84
    .line 85
    new-instance v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda21;

    .line 86
    .line 87
    const/4 p1, 0x1

    .line 88
    invoke-direct {v4, p1}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda21;-><init>(I)V

    .line 89
    .line 90
    .line 91
    iput-object p3, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda21;->f$0:Landroid/health/connect/aidl/IReadRecordsResponseCallback;

    .line 92
    .line 93
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 94
    .line 95
    .line 96
    move-object v1, p0

    .line 97
    invoke-virtual/range {v1 .. v6}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->scheduleLoggingHealthDataApiErrors(Lcom/android/server/healthconnect/HealthConnectServiceImpl$Task;Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;Lcom/android/server/healthconnect/HealthConnectServiceImpl$ErrorCallback;IZ)V

    .line 98
    .line 99
    .line 100
    return-void
.end method

.method public final readMedicalResourcesByIds(Landroid/content/AttributionSource;Ljava/util/List;Landroid/health/connect/aidl/IReadMedicalResourcesResponseCallback;)V
    .registers 13

    .line 1
    filled-new-array {p1, p2, p3}, [Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-static {v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->checkParamsNonNull([Ljava/lang/Object;)V

    .line 6
    .line 7
    .line 8
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 9
    .line 10
    .line 11
    new-instance v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;

    .line 12
    .line 13
    const/16 v0, 0x16

    .line 14
    .line 15
    invoke-direct {v4, v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;-><init>(I)V

    .line 16
    .line 17
    .line 18
    iput-object p3, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;->f$0:Ljava/lang/Object;

    .line 19
    .line 20
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 21
    .line 22
    .line 23
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    .line 24
    .line 25
    .line 26
    move-result v5

    .line 27
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    .line 28
    .line 29
    .line 30
    move-result v0

    .line 31
    invoke-static {}, Landroid/os/Binder;->getCallingUserHandle()Landroid/os/UserHandle;

    .line 32
    .line 33
    .line 34
    move-result-object v1

    .line 35
    const-string v2, "android.permission.MANAGE_HEALTH_DATA"

    .line 36
    .line 37
    invoke-virtual {p0, v2, v5, v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->isPermissionGranted(Ljava/lang/String;II)Z

    .line 38
    .line 39
    .line 40
    move-result v6

    .line 41
    invoke-virtual {p1}, Landroid/content/AttributionSource;->getPackageName()Ljava/lang/String;

    .line 42
    .line 43
    .line 44
    move-result-object v2

    .line 45
    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 46
    .line 47
    .line 48
    new-instance v3, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;

    .line 49
    .line 50
    const/16 v7, 0xf

    .line 51
    .line 52
    invoke-direct {v3, v7, v6}, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;-><init>(IZ)V

    .line 53
    .line 54
    .line 55
    iget-object v7, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mStatsLog:Landroid/health/HealthFitnessStatsLog;

    .line 56
    .line 57
    iput-object v7, v3, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->mStatsLog:Landroid/health/HealthFitnessStatsLog;

    .line 58
    .line 59
    invoke-virtual {v3, v2}, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->setPackageName(Ljava/lang/String;)V

    .line 60
    .line 61
    .line 62
    move-object v7, v2

    .line 63
    new-instance v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda52;

    .line 64
    .line 65
    const/4 v8, 0x1

    .line 66
    invoke-direct {v2, v8}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda52;-><init>(I)V

    .line 67
    .line 68
    .line 69
    iput-object p0, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda52;->f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

    .line 70
    .line 71
    iput-object p2, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda52;->f$1:Ljava/util/List;

    .line 72
    .line 73
    iput-object p3, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda52;->f$2:Ljava/lang/Object;

    .line 74
    .line 75
    iput-object v4, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda52;->f$10:Ljava/lang/Object;

    .line 76
    .line 77
    iput-object v1, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda52;->f$3:Landroid/os/UserHandle;

    .line 78
    .line 79
    iput v5, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda52;->f$4:I

    .line 80
    .line 81
    iput-object p1, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda52;->f$5:Landroid/content/AttributionSource;

    .line 82
    .line 83
    iput-boolean v6, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda52;->f$6:Z

    .line 84
    .line 85
    iput-object v3, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda52;->f$7:Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;

    .line 86
    .line 87
    iput v0, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda52;->f$8:I

    .line 88
    .line 89
    iput-object v7, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda52;->f$9:Ljava/lang/String;

    .line 90
    .line 91
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 92
    .line 93
    .line 94
    move-object v1, p0

    .line 95
    invoke-virtual/range {v1 .. v6}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->scheduleLoggingHealthDataApiErrors(Lcom/android/server/healthconnect/HealthConnectServiceImpl$Task;Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;Lcom/android/server/healthconnect/HealthConnectServiceImpl$ErrorCallback;IZ)V

    .line 96
    .line 97
    .line 98
    return-void
.end method

.method public final readMedicalResourcesByRequest(Landroid/content/AttributionSource;Landroid/health/connect/aidl/ReadMedicalResourcesRequestParcel;Landroid/health/connect/aidl/IReadMedicalResourcesResponseCallback;)V
    .registers 13

    .line 1
    filled-new-array {p1, p2, p3}, [Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-static {v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->checkParamsNonNull([Ljava/lang/Object;)V

    .line 6
    .line 7
    .line 8
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 9
    .line 10
    .line 11
    new-instance v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;

    .line 12
    .line 13
    const/16 v0, 0x16

    .line 14
    .line 15
    invoke-direct {v4, v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;-><init>(I)V

    .line 16
    .line 17
    .line 18
    iput-object p3, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;->f$0:Ljava/lang/Object;

    .line 19
    .line 20
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 21
    .line 22
    .line 23
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    .line 24
    .line 25
    .line 26
    move-result v5

    .line 27
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    .line 28
    .line 29
    .line 30
    move-result v0

    .line 31
    invoke-static {}, Landroid/os/Binder;->getCallingUserHandle()Landroid/os/UserHandle;

    .line 32
    .line 33
    .line 34
    move-result-object v1

    .line 35
    const-string v2, "android.permission.MANAGE_HEALTH_DATA"

    .line 36
    .line 37
    invoke-virtual {p0, v2, v5, v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->isPermissionGranted(Ljava/lang/String;II)Z

    .line 38
    .line 39
    .line 40
    move-result v6

    .line 41
    invoke-virtual {p1}, Landroid/content/AttributionSource;->getPackageName()Ljava/lang/String;

    .line 42
    .line 43
    .line 44
    move-result-object v2

    .line 45
    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 46
    .line 47
    .line 48
    new-instance v3, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;

    .line 49
    .line 50
    const/16 v7, 0x10

    .line 51
    .line 52
    invoke-direct {v3, v7, v6}, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;-><init>(IZ)V

    .line 53
    .line 54
    .line 55
    iget-object v7, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mStatsLog:Landroid/health/HealthFitnessStatsLog;

    .line 56
    .line 57
    iput-object v7, v3, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->mStatsLog:Landroid/health/HealthFitnessStatsLog;

    .line 58
    .line 59
    invoke-virtual {v3, v2}, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->setPackageName(Ljava/lang/String;)V

    .line 60
    .line 61
    .line 62
    move-object v7, v2

    .line 63
    new-instance v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda8;

    .line 64
    .line 65
    const/4 v8, 0x0

    .line 66
    invoke-direct {v2, v8}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda8;-><init>(I)V

    .line 67
    .line 68
    .line 69
    iput-object p0, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda8;->f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

    .line 70
    .line 71
    iput-object v1, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda8;->f$1:Landroid/os/UserHandle;

    .line 72
    .line 73
    iput v5, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda8;->f$2:I

    .line 74
    .line 75
    iput-object p1, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda8;->f$3:Landroid/content/AttributionSource;

    .line 76
    .line 77
    iput-object p2, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda8;->f$4:Ljava/lang/Object;

    .line 78
    .line 79
    iput-object v3, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda8;->f$5:Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;

    .line 80
    .line 81
    iput-boolean v6, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda8;->f$6:Z

    .line 82
    .line 83
    iput v0, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda8;->f$7:I

    .line 84
    .line 85
    iput-object v7, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda8;->f$8:Ljava/lang/String;

    .line 86
    .line 87
    iput-object p3, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda8;->f$9:Ljava/lang/Object;

    .line 88
    .line 89
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 90
    .line 91
    .line 92
    move-object v1, p0

    .line 93
    invoke-virtual/range {v1 .. v6}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->scheduleLoggingHealthDataApiErrors(Lcom/android/server/healthconnect/HealthConnectServiceImpl$Task;Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;Lcom/android/server/healthconnect/HealthConnectServiceImpl$ErrorCallback;IZ)V

    .line 94
    .line 95
    .line 96
    return-void
.end method

.method public final readRecords(Landroid/content/AttributionSource;Landroid/health/connect/aidl/ReadRecordsRequestParcel;Landroid/health/connect/aidl/IReadRecordsResponseCallback;)V
    .registers 13

    .line 1
    filled-new-array {p1, p2, p3}, [Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-static {v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->checkParamsNonNull([Ljava/lang/Object;)V

    .line 6
    .line 7
    .line 8
    new-instance v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda21;

    .line 9
    .line 10
    const/4 v0, 0x0

    .line 11
    invoke-direct {v4, v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda21;-><init>(I)V

    .line 12
    .line 13
    .line 14
    iput-object p3, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda21;->f$0:Landroid/health/connect/aidl/IReadRecordsResponseCallback;

    .line 15
    .line 16
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 17
    .line 18
    .line 19
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    .line 20
    .line 21
    .line 22
    move-result v5

    .line 23
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    .line 24
    .line 25
    .line 26
    move-result v0

    .line 27
    invoke-static {}, Landroid/os/Binder;->getCallingUserHandle()Landroid/os/UserHandle;

    .line 28
    .line 29
    .line 30
    move-result-object v1

    .line 31
    const-string v2, "android.permission.MANAGE_HEALTH_DATA"

    .line 32
    .line 33
    invoke-virtual {p0, v2, v5, v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->isPermissionGranted(Ljava/lang/String;II)Z

    .line 34
    .line 35
    .line 36
    move-result v6

    .line 37
    invoke-virtual {p1}, Landroid/content/AttributionSource;->getPackageName()Ljava/lang/String;

    .line 38
    .line 39
    .line 40
    move-result-object v2

    .line 41
    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 42
    .line 43
    .line 44
    new-instance v3, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;

    .line 45
    .line 46
    const/4 v7, 0x7

    .line 47
    invoke-direct {v3, v7, v6}, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;-><init>(IZ)V

    .line 48
    .line 49
    .line 50
    iget-object v7, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mStatsLog:Landroid/health/HealthFitnessStatsLog;

    .line 51
    .line 52
    iput-object v7, v3, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->mStatsLog:Landroid/health/HealthFitnessStatsLog;

    .line 53
    .line 54
    invoke-virtual {v3, v2}, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->setPackageName(Ljava/lang/String;)V

    .line 55
    .line 56
    .line 57
    invoke-virtual {p0, v2}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->getUnmaskingFunction(Ljava/lang/String;)Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda73;

    .line 58
    .line 59
    .line 60
    move-result-object v7

    .line 61
    invoke-virtual {p2, v7}, Landroid/health/connect/aidl/ReadRecordsRequestParcel;->toUnmasked(Ljava/util/function/Function;)Landroid/health/connect/aidl/ReadRecordsRequestParcel;

    .line 62
    .line 63
    .line 64
    move-result-object p2

    .line 65
    move-object v7, v2

    .line 66
    new-instance v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda8;

    .line 67
    .line 68
    const/4 v8, 0x1

    .line 69
    invoke-direct {v2, v8}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda8;-><init>(I)V

    .line 70
    .line 71
    .line 72
    iput-object p0, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda8;->f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

    .line 73
    .line 74
    iput-object v1, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda8;->f$1:Landroid/os/UserHandle;

    .line 75
    .line 76
    iput v5, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda8;->f$2:I

    .line 77
    .line 78
    iput-object p1, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda8;->f$3:Landroid/content/AttributionSource;

    .line 79
    .line 80
    iput-boolean v6, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda8;->f$6:Z

    .line 81
    .line 82
    iput-object v3, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda8;->f$5:Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;

    .line 83
    .line 84
    iput-object p2, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda8;->f$4:Ljava/lang/Object;

    .line 85
    .line 86
    iput v0, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda8;->f$7:I

    .line 87
    .line 88
    iput-object v7, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda8;->f$8:Ljava/lang/String;

    .line 89
    .line 90
    iput-object p3, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda8;->f$9:Ljava/lang/Object;

    .line 91
    .line 92
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 93
    .line 94
    .line 95
    move-object v1, p0

    .line 96
    invoke-virtual/range {v1 .. v6}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->scheduleLoggingHealthDataApiErrors(Lcom/android/server/healthconnect/HealthConnectServiceImpl$Task;Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;Lcom/android/server/healthconnect/HealthConnectServiceImpl$ErrorCallback;IZ)V

    .line 97
    .line 98
    .line 99
    return-void
.end method

.method public final recordMatchmakingDenial(Landroid/content/AttributionSource;Ljava/lang/String;Ljava/util/Map;Landroid/health/connect/aidl/IEmptyResponseCallback;)V
    .registers 13

    .line 1
    filled-new-array {p1, p2, p4}, [Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-static {v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->checkParamsNonNull([Ljava/lang/Object;)V

    .line 6
    .line 7
    .line 8
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    .line 9
    .line 10
    .line 11
    move-result v0

    .line 12
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    .line 13
    .line 14
    .line 15
    move-result v1

    .line 16
    invoke-static {}, Landroid/os/Binder;->getCallingUserHandle()Landroid/os/UserHandle;

    .line 17
    .line 18
    .line 19
    move-result-object v2

    .line 20
    invoke-static {p4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 21
    .line 22
    .line 23
    new-instance v3, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;

    .line 24
    .line 25
    const/4 v4, 0x0

    .line 26
    invoke-direct {v3, v4}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;-><init>(I)V

    .line 27
    .line 28
    .line 29
    iput-object p4, v3, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;->f$0:Ljava/lang/Object;

    .line 30
    .line 31
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 32
    .line 33
    .line 34
    invoke-interface {p3}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    .line 35
    .line 36
    .line 37
    move-result-object p3

    .line 38
    invoke-interface {p3}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    .line 39
    .line 40
    .line 41
    move-result-object p3

    .line 42
    new-instance v5, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda2;

    .line 43
    .line 44
    const/4 v6, 0x1

    .line 45
    invoke-direct {v5, v6}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda2;-><init>(I)V

    .line 46
    .line 47
    .line 48
    iput-object p0, v5, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda2;->f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

    .line 49
    .line 50
    iput-object p2, v5, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda2;->f$1:Ljava/lang/String;

    .line 51
    .line 52
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 53
    .line 54
    .line 55
    new-instance v7, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda40;

    .line 56
    .line 57
    invoke-direct {v7, v4}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda40;-><init>(I)V

    .line 58
    .line 59
    .line 60
    invoke-static {v5, v7}, Ljava/util/stream/Collectors;->toMap(Ljava/util/function/Function;Ljava/util/function/Function;)Ljava/util/stream/Collector;

    .line 61
    .line 62
    .line 63
    move-result-object v4

    .line 64
    invoke-interface {p3, v4}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    .line 65
    .line 66
    .line 67
    move-result-object p3

    .line 68
    check-cast p3, Ljava/util/Map;

    .line 69
    .line 70
    new-instance v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda36;

    .line 71
    .line 72
    invoke-direct {v4, v6}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda36;-><init>(I)V

    .line 73
    .line 74
    .line 75
    iput-object p0, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda36;->f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

    .line 76
    .line 77
    iput-object v2, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda36;->f$1:Landroid/os/UserHandle;

    .line 78
    .line 79
    iput v0, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda36;->f$2:I

    .line 80
    .line 81
    iput-object p1, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda36;->f$3:Landroid/content/AttributionSource;

    .line 82
    .line 83
    iput v1, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda36;->f$4:I

    .line 84
    .line 85
    iput-object p2, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda36;->f$5:Ljava/lang/Object;

    .line 86
    .line 87
    iput-object p3, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda36;->f$6:Ljava/lang/Object;

    .line 88
    .line 89
    iput-object p4, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda36;->f$7:Ljava/lang/Object;

    .line 90
    .line 91
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 92
    .line 93
    .line 94
    invoke-virtual {p0, v4, v3}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->scheduleControllerTaskWithExceptionHandling(Lcom/android/server/healthconnect/HealthConnectServiceImpl$Task;Lcom/android/server/healthconnect/HealthConnectServiceImpl$ErrorCallback;)V

    .line 95
    .line 96
    .line 97
    return-void
.end method

.method public final restoreChanges(Ljava/util/List;Landroid/health/connect/aidl/IEmptyResponseCallback;)V
    .registers 9

    .line 1
    filled-new-array {p1}, [Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-static {v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->checkParamsNonNull([Ljava/lang/Object;)V

    .line 6
    .line 7
    .line 8
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    .line 9
    .line 10
    .line 11
    move-result v0

    .line 12
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    .line 13
    .line 14
    .line 15
    move-result v1

    .line 16
    invoke-static {}, Landroid/os/Binder;->getCallingUserHandle()Landroid/os/UserHandle;

    .line 17
    .line 18
    .line 19
    move-result-object v2

    .line 20
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 21
    .line 22
    .line 23
    new-instance v3, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;

    .line 24
    .line 25
    const/4 v4, 0x0

    .line 26
    invoke-direct {v3, v4}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;-><init>(I)V

    .line 27
    .line 28
    .line 29
    iput-object p2, v3, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;->f$0:Ljava/lang/Object;

    .line 30
    .line 31
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 32
    .line 33
    .line 34
    new-instance v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda27;

    .line 35
    .line 36
    const/4 v5, 0x1

    .line 37
    invoke-direct {v4, v5}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda27;-><init>(I)V

    .line 38
    .line 39
    .line 40
    iput-object p0, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda27;->f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

    .line 41
    .line 42
    iput-object v2, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda27;->f$1:Landroid/os/UserHandle;

    .line 43
    .line 44
    iput v1, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda27;->f$2:I

    .line 45
    .line 46
    iput v0, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda27;->f$3:I

    .line 47
    .line 48
    iput-object p1, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda27;->f$4:Ljava/lang/Object;

    .line 49
    .line 50
    iput-object p2, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda27;->f$5:Ljava/lang/Object;

    .line 51
    .line 52
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 53
    .line 54
    .line 55
    invoke-virtual {p0, v4, v3}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->scheduleControllerTaskWithExceptionHandling(Lcom/android/server/healthconnect/HealthConnectServiceImpl$Task;Lcom/android/server/healthconnect/HealthConnectServiceImpl$ErrorCallback;)V

    .line 56
    .line 57
    .line 58
    return-void
.end method

.method public final restoreLatestMetadata(Landroid/health/connect/backuprestore/BackupMetadata;Landroid/health/connect/aidl/IEmptyResponseCallback;)V
    .registers 9

    .line 1
    filled-new-array {p1}, [Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-static {v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->checkParamsNonNull([Ljava/lang/Object;)V

    .line 6
    .line 7
    .line 8
    filled-new-array {p2}, [Ljava/lang/Object;

    .line 9
    .line 10
    .line 11
    move-result-object v0

    .line 12
    invoke-static {v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->checkParamsNonNull([Ljava/lang/Object;)V

    .line 13
    .line 14
    .line 15
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    .line 16
    .line 17
    .line 18
    move-result v0

    .line 19
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    .line 20
    .line 21
    .line 22
    move-result v1

    .line 23
    invoke-static {}, Landroid/os/Binder;->getCallingUserHandle()Landroid/os/UserHandle;

    .line 24
    .line 25
    .line 26
    move-result-object v2

    .line 27
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    new-instance v3, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;

    .line 31
    .line 32
    const/4 v4, 0x0

    .line 33
    invoke-direct {v3, v4}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;-><init>(I)V

    .line 34
    .line 35
    .line 36
    iput-object p2, v3, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;->f$0:Ljava/lang/Object;

    .line 37
    .line 38
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 39
    .line 40
    .line 41
    new-instance v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda27;

    .line 42
    .line 43
    const/4 v5, 0x4

    .line 44
    invoke-direct {v4, v5}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda27;-><init>(I)V

    .line 45
    .line 46
    .line 47
    iput-object p0, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda27;->f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

    .line 48
    .line 49
    iput-object v2, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda27;->f$1:Landroid/os/UserHandle;

    .line 50
    .line 51
    iput v1, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda27;->f$2:I

    .line 52
    .line 53
    iput v0, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda27;->f$3:I

    .line 54
    .line 55
    iput-object p1, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda27;->f$4:Ljava/lang/Object;

    .line 56
    .line 57
    iput-object p2, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda27;->f$5:Ljava/lang/Object;

    .line 58
    .line 59
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 60
    .line 61
    .line 62
    invoke-virtual {p0, v4, v3}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->scheduleControllerTaskWithExceptionHandling(Lcom/android/server/healthconnect/HealthConnectServiceImpl$Task;Lcom/android/server/healthconnect/HealthConnectServiceImpl$ErrorCallback;)V

    .line 63
    .line 64
    .line 65
    return-void
.end method

.method public final revokeAllHealthPermissions(Ljava/lang/String;Ljava/lang/String;Landroid/os/UserHandle;)V
    .registers 5

    .line 1
    filled-new-array {p1, p3}, [Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-static {v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->checkParamsNonNull([Ljava/lang/Object;)V

    .line 6
    .line 7
    .line 8
    invoke-virtual {p0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->throwIllegalStateExceptionIfDataSyncInProgress()V

    .line 9
    .line 10
    .line 11
    iget-object p0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mPermissionHelper:Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;

    .line 12
    .line 13
    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;->revokeAllHealthPermissions(Ljava/lang/String;Ljava/lang/String;Landroid/os/UserHandle;)Z

    .line 14
    .line 15
    .line 16
    return-void
.end method

.method public final revokeHealthPermission(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/os/UserHandle;)V
    .registers 15

    .line 1
    filled-new-array {p1, p2, p4}, [Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-static {v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->checkParamsNonNull([Ljava/lang/Object;)V

    .line 6
    .line 7
    .line 8
    invoke-virtual {p0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->throwIllegalStateExceptionIfDataSyncInProgress()V

    .line 9
    .line 10
    .line 11
    iget-object v1, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mPermissionHelper:Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;

    .line 12
    .line 13
    const-string p0, "revokeHealthPermission"

    .line 14
    .line 15
    invoke-virtual {v1, p0}, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;->enforceManageHealthPermissions(Ljava/lang/String;)V

    .line 16
    .line 17
    .line 18
    invoke-virtual {v1, p2}, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;->enforceValidHealthPermission(Ljava/lang/String;)V

    .line 19
    .line 20
    .line 21
    invoke-virtual {p4}, Landroid/os/UserHandle;->getIdentifier()I

    .line 22
    .line 23
    .line 24
    move-result p0

    .line 25
    invoke-virtual {v1, p0}, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;->handleIncomingUser(I)I

    .line 26
    .line 27
    .line 28
    move-result p0

    .line 29
    invoke-static {p0}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    .line 30
    .line 31
    .line 32
    move-result-object v7

    .line 33
    invoke-virtual {v1, p1, v7}, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;->enforceValidPackage(Ljava/lang/String;Landroid/os/UserHandle;)V

    .line 34
    .line 35
    .line 36
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    .line 37
    .line 38
    .line 39
    move-result-wide v8

    .line 40
    :try_start_27
    iget-object p0, v1, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;->mContext:Landroid/content/Context;

    .line 41
    .line 42
    const/4 v0, 0x0

    .line 43
    invoke-virtual {p0, v7, v0}, Landroid/content/Context;->createContextAsUser(Landroid/os/UserHandle;I)Landroid/content/Context;

    .line 44
    .line 45
    .line 46
    move-result-object p0

    .line 47
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    .line 48
    .line 49
    .line 50
    move-result-object p0

    .line 51
    invoke-virtual {p0, p2, p1}, Landroid/content/pm/PackageManager;->checkPermission(Ljava/lang/String;Ljava/lang/String;)I

    .line 52
    .line 53
    .line 54
    move-result p0

    .line 55
    const/4 v2, -0x1

    .line 56
    const/4 v3, 0x1

    .line 57
    if-ne p0, v2, :cond_3b

    .line 58
    .line 59
    move v0, v3

    .line 60
    :cond_3b
    iget-object p0, v1, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;->mPackageManager:Landroid/content/pm/PackageManager;

    .line 61
    .line 62
    invoke-virtual {p0, p2, p1, v7}, Landroid/content/pm/PackageManager;->getPermissionFlags(Ljava/lang/String;Ljava/lang/String;Landroid/os/UserHandle;)I

    .line 63
    .line 64
    .line 65
    move-result p0

    .line 66
    if-nez v0, :cond_4e

    .line 67
    .line 68
    iget-object v2, v1, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;->mPackageManager:Landroid/content/pm/PackageManager;

    .line 69
    .line 70
    if-nez p3, :cond_4a

    .line 71
    .line 72
    const-string v4, "Unknown Reason"

    .line 73
    .line 74
    goto :goto_4b

    .line 75
    :cond_4a
    move-object v4, p3

    .line 76
    :goto_4b
    invoke-virtual {v2, p1, p2, v7, v4}, Landroid/content/pm/PackageManager;->revokeRuntimePermission(Ljava/lang/String;Ljava/lang/String;Landroid/os/UserHandle;Ljava/lang/String;)V

    .line 77
    .line 78
    .line 79
    :cond_4e
    if-eqz v0, :cond_57

    .line 80
    .line 81
    and-int/lit8 v0, p0, 0x1

    .line 82
    .line 83
    if-eqz v0, :cond_57

    .line 84
    .line 85
    or-int/lit8 p0, p0, 0x2

    .line 86
    .line 87
    goto :goto_58

    .line 88
    :cond_57
    or-int/2addr p0, v3

    .line 89
    :goto_58
    const v0, -0x20001

    .line 90
    .line 91
    .line 92
    and-int v5, p0, v0

    .line 93
    .line 94
    iget-object v2, v1, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;->mPackageManager:Landroid/content/pm/PackageManager;

    .line 95
    .line 96
    move v6, v5

    .line 97
    const v5, 0x20003

    .line 98
    .line 99
    .line 100
    move-object v4, p1

    .line 101
    move-object v3, p2

    .line 102
    invoke-virtual/range {v2 .. v7}, Landroid/content/pm/PackageManager;->updatePermissionFlags(Ljava/lang/String;Ljava/lang/String;IILandroid/os/UserHandle;)V

    .line 103
    .line 104
    .line 105
    move-object p0, v3

    .line 106
    move-object v2, v4

    .line 107
    const-string p1, "android.permission.health.READ_HEART_RATE"

    .line 108
    .line 109
    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 110
    .line 111
    .line 112
    move-result p1

    .line 113
    if-nez p1, :cond_80

    .line 114
    .line 115
    const-string p1, "android.permission.health.READ_HEALTH_DATA_IN_BACKGROUND"

    .line 116
    .line 117
    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 118
    .line 119
    .line 120
    move-result p1

    .line 121
    if-eqz p1, :cond_7b

    .line 122
    .line 123
    goto :goto_80

    .line 124
    :cond_7b
    move-object v3, p4

    .line 125
    goto :goto_94

    .line 126
    :catchall_7d
    move-exception v0

    .line 127
    move-object p0, v0

    .line 128
    goto :goto_9b

    .line 129
    :cond_80
    :goto_80
    invoke-static {p0}, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;->toLegacyPermission(Ljava/lang/String;)Ljava/lang/String;

    .line 130
    .line 131
    .line 132
    move-result-object p1

    .line 133
    invoke-virtual {v1, v2, p1, p4}, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;->isAppRequestingPermissionWithOutdatedTargetSdk(Ljava/lang/String;Ljava/lang/String;Landroid/os/UserHandle;)Z

    .line 134
    .line 135
    .line 136
    move-result p1

    .line 137
    if-eqz p1, :cond_7b

    .line 138
    .line 139
    invoke-static {p0}, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;->toLegacyPermission(Ljava/lang/String;)Ljava/lang/String;

    .line 140
    .line 141
    .line 142
    move-result-object v4

    .line 143
    move-object v3, p4

    .line 144
    move v5, v6

    .line 145
    move-object v6, p3

    .line 146
    invoke-virtual/range {v1 .. v6}, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;->revokeRuntimePermissionAndUpdateFlags(Ljava/lang/String;Landroid/os/UserHandle;Ljava/lang/String;ILjava/lang/String;)Z

    .line 147
    .line 148
    .line 149
    :goto_94
    invoke-virtual {v1, v2, p0, v3}, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;->removeFromPriorityListIfRequired(Ljava/lang/String;Ljava/lang/String;Landroid/os/UserHandle;)V
    :try_end_97
    .catchall {:try_start_27 .. :try_end_97} :catchall_7d

    .line 150
    .line 151
    .line 152
    invoke-static {v8, v9}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 153
    .line 154
    .line 155
    return-void

    .line 156
    :goto_9b
    invoke-static {v8, v9}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 157
    .line 158
    .line 159
    throw p0
.end method

.method public final runImmediateExport(Landroid/net/Uri;Landroid/health/connect/aidl/IEmptyResponseCallback;)V
    .registers 8

    .line 1
    filled-new-array {p1, p2}, [Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    invoke-static {p1}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->checkParamsNonNull([Ljava/lang/Object;)V

    .line 6
    .line 7
    .line 8
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 9
    .line 10
    .line 11
    new-instance p1, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;

    .line 12
    .line 13
    const/4 v0, 0x0

    .line 14
    invoke-direct {p1, v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;-><init>(I)V

    .line 15
    .line 16
    .line 17
    iput-object p2, p1, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;->f$0:Ljava/lang/Object;

    .line 18
    .line 19
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 20
    .line 21
    .line 22
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    .line 23
    .line 24
    .line 25
    move-result v1

    .line 26
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    .line 27
    .line 28
    .line 29
    move-result v2

    .line 30
    invoke-static {}, Landroid/os/Binder;->getCallingUserHandle()Landroid/os/UserHandle;

    .line 31
    .line 32
    .line 33
    move-result-object v3

    .line 34
    new-instance v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda4;

    .line 35
    .line 36
    invoke-direct {v4, v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda4;-><init>(I)V

    .line 37
    .line 38
    .line 39
    iput-object p0, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda4;->f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

    .line 40
    .line 41
    iput-object v3, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda4;->f$1:Landroid/os/UserHandle;

    .line 42
    .line 43
    iput v2, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda4;->f$2:I

    .line 44
    .line 45
    iput v1, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda4;->f$3:I

    .line 46
    .line 47
    iput-object p2, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda4;->f$4:Ljava/lang/Object;

    .line 48
    .line 49
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 50
    .line 51
    .line 52
    invoke-virtual {p0, v4, p1}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->scheduleControllerTaskWithExceptionHandling(Lcom/android/server/healthconnect/HealthConnectServiceImpl$Task;Lcom/android/server/healthconnect/HealthConnectServiceImpl$ErrorCallback;)V

    .line 53
    .line 54
    .line 55
    return-void
.end method

.method public final runImport(Landroid/os/UserHandle;Landroid/net/Uri;Landroid/health/connect/aidl/IEmptyResponseCallback;)V
    .registers 9

    .line 1
    filled-new-array {p1, p2, p3}, [Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    invoke-static {p1}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->checkParamsNonNull([Ljava/lang/Object;)V

    .line 6
    .line 7
    .line 8
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 9
    .line 10
    .line 11
    new-instance p1, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;

    .line 12
    .line 13
    const/4 v0, 0x0

    .line 14
    invoke-direct {p1, v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;-><init>(I)V

    .line 15
    .line 16
    .line 17
    iput-object p3, p1, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;->f$0:Ljava/lang/Object;

    .line 18
    .line 19
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 20
    .line 21
    .line 22
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    .line 23
    .line 24
    .line 25
    move-result v1

    .line 26
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    .line 27
    .line 28
    .line 29
    move-result v2

    .line 30
    invoke-static {}, Landroid/os/Binder;->getCallingUserHandle()Landroid/os/UserHandle;

    .line 31
    .line 32
    .line 33
    move-result-object v3

    .line 34
    new-instance v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda27;

    .line 35
    .line 36
    invoke-direct {v4, v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda27;-><init>(I)V

    .line 37
    .line 38
    .line 39
    iput-object p0, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda27;->f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

    .line 40
    .line 41
    iput-object v3, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda27;->f$1:Landroid/os/UserHandle;

    .line 42
    .line 43
    iput v2, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda27;->f$2:I

    .line 44
    .line 45
    iput v1, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda27;->f$3:I

    .line 46
    .line 47
    iput-object p2, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda27;->f$4:Ljava/lang/Object;

    .line 48
    .line 49
    iput-object p3, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda27;->f$5:Ljava/lang/Object;

    .line 50
    .line 51
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 52
    .line 53
    .line 54
    invoke-virtual {p0, v4, p1}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->scheduleControllerTaskWithExceptionHandling(Lcom/android/server/healthconnect/HealthConnectServiceImpl$Task;Lcom/android/server/healthconnect/HealthConnectServiceImpl$ErrorCallback;)V

    .line 55
    .line 56
    .line 57
    return-void
.end method

.method public final scheduleControllerTaskWithExceptionHandling(Lcom/android/server/healthconnect/HealthConnectServiceImpl$Task;Lcom/android/server/healthconnect/HealthConnectServiceImpl$ErrorCallback;)V
    .registers 5

    .line 1
    iget-object p0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mThreadScheduler:Lcom/android/server/healthconnect/HealthConnectThreadScheduler;

    .line 2
    .line 3
    new-instance v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda77;

    .line 4
    .line 5
    const/4 v1, 0x1

    .line 6
    invoke-direct {v0, v1}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda77;-><init>(I)V

    .line 7
    .line 8
    .line 9
    iput-object p1, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda77;->f$0:Ljava/lang/Object;

    .line 10
    .line 11
    iput-object p2, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda77;->f$1:Ljava/lang/Object;

    .line 12
    .line 13
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 14
    .line 15
    .line 16
    iget-object p0, p0, Lcom/android/server/healthconnect/HealthConnectThreadScheduler;->mControllerExecutor:Ljava/util/concurrent/ThreadPoolExecutor;

    .line 17
    .line 18
    invoke-static {v0}, Lcom/android/server/healthconnect/HealthConnectThreadScheduler;->getSafeRunnable(Ljava/lang/Runnable;)Lcom/android/server/healthconnect/HealthConnectThreadScheduler$$ExternalSyntheticLambda2;

    .line 19
    .line 20
    .line 21
    move-result-object p1

    .line 22
    invoke-static {p0, p1}, Lcom/android/server/healthconnect/HealthConnectThreadScheduler;->safeExecute(Ljava/util/concurrent/ThreadPoolExecutor;Ljava/lang/Runnable;)V

    .line 23
    .line 24
    .line 25
    return-void
.end method

.method public final scheduleLoggingHealthDataApiErrors(Lcom/android/server/healthconnect/HealthConnectServiceImpl$Task;Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;Lcom/android/server/healthconnect/HealthConnectServiceImpl$ErrorCallback;IZ)V
    .registers 8

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mThreadScheduler:Lcom/android/server/healthconnect/HealthConnectThreadScheduler;

    .line 2
    .line 3
    iget-object p0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mContext:Landroid/content/Context;

    .line 4
    .line 5
    new-instance v1, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda88;

    .line 6
    .line 7
    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    .line 8
    .line 9
    .line 10
    iput-object p1, v1, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda88;->f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl$Task;

    .line 11
    .line 12
    iput-object p2, v1, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda88;->f$1:Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;

    .line 13
    .line 14
    iput-object p3, v1, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda88;->f$2:Lcom/android/server/healthconnect/HealthConnectServiceImpl$ErrorCallback;

    .line 15
    .line 16
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 17
    .line 18
    .line 19
    invoke-virtual {v0, p0, v1, p4, p5}, Lcom/android/server/healthconnect/HealthConnectThreadScheduler;->schedule(Landroid/content/Context;Ljava/lang/Runnable;IZ)V

    .line 20
    .line 21
    .line 22
    return-void
.end method

.method public final setHealthPermissionsUserFixedFlagValue(Ljava/lang/String;Landroid/os/UserHandle;Ljava/util/List;Z)V
    .registers 13

    .line 1
    filled-new-array {p1, p2}, [Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-static {v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->checkParamsNonNull([Ljava/lang/Object;)V

    .line 6
    .line 7
    .line 8
    invoke-virtual {p0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->throwIllegalStateExceptionIfDataSyncInProgress()V

    .line 9
    .line 10
    .line 11
    iget-object p0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mPermissionHelper:Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;

    .line 12
    .line 13
    const-string v0, "setHealthPermissionsUserFixedFlagValue"

    .line 14
    .line 15
    invoke-virtual {p0, v0}, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;->enforceManageHealthPermissions(Ljava/lang/String;)V

    .line 16
    .line 17
    .line 18
    invoke-virtual {p2}, Landroid/os/UserHandle;->getIdentifier()I

    .line 19
    .line 20
    .line 21
    move-result p2

    .line 22
    invoke-virtual {p0, p2}, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;->handleIncomingUser(I)I

    .line 23
    .line 24
    .line 25
    move-result p2

    .line 26
    invoke-static {p2}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    .line 27
    .line 28
    .line 29
    move-result-object v5

    .line 30
    invoke-virtual {p0, p1, v5}, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;->enforceValidPackage(Ljava/lang/String;Landroid/os/UserHandle;)V

    .line 31
    .line 32
    .line 33
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    .line 34
    .line 35
    .line 36
    move-result-wide v6

    .line 37
    :try_start_24
    invoke-virtual {p0, p1, v5, p3}, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;->enforceValidHealthPermissions(Ljava/lang/String;Landroid/os/UserHandle;Ljava/util/List;)V

    .line 38
    .line 39
    .line 40
    if-eqz p4, :cond_2c

    .line 41
    .line 42
    const/4 p2, 0x2

    .line 43
    :goto_2a
    move v4, p2

    .line 44
    goto :goto_2e

    .line 45
    :cond_2c
    const/4 p2, 0x0

    .line 46
    goto :goto_2a

    .line 47
    :goto_2e
    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 48
    .line 49
    .line 50
    move-result-object p2

    .line 51
    :goto_32
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    .line 52
    .line 53
    .line 54
    move-result p3

    .line 55
    if-eqz p3, :cond_48

    .line 56
    .line 57
    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 58
    .line 59
    .line 60
    move-result-object p3

    .line 61
    move-object v1, p3

    .line 62
    check-cast v1, Ljava/lang/String;

    .line 63
    .line 64
    iget-object v0, p0, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;->mPackageManager:Landroid/content/pm/PackageManager;

    .line 65
    .line 66
    const/4 v3, 0x2

    .line 67
    move-object v2, p1

    .line 68
    invoke-virtual/range {v0 .. v5}, Landroid/content/pm/PackageManager;->updatePermissionFlags(Ljava/lang/String;Ljava/lang/String;IILandroid/os/UserHandle;)V
    :try_end_46
    .catchall {:try_start_24 .. :try_end_46} :catchall_4c

    .line 69
    .line 70
    .line 71
    move-object p1, v2

    .line 72
    goto :goto_32

    .line 73
    :cond_48
    invoke-static {v6, v7}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 74
    .line 75
    .line 76
    return-void

    .line 77
    :catchall_4c
    move-exception v0

    .line 78
    move-object p0, v0

    .line 79
    invoke-static {v6, v7}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 80
    .line 81
    .line 82
    throw p0
.end method

.method public final setLowerRateLimitsForTesting(Z)V
    .registers 5

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mContext:Landroid/content/Context;

    .line 2
    .line 3
    const-string v1, "android.permission.DELETE_STAGED_HEALTH_CONNECT_REMOTE_DATA"

    .line 4
    .line 5
    const/4 v2, 0x0

    .line 6
    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 7
    .line 8
    .line 9
    iget-object p0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mRateLimiter:Landroid/health/connect/ratelimiter/RateLimiter;

    .line 10
    .line 11
    invoke-virtual {p0, p1}, Landroid/health/connect/ratelimiter/RateLimiter;->setLowerRateLimitsForTesting(Z)V

    .line 12
    .line 13
    .line 14
    return-void
.end method

.method public final setRecordRetentionPeriodInDays(ILandroid/os/UserHandle;Landroid/health/connect/aidl/IEmptyResponseCallback;)V
    .registers 9

    .line 1
    filled-new-array {p2, p3}, [Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object p2

    .line 5
    invoke-static {p2}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->checkParamsNonNull([Ljava/lang/Object;)V

    .line 6
    .line 7
    .line 8
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 9
    .line 10
    .line 11
    new-instance p2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;

    .line 12
    .line 13
    const/4 v0, 0x0

    .line 14
    invoke-direct {p2, v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;-><init>(I)V

    .line 15
    .line 16
    .line 17
    iput-object p3, p2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;->f$0:Ljava/lang/Object;

    .line 18
    .line 19
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 20
    .line 21
    .line 22
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    .line 23
    .line 24
    .line 25
    move-result v1

    .line 26
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    .line 27
    .line 28
    .line 29
    move-result v2

    .line 30
    invoke-static {}, Landroid/os/Binder;->getCallingUserHandle()Landroid/os/UserHandle;

    .line 31
    .line 32
    .line 33
    move-result-object v3

    .line 34
    new-instance v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda74;

    .line 35
    .line 36
    invoke-direct {v4, v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda74;-><init>(I)V

    .line 37
    .line 38
    .line 39
    iput-object p0, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda74;->f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

    .line 40
    .line 41
    iput-object v3, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda74;->f$1:Landroid/os/UserHandle;

    .line 42
    .line 43
    iput v2, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda74;->f$2:I

    .line 44
    .line 45
    iput v1, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda74;->f$3:I

    .line 46
    .line 47
    iput p1, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda74;->f$4:I

    .line 48
    .line 49
    iput-object p3, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda74;->f$5:Ljava/lang/Object;

    .line 50
    .line 51
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 52
    .line 53
    .line 54
    invoke-virtual {p0, v4, p2}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->scheduleControllerTaskWithExceptionHandling(Lcom/android/server/healthconnect/HealthConnectServiceImpl$Task;Lcom/android/server/healthconnect/HealthConnectServiceImpl$ErrorCallback;)V

    .line 55
    .line 56
    .line 57
    return-void
.end method

.method public final setTrackingEnabled(Ljava/lang/String;ZLandroid/health/connect/aidl/IEmptyResponseCallback;)V
    .registers 9

    .line 1
    filled-new-array {p1, p3}, [Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-static {v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->checkParamsNonNull([Ljava/lang/Object;)V

    .line 6
    .line 7
    .line 8
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 9
    .line 10
    .line 11
    new-instance v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;

    .line 12
    .line 13
    const/4 v1, 0x0

    .line 14
    invoke-direct {v0, v1}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;-><init>(I)V

    .line 15
    .line 16
    .line 17
    iput-object p3, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;->f$0:Ljava/lang/Object;

    .line 18
    .line 19
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 20
    .line 21
    .line 22
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    .line 23
    .line 24
    .line 25
    move-result v1

    .line 26
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    .line 27
    .line 28
    .line 29
    move-result v2

    .line 30
    invoke-static {}, Landroid/os/Binder;->getCallingUserHandle()Landroid/os/UserHandle;

    .line 31
    .line 32
    .line 33
    move-result-object v3

    .line 34
    new-instance v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda38;

    .line 35
    .line 36
    invoke-direct {v4}, Ljava/lang/Object;-><init>()V

    .line 37
    .line 38
    .line 39
    iput-object p0, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda38;->f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

    .line 40
    .line 41
    iput-object v3, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda38;->f$1:Landroid/os/UserHandle;

    .line 42
    .line 43
    iput v2, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda38;->f$2:I

    .line 44
    .line 45
    iput v1, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda38;->f$3:I

    .line 46
    .line 47
    iput-object p1, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda38;->f$4:Ljava/lang/String;

    .line 48
    .line 49
    iput-boolean p2, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda38;->f$5:Z

    .line 50
    .line 51
    iput-object p3, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda38;->f$6:Landroid/health/connect/aidl/IEmptyResponseCallback;

    .line 52
    .line 53
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 54
    .line 55
    .line 56
    invoke-virtual {p0, v4, v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->scheduleControllerTaskWithExceptionHandling(Lcom/android/server/healthconnect/HealthConnectServiceImpl$Task;Lcom/android/server/healthconnect/HealthConnectServiceImpl$ErrorCallback;)V

    .line 57
    .line 58
    .line 59
    return-void
.end method

.method public final shouldEnforceSelfRead(IILandroid/content/AttributionSource;)Z
    .registers 5

    .line 1
    const-string v0, "android.permission.health.READ_HEALTH_DATA_IN_BACKGROUND"

    .line 2
    .line 3
    invoke-virtual {p0, v0, p1, p2}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->isPermissionGranted(Ljava/lang/String;II)Z

    .line 4
    .line 5
    .line 6
    move-result p1

    .line 7
    if-eqz p1, :cond_11

    .line 8
    .line 9
    invoke-virtual {p0, p3}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->isBackgroundPermissionFromSplit(Landroid/content/AttributionSource;)Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    if-eqz p0, :cond_f

    .line 14
    .line 15
    goto :goto_11

    .line 16
    :cond_f
    const/4 p0, 0x0

    .line 17
    return p0

    .line 18
    :cond_11
    :goto_11
    const/4 p0, 0x1

    .line 19
    return p0
.end method

.method public final stageAllHealthConnectRemoteData(Landroid/health/connect/restore/StageRemoteDataRequest;Landroid/os/UserHandle;Landroid/health/connect/aidl/IDataStagingFinishedCallback;)V
    .registers 11

    .line 1
    const-string v0, "HealthConnectService"

    .line 2
    .line 3
    filled-new-array {p1, p2, p3}, [Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object v1

    .line 7
    invoke-static {v1}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->checkParamsNonNull([Ljava/lang/Object;)V

    .line 8
    .line 9
    .line 10
    invoke-virtual {p1}, Landroid/health/connect/restore/StageRemoteDataRequest;->getPfdsByFileName()Ljava/util/Map;

    .line 11
    .line 12
    .line 13
    move-result-object p1

    .line 14
    new-instance v1, Landroid/util/ArrayMap;

    .line 15
    .line 16
    invoke-interface {p1}, Ljava/util/Map;->size()I

    .line 17
    .line 18
    .line 19
    move-result v2

    .line 20
    invoke-direct {v1, v2}, Landroid/util/ArrayMap;-><init>(I)V

    .line 21
    .line 22
    .line 23
    new-instance v2, Landroid/util/ArrayMap;

    .line 24
    .line 25
    invoke-interface {p1}, Ljava/util/Map;->size()I

    .line 26
    .line 27
    .line 28
    move-result v3

    .line 29
    invoke-direct {v2, v3}, Landroid/util/ArrayMap;-><init>(I)V

    .line 30
    .line 31
    .line 32
    :try_start_1f
    iget-object v3, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mDataPermissionEnforcer:Lcom/android/server/healthconnect/permission/DataPermissionEnforcer;

    .line 33
    .line 34
    const-string v4, "android.permission.STAGE_HEALTH_CONNECT_REMOTE_DATA"

    .line 35
    .line 36
    const-string v5, "android.permission.HEALTH_CONNECT_BACKUP_INTER_AGENT"

    .line 37
    .line 38
    filled-new-array {v4, v5}, [Ljava/lang/String;

    .line 39
    .line 40
    .line 41
    move-result-object v4

    .line 42
    invoke-virtual {v3, v4}, Lcom/android/server/healthconnect/permission/DataPermissionEnforcer;->enforceAnyOfPermissions([Ljava/lang/String;)V

    .line 43
    .line 44
    .line 45
    invoke-static {}, Landroid/os/Binder;->getCallingUserHandle()Landroid/os/UserHandle;

    .line 46
    .line 47
    .line 48
    move-result-object v3

    .line 49
    invoke-virtual {p0, v3}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->enforceIsForegroundUser(Landroid/os/UserHandle;)V

    .line 50
    .line 51
    .line 52
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    .line 53
    .line 54
    .line 55
    move-result-object p1

    .line 56
    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 57
    .line 58
    .line 59
    move-result-object p1

    .line 60
    :goto_3b
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 61
    .line 62
    .line 63
    move-result v3

    .line 64
    if-eqz v3, :cond_77

    .line 65
    .line 66
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 67
    .line 68
    .line 69
    move-result-object v3

    .line 70
    check-cast v3, Ljava/util/Map$Entry;
    :try_end_47
    .catch Ljava/lang/SecurityException; {:try_start_1f .. :try_end_47} :catch_5b
    .catch Ljava/lang/IllegalStateException; {:try_start_1f .. :try_end_47} :catch_5b

    .line 71
    .line 72
    :try_start_47
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 73
    .line 74
    .line 75
    move-result-object v4

    .line 76
    check-cast v4, Ljava/lang/String;

    .line 77
    .line 78
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 79
    .line 80
    .line 81
    move-result-object v5

    .line 82
    check-cast v5, Landroid/os/ParcelFileDescriptor;

    .line 83
    .line 84
    invoke-virtual {v5}, Landroid/os/ParcelFileDescriptor;->dup()Landroid/os/ParcelFileDescriptor;

    .line 85
    .line 86
    .line 87
    move-result-object v5

    .line 88
    invoke-virtual {v2, v4, v5}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_5a
    .catch Ljava/io/IOException; {:try_start_47 .. :try_end_5a} :catch_5d
    .catch Ljava/lang/SecurityException; {:try_start_47 .. :try_end_5a} :catch_5b
    .catch Ljava/lang/IllegalStateException; {:try_start_47 .. :try_end_5a} :catch_5b

    .line 89
    .line 90
    .line 91
    goto :goto_3b

    .line 92
    :catch_5b
    move-exception p0

    .line 93
    goto :goto_8f

    .line 94
    :catch_5d
    move-exception v4

    .line 95
    :try_start_5e
    const-string v5, "IOException: "

    .line 96
    .line 97
    invoke-static {v0, v5, v4}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 98
    .line 99
    .line 100
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 101
    .line 102
    .line 103
    move-result-object v3

    .line 104
    check-cast v3, Ljava/lang/String;

    .line 105
    .line 106
    new-instance v5, Landroid/health/connect/HealthConnectException;

    .line 107
    .line 108
    invoke-virtual {v4}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    .line 109
    .line 110
    .line 111
    move-result-object v4

    .line 112
    const/4 v6, 0x4

    .line 113
    invoke-direct {v5, v6, v4}, Landroid/health/connect/HealthConnectException;-><init>(ILjava/lang/String;)V

    .line 114
    .line 115
    .line 116
    invoke-virtual {v1, v3, v5}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 117
    .line 118
    .line 119
    goto :goto_3b

    .line 120
    :cond_77
    iget-object p1, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mThreadScheduler:Lcom/android/server/healthconnect/HealthConnectThreadScheduler;

    .line 121
    .line 122
    new-instance v3, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda69;

    .line 123
    .line 124
    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    .line 125
    .line 126
    .line 127
    iput-object p0, v3, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda69;->f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

    .line 128
    .line 129
    iput-object p3, v3, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda69;->f$1:Landroid/health/connect/aidl/IDataStagingFinishedCallback;

    .line 130
    .line 131
    iput-object v2, v3, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda69;->f$2:Ljava/util/Map;

    .line 132
    .line 133
    iput-object v1, v3, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda69;->f$3:Ljava/util/Map;

    .line 134
    .line 135
    iput-object p2, v3, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda69;->f$4:Landroid/os/UserHandle;

    .line 136
    .line 137
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 138
    .line 139
    .line 140
    invoke-virtual {p1, v3}, Lcom/android/server/healthconnect/HealthConnectThreadScheduler;->scheduleInternalTask(Ljava/lang/Runnable;)V
    :try_end_8e
    .catch Ljava/lang/SecurityException; {:try_start_5e .. :try_end_8e} :catch_5b
    .catch Ljava/lang/IllegalStateException; {:try_start_5e .. :try_end_8e} :catch_5b

    .line 141
    .line 142
    .line 143
    goto :goto_b7

    .line 144
    :goto_8f
    const-string p1, "Exception encountered while staging"

    .line 145
    .line 146
    invoke-static {v0, p1, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 147
    .line 148
    .line 149
    :try_start_94
    instance-of p1, p0, Ljava/lang/SecurityException;

    .line 150
    .line 151
    if-eqz p1, :cond_9a

    .line 152
    .line 153
    const/4 p1, 0x5

    .line 154
    goto :goto_9b

    .line 155
    :cond_9a
    const/4 p1, 0x2

    .line 156
    :goto_9b
    const-string p2, ""

    .line 157
    .line 158
    new-instance v2, Landroid/health/connect/HealthConnectException;

    .line 159
    .line 160
    invoke-virtual {p0}, Ljava/lang/RuntimeException;->getMessage()Ljava/lang/String;

    .line 161
    .line 162
    .line 163
    move-result-object v3

    .line 164
    invoke-direct {v2, p1, v3}, Landroid/health/connect/HealthConnectException;-><init>(ILjava/lang/String;)V

    .line 165
    .line 166
    .line 167
    invoke-virtual {v1, p2, v2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 168
    .line 169
    .line 170
    new-instance p1, Landroid/health/connect/restore/StageRemoteDataException;

    .line 171
    .line 172
    invoke-direct {p1, v1}, Landroid/health/connect/restore/StageRemoteDataException;-><init>(Ljava/util/Map;)V

    .line 173
    .line 174
    .line 175
    invoke-interface {p3, p1}, Landroid/health/connect/aidl/IDataStagingFinishedCallback;->onError(Landroid/health/connect/restore/StageRemoteDataException;)V
    :try_end_b1
    .catch Landroid/os/RemoteException; {:try_start_94 .. :try_end_b1} :catch_b2

    .line 176
    .line 177
    .line 178
    goto :goto_b7

    .line 179
    :catch_b2
    const-string p1, "Stage data response could not be sent to the caller."

    .line 180
    .line 181
    invoke-static {v0, p1, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 182
    .line 183
    .line 184
    :goto_b7
    return-void
.end method

.method public final startMigration(Ljava/lang/String;Landroid/health/connect/aidl/IMigrationCallback;)V
    .registers 9

    .line 1
    filled-new-array {p1, p2}, [Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-static {v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->checkParamsNonNull([Ljava/lang/Object;)V

    .line 6
    .line 7
    .line 8
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    .line 9
    .line 10
    .line 11
    move-result v0

    .line 12
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    .line 13
    .line 14
    .line 15
    move-result v1

    .line 16
    invoke-static {}, Landroid/os/Binder;->getCallingUserHandle()Landroid/os/UserHandle;

    .line 17
    .line 18
    .line 19
    move-result-object v2

    .line 20
    iget-object v3, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mThreadScheduler:Lcom/android/server/healthconnect/HealthConnectThreadScheduler;

    .line 21
    .line 22
    new-instance v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda35;

    .line 23
    .line 24
    const/4 v5, 0x0

    .line 25
    invoke-direct {v4, v5}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda35;-><init>(I)V

    .line 26
    .line 27
    .line 28
    iput-object p0, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda35;->f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

    .line 29
    .line 30
    iput-object v2, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda35;->f$1:Landroid/os/UserHandle;

    .line 31
    .line 32
    iput v1, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda35;->f$2:I

    .line 33
    .line 34
    iput v0, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda35;->f$3:I

    .line 35
    .line 36
    iput-object p1, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda35;->f$4:Ljava/lang/String;

    .line 37
    .line 38
    iput-object p2, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda35;->f$5:Landroid/health/connect/aidl/IMigrationCallback;

    .line 39
    .line 40
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 41
    .line 42
    .line 43
    invoke-virtual {v3, v4}, Lcom/android/server/healthconnect/HealthConnectThreadScheduler;->scheduleInternalTask(Ljava/lang/Runnable;)V

    .line 44
    .line 45
    .line 46
    return-void
.end method

.method public final throwExceptionIfDataSyncInProgress()V
    .registers 3

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mMigrationStateManager:Lcom/android/server/healthconnect/migration/MigrationStateManager;

    .line 2
    .line 3
    invoke-virtual {v0}, Lcom/android/server/healthconnect/migration/MigrationStateManager;->getMigrationState()I

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    const/4 v1, 0x3

    .line 8
    if-eq v0, v1, :cond_13

    .line 9
    .line 10
    iget-object p0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mBackupRestore:Lcom/android/server/healthconnect/backuprestore/BackupRestore;

    .line 11
    .line 12
    invoke-virtual {p0}, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->getInternalRestoreState()I

    .line 13
    .line 14
    .line 15
    move-result p0

    .line 16
    const/4 v0, 0x4

    .line 17
    if-eq p0, v0, :cond_13

    .line 18
    .line 19
    return-void

    .line 20
    :cond_13
    new-instance p0, Landroid/health/connect/HealthConnectException;

    .line 21
    .line 22
    const/16 v0, 0x8

    .line 23
    .line 24
    const-string v1, "Storage data sync in progress. API calls are blocked"

    .line 25
    .line 26
    invoke-direct {p0, v0, v1}, Landroid/health/connect/HealthConnectException;-><init>(ILjava/lang/String;)V

    .line 27
    .line 28
    .line 29
    throw p0
.end method

.method public final throwIllegalStateExceptionIfDataSyncInProgress()V
    .registers 3

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mMigrationStateManager:Lcom/android/server/healthconnect/migration/MigrationStateManager;

    .line 2
    .line 3
    invoke-virtual {v0}, Lcom/android/server/healthconnect/migration/MigrationStateManager;->getMigrationState()I

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    const/4 v1, 0x3

    .line 8
    if-eq v0, v1, :cond_13

    .line 9
    .line 10
    iget-object p0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mBackupRestore:Lcom/android/server/healthconnect/backuprestore/BackupRestore;

    .line 11
    .line 12
    invoke-virtual {p0}, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->getInternalRestoreState()I

    .line 13
    .line 14
    .line 15
    move-result p0

    .line 16
    const/4 v0, 0x4

    .line 17
    if-eq p0, v0, :cond_13

    .line 18
    .line 19
    return-void

    .line 20
    :cond_13
    const-string p0, "Storage data sync in progress. API calls are blocked"

    .line 21
    .line 22
    invoke-static {p0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    .line 23
    .line 24
    .line 25
    return-void
.end method

.method public final tryAcquireApiCallQuota(IIZLcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;)V
    .registers 5

    .line 38
    :try_start_0
    iget-object p0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mRateLimiter:Landroid/health/connect/ratelimiter/RateLimiter;

    invoke-virtual {p0, p1, p2, p3}, Landroid/health/connect/ratelimiter/RateLimiter;->tryAcquireApiCallQuota(IIZ)V
    :try_end_5
    .catch Landroid/health/connect/ratelimiter/RateLimiterException; {:try_start_0 .. :try_end_5} :catch_6

    return-void

    :catch_6
    move-exception p0

    .line 39
    invoke-virtual {p0}, Landroid/health/connect/ratelimiter/RateLimiterException;->getRateLimiterQuotaBucket()I

    move-result p1

    .line 40
    invoke-virtual {p0}, Landroid/health/connect/ratelimiter/RateLimiterException;->getRateLimiterQuotaLimit()F

    move-result p2

    .line 41
    invoke-virtual {p4, p1, p2}, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->setRateLimit(IF)V

    .line 42
    new-instance p1, Landroid/health/connect/HealthConnectException;

    .line 43
    invoke-virtual {p0}, Landroid/health/connect/ratelimiter/RateLimiterException;->getErrorCode()I

    move-result p2

    invoke-virtual {p0}, Landroid/health/connect/ratelimiter/RateLimiterException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p2, p0}, Landroid/health/connect/HealthConnectException;-><init>(ILjava/lang/String;)V

    throw p1
.end method

.method public final tryAcquireApiCallQuota(IZLcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;J)V
    .registers 12

    .line 1
    :try_start_0
    iget-object v0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mRateLimiter:Landroid/health/connect/ratelimiter/RateLimiter;

    .line 2
    .line 3
    const/4 v2, 0x3

    .line 4
    move v1, p1

    .line 5
    move v3, p2

    .line 6
    move-wide v4, p4

    .line 7
    invoke-virtual/range {v0 .. v5}, Landroid/health/connect/ratelimiter/RateLimiter;->tryAcquireApiCallQuota(IIZJ)V
    :try_end_9
    .catch Landroid/health/connect/ratelimiter/RateLimiterException; {:try_start_0 .. :try_end_9} :catch_a

    .line 8
    .line 9
    .line 10
    return-void

    .line 11
    :catch_a
    move-exception v0

    .line 12
    move-object p0, v0

    .line 13
    invoke-virtual {p0}, Landroid/health/connect/ratelimiter/RateLimiterException;->getRateLimiterQuotaBucket()I

    .line 14
    .line 15
    .line 16
    move-result p1

    .line 17
    invoke-virtual {p0}, Landroid/health/connect/ratelimiter/RateLimiterException;->getRateLimiterQuotaLimit()F

    .line 18
    .line 19
    .line 20
    move-result p2

    .line 21
    invoke-virtual {p3, p1, p2}, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->setRateLimit(IF)V

    .line 22
    .line 23
    .line 24
    new-instance p1, Landroid/health/connect/HealthConnectException;

    .line 25
    .line 26
    invoke-virtual {p0}, Landroid/health/connect/ratelimiter/RateLimiterException;->getErrorCode()I

    .line 27
    .line 28
    .line 29
    move-result p2

    .line 30
    invoke-virtual {p0}, Landroid/health/connect/ratelimiter/RateLimiterException;->getMessage()Ljava/lang/String;

    .line 31
    .line 32
    .line 33
    move-result-object p0

    .line 34
    invoke-direct {p1, p2, p0}, Landroid/health/connect/HealthConnectException;-><init>(ILjava/lang/String;)V

    .line 35
    .line 36
    .line 37
    throw p1
.end method

.method public final updateDataDownloadState(I)V
    .registers 5

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mContext:Landroid/content/Context;

    .line 2
    .line 3
    const-string v1, "android.permission.STAGE_HEALTH_CONNECT_REMOTE_DATA"

    .line 4
    .line 5
    const/4 v2, 0x0

    .line 6
    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 7
    .line 8
    .line 9
    invoke-static {}, Landroid/health/connect/aidl/IHealthConnectService$Stub;->getCallingUserHandle()Landroid/os/UserHandle;

    .line 10
    .line 11
    .line 12
    move-result-object v0

    .line 13
    invoke-virtual {p0, v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->enforceIsForegroundUser(Landroid/os/UserHandle;)V

    .line 14
    .line 15
    .line 16
    iget-object p0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mBackupRestore:Lcom/android/server/healthconnect/backuprestore/BackupRestore;

    .line 17
    .line 18
    const/4 v0, 0x0

    .line 19
    invoke-virtual {p0, p1, v0}, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->setDataDownloadState(IZ)V

    .line 20
    .line 21
    .line 22
    const/4 v1, 0x4

    .line 23
    if-ne p1, v1, :cond_1d

    .line 24
    .line 25
    const/4 p1, 0x1

    .line 26
    invoke-virtual {p0, p1, v0}, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->setInternalRestoreState(IZ)V

    .line 27
    .line 28
    .line 29
    return-void

    .line 30
    :cond_1d
    const/4 v1, 0x3

    .line 31
    if-ne p1, v1, :cond_28

    .line 32
    .line 33
    const/4 p1, 0x6

    .line 34
    invoke-virtual {p0, p1, v0}, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->setInternalRestoreState(IZ)V

    .line 35
    .line 36
    .line 37
    const/4 p1, 0x2

    .line 38
    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->setDataRestoreError(I)V

    .line 39
    .line 40
    .line 41
    :cond_28
    return-void
.end method

.method public final updateDeviceRecords(Landroid/content/AttributionSource;Ljava/lang/String;Landroid/health/connect/aidl/RecordsParcel;Landroid/health/connect/aidl/IEmptyResponseCallback;)V
    .registers 13

    .line 1
    filled-new-array {p1, p2, p3, p4}, [Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-static {v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->checkParamsNonNull([Ljava/lang/Object;)V

    .line 6
    .line 7
    .line 8
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    .line 9
    .line 10
    .line 11
    move-result v5

    .line 12
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    .line 13
    .line 14
    .line 15
    move-result v0

    .line 16
    invoke-static {}, Landroid/os/Binder;->getCallingUserHandle()Landroid/os/UserHandle;

    .line 17
    .line 18
    .line 19
    move-result-object v1

    .line 20
    invoke-virtual {p1}, Landroid/content/AttributionSource;->getPackageName()Ljava/lang/String;

    .line 21
    .line 22
    .line 23
    move-result-object v2

    .line 24
    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 25
    .line 26
    .line 27
    new-instance v3, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;

    .line 28
    .line 29
    const/4 v4, 0x0

    .line 30
    invoke-direct {v3, v4, v4}, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;-><init>(IZ)V

    .line 31
    .line 32
    .line 33
    iget-object v6, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mStatsLog:Landroid/health/HealthFitnessStatsLog;

    .line 34
    .line 35
    iput-object v6, v3, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->mStatsLog:Landroid/health/HealthFitnessStatsLog;

    .line 36
    .line 37
    invoke-virtual {p1}, Landroid/content/AttributionSource;->getPackageName()Ljava/lang/String;

    .line 38
    .line 39
    .line 40
    move-result-object v6

    .line 41
    invoke-virtual {v3, v6}, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->setPackageName(Ljava/lang/String;)V

    .line 42
    .line 43
    .line 44
    invoke-static {p4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 45
    .line 46
    .line 47
    move v6, v4

    .line 48
    new-instance v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;

    .line 49
    .line 50
    invoke-direct {v4, v6}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;-><init>(I)V

    .line 51
    .line 52
    .line 53
    iput-object p4, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;->f$0:Ljava/lang/Object;

    .line 54
    .line 55
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 56
    .line 57
    .line 58
    invoke-virtual {p0, v2}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->getUnmaskingFunction(Ljava/lang/String;)Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda73;

    .line 59
    .line 60
    .line 61
    move-object v6, v2

    .line 62
    new-instance v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda26;

    .line 63
    .line 64
    const/4 v7, 0x2

    .line 65
    invoke-direct {v2, v7}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda26;-><init>(I)V

    .line 66
    .line 67
    .line 68
    iput-object p0, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda26;->f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

    .line 69
    .line 70
    iput-object v1, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda26;->f$1:Landroid/os/UserHandle;

    .line 71
    .line 72
    iput v5, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda26;->f$2:I

    .line 73
    .line 74
    iput-object p1, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda26;->f$3:Landroid/content/AttributionSource;

    .line 75
    .line 76
    iput-object p3, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda26;->f$4:Ljava/lang/Object;

    .line 77
    .line 78
    iput-object v3, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda26;->f$5:Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;

    .line 79
    .line 80
    iput-object v6, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda26;->f$6:Ljava/lang/String;

    .line 81
    .line 82
    iput v0, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda26;->f$7:I

    .line 83
    .line 84
    iput-object p2, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda26;->f$8:Ljava/lang/String;

    .line 85
    .line 86
    iput-object p4, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda26;->f$9:Ljava/lang/Object;

    .line 87
    .line 88
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 89
    .line 90
    .line 91
    const/4 v6, 0x0

    .line 92
    move-object v1, p0

    .line 93
    invoke-virtual/range {v1 .. v6}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->scheduleLoggingHealthDataApiErrors(Lcom/android/server/healthconnect/HealthConnectServiceImpl$Task;Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;Lcom/android/server/healthconnect/HealthConnectServiceImpl$ErrorCallback;IZ)V

    .line 94
    .line 95
    .line 96
    return-void
.end method

.method public final updateHealthConnectBackupAndRestoreSettings(Landroid/health/connect/backuprestore/UpdateBackupAndRestoreSettingsRequest;)V
    .registers 3

    .line 1
    invoke-static {}, Landroid/os/Binder;->getCallingUserHandle()Landroid/os/UserHandle;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->enforceIsForegroundUser(Landroid/os/UserHandle;)V

    .line 6
    .line 7
    .line 8
    iget-object p0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mDataPermissionEnforcer:Lcom/android/server/healthconnect/permission/DataPermissionEnforcer;

    .line 9
    .line 10
    const-string p1, "android.permission.BACKUP_HEALTH_CONNECT_DATA_AND_SETTINGS"

    .line 11
    .line 12
    const-string v0, "android.permission.BACKUP"

    .line 13
    .line 14
    filled-new-array {p1, v0}, [Ljava/lang/String;

    .line 15
    .line 16
    .line 17
    move-result-object p1

    .line 18
    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/permission/DataPermissionEnforcer;->enforceAnyOfPermissions([Ljava/lang/String;)V

    .line 19
    .line 20
    .line 21
    return-void
.end method

.method public final updateHealthConnectBackupStatus(Landroid/health/connect/backuprestore/UpdateHealthConnectBackupStatusRequest;)V
    .registers 3

    .line 1
    invoke-static {}, Landroid/os/Binder;->getCallingUserHandle()Landroid/os/UserHandle;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->enforceIsForegroundUser(Landroid/os/UserHandle;)V

    .line 6
    .line 7
    .line 8
    iget-object p0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mDataPermissionEnforcer:Lcom/android/server/healthconnect/permission/DataPermissionEnforcer;

    .line 9
    .line 10
    const-string p1, "android.permission.BACKUP_HEALTH_CONNECT_DATA_AND_SETTINGS"

    .line 11
    .line 12
    const-string v0, "android.permission.BACKUP"

    .line 13
    .line 14
    filled-new-array {p1, v0}, [Ljava/lang/String;

    .line 15
    .line 16
    .line 17
    move-result-object p1

    .line 18
    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/permission/DataPermissionEnforcer;->enforceAnyOfPermissions([Ljava/lang/String;)V

    .line 19
    .line 20
    .line 21
    return-void
.end method

.method public final updateHealthConnectRestoreStatus(Landroid/health/connect/backuprestore/UpdateHealthConnectRestoreStatusRequest;)V
    .registers 3

    .line 1
    invoke-static {}, Landroid/os/Binder;->getCallingUserHandle()Landroid/os/UserHandle;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->enforceIsForegroundUser(Landroid/os/UserHandle;)V

    .line 6
    .line 7
    .line 8
    iget-object p0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mDataPermissionEnforcer:Lcom/android/server/healthconnect/permission/DataPermissionEnforcer;

    .line 9
    .line 10
    const-string p1, "android.permission.RESTORE_HEALTH_CONNECT_DATA_AND_SETTINGS"

    .line 11
    .line 12
    const-string v0, "android.permission.BACKUP"

    .line 13
    .line 14
    filled-new-array {p1, v0}, [Ljava/lang/String;

    .line 15
    .line 16
    .line 17
    move-result-object p1

    .line 18
    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/permission/DataPermissionEnforcer;->enforceAnyOfPermissions([Ljava/lang/String;)V

    .line 19
    .line 20
    .line 21
    return-void
.end method

.method public final updatePriority(Landroid/content/AttributionSource;Landroid/health/connect/aidl/UpdatePriorityRequestParcel;Landroid/health/connect/aidl/IEmptyResponseCallback;)V
    .registers 10

    .line 1
    filled-new-array {p2, p3}, [Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-static {v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->checkParamsNonNull([Ljava/lang/Object;)V

    .line 6
    .line 7
    .line 8
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 9
    .line 10
    .line 11
    new-instance v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;

    .line 12
    .line 13
    const/4 v1, 0x0

    .line 14
    invoke-direct {v0, v1}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;-><init>(I)V

    .line 15
    .line 16
    .line 17
    iput-object p3, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;->f$0:Ljava/lang/Object;

    .line 18
    .line 19
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 20
    .line 21
    .line 22
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    .line 23
    .line 24
    .line 25
    move-result v1

    .line 26
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    .line 27
    .line 28
    .line 29
    move-result v2

    .line 30
    invoke-static {}, Landroid/os/Binder;->getCallingUserHandle()Landroid/os/UserHandle;

    .line 31
    .line 32
    .line 33
    move-result-object v3

    .line 34
    invoke-virtual {p1}, Landroid/content/AttributionSource;->getPackageName()Ljava/lang/String;

    .line 35
    .line 36
    .line 37
    move-result-object v4

    .line 38
    invoke-static {v4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 39
    .line 40
    .line 41
    invoke-virtual {p0, v4}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->getUnmaskingFunction(Ljava/lang/String;)Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda73;

    .line 42
    .line 43
    .line 44
    move-result-object v4

    .line 45
    invoke-virtual {p2, v4}, Landroid/health/connect/aidl/UpdatePriorityRequestParcel;->toUnmasked(Ljava/util/function/Function;)Landroid/health/connect/aidl/UpdatePriorityRequestParcel;

    .line 46
    .line 47
    .line 48
    move-result-object p2

    .line 49
    new-instance v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda11;

    .line 50
    .line 51
    const/4 v5, 0x2

    .line 52
    invoke-direct {v4, v5}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda11;-><init>(I)V

    .line 53
    .line 54
    .line 55
    iput-object p0, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda11;->f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

    .line 56
    .line 57
    iput-object v3, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda11;->f$1:Landroid/os/UserHandle;

    .line 58
    .line 59
    iput v1, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda11;->f$2:I

    .line 60
    .line 61
    iput-object p1, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda11;->f$3:Landroid/content/AttributionSource;

    .line 62
    .line 63
    iput v2, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda11;->f$4:I

    .line 64
    .line 65
    iput-object p2, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda11;->f$5:Ljava/lang/Object;

    .line 66
    .line 67
    iput-object p3, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda11;->f$6:Ljava/lang/Object;

    .line 68
    .line 69
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 70
    .line 71
    .line 72
    invoke-virtual {p0, v4, v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->scheduleControllerTaskWithExceptionHandling(Lcom/android/server/healthconnect/HealthConnectServiceImpl$Task;Lcom/android/server/healthconnect/HealthConnectServiceImpl$ErrorCallback;)V

    .line 73
    .line 74
    .line 75
    return-void
.end method

.method public final updateRecords(Landroid/content/AttributionSource;Landroid/health/connect/aidl/RecordsParcel;Landroid/health/connect/aidl/IEmptyResponseCallback;)V
    .registers 11

    .line 1
    filled-new-array {p1, p2, p3}, [Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-static {v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->checkParamsNonNull([Ljava/lang/Object;)V

    .line 6
    .line 7
    .line 8
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 9
    .line 10
    .line 11
    new-instance v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;

    .line 12
    .line 13
    const/4 v0, 0x0

    .line 14
    invoke-direct {v4, v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;-><init>(I)V

    .line 15
    .line 16
    .line 17
    iput-object p3, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;->f$0:Ljava/lang/Object;

    .line 18
    .line 19
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 20
    .line 21
    .line 22
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    .line 23
    .line 24
    .line 25
    move-result v5

    .line 26
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    .line 27
    .line 28
    .line 29
    move-result v1

    .line 30
    invoke-static {}, Landroid/os/Binder;->getCallingUserHandle()Landroid/os/UserHandle;

    .line 31
    .line 32
    .line 33
    move-result-object v2

    .line 34
    new-instance v3, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;

    .line 35
    .line 36
    const/16 v6, 0x9

    .line 37
    .line 38
    invoke-direct {v3, v6, v0}, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;-><init>(IZ)V

    .line 39
    .line 40
    .line 41
    iget-object v0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mStatsLog:Landroid/health/HealthFitnessStatsLog;

    .line 42
    .line 43
    iput-object v0, v3, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->mStatsLog:Landroid/health/HealthFitnessStatsLog;

    .line 44
    .line 45
    invoke-virtual {p1}, Landroid/content/AttributionSource;->getPackageName()Ljava/lang/String;

    .line 46
    .line 47
    .line 48
    move-result-object v0

    .line 49
    invoke-virtual {v3, v0}, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->setPackageName(Ljava/lang/String;)V

    .line 50
    .line 51
    .line 52
    move-object v0, v2

    .line 53
    new-instance v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda36;

    .line 54
    .line 55
    const/4 v6, 0x2

    .line 56
    invoke-direct {v2, v6}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda36;-><init>(I)V

    .line 57
    .line 58
    .line 59
    iput-object p0, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda36;->f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

    .line 60
    .line 61
    iput-object v0, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda36;->f$1:Landroid/os/UserHandle;

    .line 62
    .line 63
    iput v5, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda36;->f$2:I

    .line 64
    .line 65
    iput-object p1, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda36;->f$3:Landroid/content/AttributionSource;

    .line 66
    .line 67
    iput v1, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda36;->f$4:I

    .line 68
    .line 69
    iput-object p2, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda36;->f$5:Ljava/lang/Object;

    .line 70
    .line 71
    iput-object v3, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda36;->f$6:Ljava/lang/Object;

    .line 72
    .line 73
    iput-object p3, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda36;->f$7:Ljava/lang/Object;

    .line 74
    .line 75
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 76
    .line 77
    .line 78
    const/4 v6, 0x0

    .line 79
    move-object v1, p0

    .line 80
    invoke-virtual/range {v1 .. v6}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->scheduleLoggingHealthDataApiErrors(Lcom/android/server/healthconnect/HealthConnectServiceImpl$Task;Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;Lcom/android/server/healthconnect/HealthConnectServiceImpl$ErrorCallback;IZ)V

    .line 81
    .line 82
    .line 83
    return-void
.end method

.method public final upsertMedicalResourcesFromRequestsParcel(Landroid/content/AttributionSource;Landroid/health/connect/aidl/UpsertMedicalResourceRequestsParcel;Landroid/health/connect/aidl/IMedicalResourceListParcelResponseCallback;)V
    .registers 12

    .line 1
    filled-new-array {p1, p2, p3}, [Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-static {v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->checkParamsNonNull([Ljava/lang/Object;)V

    .line 6
    .line 7
    .line 8
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 9
    .line 10
    .line 11
    new-instance v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;

    .line 12
    .line 13
    const/16 v0, 0x18

    .line 14
    .line 15
    invoke-direct {v4, v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;-><init>(I)V

    .line 16
    .line 17
    .line 18
    iput-object p3, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;->f$0:Ljava/lang/Object;

    .line 19
    .line 20
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 21
    .line 22
    .line 23
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    .line 24
    .line 25
    .line 26
    move-result v5

    .line 27
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    .line 28
    .line 29
    .line 30
    move-result v0

    .line 31
    invoke-static {}, Landroid/os/Binder;->getCallingUserHandle()Landroid/os/UserHandle;

    .line 32
    .line 33
    .line 34
    move-result-object v1

    .line 35
    const-string v2, "android.permission.MANAGE_HEALTH_DATA"

    .line 36
    .line 37
    invoke-virtual {p0, v2, v5, v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->isPermissionGranted(Ljava/lang/String;II)Z

    .line 38
    .line 39
    .line 40
    move-result v6

    .line 41
    invoke-virtual {p1}, Landroid/content/AttributionSource;->getPackageName()Ljava/lang/String;

    .line 42
    .line 43
    .line 44
    move-result-object v0

    .line 45
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 46
    .line 47
    .line 48
    new-instance v3, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;

    .line 49
    .line 50
    const/16 v2, 0xe

    .line 51
    .line 52
    invoke-direct {v3, v2, v6}, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;-><init>(IZ)V

    .line 53
    .line 54
    .line 55
    iget-object v2, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mStatsLog:Landroid/health/HealthFitnessStatsLog;

    .line 56
    .line 57
    iput-object v2, v3, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->mStatsLog:Landroid/health/HealthFitnessStatsLog;

    .line 58
    .line 59
    invoke-virtual {v3, v0}, Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;->setPackageName(Ljava/lang/String;)V

    .line 60
    .line 61
    .line 62
    new-instance v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;

    .line 63
    .line 64
    const/4 v7, 0x5

    .line 65
    invoke-direct {v2, v7}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;-><init>(I)V

    .line 66
    .line 67
    .line 68
    iput-object p0, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;->f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

    .line 69
    .line 70
    iput-object p2, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;->f$1:Ljava/lang/Object;

    .line 71
    .line 72
    iput-object p3, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;->f$3:Ljava/lang/Object;

    .line 73
    .line 74
    iput-object v3, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;->f$2:Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;

    .line 75
    .line 76
    iput-object v1, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;->f$4:Landroid/os/UserHandle;

    .line 77
    .line 78
    iput v5, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;->f$5:I

    .line 79
    .line 80
    iput-object p1, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;->f$6:Landroid/content/AttributionSource;

    .line 81
    .line 82
    iput-boolean v6, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;->f$7:Z

    .line 83
    .line 84
    iput-object v0, v2, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda14;->f$8:Ljava/lang/String;

    .line 85
    .line 86
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 87
    .line 88
    .line 89
    move-object v1, p0

    .line 90
    invoke-virtual/range {v1 .. v6}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->scheduleLoggingHealthDataApiErrors(Lcom/android/server/healthconnect/HealthConnectServiceImpl$Task;Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;Lcom/android/server/healthconnect/HealthConnectServiceImpl$ErrorCallback;IZ)V

    .line 91
    .line 92
    .line 93
    return-void
.end method

.method public final verifyPackageNameFromUid(ILandroid/content/AttributionSource;)V
    .registers 5

    .line 1
    invoke-virtual {p2}, Landroid/content/AttributionSource;->enforceCallingUid()V

    .line 2
    .line 3
    .line 4
    invoke-static {p1}, Landroid/os/UserHandle;->getUserHandleForUid(I)Landroid/os/UserHandle;

    .line 5
    .line 6
    .line 7
    move-result-object v0

    .line 8
    iget-object p0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mContext:Landroid/content/Context;

    .line 9
    .line 10
    const/4 v1, 0x0

    .line 11
    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->createContextAsUser(Landroid/os/UserHandle;I)Landroid/content/Context;

    .line 12
    .line 13
    .line 14
    move-result-object p0

    .line 15
    invoke-virtual {p2}, Landroid/content/AttributionSource;->getPackageName()Ljava/lang/String;

    .line 16
    .line 17
    .line 18
    move-result-object p2

    .line 19
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 20
    .line 21
    .line 22
    :try_start_15
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    .line 23
    .line 24
    .line 25
    move-result-object p0

    .line 26
    invoke-virtual {p0, p2, v1}, Landroid/content/pm/PackageManager;->getPackageUid(Ljava/lang/String;I)I

    .line 27
    .line 28
    .line 29
    move-result p0
    :try_end_1d
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_15 .. :try_end_1d} :catch_1e

    .line 30
    goto :goto_1f

    .line 31
    :catch_1e
    const/4 p0, -0x1

    .line 32
    :goto_1f
    if-ne p0, p1, :cond_22

    .line 33
    .line 34
    return-void

    .line 35
    :cond_22
    new-instance v0, Ljava/lang/SecurityException;

    .line 36
    .line 37
    new-instance v1, Ljava/lang/StringBuilder;

    .line 38
    .line 39
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 40
    .line 41
    .line 42
    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 43
    .line 44
    .line 45
    const-string p2, ", with uid "

    .line 46
    .line 47
    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 48
    .line 49
    .line 50
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 51
    .line 52
    .line 53
    const-string p0, " does not belong to uid "

    .line 54
    .line 55
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 56
    .line 57
    .line 58
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 59
    .line 60
    .line 61
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 62
    .line 63
    .line 64
    move-result-object p0

    .line 65
    invoke-direct {v0, p0}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    .line 66
    .line 67
    .line 68
    throw v0
.end method

.method public final writeMigrationData(Ljava/lang/String;Landroid/health/connect/migration/MigrationEntityParcel;Landroid/health/connect/aidl/IMigrationCallback;)V
    .registers 9

    .line 1
    filled-new-array {p1, p2, p3}, [Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-static {v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->checkParamsNonNull([Ljava/lang/Object;)V

    .line 6
    .line 7
    .line 8
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    .line 9
    .line 10
    .line 11
    move-result v0

    .line 12
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    .line 13
    .line 14
    .line 15
    move-result v1

    .line 16
    invoke-static {}, Landroid/health/connect/aidl/IHealthConnectService$Stub;->getCallingUserHandle()Landroid/os/UserHandle;

    .line 17
    .line 18
    .line 19
    move-result-object v2

    .line 20
    iget-object v3, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mThreadScheduler:Lcom/android/server/healthconnect/HealthConnectThreadScheduler;

    .line 21
    .line 22
    new-instance v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda66;

    .line 23
    .line 24
    invoke-direct {v4}, Ljava/lang/Object;-><init>()V

    .line 25
    .line 26
    .line 27
    iput-object p0, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda66;->f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

    .line 28
    .line 29
    iput-object v2, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda66;->f$1:Landroid/os/UserHandle;

    .line 30
    .line 31
    iput v1, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda66;->f$2:I

    .line 32
    .line 33
    iput v0, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda66;->f$3:I

    .line 34
    .line 35
    iput-object p1, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda66;->f$4:Ljava/lang/String;

    .line 36
    .line 37
    iput-object p2, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda66;->f$5:Landroid/health/connect/migration/MigrationEntityParcel;

    .line 38
    .line 39
    iput-object p3, v4, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda66;->f$6:Landroid/health/connect/aidl/IMigrationCallback;

    .line 40
    .line 41
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 42
    .line 43
    .line 44
    invoke-virtual {v3, v4}, Lcom/android/server/healthconnect/HealthConnectThreadScheduler;->scheduleInternalTask(Ljava/lang/Runnable;)V

    .line 45
    .line 46
    .line 47
    return-void
.end method
