.class public final synthetic Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda80;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public synthetic f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

.field public synthetic f$1:Landroid/os/UserHandle;

.field public synthetic f$2:I

.field public synthetic f$3:I

.field public synthetic f$4:Ljava/lang/String;

.field public synthetic f$5:I

.field public synthetic f$6:Landroid/health/connect/aidl/IMigrationCallback;


# virtual methods
.method public final run()V
    .registers 9

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda80;->f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

    .line 2
    .line 3
    iget-object v1, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda80;->f$1:Landroid/os/UserHandle;

    .line 4
    .line 5
    iget v2, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda80;->f$2:I

    .line 6
    .line 7
    iget v3, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda80;->f$3:I

    .line 8
    .line 9
    iget-object v4, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda80;->f$4:Ljava/lang/String;

    .line 10
    .line 11
    iget v5, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda80;->f$5:I

    .line 12
    .line 13
    iget-object p0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda80;->f$6:Landroid/health/connect/aidl/IMigrationCallback;

    .line 14
    .line 15
    :try_start_e
    invoke-virtual {v0, v1}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->enforceIsForegroundUser(Landroid/os/UserHandle;)V

    .line 16
    .line 17
    .line 18
    iget-object v1, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mContext:Landroid/content/Context;

    .line 19
    .line 20
    const-string v6, "android.permission.MIGRATE_HEALTH_CONNECT_DATA"

    .line 21
    .line 22
    const-string v7, "Caller does not have android.permission.MIGRATE_HEALTH_CONNECT_DATA"

    .line 23
    .line 24
    invoke-virtual {v1, v6, v2, v3, v7}, Landroid/content/Context;->enforcePermission(Ljava/lang/String;IILjava/lang/String;)V

    .line 25
    .line 26
    .line 27
    invoke-virtual {v0, v4, v3}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->enforceShowMigrationInfoIntent(Ljava/lang/String;I)V

    .line 28
    .line 29
    .line 30
    iget-object v1, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mMigrationStateManager:Lcom/android/server/healthconnect/migration/MigrationStateManager;

    .line 31
    .line 32
    iget-object v2, v1, Lcom/android/server/healthconnect/migration/MigrationStateManager;->mLock:Ljava/lang/Object;

    .line 33
    .line 34
    monitor-enter v2
    :try_end_22
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_22} :catch_58

    .line 35
    :try_start_22
    invoke-virtual {v1}, Lcom/android/server/healthconnect/migration/MigrationStateManager;->throwIfMigrationIsComplete()V

    .line 36
    .line 37
    .line 38
    invoke-virtual {v1}, Lcom/android/server/healthconnect/migration/MigrationStateManager;->getMigrationState()I

    .line 39
    .line 40
    .line 41
    move-result v1

    .line 42
    const/4 v3, 0x3

    .line 43
    if-eq v1, v3, :cond_5e

    .line 44
    .line 45
    monitor-exit v2
    :try_end_2d
    .catchall {:try_start_22 .. :try_end_2d} :catchall_5c

    .line 46
    :try_start_2d
    iget-object v1, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mMigrationStateManager:Lcom/android/server/healthconnect/migration/MigrationStateManager;

    .line 47
    .line 48
    iget-object v0, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mContext:Landroid/content/Context;

    .line 49
    .line 50
    iget-object v2, v1, Lcom/android/server/healthconnect/migration/MigrationStateManager;->mLock:Ljava/lang/Object;

    .line 51
    .line 52
    monitor-enter v2
    :try_end_34
    .catch Ljava/lang/Exception; {:try_start_2d .. :try_end_34} :catch_58

    .line 53
    const/16 v3, 0x22

    .line 54
    .line 55
    :try_start_36
    invoke-static {v3}, Landroid/os/ext/SdkExtensions;->getExtensionVersion(I)I

    .line 56
    .line 57
    .line 58
    move-result v3

    .line 59
    if-gt v5, v3, :cond_44

    .line 60
    .line 61
    const/4 v3, 0x4

    .line 62
    invoke-virtual {v1, v0, v3}, Lcom/android/server/healthconnect/migration/MigrationStateManager;->updateMigrationState(Landroid/content/Context;I)V

    .line 63
    .line 64
    .line 65
    monitor-exit v2

    .line 66
    goto :goto_54

    .line 67
    :catchall_42
    move-exception v0

    .line 68
    goto :goto_5a

    .line 69
    :cond_44
    iget-object v3, v1, Lcom/android/server/healthconnect/migration/MigrationStateManager;->mPreferenceHelper:Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;

    .line 70
    .line 71
    const-string v4, "min_data_migration_sdk_extension_version"

    .line 72
    .line 73
    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 74
    .line 75
    .line 76
    move-result-object v5

    .line 77
    invoke-virtual {v3, v4, v5}, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->insertOrReplacePreference(Ljava/lang/String;Ljava/lang/String;)V

    .line 78
    .line 79
    .line 80
    const/4 v3, 0x2

    .line 81
    invoke-virtual {v1, v0, v3}, Lcom/android/server/healthconnect/migration/MigrationStateManager;->updateMigrationState(Landroid/content/Context;I)V

    .line 82
    .line 83
    .line 84
    monitor-exit v2
    :try_end_54
    .catchall {:try_start_36 .. :try_end_54} :catchall_42

    .line 85
    :goto_54
    :try_start_54
    invoke-interface {p0}, Landroid/health/connect/aidl/IMigrationCallback;->onSuccess()V
    :try_end_57
    .catch Ljava/lang/Exception; {:try_start_54 .. :try_end_57} :catch_58

    .line 86
    .line 87
    .line 88
    return-void

    .line 89
    :catch_58
    move-exception v0

    .line 90
    goto :goto_68

    .line 91
    :goto_5a
    :try_start_5a
    monitor-exit v2
    :try_end_5b
    .catchall {:try_start_5a .. :try_end_5b} :catchall_42

    .line 92
    :try_start_5b
    throw v0
    :try_end_5c
    .catch Ljava/lang/Exception; {:try_start_5b .. :try_end_5c} :catch_58

    .line 93
    :catchall_5c
    move-exception v0

    .line 94
    goto :goto_66

    .line 95
    :cond_5e
    :try_start_5e
    new-instance v0, Lcom/android/server/healthconnect/migration/MigrationStateManager$IllegalMigrationStateException;

    .line 96
    .line 97
    const-string v1, "Cannot set the sdk extension version. Migration already in progress."

    .line 98
    .line 99
    invoke-direct {v0, v1}, Lcom/android/server/healthconnect/migration/MigrationStateManager$IllegalMigrationStateException;-><init>(Ljava/lang/String;)V

    .line 100
    .line 101
    .line 102
    throw v0

    .line 103
    :goto_66
    monitor-exit v2
    :try_end_67
    .catchall {:try_start_5e .. :try_end_67} :catchall_5c

    .line 104
    :try_start_67
    throw v0
    :try_end_68
    .catch Ljava/lang/Exception; {:try_start_67 .. :try_end_68} :catch_58

    .line 105
    :goto_68
    const-string v1, "HealthConnectService"

    .line 106
    .line 107
    const-string v2, "Exception: "

    .line 108
    .line 109
    invoke-static {v1, v2, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 110
    .line 111
    .line 112
    const/4 v1, 0x1

    .line 113
    const/4 v2, 0x0

    .line 114
    invoke-static {p0, v0, v1, v2}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->tryAndThrowException(Landroid/health/connect/aidl/IMigrationCallback;Ljava/lang/Exception;ILjava/lang/String;)V

    .line 115
    .line 116
    .line 117
    return-void
.end method
