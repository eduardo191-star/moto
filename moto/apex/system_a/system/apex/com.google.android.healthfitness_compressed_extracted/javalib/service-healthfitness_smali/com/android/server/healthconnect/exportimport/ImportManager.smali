.class public Lcom/android/server/healthconnect/exportimport/ImportManager;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# static fields
.field static final IMPORT_DATABASE_DIR_NAME:Ljava/lang/String; = "export_import"

.field static final IMPORT_DATABASE_FILE_NAME:Ljava/lang/String; = "health_connect_import.db"


# instance fields
.field public final mClock:Ljava/time/Clock;

.field public final mCompressor:Lcom/android/server/healthconnect/exportimport/Compressor;

.field public final mContext:Landroid/content/Context;

.field public final mDatabaseMerger:Lcom/android/server/healthconnect/exportimport/DatabaseMerger;

.field public final mEnvironmentDataDirectory:Ljava/io/File;

.field public final mExportImportLogger:Lcom/android/server/healthconnect/exportimport/ExportImportLogger;

.field public final mExportImportSettingsStorage:Lcom/android/server/healthconnect/exportimport/ExportImportSettingsStorage;

.field public final mNotificationFactory:Lcom/android/server/healthconnect/exportimport/ExportImportNotificationFactory;

.field public final mNotificationSender:Lcom/android/server/healthconnect/notifications/HealthConnectNotificationSender;

.field public final mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;


# direct methods
.method public constructor <init>(Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;Landroid/content/Context;Lcom/android/server/healthconnect/exportimport/ExportImportSettingsStorage;Lcom/android/server/healthconnect/storage/TransactionManager;Lcom/android/server/healthconnect/fitness/FitnessRecordUpsertHelper;Lcom/android/server/healthconnect/fitness/FitnessRecordReadHelper;Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper;Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;Ljava/time/Clock;Lcom/android/server/healthconnect/notifications/HealthConnectNotificationSender;Ljava/io/File;Lcom/android/server/healthconnect/exportimport/ExportImportLogger;Lcom/android/server/healthconnect/exportimport/Compressor;Lcom/android/server/healthconnect/exportimport/ExportImportNotificationFactory;)V
    .registers 21

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p2, p0, Lcom/android/server/healthconnect/exportimport/ImportManager;->mContext:Landroid/content/Context;

    .line 5
    .line 6
    new-instance v0, Lcom/android/server/healthconnect/exportimport/DatabaseMerger;

    .line 7
    .line 8
    move-object v1, p1

    .line 9
    move-object v3, p4

    .line 10
    move-object v4, p5

    .line 11
    move-object v5, p6

    .line 12
    move-object v2, p8

    .line 13
    invoke-direct/range {v0 .. v5}, Lcom/android/server/healthconnect/exportimport/DatabaseMerger;-><init>(Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;Lcom/android/server/healthconnect/storage/TransactionManager;Lcom/android/server/healthconnect/fitness/FitnessRecordUpsertHelper;Lcom/android/server/healthconnect/fitness/FitnessRecordReadHelper;)V

    .line 14
    .line 15
    .line 16
    iput-object v0, p0, Lcom/android/server/healthconnect/exportimport/ImportManager;->mDatabaseMerger:Lcom/android/server/healthconnect/exportimport/DatabaseMerger;

    .line 17
    .line 18
    iput-object p4, p0, Lcom/android/server/healthconnect/exportimport/ImportManager;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 19
    .line 20
    iput-object p3, p0, Lcom/android/server/healthconnect/exportimport/ImportManager;->mExportImportSettingsStorage:Lcom/android/server/healthconnect/exportimport/ExportImportSettingsStorage;

    .line 21
    .line 22
    iput-object p9, p0, Lcom/android/server/healthconnect/exportimport/ImportManager;->mClock:Ljava/time/Clock;

    .line 23
    .line 24
    move-object/from16 p1, p10

    .line 25
    .line 26
    iput-object p1, p0, Lcom/android/server/healthconnect/exportimport/ImportManager;->mNotificationSender:Lcom/android/server/healthconnect/notifications/HealthConnectNotificationSender;

    .line 27
    .line 28
    move-object/from16 p1, p11

    .line 29
    .line 30
    iput-object p1, p0, Lcom/android/server/healthconnect/exportimport/ImportManager;->mEnvironmentDataDirectory:Ljava/io/File;

    .line 31
    .line 32
    move-object/from16 p1, p12

    .line 33
    .line 34
    iput-object p1, p0, Lcom/android/server/healthconnect/exportimport/ImportManager;->mExportImportLogger:Lcom/android/server/healthconnect/exportimport/ExportImportLogger;

    .line 35
    .line 36
    move-object/from16 p1, p13

    .line 37
    .line 38
    iput-object p1, p0, Lcom/android/server/healthconnect/exportimport/ImportManager;->mCompressor:Lcom/android/server/healthconnect/exportimport/Compressor;

    .line 39
    .line 40
    move-object/from16 p1, p14

    .line 41
    .line 42
    iput-object p1, p0, Lcom/android/server/healthconnect/exportimport/ImportManager;->mNotificationFactory:Lcom/android/server/healthconnect/exportimport/ExportImportNotificationFactory;

    .line 43
    .line 44
    return-void
.end method


# virtual methods
.method public final canMerge(Ljava/io/File;)V
    .registers 6

    .line 1
    const-string v0, "merging staged data, current version = "

    .line 2
    .line 3
    iget-object p0, p0, Lcom/android/server/healthconnect/exportimport/ImportManager;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 4
    .line 5
    invoke-virtual {p0}, Lcom/android/server/healthconnect/storage/TransactionManager;->getReadableDb()Landroid/database/sqlite/SQLiteDatabase;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteDatabase;->getVersion()I

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    .line 14
    .line 15
    .line 16
    move-result v1

    .line 17
    const-string v2, "HealthConnectImportManager"

    .line 18
    .line 19
    if-eqz v1, :cond_60

    .line 20
    .line 21
    new-instance v1, Landroid/database/sqlite/SQLiteDatabase$OpenParams$Builder;

    .line 22
    .line 23
    invoke-direct {v1}, Landroid/database/sqlite/SQLiteDatabase$OpenParams$Builder;-><init>()V

    .line 24
    .line 25
    .line 26
    invoke-virtual {v1}, Landroid/database/sqlite/SQLiteDatabase$OpenParams$Builder;->build()Landroid/database/sqlite/SQLiteDatabase$OpenParams;

    .line 27
    .line 28
    .line 29
    move-result-object v1

    .line 30
    invoke-static {p1, v1}, Landroid/database/sqlite/SQLiteDatabase;->openDatabase(Ljava/io/File;Landroid/database/sqlite/SQLiteDatabase$OpenParams;)Landroid/database/sqlite/SQLiteDatabase;

    .line 31
    .line 32
    .line 33
    move-result-object p1

    .line 34
    :try_start_21
    invoke-virtual {p1}, Landroid/database/sqlite/SQLiteDatabase;->getVersion()I

    .line 35
    .line 36
    .line 37
    move-result v1

    .line 38
    new-instance v3, Ljava/lang/StringBuilder;

    .line 39
    .line 40
    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 41
    .line 42
    .line 43
    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 44
    .line 45
    .line 46
    const-string v0, ", staged version = "

    .line 47
    .line 48
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 49
    .line 50
    .line 51
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 52
    .line 53
    .line 54
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 55
    .line 56
    .line 57
    move-result-object v0

    .line 58
    invoke-static {v2, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3c
    .catchall {:try_start_21 .. :try_end_3c} :catchall_54

    .line 59
    .line 60
    .line 61
    if-lt p0, v1, :cond_47

    .line 62
    .line 63
    invoke-virtual {p1}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    .line 64
    .line 65
    .line 66
    const-string p0, "File can be merged."

    .line 67
    .line 68
    invoke-static {v2, p0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 69
    .line 70
    .line 71
    return-void

    .line 72
    :cond_47
    :try_start_47
    const-string p0, "Import failed when attempting to start merge. The imported database has a greater version number than the existing database."

    .line 73
    .line 74
    invoke-static {v2, p0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 75
    .line 76
    .line 77
    new-instance p0, Ljava/lang/IllegalStateException;

    .line 78
    .line 79
    const-string v0, "Unable to merge database - module needsupgrade for merging to version. Current database has smallerversion number than database being imported."

    .line 80
    .line 81
    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 82
    .line 83
    .line 84
    throw p0
    :try_end_54
    .catchall {:try_start_47 .. :try_end_54} :catchall_54

    .line 85
    :catchall_54
    move-exception p0

    .line 86
    if-eqz p1, :cond_5f

    .line 87
    .line 88
    :try_start_57
    invoke-virtual {p1}, Landroid/database/sqlite/SQLiteDatabase;->close()V
    :try_end_5a
    .catchall {:try_start_57 .. :try_end_5a} :catchall_5b

    .line 89
    .line 90
    .line 91
    goto :goto_5f

    .line 92
    :catchall_5b
    move-exception p1

    .line 93
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 94
    .line 95
    .line 96
    :cond_5f
    :goto_5f
    throw p0

    .line 97
    :cond_60
    const-string p0, "Import failed when attempting to start merge, as database file wasnot found."

    .line 98
    .line 99
    invoke-static {v2, p0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 100
    .line 101
    .line 102
    new-instance p0, Ljava/io/FileNotFoundException;

    .line 103
    .line 104
    const-string p1, "No database file found to merge."

    .line 105
    .line 106
    invoke-direct {p0, p1}, Ljava/io/FileNotFoundException;-><init>(Ljava/lang/String;)V

    .line 107
    .line 108
    .line 109
    throw p0
.end method

.method public getFileSizeInKb(Landroid/content/ContentResolver;Landroid/net/Uri;)I
    .registers 9

    .line 1
    const/4 v4, 0x0

    .line 2
    const/4 v5, 0x0

    .line 3
    const/4 v2, 0x0

    .line 4
    const/4 v3, 0x0

    .line 5
    move-object v0, p1

    .line 6
    move-object v1, p2

    .line 7
    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    if-eqz p0, :cond_25

    .line 12
    .line 13
    :try_start_c
    const-string p1, "_size"

    .line 14
    .line 15
    invoke-interface {p0, p1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 16
    .line 17
    .line 18
    move-result p1

    .line 19
    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    .line 20
    .line 21
    .line 22
    invoke-interface {p0, p1}, Landroid/database/Cursor;->getLong(I)J

    .line 23
    .line 24
    .line 25
    move-result-wide p1
    :try_end_19
    .catchall {:try_start_c .. :try_end_19} :catchall_22

    .line 26
    long-to-double p1, p1

    .line 27
    const-wide/high16 v0, 0x4090000000000000L    # 1024.0

    .line 28
    .line 29
    div-double/2addr p1, v0

    .line 30
    double-to-int p1, p1

    .line 31
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    .line 32
    .line 33
    .line 34
    return p1

    .line 35
    :catchall_22
    move-exception v0

    .line 36
    move-object p1, v0

    .line 37
    goto :goto_2d

    .line 38
    :cond_25
    :try_start_25
    new-instance p1, Ljava/lang/IllegalArgumentException;

    .line 39
    .line 40
    const-string p2, "Unable to find cursor, returned null."

    .line 41
    .line 42
    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 43
    .line 44
    .line 45
    throw p1
    :try_end_2d
    .catchall {:try_start_25 .. :try_end_2d} :catchall_22

    .line 46
    :goto_2d
    if-eqz p0, :cond_38

    .line 47
    .line 48
    :try_start_2f
    invoke-interface {p0}, Landroid/database/Cursor;->close()V
    :try_end_32
    .catchall {:try_start_2f .. :try_end_32} :catchall_33

    .line 49
    .line 50
    .line 51
    goto :goto_38

    .line 52
    :catchall_33
    move-exception v0

    .line 53
    move-object p0, v0

    .line 54
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 55
    .line 56
    .line 57
    :cond_38
    :goto_38
    throw p1
.end method

.method public final recordError(IJII)V
    .registers 12

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/exportimport/ImportManager;->mExportImportSettingsStorage:Lcom/android/server/healthconnect/exportimport/ExportImportSettingsStorage;

    .line 2
    .line 3
    iget-object v0, v0, Lcom/android/server/healthconnect/exportimport/ExportImportSettingsStorage;->mPreferenceHelper:Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;

    .line 4
    .line 5
    const-string v1, "import_state_key"

    .line 6
    .line 7
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 8
    .line 9
    .line 10
    move-result-object v2

    .line 11
    invoke-virtual {v0, v1, v2}, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->insertOrReplacePreference(Ljava/lang/String;Ljava/lang/String;)V

    .line 12
    .line 13
    .line 14
    iget-object v0, p0, Lcom/android/server/healthconnect/exportimport/ImportManager;->mClock:Ljava/time/Clock;

    .line 15
    .line 16
    if-eqz v0, :cond_19

    .line 17
    .line 18
    invoke-virtual {v0}, Ljava/time/Clock;->millis()J

    .line 19
    .line 20
    .line 21
    move-result-wide v0

    .line 22
    sub-long/2addr v0, p2

    .line 23
    long-to-int p2, v0

    .line 24
    :goto_17
    move v3, p2

    .line 25
    goto :goto_1b

    .line 26
    :cond_19
    const/4 p2, -0x1

    .line 27
    goto :goto_17

    .line 28
    :goto_1b
    iget-object p0, p0, Lcom/android/server/healthconnect/exportimport/ImportManager;->mExportImportLogger:Lcom/android/server/healthconnect/exportimport/ExportImportLogger;

    .line 29
    .line 30
    iget-object v0, p0, Lcom/android/server/healthconnect/exportimport/ExportImportLogger;->mStatsLog:Landroid/health/HealthFitnessStatsLog;

    .line 31
    .line 32
    sget-object p0, Lcom/android/server/healthconnect/exportimport/ExportImportLogger;->IMPORT_STATUS_LOG_TAGS:Landroid/util/SparseIntArray;

    .line 33
    .line 34
    invoke-virtual {p0, p1}, Landroid/util/SparseIntArray;->get(I)I

    .line 35
    .line 36
    .line 37
    move-result v2

    .line 38
    const/16 v1, 0x396

    .line 39
    .line 40
    move v4, p4

    .line 41
    move v5, p5

    .line 42
    invoke-virtual/range {v0 .. v5}, Landroid/health/HealthFitnessStatsLog;->write(IIIII)V

    .line 43
    .line 44
    .line 45
    return-void
.end method

.method public final sendNotificationAsUser(ILandroid/os/UserHandle;)V
    .registers 9

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/exportimport/ImportManager;->mNotificationSender:Lcom/android/server/healthconnect/notifications/HealthConnectNotificationSender;

    .line 2
    .line 3
    iget-boolean v1, v0, Lcom/android/server/healthconnect/notifications/HealthConnectNotificationSender;->mIsEnabled:Z

    .line 4
    .line 5
    if-nez v1, :cond_7

    .line 6
    .line 7
    goto :goto_31

    .line 8
    :cond_7
    iget-object v1, v0, Lcom/android/server/healthconnect/notifications/HealthConnectNotificationSender;->mContext:Landroid/content/Context;

    .line 9
    .line 10
    const/4 v2, 0x0

    .line 11
    invoke-virtual {v1, p2, v2}, Landroid/content/Context;->createContextAsUser(Landroid/os/UserHandle;I)Landroid/content/Context;

    .line 12
    .line 13
    .line 14
    move-result-object v1

    .line 15
    const-class v2, Landroid/app/NotificationManager;

    .line 16
    .line 17
    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    .line 18
    .line 19
    .line 20
    move-result-object v1

    .line 21
    check-cast v1, Landroid/app/NotificationManager;

    .line 22
    .line 23
    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 24
    .line 25
    .line 26
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    .line 27
    .line 28
    .line 29
    move-result-wide v2

    .line 30
    :try_start_1d
    iget-object v4, v0, Lcom/android/server/healthconnect/notifications/HealthConnectNotificationSender;->mNotificationTag:Ljava/lang/String;

    .line 31
    .line 32
    iget v5, v0, Lcom/android/server/healthconnect/notifications/HealthConnectNotificationSender;->mFixedNotificationId:I

    .line 33
    .line 34
    invoke-virtual {v1, v4, v5}, Landroid/app/NotificationManager;->cancel(Ljava/lang/String;I)V
    :try_end_24
    .catchall {:try_start_1d .. :try_end_24} :catchall_28

    .line 35
    .line 36
    .line 37
    :goto_24
    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 38
    .line 39
    .line 40
    goto :goto_31

    .line 41
    :catchall_28
    move-exception v1

    .line 42
    :try_start_29
    const-string v4, "HCNotificationSender"

    .line 43
    .line 44
    const-string v5, "Unable to cancel system notification"

    .line 45
    .line 46
    invoke-static {v4, v5, v1}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_30
    .catchall {:try_start_29 .. :try_end_30} :catchall_3b

    .line 47
    .line 48
    .line 49
    goto :goto_24

    .line 50
    :goto_31
    iget-object p0, p0, Lcom/android/server/healthconnect/exportimport/ImportManager;->mNotificationFactory:Lcom/android/server/healthconnect/exportimport/ExportImportNotificationFactory;

    .line 51
    .line 52
    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/exportimport/ExportImportNotificationFactory;->createNotification(I)Landroid/app/Notification;

    .line 53
    .line 54
    .line 55
    move-result-object p0

    .line 56
    invoke-virtual {v0, p0, p2}, Lcom/android/server/healthconnect/notifications/HealthConnectNotificationSender;->sendNotificationAsUser(Landroid/app/Notification;Landroid/os/UserHandle;)Z

    .line 57
    .line 58
    .line 59
    return-void

    .line 60
    :catchall_3b
    move-exception p0

    .line 61
    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 62
    .line 63
    .line 64
    throw p0
.end method
