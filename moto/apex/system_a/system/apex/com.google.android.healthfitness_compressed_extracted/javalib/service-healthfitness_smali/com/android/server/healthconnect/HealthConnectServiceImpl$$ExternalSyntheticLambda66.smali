.class public final synthetic Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda66;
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

.field public synthetic f$5:Landroid/health/connect/migration/MigrationEntityParcel;

.field public synthetic f$6:Landroid/health/connect/aidl/IMigrationCallback;


# virtual methods
.method public final run()V
    .registers 12

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda66;->f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

    .line 2
    .line 3
    iget-object v1, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda66;->f$1:Landroid/os/UserHandle;

    .line 4
    .line 5
    iget v2, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda66;->f$2:I

    .line 6
    .line 7
    iget v3, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda66;->f$3:I

    .line 8
    .line 9
    iget-object v4, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda66;->f$4:Ljava/lang/String;

    .line 10
    .line 11
    iget-object v5, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda66;->f$5:Landroid/health/connect/migration/MigrationEntityParcel;

    .line 12
    .line 13
    iget-object p0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda66;->f$6:Landroid/health/connect/aidl/IMigrationCallback;

    .line 14
    .line 15
    const-string v6, "Exception: "

    .line 16
    .line 17
    const-string v7, "HealthConnectService"

    .line 18
    .line 19
    :try_start_12
    invoke-virtual {v0, v1}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->enforceIsForegroundUser(Landroid/os/UserHandle;)V

    .line 20
    .line 21
    .line 22
    iget-object v8, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mContext:Landroid/content/Context;

    .line 23
    .line 24
    const-string v9, "android.permission.MIGRATE_HEALTH_CONNECT_DATA"

    .line 25
    .line 26
    const-string v10, "Caller does not have android.permission.MIGRATE_HEALTH_CONNECT_DATA"

    .line 27
    .line 28
    invoke-virtual {v8, v9, v2, v3, v10}, Landroid/content/Context;->enforcePermission(Ljava/lang/String;IILjava/lang/String;)V

    .line 29
    .line 30
    .line 31
    invoke-virtual {v0, v4, v3}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->enforceShowMigrationInfoIntent(Ljava/lang/String;I)V

    .line 32
    .line 33
    .line 34
    iget-object v2, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mMigrationStateManager:Lcom/android/server/healthconnect/migration/MigrationStateManager;

    .line 35
    .line 36
    invoke-virtual {v2}, Lcom/android/server/healthconnect/migration/MigrationStateManager;->validateWriteMigrationData()V

    .line 37
    .line 38
    .line 39
    invoke-virtual {v0, v1}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->getDataMigrationManager(Landroid/os/UserHandle;)Lcom/android/server/healthconnect/migration/DataMigrationManager;

    .line 40
    .line 41
    .line 42
    move-result-object v0

    .line 43
    invoke-virtual {v5}, Landroid/health/connect/migration/MigrationEntityParcel;->getMigrationEntities()Ljava/util/List;

    .line 44
    .line 45
    .line 46
    move-result-object v1

    .line 47
    invoke-virtual {v0, v1}, Lcom/android/server/healthconnect/migration/DataMigrationManager;->apply(Ljava/util/Collection;)V

    .line 48
    .line 49
    .line 50
    invoke-interface {p0}, Landroid/health/connect/aidl/IMigrationCallback;->onSuccess()V
    :try_end_34
    .catch Lcom/android/server/healthconnect/migration/DataMigrationManager$EntityWriteException; {:try_start_12 .. :try_end_34} :catch_37
    .catch Ljava/lang/Exception; {:try_start_12 .. :try_end_34} :catch_35

    .line 51
    .line 52
    .line 53
    return-void

    .line 54
    :catch_35
    move-exception v0

    .line 55
    goto :goto_39

    .line 56
    :catch_37
    move-exception v0

    .line 57
    goto :goto_42

    .line 58
    :goto_39
    invoke-static {v7, v6, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 59
    .line 60
    .line 61
    const/4 v1, 0x1

    .line 62
    const/4 v2, 0x0

    .line 63
    invoke-static {p0, v0, v1, v2}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->tryAndThrowException(Landroid/health/connect/aidl/IMigrationCallback;Ljava/lang/Exception;ILjava/lang/String;)V

    .line 64
    .line 65
    .line 66
    goto :goto_4d

    .line 67
    :goto_42
    invoke-static {v7, v6, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 68
    .line 69
    .line 70
    const/4 v1, 0x2

    .line 71
    invoke-virtual {v0}, Lcom/android/server/healthconnect/migration/DataMigrationManager$EntityWriteException;->getEntityId()Ljava/lang/String;

    .line 72
    .line 73
    .line 74
    move-result-object v2

    .line 75
    invoke-static {p0, v0, v1, v2}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->tryAndThrowException(Landroid/health/connect/aidl/IMigrationCallback;Ljava/lang/Exception;ILjava/lang/String;)V

    .line 76
    .line 77
    .line 78
    :goto_4d
    return-void
.end method
