.class public final Lcom/android/server/healthconnect/migration/DataMigrationManager;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# static fields
.field public static final sLock:Ljava/lang/Object;


# instance fields
.field public mAppInfoHelper:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

.field public mDeviceInfoHelper:Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper;

.field public mFirstGrantTimeManager:Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;

.field public mHealthDataCategoryPriorityHelper:Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;

.field public mMigrationEntityHelper:Lcom/android/server/healthconnect/migration/MigrationEntityHelper;

.field public mPermissionHelper:Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;

.field public mPreferencesManager:Lcom/android/server/healthconnect/common/preferences/PreferencesManager;

.field public mPriorityMigrationHelper:Lcom/android/server/healthconnect/migration/PriorityMigrationHelper;

.field public mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

.field public mUserContext:Landroid/content/Context;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 1
    new-instance v0, Ljava/lang/Object;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lcom/android/server/healthconnect/migration/DataMigrationManager;->sLock:Ljava/lang/Object;

    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final apply(Ljava/util/Collection;)V
    .registers 5

    .line 1
    sget-object v0, Lcom/android/server/healthconnect/migration/DataMigrationManager;->sLock:Ljava/lang/Object;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_3
    iget-object v1, p0, Lcom/android/server/healthconnect/migration/DataMigrationManager;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 5
    .line 6
    new-instance v2, Lcom/android/server/healthconnect/migration/DataMigrationManager$$ExternalSyntheticLambda0;

    .line 7
    .line 8
    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    .line 9
    .line 10
    .line 11
    iput-object p0, v2, Lcom/android/server/healthconnect/migration/DataMigrationManager$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/healthconnect/migration/DataMigrationManager;

    .line 12
    .line 13
    iput-object p1, v2, Lcom/android/server/healthconnect/migration/DataMigrationManager$$ExternalSyntheticLambda0;->f$1:Ljava/util/Collection;

    .line 14
    .line 15
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 16
    .line 17
    .line 18
    invoke-virtual {v1, v2}, Lcom/android/server/healthconnect/storage/TransactionManager;->runAsTransaction(Lcom/android/server/healthconnect/storage/TransactionManager$Runnable;)V

    .line 19
    .line 20
    .line 21
    monitor-exit v0

    .line 22
    return-void

    .line 23
    :catchall_16
    move-exception p0

    .line 24
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_16

    .line 25
    throw p0
.end method

.method public final checkEntityForDuplicates(Landroid/database/sqlite/SQLiteDatabase;Landroid/health/connect/migration/MigrationEntity;)Z
    .registers 8

    .line 1
    invoke-virtual {p2}, Landroid/health/connect/migration/MigrationEntity;->getPayload()Landroid/health/connect/migration/MigrationPayload;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    instance-of v0, v0, Landroid/health/connect/migration/RecordMigrationPayload;

    .line 6
    .line 7
    const/4 v1, 0x0

    .line 8
    if-eqz v0, :cond_a

    .line 9
    .line 10
    return v1

    .line 11
    :cond_a
    invoke-virtual {p2}, Landroid/health/connect/migration/MigrationEntity;->getEntityId()Ljava/lang/String;

    .line 12
    .line 13
    .line 14
    move-result-object p2

    .line 15
    iget-object v0, p0, Lcom/android/server/healthconnect/migration/DataMigrationManager;->mMigrationEntityHelper:Lcom/android/server/healthconnect/migration/MigrationEntityHelper;

    .line 16
    .line 17
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 18
    .line 19
    .line 20
    new-instance v0, Landroid/content/ContentValues;

    .line 21
    .line 22
    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 23
    .line 24
    .line 25
    const-string v2, "entity_id"

    .line 26
    .line 27
    invoke-virtual {v0, v2, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 28
    .line 29
    .line 30
    new-instance p2, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;

    .line 31
    .line 32
    new-instance v3, Landroid/util/Pair;

    .line 33
    .line 34
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 35
    .line 36
    .line 37
    move-result-object v4

    .line 38
    invoke-direct {v3, v2, v4}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 39
    .line 40
    .line 41
    invoke-static {v3}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    .line 42
    .line 43
    .line 44
    move-result-object v2

    .line 45
    const-string v3, "migration_entity_table"

    .line 46
    .line 47
    invoke-direct {p2, v3, v0, v2}, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;-><init>(Ljava/lang/String;Landroid/content/ContentValues;Ljava/util/List;)V

    .line 48
    .line 49
    .line 50
    iget-object p0, p0, Lcom/android/server/healthconnect/migration/DataMigrationManager;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 51
    .line 52
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 53
    .line 54
    .line 55
    invoke-static {p1, p2}, Lcom/android/server/healthconnect/storage/TransactionManager;->insertOrIgnoreOnConflict(Landroid/database/sqlite/SQLiteDatabase;Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;)J

    .line 56
    .line 57
    .line 58
    move-result-wide p0

    .line 59
    const-wide/16 v2, -0x1

    .line 60
    .line 61
    cmp-long p0, p0, v2

    .line 62
    .line 63
    const/4 p1, 0x1

    .line 64
    if-eqz p0, :cond_42

    .line 65
    .line 66
    move v1, p1

    .line 67
    :cond_42
    xor-int/lit8 p0, v1, 0x1

    .line 68
    .line 69
    return p0
.end method

.method public final migrateAppInfo(Landroid/health/connect/migration/AppInfoMigrationPayload;)V
    .registers 10

    .line 1
    iget-object p0, p0, Lcom/android/server/healthconnect/migration/DataMigrationManager;->mAppInfoHelper:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

    .line 2
    .line 3
    invoke-virtual {p1}, Landroid/health/connect/migration/AppInfoMigrationPayload;->getPackageName()Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object v3

    .line 7
    invoke-virtual {p1}, Landroid/health/connect/migration/AppInfoMigrationPayload;->getAppName()Ljava/lang/String;

    .line 8
    .line 9
    .line 10
    move-result-object v4

    .line 11
    invoke-virtual {p1}, Landroid/health/connect/migration/AppInfoMigrationPayload;->getAppIcon()[B

    .line 12
    .line 13
    .line 14
    move-result-object p1

    .line 15
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 16
    .line 17
    .line 18
    :try_start_11
    iget-object v0, p0, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->mUserContext:Lcom/android/server/healthconnect/storage/HealthConnectContext;

    .line 19
    .line 20
    invoke-virtual {v0}, Landroid/content/ContextWrapper;->getPackageManager()Landroid/content/pm/PackageManager;

    .line 21
    .line 22
    .line 23
    move-result-object v0

    .line 24
    const-wide/16 v1, 0x0

    .line 25
    .line 26
    invoke-static {v1, v2}, Landroid/content/pm/PackageManager$ApplicationInfoFlags;->of(J)Landroid/content/pm/PackageManager$ApplicationInfoFlags;

    .line 27
    .line 28
    .line 29
    move-result-object v1

    .line 30
    invoke-virtual {v0, v3, v1}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;Landroid/content/pm/PackageManager$ApplicationInfoFlags;)Landroid/content/pm/ApplicationInfo;
    :try_end_20
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_11 .. :try_end_20} :catch_21

    .line 31
    .line 32
    .line 33
    return-void

    .line 34
    :catch_21
    if-nez p1, :cond_42

    .line 35
    .line 36
    iget-object p1, p0, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->mUserContext:Lcom/android/server/healthconnect/storage/HealthConnectContext;

    .line 37
    .line 38
    invoke-virtual {p1}, Landroid/content/ContextWrapper;->getPackageManager()Landroid/content/pm/PackageManager;

    .line 39
    .line 40
    .line 41
    move-result-object p1

    .line 42
    :try_start_29
    invoke-virtual {p1, v3}, Landroid/content/pm/PackageManager;->getApplicationIcon(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    .line 43
    .line 44
    .line 45
    move-result-object v0

    .line 46
    invoke-static {v0}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->getBitmapFromDrawable(Landroid/graphics/drawable/Drawable;)Landroid/graphics/Bitmap;

    .line 47
    .line 48
    .line 49
    move-result-object v0

    .line 50
    invoke-static {v0}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->encodeBitmap(Landroid/graphics/Bitmap;)[B

    .line 51
    .line 52
    .line 53
    move-result-object p1
    :try_end_35
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_29 .. :try_end_35} :catch_36

    .line 54
    goto :goto_42

    .line 55
    :catch_36
    invoke-virtual {p1}, Landroid/content/pm/PackageManager;->getDefaultActivityIcon()Landroid/graphics/drawable/Drawable;

    .line 56
    .line 57
    .line 58
    move-result-object p1

    .line 59
    invoke-static {p1}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->getBitmapFromDrawable(Landroid/graphics/drawable/Drawable;)Landroid/graphics/Bitmap;

    .line 60
    .line 61
    .line 62
    move-result-object p1

    .line 63
    invoke-static {p1}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->encodeBitmap(Landroid/graphics/Bitmap;)[B

    .line 64
    .line 65
    .line 66
    move-result-object p1

    .line 67
    :cond_42
    :goto_42
    move-object v5, p1

    .line 68
    invoke-virtual {p0}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->getAppInfoMap()Ljava/util/Map;

    .line 69
    .line 70
    .line 71
    move-result-object p1

    .line 72
    invoke-interface {p1, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 73
    .line 74
    .line 75
    move-result-object p1

    .line 76
    check-cast p1, Landroid/health/connect/internal/datatypes/AppInfoInternal;

    .line 77
    .line 78
    const/4 v0, 0x0

    .line 79
    if-nez p1, :cond_52

    .line 80
    .line 81
    move-object v6, v0

    .line 82
    goto :goto_57

    .line 83
    :cond_52
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/AppInfoInternal;->getRecordTypesUsed()Ljava/util/Set;

    .line 84
    .line 85
    .line 86
    move-result-object v1

    .line 87
    move-object v6, v1

    .line 88
    :goto_57
    invoke-static {}, Lcom/android/healthfitness/flags/AconfigFlagHelper;->isDeviceDataProvidersEnabled()Z

    .line 89
    .line 90
    .line 91
    move-result v1

    .line 92
    if-eqz v1, :cond_64

    .line 93
    .line 94
    if-nez p1, :cond_60

    .line 95
    .line 96
    goto :goto_64

    .line 97
    :cond_60
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/AppInfoInternal;->getDeviceInfoId()Ljava/lang/Long;

    .line 98
    .line 99
    .line 100
    move-result-object v0

    .line 101
    :cond_64
    :goto_64
    move-object v7, v0

    .line 102
    new-instance v0, Landroid/health/connect/internal/datatypes/AppInfoInternal;

    .line 103
    .line 104
    invoke-virtual {p0, v3}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->getAppInfoId(Ljava/lang/String;)J

    .line 105
    .line 106
    .line 107
    move-result-wide v1

    .line 108
    invoke-direct/range {v0 .. v7}, Landroid/health/connect/internal/datatypes/AppInfoInternal;-><init>(JLjava/lang/String;Ljava/lang/String;[BLjava/util/Set;Ljava/lang/Long;)V

    .line 109
    .line 110
    .line 111
    invoke-virtual {p0, v3, v0}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->updateIfPresent(Ljava/lang/String;Landroid/health/connect/internal/datatypes/AppInfoInternal;)V

    .line 112
    .line 113
    .line 114
    return-void
.end method

.method public final migrateEntity(Landroid/database/sqlite/SQLiteDatabase;Landroid/health/connect/migration/MigrationEntity;)V
    .registers 6

    .line 1
    const-string v0, "Unsupported payload type: "

    .line 2
    .line 3
    :try_start_2
    invoke-virtual {p0, p1, p2}, Lcom/android/server/healthconnect/migration/DataMigrationManager;->checkEntityForDuplicates(Landroid/database/sqlite/SQLiteDatabase;Landroid/health/connect/migration/MigrationEntity;)Z

    .line 4
    .line 5
    .line 6
    move-result v1

    .line 7
    if-eqz v1, :cond_9

    .line 8
    .line 9
    return-void

    .line 10
    :cond_9
    invoke-virtual {p2}, Landroid/health/connect/migration/MigrationEntity;->getPayload()Landroid/health/connect/migration/MigrationPayload;

    .line 11
    .line 12
    .line 13
    move-result-object v1

    .line 14
    instance-of v2, v1, Landroid/health/connect/migration/RecordMigrationPayload;

    .line 15
    .line 16
    if-eqz v2, :cond_19

    .line 17
    .line 18
    check-cast v1, Landroid/health/connect/migration/RecordMigrationPayload;

    .line 19
    .line 20
    invoke-virtual {p0, p1, v1}, Lcom/android/server/healthconnect/migration/DataMigrationManager;->migrateRecord(Landroid/database/sqlite/SQLiteDatabase;Landroid/health/connect/migration/RecordMigrationPayload;)V

    .line 21
    .line 22
    .line 23
    return-void

    .line 24
    :catch_17
    move-exception p0

    .line 25
    goto :goto_61

    .line 26
    :cond_19
    instance-of p1, v1, Landroid/health/connect/migration/PermissionMigrationPayload;

    .line 27
    .line 28
    if-eqz p1, :cond_23

    .line 29
    .line 30
    check-cast v1, Landroid/health/connect/migration/PermissionMigrationPayload;

    .line 31
    .line 32
    invoke-virtual {p0, v1}, Lcom/android/server/healthconnect/migration/DataMigrationManager;->migratePermissions(Landroid/health/connect/migration/PermissionMigrationPayload;)V

    .line 33
    .line 34
    .line 35
    return-void

    .line 36
    :cond_23
    instance-of p1, v1, Landroid/health/connect/migration/AppInfoMigrationPayload;

    .line 37
    .line 38
    if-eqz p1, :cond_2d

    .line 39
    .line 40
    check-cast v1, Landroid/health/connect/migration/AppInfoMigrationPayload;

    .line 41
    .line 42
    invoke-virtual {p0, v1}, Lcom/android/server/healthconnect/migration/DataMigrationManager;->migrateAppInfo(Landroid/health/connect/migration/AppInfoMigrationPayload;)V

    .line 43
    .line 44
    .line 45
    return-void

    .line 46
    :cond_2d
    instance-of p1, v1, Landroid/health/connect/migration/PriorityMigrationPayload;

    .line 47
    .line 48
    if-eqz p1, :cond_37

    .line 49
    .line 50
    check-cast v1, Landroid/health/connect/migration/PriorityMigrationPayload;

    .line 51
    .line 52
    invoke-virtual {p0, v1}, Lcom/android/server/healthconnect/migration/DataMigrationManager;->migratePriority(Landroid/health/connect/migration/PriorityMigrationPayload;)V

    .line 53
    .line 54
    .line 55
    return-void

    .line 56
    :cond_37
    instance-of p1, v1, Landroid/health/connect/migration/MetadataMigrationPayload;

    .line 57
    .line 58
    if-eqz p1, :cond_4f

    .line 59
    .line 60
    check-cast v1, Landroid/health/connect/migration/MetadataMigrationPayload;

    .line 61
    .line 62
    iget-object p0, p0, Lcom/android/server/healthconnect/migration/DataMigrationManager;->mPreferencesManager:Lcom/android/server/healthconnect/common/preferences/PreferencesManager;

    .line 63
    .line 64
    invoke-virtual {v1}, Landroid/health/connect/migration/MetadataMigrationPayload;->getRecordRetentionPeriodDays()I

    .line 65
    .line 66
    .line 67
    move-result p1

    .line 68
    iget-object p0, p0, Lcom/android/server/healthconnect/common/preferences/PreferencesManager;->mPreferenceHelper:Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;

    .line 69
    .line 70
    const-string v0, "auto_delete_duration_records_key"

    .line 71
    .line 72
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 73
    .line 74
    .line 75
    move-result-object p1

    .line 76
    invoke-virtual {p0, v0, p1}, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->insertOrReplacePreference(Ljava/lang/String;Ljava/lang/String;)V

    .line 77
    .line 78
    .line 79
    return-void

    .line 80
    :cond_4f
    new-instance p0, Ljava/lang/IllegalArgumentException;

    .line 81
    .line 82
    new-instance p1, Ljava/lang/StringBuilder;

    .line 83
    .line 84
    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 85
    .line 86
    .line 87
    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 88
    .line 89
    .line 90
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 91
    .line 92
    .line 93
    move-result-object p1

    .line 94
    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 95
    .line 96
    .line 97
    throw p0
    :try_end_61
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_61} :catch_17

    .line 98
    :goto_61
    new-instance p1, Lcom/android/server/healthconnect/migration/DataMigrationManager$EntityWriteException;

    .line 99
    .line 100
    invoke-virtual {p2}, Landroid/health/connect/migration/MigrationEntity;->getEntityId()Ljava/lang/String;

    .line 101
    .line 102
    .line 103
    move-result-object p2

    .line 104
    invoke-direct {p1, p2, p0}, Lcom/android/server/healthconnect/migration/DataMigrationManager$EntityWriteException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 105
    .line 106
    .line 107
    throw p1
.end method

.method public final migratePermissions(Landroid/health/connect/migration/PermissionMigrationPayload;)V
    .registers 9

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/migration/DataMigrationManager;->mPermissionHelper:Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;

    .line 2
    .line 3
    invoke-virtual {p1}, Landroid/health/connect/migration/PermissionMigrationPayload;->getHoldingPackageName()Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object v1

    .line 7
    invoke-virtual {p1}, Landroid/health/connect/migration/PermissionMigrationPayload;->getPermissions()Ljava/util/List;

    .line 8
    .line 9
    .line 10
    move-result-object v2

    .line 11
    iget-object v3, p0, Lcom/android/server/healthconnect/migration/DataMigrationManager;->mUserContext:Landroid/content/Context;

    .line 12
    .line 13
    invoke-virtual {v3}, Landroid/content/Context;->getUser()Landroid/os/UserHandle;

    .line 14
    .line 15
    .line 16
    move-result-object v3

    .line 17
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    .line 18
    .line 19
    .line 20
    move-result v4

    .line 21
    if-nez v4, :cond_8b

    .line 22
    .line 23
    invoke-virtual {v0, v1, v3}, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;->getGrantedHealthPermissions(Ljava/lang/String;Landroid/os/UserHandle;)Ljava/util/List;

    .line 24
    .line 25
    .line 26
    move-result-object v4

    .line 27
    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    .line 28
    .line 29
    .line 30
    move-result v4

    .line 31
    if-nez v4, :cond_21

    .line 32
    .line 33
    goto :goto_8b

    .line 34
    :cond_21
    new-instance v4, Ljava/util/ArrayList;

    .line 35
    .line 36
    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 37
    .line 38
    .line 39
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 40
    .line 41
    .line 42
    move-result-object v5

    .line 43
    :goto_2a
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    .line 44
    .line 45
    .line 46
    move-result v6

    .line 47
    if-eqz v6, :cond_3f

    .line 48
    .line 49
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 50
    .line 51
    .line 52
    move-result-object v6

    .line 53
    check-cast v6, Ljava/lang/String;

    .line 54
    .line 55
    :try_start_36
    invoke-virtual {v0, v1, v6, v3}, Lcom/android/server/healthconnect/permission/HealthConnectPermissionHelper;->grantHealthPermission(Ljava/lang/String;Ljava/lang/String;Landroid/os/UserHandle;)V
    :try_end_39
    .catch Ljava/lang/Exception; {:try_start_36 .. :try_end_39} :catch_3a

    .line 56
    .line 57
    .line 58
    goto :goto_2a

    .line 59
    :catch_3a
    move-exception v6

    .line 60
    invoke-interface {v4, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 61
    .line 62
    .line 63
    goto :goto_2a

    .line 64
    :cond_3f
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    .line 65
    .line 66
    .line 67
    move-result v0

    .line 68
    invoke-interface {v2}, Ljava/util/List;->size()I

    .line 69
    .line 70
    .line 71
    move-result v2

    .line 72
    if-ne v0, v2, :cond_82

    .line 73
    .line 74
    new-instance p0, Ljava/lang/RuntimeException;

    .line 75
    .line 76
    new-instance v0, Ljava/lang/StringBuilder;

    .line 77
    .line 78
    const-string v2, "Error migrating permissions for "

    .line 79
    .line 80
    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 81
    .line 82
    .line 83
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 84
    .line 85
    .line 86
    const-string v1, ": "

    .line 87
    .line 88
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 89
    .line 90
    .line 91
    const-string v1, ", "

    .line 92
    .line 93
    invoke-virtual {p1}, Landroid/health/connect/migration/PermissionMigrationPayload;->getPermissions()Ljava/util/List;

    .line 94
    .line 95
    .line 96
    move-result-object p1

    .line 97
    invoke-static {v1, p1}, Ljava/lang/String;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    .line 98
    .line 99
    .line 100
    move-result-object p1

    .line 101
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 102
    .line 103
    .line 104
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 105
    .line 106
    .line 107
    move-result-object p1

    .line 108
    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .line 109
    .line 110
    .line 111
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    .line 112
    .line 113
    .line 114
    move-result p1

    .line 115
    const/4 v0, 0x0

    .line 116
    :goto_73
    if-ge v0, p1, :cond_81

    .line 117
    .line 118
    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 119
    .line 120
    .line 121
    move-result-object v1

    .line 122
    add-int/lit8 v0, v0, 0x1

    .line 123
    .line 124
    check-cast v1, Ljava/lang/Exception;

    .line 125
    .line 126
    invoke-virtual {p0, v1}, Ljava/lang/RuntimeException;->addSuppressed(Ljava/lang/Throwable;)V

    .line 127
    .line 128
    .line 129
    goto :goto_73

    .line 130
    :cond_81
    throw p0

    .line 131
    :cond_82
    iget-object p0, p0, Lcom/android/server/healthconnect/migration/DataMigrationManager;->mFirstGrantTimeManager:Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;

    .line 132
    .line 133
    invoke-virtual {p1}, Landroid/health/connect/migration/PermissionMigrationPayload;->getFirstGrantTime()Ljava/time/Instant;

    .line 134
    .line 135
    .line 136
    move-result-object p1

    .line 137
    invoke-virtual {p0, v1, p1, v3}, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;->setFirstGrantTime(Ljava/lang/String;Ljava/time/Instant;Landroid/os/UserHandle;)V

    .line 138
    .line 139
    .line 140
    :cond_8b
    :goto_8b
    return-void
.end method

.method public final migratePriority(Landroid/health/connect/migration/PriorityMigrationPayload;)V
    .registers 8

    .line 1
    invoke-virtual {p1}, Landroid/health/connect/migration/PriorityMigrationPayload;->getDataOrigins()Ljava/util/List;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    if-eqz v0, :cond_b

    .line 10
    .line 11
    return-void

    .line 12
    :cond_b
    invoke-virtual {p1}, Landroid/health/connect/migration/PriorityMigrationPayload;->getDataOrigins()Ljava/util/List;

    .line 13
    .line 14
    .line 15
    move-result-object v0

    .line 16
    invoke-interface {v0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    .line 17
    .line 18
    .line 19
    move-result-object v0

    .line 20
    new-instance v1, Lcom/android/server/healthconnect/migration/DataMigrationManager$$ExternalSyntheticLambda1;

    .line 21
    .line 22
    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    .line 23
    .line 24
    .line 25
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    .line 26
    .line 27
    .line 28
    move-result-object v0

    .line 29
    invoke-interface {v0}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    .line 30
    .line 31
    .line 32
    move-result-object v0

    .line 33
    iget-object v1, p0, Lcom/android/server/healthconnect/migration/DataMigrationManager;->mAppInfoHelper:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

    .line 34
    .line 35
    iget-object v2, p0, Lcom/android/server/healthconnect/migration/DataMigrationManager;->mPriorityMigrationHelper:Lcom/android/server/healthconnect/migration/PriorityMigrationHelper;

    .line 36
    .line 37
    invoke-virtual {p1}, Landroid/health/connect/migration/PriorityMigrationPayload;->getDataCategory()I

    .line 38
    .line 39
    .line 40
    move-result v3

    .line 41
    monitor-enter v2

    .line 42
    :try_start_29
    iget-object v4, v2, Lcom/android/server/healthconnect/migration/PriorityMigrationHelper;->mPreMigrationPriorityCache:Ljava/util/Map;

    .line 43
    .line 44
    if-nez v4, :cond_36

    .line 45
    .line 46
    invoke-virtual {v2}, Lcom/android/server/healthconnect/migration/PriorityMigrationHelper;->createPreMigrationTable()Ljava/util/Map;

    .line 47
    .line 48
    .line 49
    move-result-object v4

    .line 50
    iput-object v4, v2, Lcom/android/server/healthconnect/migration/PriorityMigrationHelper;->mPreMigrationPriorityCache:Ljava/util/Map;

    .line 51
    .line 52
    goto :goto_36

    .line 53
    :catchall_34
    move-exception p0

    .line 54
    goto :goto_76

    .line 55
    :cond_36
    :goto_36
    iget-object v4, v2, Lcom/android/server/healthconnect/migration/PriorityMigrationHelper;->mPreMigrationPriorityCache:Ljava/util/Map;

    .line 56
    .line 57
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 58
    .line 59
    .line 60
    move-result-object v3

    .line 61
    new-instance v5, Ljava/util/ArrayList;

    .line 62
    .line 63
    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 64
    .line 65
    .line 66
    check-cast v4, Ljava/util/HashMap;

    .line 67
    .line 68
    invoke-virtual {v4, v3, v5}, Ljava/util/HashMap;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 69
    .line 70
    .line 71
    move-result-object v3

    .line 72
    check-cast v3, Ljava/util/List;

    .line 73
    .line 74
    invoke-static {v3}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    .line 75
    .line 76
    .line 77
    move-result-object v3
    :try_end_4d
    .catchall {:try_start_29 .. :try_end_4d} :catchall_34

    .line 78
    monitor-exit v2

    .line 79
    invoke-virtual {v1, v3}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->getPackageNames(Ljava/util/List;)Ljava/util/List;

    .line 80
    .line 81
    .line 82
    move-result-object v1

    .line 83
    invoke-interface {v1}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    .line 84
    .line 85
    .line 86
    move-result-object v1

    .line 87
    invoke-interface {v0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    .line 88
    .line 89
    .line 90
    move-result-object v0

    .line 91
    invoke-static {v1, v0}, Ljava/util/stream/Stream;->concat(Ljava/util/stream/Stream;Ljava/util/stream/Stream;)Ljava/util/stream/Stream;

    .line 92
    .line 93
    .line 94
    move-result-object v0

    .line 95
    invoke-interface {v0}, Ljava/util/stream/Stream;->distinct()Ljava/util/stream/Stream;

    .line 96
    .line 97
    .line 98
    move-result-object v0

    .line 99
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    .line 100
    .line 101
    .line 102
    move-result-object v1

    .line 103
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    .line 104
    .line 105
    .line 106
    move-result-object v0

    .line 107
    check-cast v0, Ljava/util/List;

    .line 108
    .line 109
    iget-object p0, p0, Lcom/android/server/healthconnect/migration/DataMigrationManager;->mHealthDataCategoryPriorityHelper:Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;

    .line 110
    .line 111
    invoke-virtual {p1}, Landroid/health/connect/migration/PriorityMigrationPayload;->getDataCategory()I

    .line 112
    .line 113
    .line 114
    move-result p1

    .line 115
    invoke-virtual {p0, p1, v0}, Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;->setPriorityOrder(ILjava/util/List;)V

    .line 116
    .line 117
    .line 118
    return-void

    .line 119
    :goto_76
    :try_start_76
    monitor-exit v2
    :try_end_77
    .catchall {:try_start_76 .. :try_end_77} :catchall_34

    .line 120
    throw p0
.end method

.method public final migrateRecord(Landroid/database/sqlite/SQLiteDatabase;Landroid/health/connect/migration/RecordMigrationPayload;)V
    .registers 7

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/migration/DataMigrationManager;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 2
    .line 3
    invoke-virtual {p0, p2}, Lcom/android/server/healthconnect/migration/DataMigrationManager;->parseRecord(Landroid/health/connect/migration/RecordMigrationPayload;)Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 8
    .line 9
    .line 10
    invoke-static {p1, p0}, Lcom/android/server/healthconnect/storage/TransactionManager;->insertOrIgnoreOnConflict(Landroid/database/sqlite/SQLiteDatabase;Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;)J

    .line 11
    .line 12
    .line 13
    move-result-wide v0

    .line 14
    const-wide/16 v2, -0x1

    .line 15
    .line 16
    cmp-long p0, v0, v2

    .line 17
    .line 18
    if-eqz p0, :cond_2e

    .line 19
    .line 20
    invoke-virtual {p2}, Landroid/health/connect/migration/RecordMigrationPayload;->getRecordInternal()Landroid/health/connect/internal/datatypes/RecordInternal;

    .line 21
    .line 22
    .line 23
    move-result-object p0

    .line 24
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/RecordInternal;->getRecordType()I

    .line 25
    .line 26
    .line 27
    move-result p2

    .line 28
    sget-object v0, Ljava/time/temporal/ChronoUnit;->DAYS:Ljava/time/temporal/ChronoUnit;

    .line 29
    .line 30
    sget-object v1, Ljava/time/LocalDate;->EPOCH:Ljava/time/LocalDate;

    .line 31
    .line 32
    invoke-virtual {p0}, Landroid/health/connect/internal/datatypes/RecordInternal;->getLocalDate()Ljava/time/LocalDate;

    .line 33
    .line 34
    .line 35
    move-result-object p0

    .line 36
    invoke-virtual {v0, v1, p0}, Ljava/time/temporal/ChronoUnit;->between(Ljava/time/temporal/Temporal;Ljava/time/temporal/Temporal;)J

    .line 37
    .line 38
    .line 39
    move-result-wide v0

    .line 40
    invoke-static {p2, v0, v1}, Lcom/android/server/healthconnect/fitness/helpers/RecordDateHelper;->getUpsertTableRequest(IJ)Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;

    .line 41
    .line 42
    .line 43
    move-result-object p0

    .line 44
    invoke-static {p1, p0}, Lcom/android/server/healthconnect/storage/TransactionManager;->insertOrIgnoreOnConflict(Landroid/database/sqlite/SQLiteDatabase;Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;)J

    .line 45
    .line 46
    .line 47
    :cond_2e
    return-void
.end method

.method public final parseRecord(Landroid/health/connect/migration/RecordMigrationPayload;)Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;
    .registers 4

    .line 1
    invoke-virtual {p1}, Landroid/health/connect/migration/RecordMigrationPayload;->getRecordInternal()Landroid/health/connect/internal/datatypes/RecordInternal;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    iget-object v0, p0, Lcom/android/server/healthconnect/migration/DataMigrationManager;->mAppInfoHelper:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

    .line 6
    .line 7
    const/4 v1, 0x0

    .line 8
    invoke-virtual {v0, p1, v1}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->populateAppInfoId(Landroid/health/connect/internal/datatypes/RecordInternal;Z)V

    .line 9
    .line 10
    .line 11
    iget-object p0, p0, Lcom/android/server/healthconnect/migration/DataMigrationManager;->mDeviceInfoHelper:Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper;

    .line 12
    .line 13
    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper;->populateDeviceInfoId(Landroid/health/connect/internal/datatypes/RecordInternal;)V

    .line 14
    .line 15
    .line 16
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/RecordInternal;->getUuid()Ljava/util/UUID;

    .line 17
    .line 18
    .line 19
    move-result-object p0

    .line 20
    if-nez p0, :cond_18

    .line 21
    .line 22
    invoke-static {p1}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->addNameBasedUUIDTo(Landroid/health/connect/internal/datatypes/RecordInternal;)V

    .line 23
    .line 24
    .line 25
    :cond_18
    invoke-static {}, Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;->getInstance()Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;

    .line 26
    .line 27
    .line 28
    move-result-object p0

    .line 29
    invoke-virtual {p1}, Landroid/health/connect/internal/datatypes/RecordInternal;->getRecordType()I

    .line 30
    .line 31
    .line 32
    move-result v0

    .line 33
    invoke-virtual {p0, v0}, Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;->getDescriptorFor(I)Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;

    .line 34
    .line 35
    .line 36
    move-result-object p0

    .line 37
    iget-object p0, p0, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;->mRecordHelper:Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;

    .line 38
    .line 39
    const/4 v0, 0x0

    .line 40
    invoke-virtual {p0, p1, v0}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->getUpsertTableRequest(Landroid/health/connect/internal/datatypes/RecordInternal;Landroid/util/ArrayMap;)Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;

    .line 41
    .line 42
    .line 43
    move-result-object p0

    .line 44
    return-object p0
.end method
