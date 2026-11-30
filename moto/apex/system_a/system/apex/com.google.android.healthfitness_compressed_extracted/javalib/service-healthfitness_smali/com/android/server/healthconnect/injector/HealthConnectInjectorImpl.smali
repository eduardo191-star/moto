.class public final Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;
.super Lcom/android/server/healthconnect/injector/HealthConnectInjector;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# instance fields
.field public mAccessLogsHelper:Lcom/android/server/healthconnect/common/accesslog/AccessLogsHelper;

.field public mAppInfoHelper:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

.field public mAppOpsManagerLocal:Lcom/android/server/appop/AppOpsManagerLocal;

.field public mBackupRestore:Lcom/android/server/healthconnect/backuprestore/BackupRestore;

.field public mBackupRestoreLogger:Lcom/android/server/healthconnect/backuprestore/BackupRestoreLogger;

.field public mBuilder:Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl$Builder;

.field public mChangeLogsHelper:Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper;

.field public mChangeLogsRequestHelper:Lcom/android/server/healthconnect/common/changelog/ChangeLogsRequestHelper;

.field public mClock:Ljava/time/Clock;

.field public mCloudBackupManager:Lcom/android/server/healthconnect/backuprestore/CloudBackupManager;

.field public mCloudRestoreManager:Lcom/android/server/healthconnect/backuprestore/CloudRestoreManager;

.field public mCompletenessStatsLogger:Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsLogger;

.field public mDataGranularityStatsLogger:Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsLogger;

.field public mDatabaseHelpers:Lcom/android/server/healthconnect/storage/DatabaseHelper$DatabaseHelpers;

.field public mDeviceDataProviderManager:Lcom/android/server/healthconnect/device/DeviceDataProviderManager;

.field public mDeviceDataSourcesHelper:Lcom/android/server/healthconnect/fitness/helpers/DeviceDataSourcesHelper;

.field public mDeviceInfoHelper:Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper;

.field public mEnvironmentDataDirectory:Ljava/io/File;

.field public mExportImportLogger:Lcom/android/server/healthconnect/exportimport/ExportImportLogger;

.field public mExportImportNotificationFactory:Lcom/android/server/healthconnect/exportimport/ExportImportNotificationFactory;

.field public mExportImportNotificationSender:Lcom/android/server/healthconnect/notifications/HealthConnectNotificationSender;

.field public mExportImportSettingsStorage:Lcom/android/server/healthconnect/exportimport/ExportImportSettingsStorage;

.field public mExportManager:Lcom/android/server/healthconnect/exportimport/ExportManager;

.field public mFirstGrantTimeManager:Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;

.field public mFitnessRecordAggregateHelper:Lcom/android/server/healthconnect/fitness/aggregation/FitnessRecordAggregateHelper;

.field public mFitnessRecordDeleteHelper:Lcom/android/server/healthconnect/fitness/FitnessRecordDeleteHelper;

.field public mFitnessRecordReadHelper:Lcom/android/server/healthconnect/fitness/FitnessRecordReadHelper;

.field public mFitnessRecordUpsertHelper:Lcom/android/server/healthconnect/fitness/FitnessRecordUpsertHelper;

.field public mHealthConnectPermissionHelper:Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;

.field public mHealthDataCategoryPriorityHelper:Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;

.field public mHealthFitnesssStatsLog:Landroid/health/HealthFitnessStatsLog;

.field public mInternalHealthConnectMappings:Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;

.field public mLatencyMetricsLogger:Lcom/android/server/healthconnect/telemetry/dataquality/LatencyMetricsLogger;

.field public mMatchmakingDenialStateManager:Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingDenialStateManager;

.field public mMatchmakingManager:Lcom/android/server/healthconnect/onboarding/matchmaking/MatchmakingManager;

.field public mMedicalDataSourceHelper:Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper;

.field public mMedicalResourceHelper:Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;

.field public mMigrationBroadcastScheduler:Lcom/android/server/healthconnect/migration/MigrationBroadcastScheduler;

.field public mMigrationCleaner:Lcom/android/server/healthconnect/migration/MigrationCleaner;

.field public mMigrationEntityHelper:Lcom/android/server/healthconnect/migration/MigrationEntityHelper;

.field public mMigrationStateManager:Lcom/android/server/healthconnect/migration/MigrationStateManager;

.field public mMigrationUiStateManager:Lcom/android/server/healthconnect/migration/MigrationUiStateManager;

.field public mNotificationStatsLogger:Lcom/android/server/healthconnect/notifications/NotificationStatsLogger;

.field public mOnboardingNotificationSender:Lcom/android/server/healthconnect/onboarding/OnboardingNotificationSender;

.field public mOnboardingNotificationStateManager:Lcom/android/server/healthconnect/onboarding/OnboardingNotificationStateManager;

.field public mOnboardingStateManager:Lcom/android/server/healthconnect/onboarding/OnboardingStateManager;

.field public mPackageInfoUtils:Lcom/android/server/healthconnect/permission/PackageInfoUtils;

.field public mPermissionIntentAppsTracker:Lcom/android/server/healthconnect/permission/HealthPermissionIntentAppsTracker;

.field public mPermissionPackageChangesOrchestrator:Lcom/android/server/healthconnect/permission/PermissionPackageChangesOrchestrator;

.field public mPreferenceHelper:Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;

.field public mPreferencesManager:Lcom/android/server/healthconnect/common/preferences/PreferencesManager;

.field public mPriorityMigrationHelper:Lcom/android/server/healthconnect/migration/PriorityMigrationHelper;

.field public mReadAccessLogsHelper:Lcom/android/server/healthconnect/common/accesslog/ReadAccessLogsHelper;

.field public mRecordDateHelper:Lcom/android/server/healthconnect/fitness/helpers/RecordDateHelper;

.field public mSyntheticPackageNameCreator:Lcom/android/server/healthconnect/common/metadata/SyntheticPackageNameCreator;

.field public mSyntheticPackageNameResolver:Lcom/android/server/healthconnect/common/metadata/SyntheticPackageNameResolver;

.field public mThreadScheduler:Lcom/android/server/healthconnect/HealthConnectThreadScheduler;

.field public mTimeSource:Lcom/android/server/healthconnect/utils/TimeSourceImpl;

.field public mTrackerManager:Lcom/android/server/healthconnect/device/tracker/TrackerManagerImpl;

.field public mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;


# virtual methods
.method public final getDataQualityTelemetryJobScheduler()Lcom/android/server/healthconnect/telemetry/dataquality/DataQualityTelemetryJobScheduler;
    .registers 8

    .line 1
    new-instance v0, Lcom/android/server/healthconnect/telemetry/dataquality/DataQualityTelemetryJobScheduler;

    .line 2
    .line 3
    iget-object v1, p0, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mBuilder:Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl$Builder;

    .line 4
    .line 5
    iget-object v1, v1, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl$Builder;->mContext:Landroid/content/Context;

    .line 6
    .line 7
    iget-object v2, p0, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mLatencyMetricsLogger:Lcom/android/server/healthconnect/telemetry/dataquality/LatencyMetricsLogger;

    .line 8
    .line 9
    new-instance v3, Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsCollector;

    .line 10
    .line 11
    iget-object v4, p0, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 12
    .line 13
    iget-object v5, p0, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mAppInfoHelper:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

    .line 14
    .line 15
    iget-object v6, p0, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mClock:Ljava/time/Clock;

    .line 16
    .line 17
    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    .line 18
    .line 19
    .line 20
    iput-object v4, v3, Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsCollector;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 21
    .line 22
    iput-object v5, v3, Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsCollector;->mAppInfoHelper:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

    .line 23
    .line 24
    iput-object v6, v3, Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsCollector;->mClock:Ljava/time/Clock;

    .line 25
    .line 26
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 27
    .line 28
    .line 29
    iget-object v4, p0, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mCompletenessStatsLogger:Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsLogger;

    .line 30
    .line 31
    iget-object p0, p0, Lcom/android/server/healthconnect/injector/HealthConnectInjectorImpl;->mDataGranularityStatsLogger:Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsLogger;

    .line 32
    .line 33
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 34
    .line 35
    .line 36
    iput-object v1, v0, Lcom/android/server/healthconnect/telemetry/dataquality/DataQualityTelemetryJobScheduler;->mContext:Landroid/content/Context;

    .line 37
    .line 38
    iput-object v2, v0, Lcom/android/server/healthconnect/telemetry/dataquality/DataQualityTelemetryJobScheduler;->mLatencyMetricsLogger:Lcom/android/server/healthconnect/telemetry/dataquality/LatencyMetricsLogger;

    .line 39
    .line 40
    iput-object v3, v0, Lcom/android/server/healthconnect/telemetry/dataquality/DataQualityTelemetryJobScheduler;->mCompletenessStatsCollector:Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsCollector;

    .line 41
    .line 42
    iput-object v4, v0, Lcom/android/server/healthconnect/telemetry/dataquality/DataQualityTelemetryJobScheduler;->mCompletenessStatsLogger:Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsLogger;

    .line 43
    .line 44
    iput-object p0, v0, Lcom/android/server/healthconnect/telemetry/dataquality/DataQualityTelemetryJobScheduler;->mDataGranularityStatsLogger:Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsLogger;

    .line 45
    .line 46
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 47
    .line 48
    .line 49
    return-object v0
.end method
