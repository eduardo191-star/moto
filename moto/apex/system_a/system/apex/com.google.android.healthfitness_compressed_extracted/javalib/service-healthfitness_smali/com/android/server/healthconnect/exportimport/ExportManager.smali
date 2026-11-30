.class public Lcom/android/server/healthconnect/exportimport/ExportManager;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# static fields
.field static final LOCAL_EXPORT_DIR_NAME:Ljava/lang/String; = "export_import"

.field static final LOCAL_EXPORT_ZIP_FILE_NAME:Ljava/lang/String; = "health_connect_export.zip"

.field public static final TABLES_TO_CLEAR:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public final mClock:Ljava/time/Clock;

.field public final mCompressor:Lcom/android/server/healthconnect/exportimport/Compressor;

.field public final mContext:Landroid/content/Context;

.field public final mEnvironmentDataDirectory:Ljava/io/File;

.field public final mErrorReporter:Lcom/android/server/healthconnect/exportimport/ExportManager$ErrorReporter;

.field public final mExportImportLogger:Lcom/android/server/healthconnect/exportimport/ExportImportLogger;

.field public final mExportImportSettingsStorage:Lcom/android/server/healthconnect/exportimport/ExportImportSettingsStorage;

.field public final mNotificationFactory:Lcom/android/server/healthconnect/exportimport/ExportImportNotificationFactory;

.field public final mNotificationSender:Lcom/android/server/healthconnect/notifications/HealthConnectNotificationSender;

.field public final mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 1
    const-string v0, "access_logs_table"

    .line 2
    .line 3
    const-string v1, "change_logs_table"

    .line 4
    .line 5
    invoke-static {v0, v1}, Ljava/util/List;->of(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    sput-object v0, Lcom/android/server/healthconnect/exportimport/ExportManager;->TABLES_TO_CLEAR:Ljava/util/List;

    .line 10
    .line 11
    sget-object v0, Lcom/android/server/healthconnect/phr/storage/MedicalDataSourceHelper;->UNIQUE_COLUMNS_INFO:Ljava/util/List;

    .line 12
    .line 13
    sget-object v0, Lcom/android/server/healthconnect/phr/storage/MedicalResourceHelper;->sLastModifiedTimeInInnerQuery:Ljava/lang/String;

    .line 14
    .line 15
    const-string v0, "medical_resource_table"

    .line 16
    .line 17
    const-string v1, "medical_resource_indices_table"

    .line 18
    .line 19
    const-string v2, "medical_data_source_table"

    .line 20
    .line 21
    invoke-static {v2, v0, v1}, Ljava/util/List;->of(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;

    .line 22
    .line 23
    .line 24
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/time/Clock;Lcom/android/server/healthconnect/exportimport/ExportImportSettingsStorage;Lcom/android/server/healthconnect/storage/TransactionManager;Lcom/android/server/healthconnect/notifications/HealthConnectNotificationSender;Ljava/io/File;Lcom/android/server/healthconnect/exportimport/ExportImportLogger;Lcom/android/server/healthconnect/exportimport/ExportManager$ErrorReporter;Lcom/android/server/healthconnect/exportimport/Compressor;Lcom/android/server/healthconnect/exportimport/ExportImportNotificationFactory;)V
    .registers 11

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/android/server/healthconnect/exportimport/ExportManager;->mContext:Landroid/content/Context;

    .line 5
    .line 6
    iput-object p2, p0, Lcom/android/server/healthconnect/exportimport/ExportManager;->mClock:Ljava/time/Clock;

    .line 7
    .line 8
    iput-object p3, p0, Lcom/android/server/healthconnect/exportimport/ExportManager;->mExportImportSettingsStorage:Lcom/android/server/healthconnect/exportimport/ExportImportSettingsStorage;

    .line 9
    .line 10
    iput-object p4, p0, Lcom/android/server/healthconnect/exportimport/ExportManager;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 11
    .line 12
    iput-object p5, p0, Lcom/android/server/healthconnect/exportimport/ExportManager;->mNotificationSender:Lcom/android/server/healthconnect/notifications/HealthConnectNotificationSender;

    .line 13
    .line 14
    iput-object p6, p0, Lcom/android/server/healthconnect/exportimport/ExportManager;->mEnvironmentDataDirectory:Ljava/io/File;

    .line 15
    .line 16
    iput-object p7, p0, Lcom/android/server/healthconnect/exportimport/ExportManager;->mExportImportLogger:Lcom/android/server/healthconnect/exportimport/ExportImportLogger;

    .line 17
    .line 18
    iput-object p8, p0, Lcom/android/server/healthconnect/exportimport/ExportManager;->mErrorReporter:Lcom/android/server/healthconnect/exportimport/ExportManager$ErrorReporter;

    .line 19
    .line 20
    iput-object p9, p0, Lcom/android/server/healthconnect/exportimport/ExportManager;->mCompressor:Lcom/android/server/healthconnect/exportimport/Compressor;

    .line 21
    .line 22
    iput-object p10, p0, Lcom/android/server/healthconnect/exportimport/ExportManager;->mNotificationFactory:Lcom/android/server/healthconnect/exportimport/ExportImportNotificationFactory;

    .line 23
    .line 24
    return-void
.end method

.method public static deleteLogTablesContent(Lcom/android/server/healthconnect/storage/HealthConnectContext;)V
    .registers 6

    .line 1
    new-instance v0, Lcom/android/server/healthconnect/storage/HealthConnectDatabase;

    .line 2
    .line 3
    const-string v1, "health_connect_export.db"

    .line 4
    .line 5
    invoke-direct {v0, p0, v1}, Lcom/android/server/healthconnect/storage/HealthConnectDatabase;-><init>(Lcom/android/server/healthconnect/storage/HealthConnectContext;Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    :try_start_7
    sget-object p0, Lcom/android/server/healthconnect/exportimport/ExportManager;->TABLES_TO_CLEAR:Ljava/util/List;

    .line 9
    .line 10
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 11
    .line 12
    .line 13
    move-result-object p0

    .line 14
    :goto_d
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 15
    .line 16
    .line 17
    move-result v1

    .line 18
    if-eqz v1, :cond_39

    .line 19
    .line 20
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 21
    .line 22
    .line 23
    move-result-object v1

    .line 24
    check-cast v1, Ljava/lang/String;

    .line 25
    .line 26
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteOpenHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    .line 27
    .line 28
    .line 29
    move-result-object v2

    .line 30
    new-instance v3, Ljava/lang/StringBuilder;

    .line 31
    .line 32
    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 33
    .line 34
    .line 35
    const-string v4, "DELETE FROM "

    .line 36
    .line 37
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 38
    .line 39
    .line 40
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 41
    .line 42
    .line 43
    const-string v1, ";"

    .line 44
    .line 45
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 46
    .line 47
    .line 48
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 49
    .line 50
    .line 51
    move-result-object v1

    .line 52
    invoke-virtual {v2, v1}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    :try_end_36
    .catchall {:try_start_7 .. :try_end_36} :catchall_37

    .line 53
    .line 54
    .line 55
    goto :goto_d

    .line 56
    :catchall_37
    move-exception p0

    .line 57
    goto :goto_44

    .line 58
    :cond_39
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteOpenHelper;->close()V

    .line 59
    .line 60
    .line 61
    const-string p0, "HealthConnectExportImport"

    .line 62
    .line 63
    const-string v0, "Drop log tables completed."

    .line 64
    .line 65
    invoke-static {p0, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 66
    .line 67
    .line 68
    return-void

    .line 69
    :goto_44
    :try_start_44
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteOpenHelper;->close()V
    :try_end_47
    .catchall {:try_start_44 .. :try_end_47} :catchall_48

    .line 70
    .line 71
    .line 72
    goto :goto_4c

    .line 73
    :catchall_48
    move-exception v0

    .line 74
    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 75
    .line 76
    .line 77
    :goto_4c
    throw p0
.end method

.method public static exportToUri(Lcom/android/server/healthconnect/storage/HealthConnectContext;Ljava/io/File;Landroid/net/Uri;)V
    .registers 5

    .line 1
    const-string v0, "Export to URI started."

    .line 2
    .line 3
    const-string v1, "HealthConnectExportImport"

    .line 4
    .line 5
    invoke-static {v1, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 6
    .line 7
    .line 8
    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getContentResolver()Landroid/content/ContentResolver;

    .line 9
    .line 10
    .line 11
    move-result-object p0

    .line 12
    invoke-virtual {p0, p2}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;)Ljava/io/OutputStream;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    if-eqz p0, :cond_23

    .line 17
    .line 18
    :try_start_11
    invoke-virtual {p1}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    .line 19
    .line 20
    .line 21
    move-result-object p1

    .line 22
    invoke-static {p1, p0}, Ljava/nio/file/Files;->copy(Ljava/nio/file/Path;Ljava/io/OutputStream;)J

    .line 23
    .line 24
    .line 25
    const-string p1, "Export to URI completed."

    .line 26
    .line 27
    invoke-static {v1, p1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1d
    .catchall {:try_start_11 .. :try_end_1d} :catchall_21

    .line 28
    .line 29
    .line 30
    invoke-virtual {p0}, Ljava/io/OutputStream;->close()V

    .line 31
    .line 32
    .line 33
    return-void

    .line 34
    :catchall_21
    move-exception p1

    .line 35
    goto :goto_2b

    .line 36
    :cond_23
    :try_start_23
    new-instance p1, Ljava/io/IOException;

    .line 37
    .line 38
    const-string p2, "Unable to copy data to URI for export."

    .line 39
    .line 40
    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 41
    .line 42
    .line 43
    throw p1
    :try_end_2b
    .catchall {:try_start_23 .. :try_end_2b} :catchall_21

    .line 44
    :goto_2b
    if-eqz p0, :cond_35

    .line 45
    .line 46
    :try_start_2d
    invoke-virtual {p0}, Ljava/io/OutputStream;->close()V
    :try_end_30
    .catchall {:try_start_2d .. :try_end_30} :catchall_31

    .line 47
    .line 48
    .line 49
    goto :goto_35

    .line 50
    :catchall_31
    move-exception p0

    .line 51
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 52
    .line 53
    .line 54
    :cond_35
    :goto_35
    throw p1
.end method


# virtual methods
.method public final deleteLocalExportFiles(Landroid/os/UserHandle;)V
    .registers 5

    .line 1
    const-string v0, "Delete local export files started."

    .line 2
    .line 3
    const-string v1, "HealthConnectExportImport"

    .line 4
    .line 5
    invoke-static {v1, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 6
    .line 7
    .line 8
    iget-object v0, p0, Lcom/android/server/healthconnect/exportimport/ExportManager;->mContext:Landroid/content/Context;

    .line 9
    .line 10
    const-string v2, "export_import"

    .line 11
    .line 12
    iget-object p0, p0, Lcom/android/server/healthconnect/exportimport/ExportManager;->mEnvironmentDataDirectory:Ljava/io/File;

    .line 13
    .line 14
    invoke-static {v0, p1, v2, p0}, Lcom/android/server/healthconnect/storage/HealthConnectContext;->create(Landroid/content/Context;Landroid/os/UserHandle;Ljava/lang/String;Ljava/io/File;)Lcom/android/server/healthconnect/storage/HealthConnectContext;

    .line 15
    .line 16
    .line 17
    move-result-object p0

    .line 18
    new-instance p1, Ljava/io/File;

    .line 19
    .line 20
    invoke-virtual {p0}, Lcom/android/server/healthconnect/storage/HealthConnectContext;->getDataDir()Ljava/io/File;

    .line 21
    .line 22
    .line 23
    move-result-object v0

    .line 24
    const-string v2, "health_connect_export.db"

    .line 25
    .line 26
    invoke-direct {p1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 27
    .line 28
    .line 29
    new-instance v0, Ljava/io/File;

    .line 30
    .line 31
    invoke-virtual {p0}, Lcom/android/server/healthconnect/storage/HealthConnectContext;->getDataDir()Ljava/io/File;

    .line 32
    .line 33
    .line 34
    move-result-object p0

    .line 35
    const-string v2, "health_connect_export.zip"

    .line 36
    .line 37
    invoke-direct {v0, p0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 38
    .line 39
    .line 40
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    .line 41
    .line 42
    .line 43
    move-result p0

    .line 44
    if-eqz p0, :cond_30

    .line 45
    .line 46
    invoke-static {p1}, Landroid/database/sqlite/SQLiteDatabase;->deleteDatabase(Ljava/io/File;)Z

    .line 47
    .line 48
    .line 49
    :cond_30
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    .line 50
    .line 51
    .line 52
    move-result p0

    .line 53
    if-eqz p0, :cond_39

    .line 54
    .line 55
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 56
    .line 57
    .line 58
    :cond_39
    const-string p0, "Delete local export files completed."

    .line 59
    .line 60
    invoke-static {v1, p0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 61
    .line 62
    .line 63
    return-void
.end method

.method public final exportLocally(Ljava/io/File;)V
    .registers 7

    .line 1
    const-string v0, "Local export started."

    .line 2
    .line 3
    const-string v1, "HealthConnectExportImport"

    .line 4
    .line 5
    invoke-static {v1, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 6
    .line 7
    .line 8
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    .line 9
    .line 10
    .line 11
    move-result v0

    .line 12
    if-nez v0, :cond_1c

    .line 13
    .line 14
    invoke-virtual {p1}, Ljava/io/File;->mkdirs()Z

    .line 15
    .line 16
    .line 17
    move-result v0

    .line 18
    if-eqz v0, :cond_14

    .line 19
    .line 20
    goto :goto_1c

    .line 21
    :cond_14
    new-instance p0, Ljava/io/IOException;

    .line 22
    .line 23
    const-string p1, "Unable to create directory for local export."

    .line 24
    .line 25
    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 26
    .line 27
    .line 28
    throw p0

    .line 29
    :cond_1c
    :goto_1c
    iget-object p0, p0, Lcom/android/server/healthconnect/exportimport/ExportManager;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 30
    .line 31
    iget-object p0, p0, Lcom/android/server/healthconnect/storage/TransactionManager;->mHealthConnectDatabase:Lcom/android/server/healthconnect/storage/HealthConnectDatabase;

    .line 32
    .line 33
    iget-object v0, p0, Lcom/android/server/healthconnect/storage/HealthConnectDatabase;->mContext:Lcom/android/server/healthconnect/storage/HealthConnectContext;

    .line 34
    .line 35
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteOpenHelper;->getDatabaseName()Ljava/lang/String;

    .line 36
    .line 37
    .line 38
    move-result-object p0

    .line 39
    invoke-virtual {v0, p0}, Lcom/android/server/healthconnect/storage/HealthConnectContext;->getDatabasePath(Ljava/lang/String;)Ljava/io/File;

    .line 40
    .line 41
    .line 42
    move-result-object p0

    .line 43
    invoke-virtual {p0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    .line 44
    .line 45
    .line 46
    move-result-object p0

    .line 47
    invoke-virtual {p1}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    .line 48
    .line 49
    .line 50
    move-result-object v0

    .line 51
    const/4 v2, 0x1

    .line 52
    new-array v2, v2, [Ljava/nio/file/CopyOption;

    .line 53
    .line 54
    const/4 v3, 0x0

    .line 55
    sget-object v4, Ljava/nio/file/StandardCopyOption;->REPLACE_EXISTING:Ljava/nio/file/StandardCopyOption;

    .line 56
    .line 57
    aput-object v4, v2, v3

    .line 58
    .line 59
    invoke-static {p0, v0, v2}, Ljava/nio/file/Files;->copy(Ljava/nio/file/Path;Ljava/nio/file/Path;[Ljava/nio/file/CopyOption;)Ljava/nio/file/Path;

    .line 60
    .line 61
    .line 62
    new-instance p0, Ljava/lang/StringBuilder;

    .line 63
    .line 64
    const-string v0, "Local export completed: "

    .line 65
    .line 66
    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 67
    .line 68
    .line 69
    invoke-virtual {p1}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    .line 70
    .line 71
    .line 72
    move-result-object p1

    .line 73
    invoke-interface {p1}, Ljava/nio/file/Path;->toAbsolutePath()Ljava/nio/file/Path;

    .line 74
    .line 75
    .line 76
    move-result-object p1

    .line 77
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 78
    .line 79
    .line 80
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 81
    .line 82
    .line 83
    move-result-object p0

    .line 84
    invoke-static {v1, p0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 85
    .line 86
    .line 87
    return-void
.end method

.method public final recordError(IJII)V
    .registers 10

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/exportimport/ExportManager;->mExportImportSettingsStorage:Lcom/android/server/healthconnect/exportimport/ExportImportSettingsStorage;

    .line 2
    .line 3
    iget-object v1, v0, Lcom/android/server/healthconnect/exportimport/ExportImportSettingsStorage;->mPreferenceHelper:Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;

    .line 4
    .line 5
    const-string v2, "last_export_error_key"

    .line 6
    .line 7
    invoke-virtual {v1, v2}, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->getPreference(Ljava/lang/String;)Ljava/lang/String;

    .line 8
    .line 9
    .line 10
    move-result-object v1

    .line 11
    if-eqz v1, :cond_f

    .line 12
    .line 13
    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 14
    .line 15
    .line 16
    :cond_f
    iget-object v1, p0, Lcom/android/server/healthconnect/exportimport/ExportManager;->mClock:Ljava/time/Clock;

    .line 17
    .line 18
    invoke-virtual {v1}, Ljava/time/Clock;->instant()Ljava/time/Instant;

    .line 19
    .line 20
    .line 21
    move-result-object v1

    .line 22
    iget-object v0, v0, Lcom/android/server/healthconnect/exportimport/ExportImportSettingsStorage;->mPreferenceHelper:Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;

    .line 23
    .line 24
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 25
    .line 26
    .line 27
    move-result-object v3

    .line 28
    invoke-virtual {v0, v2, v3}, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->insertOrReplacePreference(Ljava/lang/String;Ljava/lang/String;)V

    .line 29
    .line 30
    .line 31
    invoke-virtual {v1}, Ljava/time/Instant;->toEpochMilli()J

    .line 32
    .line 33
    .line 34
    move-result-wide v1

    .line 35
    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    .line 36
    .line 37
    .line 38
    move-result-object v1

    .line 39
    const-string v2, "last_failed_export_key"

    .line 40
    .line 41
    invoke-virtual {v0, v2, v1}, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->insertOrReplacePreference(Ljava/lang/String;Ljava/lang/String;)V

    .line 42
    .line 43
    .line 44
    iget-object v0, p0, Lcom/android/server/healthconnect/exportimport/ExportManager;->mClock:Ljava/time/Clock;

    .line 45
    .line 46
    invoke-virtual {v0}, Ljava/time/Clock;->millis()J

    .line 47
    .line 48
    .line 49
    move-result-wide v0

    .line 50
    sub-long/2addr v0, p2

    .line 51
    long-to-int p3, v0

    .line 52
    iget-object p0, p0, Lcom/android/server/healthconnect/exportimport/ExportManager;->mExportImportLogger:Lcom/android/server/healthconnect/exportimport/ExportImportLogger;

    .line 53
    .line 54
    iget-object p0, p0, Lcom/android/server/healthconnect/exportimport/ExportImportLogger;->mStatsLog:Landroid/health/HealthFitnessStatsLog;

    .line 55
    .line 56
    sget-object p2, Lcom/android/server/healthconnect/exportimport/ExportImportLogger;->EXPORT_STATUS_LOG_TAGS:Landroid/util/SparseIntArray;

    .line 57
    .line 58
    invoke-virtual {p2, p1}, Landroid/util/SparseIntArray;->get(I)I

    .line 59
    .line 60
    .line 61
    move-result p2

    .line 62
    const/16 p1, 0x38b

    .line 63
    .line 64
    invoke-virtual/range {p0 .. p5}, Landroid/health/HealthFitnessStatsLog;->write(IIIII)V

    .line 65
    .line 66
    .line 67
    return-void
.end method

.method public final recordSuccess(JIILandroid/net/Uri;)V
    .registers 10

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/exportimport/ExportManager;->mClock:Ljava/time/Clock;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/time/Clock;->instant()Ljava/time/Instant;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    iget-object v1, p0, Lcom/android/server/healthconnect/exportimport/ExportManager;->mExportImportSettingsStorage:Lcom/android/server/healthconnect/exportimport/ExportImportSettingsStorage;

    .line 8
    .line 9
    iget-object v1, v1, Lcom/android/server/healthconnect/exportimport/ExportImportSettingsStorage;->mPreferenceHelper:Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;

    .line 10
    .line 11
    invoke-virtual {v0}, Ljava/time/Instant;->toEpochMilli()J

    .line 12
    .line 13
    .line 14
    move-result-wide v2

    .line 15
    invoke-static {v2, v3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    .line 16
    .line 17
    .line 18
    move-result-object v0

    .line 19
    const-string v2, "last_successful_export_key"

    .line 20
    .line 21
    invoke-virtual {v1, v2, v0}, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->insertOrReplacePreference(Ljava/lang/String;Ljava/lang/String;)V

    .line 22
    .line 23
    .line 24
    const-string v0, "last_export_error_key"

    .line 25
    .line 26
    invoke-virtual {v1, v0}, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->removeKey(Ljava/lang/String;)V

    .line 27
    .line 28
    .line 29
    const-string v0, "last_successful_export_uri_key"

    .line 30
    .line 31
    invoke-virtual {p5}, Landroid/net/Uri;->toString()Ljava/lang/String;

    .line 32
    .line 33
    .line 34
    move-result-object p5

    .line 35
    invoke-virtual {v1, v0, p5}, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->insertOrReplacePreference(Ljava/lang/String;Ljava/lang/String;)V

    .line 36
    .line 37
    .line 38
    iget-object p5, p0, Lcom/android/server/healthconnect/exportimport/ExportManager;->mClock:Ljava/time/Clock;

    .line 39
    .line 40
    invoke-virtual {p5}, Ljava/time/Clock;->millis()J

    .line 41
    .line 42
    .line 43
    move-result-wide v0

    .line 44
    sub-long/2addr v0, p1

    .line 45
    long-to-int p1, v0

    .line 46
    iget-object p0, p0, Lcom/android/server/healthconnect/exportimport/ExportManager;->mExportImportLogger:Lcom/android/server/healthconnect/exportimport/ExportImportLogger;

    .line 47
    .line 48
    iget-object p0, p0, Lcom/android/server/healthconnect/exportimport/ExportImportLogger;->mStatsLog:Landroid/health/HealthFitnessStatsLog;

    .line 49
    .line 50
    sget-object p2, Lcom/android/server/healthconnect/exportimport/ExportImportLogger;->EXPORT_STATUS_LOG_TAGS:Landroid/util/SparseIntArray;

    .line 51
    .line 52
    const/4 p5, 0x0

    .line 53
    invoke-virtual {p2, p5}, Landroid/util/SparseIntArray;->get(I)I

    .line 54
    .line 55
    .line 56
    move-result p2

    .line 57
    move p5, p4

    .line 58
    move p4, p3

    .line 59
    move p3, p1

    .line 60
    const/16 p1, 0x38b

    .line 61
    .line 62
    invoke-virtual/range {p0 .. p5}, Landroid/health/HealthFitnessStatsLog;->write(IIIII)V

    .line 63
    .line 64
    .line 65
    return-void
.end method

.method public final declared-synchronized runExport(Landroid/os/UserHandle;)Z
    .registers 16

    .line 1
    const-string v0, "Original file size: "

    .line 2
    .line 3
    monitor-enter p0

    .line 4
    :try_start_3
    const-string v1, "HealthConnectExportImport"

    .line 5
    .line 6
    const-string v2, "Export started."

    .line 7
    .line 8
    invoke-static {v1, v2}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 9
    .line 10
    .line 11
    iget-object v1, p0, Lcom/android/server/healthconnect/exportimport/ExportManager;->mClock:Ljava/time/Clock;

    .line 12
    .line 13
    invoke-virtual {v1}, Ljava/time/Clock;->millis()J

    .line 14
    .line 15
    .line 16
    move-result-wide v4

    .line 17
    iget-object v1, p0, Lcom/android/server/healthconnect/exportimport/ExportManager;->mExportImportLogger:Lcom/android/server/healthconnect/exportimport/ExportImportLogger;

    .line 18
    .line 19
    iget-object v6, v1, Lcom/android/server/healthconnect/exportimport/ExportImportLogger;->mStatsLog:Landroid/health/HealthFitnessStatsLog;

    .line 20
    .line 21
    sget-object v1, Lcom/android/server/healthconnect/exportimport/ExportImportLogger;->EXPORT_STATUS_LOG_TAGS:Landroid/util/SparseIntArray;

    .line 22
    .line 23
    const/4 v2, 0x3

    .line 24
    invoke-virtual {v1, v2}, Landroid/util/SparseIntArray;->get(I)I

    .line 25
    .line 26
    .line 27
    move-result v8

    .line 28
    const/4 v9, -0x1

    .line 29
    const/16 v7, 0x38b

    .line 30
    .line 31
    move v10, v9

    .line 32
    move v11, v9

    .line 33
    invoke-virtual/range {v6 .. v11}, Landroid/health/HealthFitnessStatsLog;->write(IIIII)V

    .line 34
    .line 35
    .line 36
    iget-object v1, p0, Lcom/android/server/healthconnect/exportimport/ExportManager;->mContext:Landroid/content/Context;

    .line 37
    .line 38
    const-string v3, "export_import"

    .line 39
    .line 40
    iget-object v6, p0, Lcom/android/server/healthconnect/exportimport/ExportManager;->mEnvironmentDataDirectory:Ljava/io/File;

    .line 41
    .line 42
    invoke-static {v1, p1, v3, v6}, Lcom/android/server/healthconnect/storage/HealthConnectContext;->create(Landroid/content/Context;Landroid/os/UserHandle;Ljava/lang/String;Ljava/io/File;)Lcom/android/server/healthconnect/storage/HealthConnectContext;

    .line 43
    .line 44
    .line 45
    move-result-object v1

    .line 46
    new-instance v3, Ljava/io/File;

    .line 47
    .line 48
    invoke-virtual {v1}, Lcom/android/server/healthconnect/storage/HealthConnectContext;->getDataDir()Ljava/io/File;

    .line 49
    .line 50
    .line 51
    move-result-object v6

    .line 52
    const-string v7, "health_connect_export.db"

    .line 53
    .line 54
    invoke-direct {v3, v6, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 55
    .line 56
    .line 57
    new-instance v6, Ljava/io/File;

    .line 58
    .line 59
    invoke-virtual {v1}, Lcom/android/server/healthconnect/storage/HealthConnectContext;->getDataDir()Ljava/io/File;

    .line 60
    .line 61
    .line 62
    move-result-object v7

    .line 63
    const-string v8, "health_connect_export.zip"

    .line 64
    .line 65
    invoke-direct {v6, v7, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_43
    .catchall {:try_start_3 .. :try_end_43} :catchall_1a8

    .line 66
    .line 67
    .line 68
    const/4 v8, 0x1

    .line 69
    const/4 v9, 0x0

    .line 70
    const-wide/high16 v10, 0x4090000000000000L    # 1024.0

    .line 71
    .line 72
    :try_start_47
    invoke-virtual {p0, v3}, Lcom/android/server/healthconnect/exportimport/ExportManager;->exportLocally(Ljava/io/File;)V
    :try_end_4a
    .catch Ljava/lang/Exception; {:try_start_47 .. :try_end_4a} :catch_177
    .catchall {:try_start_47 .. :try_end_4a} :catchall_a8

    .line 73
    .line 74
    .line 75
    :try_start_4a
    invoke-static {v1}, Lcom/android/server/healthconnect/exportimport/ExportManager;->deleteLogTablesContent(Lcom/android/server/healthconnect/storage/HealthConnectContext;)V
    :try_end_4d
    .catch Ljava/lang/Exception; {:try_start_4a .. :try_end_4d} :catch_149
    .catchall {:try_start_4a .. :try_end_4d} :catchall_a8

    .line 76
    .line 77
    .line 78
    :try_start_4d
    iget-object v7, p0, Lcom/android/server/healthconnect/exportimport/ExportManager;->mCompressor:Lcom/android/server/healthconnect/exportimport/Compressor;

    .line 79
    .line 80
    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 81
    .line 82
    .line 83
    invoke-static {v3, v6}, Lcom/android/server/healthconnect/exportimport/Compressor;->compress(Ljava/io/File;Ljava/io/File;)V
    :try_end_55
    .catch Ljava/lang/Exception; {:try_start_4d .. :try_end_55} :catch_11b
    .catchall {:try_start_4d .. :try_end_55} :catchall_a8

    .line 84
    .line 85
    .line 86
    :try_start_55
    iget-object v7, p0, Lcom/android/server/healthconnect/exportimport/ExportManager;->mExportImportSettingsStorage:Lcom/android/server/healthconnect/exportimport/ExportImportSettingsStorage;

    .line 87
    .line 88
    iget-object v7, v7, Lcom/android/server/healthconnect/exportimport/ExportImportSettingsStorage;->mPreferenceHelper:Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;

    .line 89
    .line 90
    const-string v12, "export_uri_key"

    .line 91
    .line 92
    invoke-virtual {v7, v12}, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->getPreference(Ljava/lang/String;)Ljava/lang/String;

    .line 93
    .line 94
    .line 95
    move-result-object v7

    .line 96
    if-eqz v7, :cond_112

    .line 97
    .line 98
    invoke-static {v7}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    .line 99
    .line 100
    .line 101
    move-result-object v7
    :try_end_65
    .catchall {:try_start_55 .. :try_end_65} :catchall_a8

    .line 102
    :try_start_65
    invoke-static {v1, v6, v7}, Lcom/android/server/healthconnect/exportimport/ExportManager;->exportToUri(Lcom/android/server/healthconnect/storage/HealthConnectContext;Ljava/io/File;Landroid/net/Uri;)V
    :try_end_68
    .catch Ljava/io/FileNotFoundException; {:try_start_65 .. :try_end_68} :catch_e6
    .catch Ljava/lang/Exception; {:try_start_65 .. :try_end_68} :catch_ab
    .catchall {:try_start_65 .. :try_end_68} :catchall_a8

    .line 103
    .line 104
    .line 105
    :try_start_68
    const-string v1, "HealthConnectExportImport"

    .line 106
    .line 107
    const-string v2, "Export completed."

    .line 108
    .line 109
    invoke-static {v1, v2}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 110
    .line 111
    .line 112
    const-string v1, "HealthConnectExportImport"

    .line 113
    .line 114
    new-instance v2, Ljava/lang/StringBuilder;

    .line 115
    .line 116
    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 117
    .line 118
    .line 119
    invoke-virtual {v3}, Ljava/io/File;->length()J

    .line 120
    .line 121
    .line 122
    move-result-wide v12

    .line 123
    long-to-double v12, v12

    .line 124
    div-double/2addr v12, v10

    .line 125
    double-to-int v0, v12

    .line 126
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 127
    .line 128
    .line 129
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 130
    .line 131
    .line 132
    move-result-object v0

    .line 133
    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 134
    .line 135
    .line 136
    invoke-virtual {v3}, Ljava/io/File;->length()J

    .line 137
    .line 138
    .line 139
    move-result-wide v0

    .line 140
    long-to-double v0, v0

    .line 141
    div-double/2addr v0, v10

    .line 142
    double-to-int v0, v0

    .line 143
    invoke-virtual {v6}, Ljava/io/File;->length()J

    .line 144
    .line 145
    .line 146
    move-result-wide v1
    :try_end_92
    .catchall {:try_start_68 .. :try_end_92} :catchall_a8

    .line 147
    long-to-double v1, v1

    .line 148
    div-double/2addr v1, v10

    .line 149
    double-to-int v6, v1

    .line 150
    move-object v2, p0

    .line 151
    move-wide v3, v4

    .line 152
    move v5, v0

    .line 153
    :try_start_98
    invoke-virtual/range {v2 .. v7}, Lcom/android/server/healthconnect/exportimport/ExportManager;->recordSuccess(JIILandroid/net/Uri;)V
    :try_end_9b
    .catchall {:try_start_98 .. :try_end_9b} :catchall_a4

    .line 154
    .line 155
    .line 156
    :try_start_9b
    invoke-virtual {v2, p1}, Lcom/android/server/healthconnect/exportimport/ExportManager;->deleteLocalExportFiles(Landroid/os/UserHandle;)V
    :try_end_9e
    .catchall {:try_start_9b .. :try_end_9e} :catchall_a0

    .line 157
    .line 158
    .line 159
    monitor-exit v2

    .line 160
    return v8

    .line 161
    :catchall_a0
    move-exception v0

    .line 162
    :goto_a1
    move-object p0, v0

    .line 163
    goto/16 :goto_1ac

    .line 164
    .line 165
    :catchall_a4
    move-exception v0

    .line 166
    :goto_a5
    move-object p0, v0

    .line 167
    goto/16 :goto_1a4

    .line 168
    .line 169
    :catchall_a8
    move-exception v0

    .line 170
    :goto_a9
    move-object v2, p0

    .line 171
    goto :goto_a5

    .line 172
    :catch_ab
    move-exception v0

    .line 173
    move-object v2, p0

    .line 174
    move-object p0, v0

    .line 175
    :try_start_ae
    iget-object v0, v2, Lcom/android/server/healthconnect/exportimport/ExportManager;->mErrorReporter:Lcom/android/server/healthconnect/exportimport/ExportManager$ErrorReporter;

    .line 176
    .line 177
    invoke-virtual {v3}, Ljava/io/File;->length()J

    .line 178
    .line 179
    .line 180
    move-result-wide v7
    :try_end_b4
    .catchall {:try_start_ae .. :try_end_b4} :catchall_e0

    .line 181
    long-to-double v7, v7

    .line 182
    div-double/2addr v7, v10

    .line 183
    double-to-int v1, v7

    .line 184
    :try_start_b7
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 185
    .line 186
    .line 187
    const/4 v0, 0x2

    .line 188
    invoke-static {v0, p0, v1}, Lcom/android/server/healthconnect/exportimport/ExportManager$ErrorReporter;->failed(ILjava/lang/Exception;I)V
    :try_end_be
    .catchall {:try_start_b7 .. :try_end_be} :catchall_e3

    .line 189
    .line 190
    .line 191
    :try_start_be
    invoke-virtual {v3}, Ljava/io/File;->length()J

    .line 192
    .line 193
    .line 194
    move-result-wide v0

    .line 195
    long-to-double v0, v0

    .line 196
    div-double/2addr v0, v10

    .line 197
    double-to-int p0, v0

    .line 198
    invoke-virtual {v6}, Ljava/io/File;->length()J

    .line 199
    .line 200
    .line 201
    move-result-wide v0

    .line 202
    long-to-double v0, v0

    .line 203
    div-double/2addr v0, v10

    .line 204
    double-to-int v7, v0

    .line 205
    const/4 v3, 0x1

    .line 206
    move v6, p0

    .line 207
    invoke-virtual/range {v2 .. v7}, Lcom/android/server/healthconnect/exportimport/ExportManager;->recordError(IJII)V
    :try_end_d1
    .catchall {:try_start_be .. :try_end_d1} :catchall_e0

    .line 208
    .line 209
    .line 210
    move-object p0, v2

    .line 211
    :try_start_d2
    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/exportimport/ExportManager;->sendNotificationIfEnabled(Landroid/os/UserHandle;)V
    :try_end_d5
    .catchall {:try_start_d2 .. :try_end_d5} :catchall_a8

    .line 212
    .line 213
    .line 214
    :try_start_d5
    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/exportimport/ExportManager;->deleteLocalExportFiles(Landroid/os/UserHandle;)V
    :try_end_d8
    .catchall {:try_start_d5 .. :try_end_d8} :catchall_da

    .line 215
    .line 216
    .line 217
    monitor-exit p0

    .line 218
    return v9

    .line 219
    :catchall_da
    move-exception v0

    .line 220
    move-object p1, v0

    .line 221
    move-object v2, p0

    .line 222
    move-object p0, p1

    .line 223
    goto/16 :goto_1ac

    .line 224
    .line 225
    :catchall_e0
    move-exception v0

    .line 226
    move-object p0, v2

    .line 227
    goto :goto_a5

    .line 228
    :catchall_e3
    move-exception v0

    .line 229
    move-object p0, v2

    .line 230
    goto :goto_a9

    .line 231
    :catch_e6
    move-exception v0

    .line 232
    :try_start_e7
    iget-object v1, p0, Lcom/android/server/healthconnect/exportimport/ExportManager;->mErrorReporter:Lcom/android/server/healthconnect/exportimport/ExportManager$ErrorReporter;

    .line 233
    .line 234
    invoke-virtual {v3}, Ljava/io/File;->length()J

    .line 235
    .line 236
    .line 237
    move-result-wide v7

    .line 238
    long-to-double v7, v7

    .line 239
    div-double/2addr v7, v10

    .line 240
    double-to-int v7, v7

    .line 241
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 242
    .line 243
    .line 244
    invoke-static {v2, v0, v7}, Lcom/android/server/healthconnect/exportimport/ExportManager$ErrorReporter;->failed(ILjava/lang/Exception;I)V

    .line 245
    .line 246
    .line 247
    invoke-virtual {v3}, Ljava/io/File;->length()J

    .line 248
    .line 249
    .line 250
    move-result-wide v0

    .line 251
    long-to-double v0, v0

    .line 252
    div-double/2addr v0, v10

    .line 253
    double-to-int v0, v0

    .line 254
    invoke-virtual {v6}, Ljava/io/File;->length()J

    .line 255
    .line 256
    .line 257
    move-result-wide v1
    :try_end_101
    .catchall {:try_start_e7 .. :try_end_101} :catchall_a8

    .line 258
    long-to-double v1, v1

    .line 259
    div-double/2addr v1, v10

    .line 260
    double-to-int v7, v1

    .line 261
    const/4 v3, 0x2

    .line 262
    move-object v2, p0

    .line 263
    move v6, v0

    .line 264
    :try_start_107
    invoke-virtual/range {v2 .. v7}, Lcom/android/server/healthconnect/exportimport/ExportManager;->recordError(IJII)V

    .line 265
    .line 266
    .line 267
    invoke-virtual {v2, p1}, Lcom/android/server/healthconnect/exportimport/ExportManager;->sendNotificationIfEnabled(Landroid/os/UserHandle;)V
    :try_end_10d
    .catchall {:try_start_107 .. :try_end_10d} :catchall_a4

    .line 268
    .line 269
    .line 270
    :try_start_10d
    invoke-virtual {v2, p1}, Lcom/android/server/healthconnect/exportimport/ExportManager;->deleteLocalExportFiles(Landroid/os/UserHandle;)V
    :try_end_110
    .catchall {:try_start_10d .. :try_end_110} :catchall_a0

    .line 271
    .line 272
    .line 273
    monitor-exit v2

    .line 274
    return v9

    .line 275
    :cond_112
    move-object v2, p0

    .line 276
    :try_start_113
    new-instance p0, Ljava/lang/IllegalArgumentException;

    .line 277
    .line 278
    const-string v0, "Export URI cannot be null."

    .line 279
    .line 280
    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 281
    .line 282
    .line 283
    throw p0

    .line 284
    :catch_11b
    move-exception v0

    .line 285
    move-object v2, p0

    .line 286
    move-object p0, v0

    .line 287
    iget-object v0, v2, Lcom/android/server/healthconnect/exportimport/ExportManager;->mErrorReporter:Lcom/android/server/healthconnect/exportimport/ExportManager$ErrorReporter;

    .line 288
    .line 289
    invoke-virtual {v3}, Ljava/io/File;->length()J

    .line 290
    .line 291
    .line 292
    move-result-wide v7

    .line 293
    long-to-double v7, v7

    .line 294
    div-double/2addr v7, v10

    .line 295
    double-to-int v1, v7

    .line 296
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 297
    .line 298
    .line 299
    const/4 v0, 0x4

    .line 300
    invoke-static {v0, p0, v1}, Lcom/android/server/healthconnect/exportimport/ExportManager$ErrorReporter;->failed(ILjava/lang/Exception;I)V

    .line 301
    .line 302
    .line 303
    invoke-virtual {v3}, Ljava/io/File;->length()J

    .line 304
    .line 305
    .line 306
    move-result-wide v0

    .line 307
    long-to-double v0, v0

    .line 308
    div-double/2addr v0, v10

    .line 309
    double-to-int p0, v0

    .line 310
    invoke-virtual {v6}, Ljava/io/File;->length()J

    .line 311
    .line 312
    .line 313
    move-result-wide v0

    .line 314
    long-to-double v0, v0

    .line 315
    div-double/2addr v0, v10

    .line 316
    double-to-int v7, v0

    .line 317
    const/4 v3, 0x1

    .line 318
    move v6, p0

    .line 319
    invoke-virtual/range {v2 .. v7}, Lcom/android/server/healthconnect/exportimport/ExportManager;->recordError(IJII)V

    .line 320
    .line 321
    .line 322
    invoke-virtual {v2, p1}, Lcom/android/server/healthconnect/exportimport/ExportManager;->sendNotificationIfEnabled(Landroid/os/UserHandle;)V
    :try_end_144
    .catchall {:try_start_113 .. :try_end_144} :catchall_a4

    .line 323
    .line 324
    .line 325
    :try_start_144
    invoke-virtual {v2, p1}, Lcom/android/server/healthconnect/exportimport/ExportManager;->deleteLocalExportFiles(Landroid/os/UserHandle;)V
    :try_end_147
    .catchall {:try_start_144 .. :try_end_147} :catchall_a0

    .line 326
    .line 327
    .line 328
    monitor-exit v2

    .line 329
    return v9

    .line 330
    :catch_149
    move-exception v0

    .line 331
    move-object v2, p0

    .line 332
    move-object p0, v0

    .line 333
    :try_start_14c
    iget-object v0, v2, Lcom/android/server/healthconnect/exportimport/ExportManager;->mErrorReporter:Lcom/android/server/healthconnect/exportimport/ExportManager$ErrorReporter;

    .line 334
    .line 335
    invoke-virtual {v3}, Ljava/io/File;->length()J

    .line 336
    .line 337
    .line 338
    move-result-wide v7

    .line 339
    long-to-double v7, v7

    .line 340
    div-double/2addr v7, v10

    .line 341
    double-to-int v1, v7

    .line 342
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 343
    .line 344
    .line 345
    const/4 v0, 0x6

    .line 346
    invoke-static {v0, p0, v1}, Lcom/android/server/healthconnect/exportimport/ExportManager$ErrorReporter;->failed(ILjava/lang/Exception;I)V

    .line 347
    .line 348
    .line 349
    invoke-virtual {v3}, Ljava/io/File;->length()J

    .line 350
    .line 351
    .line 352
    move-result-wide v0

    .line 353
    long-to-double v0, v0

    .line 354
    div-double/2addr v0, v10

    .line 355
    double-to-int p0, v0

    .line 356
    invoke-virtual {v6}, Ljava/io/File;->length()J

    .line 357
    .line 358
    .line 359
    move-result-wide v0

    .line 360
    long-to-double v0, v0

    .line 361
    div-double/2addr v0, v10

    .line 362
    double-to-int v7, v0

    .line 363
    const/4 v3, 0x4

    .line 364
    move v6, p0

    .line 365
    invoke-virtual/range {v2 .. v7}, Lcom/android/server/healthconnect/exportimport/ExportManager;->recordError(IJII)V

    .line 366
    .line 367
    .line 368
    invoke-virtual {v2, p1}, Lcom/android/server/healthconnect/exportimport/ExportManager;->sendNotificationIfEnabled(Landroid/os/UserHandle;)V
    :try_end_172
    .catchall {:try_start_14c .. :try_end_172} :catchall_a4

    .line 369
    .line 370
    .line 371
    :try_start_172
    invoke-virtual {v2, p1}, Lcom/android/server/healthconnect/exportimport/ExportManager;->deleteLocalExportFiles(Landroid/os/UserHandle;)V
    :try_end_175
    .catchall {:try_start_172 .. :try_end_175} :catchall_a0

    .line 372
    .line 373
    .line 374
    monitor-exit v2

    .line 375
    return v9

    .line 376
    :catch_177
    move-exception v0

    .line 377
    move-object v2, p0

    .line 378
    move-object p0, v0

    .line 379
    :try_start_17a
    iget-object v0, v2, Lcom/android/server/healthconnect/exportimport/ExportManager;->mErrorReporter:Lcom/android/server/healthconnect/exportimport/ExportManager$ErrorReporter;

    .line 380
    .line 381
    invoke-virtual {v3}, Ljava/io/File;->length()J

    .line 382
    .line 383
    .line 384
    move-result-wide v12

    .line 385
    long-to-double v12, v12

    .line 386
    div-double/2addr v12, v10

    .line 387
    double-to-int v1, v12

    .line 388
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 389
    .line 390
    .line 391
    invoke-static {v8, p0, v1}, Lcom/android/server/healthconnect/exportimport/ExportManager$ErrorReporter;->failed(ILjava/lang/Exception;I)V

    .line 392
    .line 393
    .line 394
    invoke-virtual {v3}, Ljava/io/File;->length()J

    .line 395
    .line 396
    .line 397
    move-result-wide v0

    .line 398
    long-to-double v0, v0

    .line 399
    div-double/2addr v0, v10

    .line 400
    double-to-int p0, v0

    .line 401
    invoke-virtual {v6}, Ljava/io/File;->length()J

    .line 402
    .line 403
    .line 404
    move-result-wide v0

    .line 405
    long-to-double v0, v0

    .line 406
    div-double/2addr v0, v10

    .line 407
    double-to-int v7, v0

    .line 408
    const/4 v3, 0x1

    .line 409
    move v6, p0

    .line 410
    invoke-virtual/range {v2 .. v7}, Lcom/android/server/healthconnect/exportimport/ExportManager;->recordError(IJII)V

    .line 411
    .line 412
    .line 413
    invoke-virtual {v2, p1}, Lcom/android/server/healthconnect/exportimport/ExportManager;->sendNotificationIfEnabled(Landroid/os/UserHandle;)V
    :try_end_19f
    .catchall {:try_start_17a .. :try_end_19f} :catchall_a4

    .line 414
    .line 415
    .line 416
    :try_start_19f
    invoke-virtual {v2, p1}, Lcom/android/server/healthconnect/exportimport/ExportManager;->deleteLocalExportFiles(Landroid/os/UserHandle;)V
    :try_end_1a2
    .catchall {:try_start_19f .. :try_end_1a2} :catchall_a0

    .line 417
    .line 418
    .line 419
    monitor-exit v2

    .line 420
    return v9

    .line 421
    :goto_1a4
    :try_start_1a4
    invoke-virtual {v2, p1}, Lcom/android/server/healthconnect/exportimport/ExportManager;->deleteLocalExportFiles(Landroid/os/UserHandle;)V

    .line 422
    .line 423
    .line 424
    throw p0

    .line 425
    :catchall_1a8
    move-exception v0

    .line 426
    move-object v2, p0

    .line 427
    goto/16 :goto_a1

    .line 428
    .line 429
    :goto_1ac
    monitor-exit v2
    :try_end_1ad
    .catchall {:try_start_1a4 .. :try_end_1ad} :catchall_a0

    .line 430
    throw p0
.end method

.method public final sendNotificationIfEnabled(Landroid/os/UserHandle;)V
    .registers 4

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/exportimport/ExportManager;->mNotificationFactory:Lcom/android/server/healthconnect/exportimport/ExportImportNotificationFactory;

    .line 2
    .line 3
    const/4 v1, 0x6

    .line 4
    invoke-virtual {v0, v1}, Lcom/android/server/healthconnect/exportimport/ExportImportNotificationFactory;->createNotification(I)Landroid/app/Notification;

    .line 5
    .line 6
    .line 7
    move-result-object v0

    .line 8
    iget-object p0, p0, Lcom/android/server/healthconnect/exportimport/ExportManager;->mNotificationSender:Lcom/android/server/healthconnect/notifications/HealthConnectNotificationSender;

    .line 9
    .line 10
    invoke-virtual {p0, v0, p1}, Lcom/android/server/healthconnect/notifications/HealthConnectNotificationSender;->sendNotificationAsUser(Landroid/app/Notification;Landroid/os/UserHandle;)Z

    .line 11
    .line 12
    .line 13
    return-void
.end method
