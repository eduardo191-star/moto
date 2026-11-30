.class public final Lcom/android/server/healthconnect/backuprestore/BackupRestore;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/healthconnect/backuprestore/BackupRestore$BackupRestoreJobService;
    }
.end annotation


# static fields
.field public static final DATA_DOWNLOAD_STATE_KEY:Ljava/lang/String; = "data_download_state_key"

.field static final DATA_DOWNLOAD_TIMEOUT_CANCELLED_KEY:Ljava/lang/String; = "data_download_timeout_cancelled_key"

.field static final DATA_DOWNLOAD_TIMEOUT_INTERVAL_MILLIS:J = 0x48190800L

.field static final DATA_DOWNLOAD_TIMEOUT_KEY:Ljava/lang/String; = "data_download_timeout_key"

.field static final DATA_MERGING_DELAY_MILLIS:J = 0x493e0L

.field static final DATA_MERGING_KEY:Ljava/lang/String; = "data_merging_key"

.field static final DATA_MERGING_RETRY_DELAY_MILLIS:J = 0x2932e00L

.field static final DATA_MERGING_TIMEOUT_CANCELLED_KEY:Ljava/lang/String; = "data_merging_timeout_cancelled_key"

.field static final DATA_MERGING_TIMEOUT_INTERVAL_MILLIS:J = 0x19bfcc00L

.field static final DATA_MERGING_TIMEOUT_KEY:Ljava/lang/String; = "data_merging_timeout_key"

.field static final DATA_STAGING_TIMEOUT_CANCELLED_KEY:Ljava/lang/String; = "data_staging_timeout_cancelled_key"

.field static final DATA_STAGING_TIMEOUT_INTERVAL_MILLIS:J = 0x5265c00L

.field static final DATA_STAGING_TIMEOUT_KEY:Ljava/lang/String; = "data_staging_timeout_key"

.field static final GRANT_TIME_FILE_NAME:Ljava/lang/String; = "health-permissions-first-grant-times.xml"

.field public static final INTERNAL_RESTORE_STATE_MERGING_DONE:I = 0x6

.field public static final INTERNAL_RESTORE_STATE_MERGING_DONE_OLD_CODE:I = 0x5

.field public static final INTERNAL_RESTORE_STATE_MERGING_IN_PROGRESS:I = 0x4

.field public static final INTERNAL_RESTORE_STATE_STAGING_DONE:I = 0x3

.field public static final INTERNAL_RESTORE_STATE_STAGING_IN_PROGRESS:I = 0x2

.field public static final INTERNAL_RESTORE_STATE_UNKNOWN:I = 0x0

.field public static final INTERNAL_RESTORE_STATE_WAITING_FOR_STAGING:I = 0x1

.field static final STAGED_DATABASE_DIR:Ljava/lang/String; = "remote_staged"

.field static final STAGED_DATABASE_NAME:Ljava/lang/String; = "healthconnect_staged.db"


# instance fields
.field public mActivelyStagingRemoteData:Z

.field public final mContext:Landroid/content/Context;

.field public volatile mCurrentForegroundUser:Landroid/os/UserHandle;

.field public final mDatabaseMerger:Lcom/android/server/healthconnect/exportimport/DatabaseMerger;

.field public final mEnvironmentDataDirectory:Ljava/io/File;

.field public final mFirstGrantTimeManager:Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;

.field public final mGrantTimeXmlHelper:Lcom/android/server/healthconnect/permission/GrantTimeXmlHelper;

.field public final mJobScheduler:Lcom/android/server/healthconnect/backuprestore/BackupRestore$BackupRestoreJobScheduler;

.field public final mMergingLock:Ljava/lang/Object;

.field public final mMigrationStateManager:Lcom/android/server/healthconnect/migration/MigrationStateManager;

.field public final mPreferenceHelper:Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;

.field public final mStatesLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

.field public final mThreadScheduler:Lcom/android/server/healthconnect/HealthConnectThreadScheduler;

.field public final mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;


# direct methods
.method public constructor <init>(Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;Lcom/android/server/healthconnect/migration/MigrationStateManager;Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;Lcom/android/server/healthconnect/storage/TransactionManager;Lcom/android/server/healthconnect/fitness/FitnessRecordUpsertHelper;Lcom/android/server/healthconnect/fitness/FitnessRecordReadHelper;Landroid/content/Context;Lcom/android/server/healthconnect/common/metadata/DeviceInfoHelper;Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;Lcom/android/server/healthconnect/HealthConnectThreadScheduler;Ljava/io/File;Lcom/android/server/healthconnect/permission/GrantTimeXmlHelper;Lcom/android/server/healthconnect/backuprestore/BackupRestore$BackupRestoreJobScheduler;)V
    .registers 16

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance p9, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 5
    .line 6
    const/4 v0, 0x1

    .line 7
    invoke-direct {p9, v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;-><init>(Z)V

    .line 8
    .line 9
    .line 10
    iput-object p9, p0, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->mStatesLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 11
    .line 12
    new-instance p9, Ljava/lang/Object;

    .line 13
    .line 14
    invoke-direct {p9}, Ljava/lang/Object;-><init>()V

    .line 15
    .line 16
    .line 17
    iput-object p9, p0, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->mMergingLock:Ljava/lang/Object;

    .line 18
    .line 19
    const/4 p9, 0x0

    .line 20
    iput-boolean p9, p0, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->mActivelyStagingRemoteData:Z

    .line 21
    .line 22
    iput-object p2, p0, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->mFirstGrantTimeManager:Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;

    .line 23
    .line 24
    iput-object p3, p0, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->mMigrationStateManager:Lcom/android/server/healthconnect/migration/MigrationStateManager;

    .line 25
    .line 26
    iput-object p8, p0, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->mContext:Landroid/content/Context;

    .line 27
    .line 28
    invoke-virtual {p8}, Landroid/content/Context;->getUser()Landroid/os/UserHandle;

    .line 29
    .line 30
    .line 31
    move-result-object p2

    .line 32
    iput-object p2, p0, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->mCurrentForegroundUser:Landroid/os/UserHandle;

    .line 33
    .line 34
    move-object p8, p5

    .line 35
    new-instance p5, Lcom/android/server/healthconnect/exportimport/DatabaseMerger;

    .line 36
    .line 37
    move-object p9, p10

    .line 38
    move-object p10, p7

    .line 39
    move-object p7, p9

    .line 40
    move-object p9, p6

    .line 41
    move-object p6, p1

    .line 42
    invoke-direct/range {p5 .. p10}, Lcom/android/server/healthconnect/exportimport/DatabaseMerger;-><init>(Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;Lcom/android/server/healthconnect/fitness/helpers/HealthDataCategoryPriorityHelper;Lcom/android/server/healthconnect/storage/TransactionManager;Lcom/android/server/healthconnect/fitness/FitnessRecordUpsertHelper;Lcom/android/server/healthconnect/fitness/FitnessRecordReadHelper;)V

    .line 43
    .line 44
    .line 45
    iput-object p5, p0, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->mDatabaseMerger:Lcom/android/server/healthconnect/exportimport/DatabaseMerger;

    .line 46
    .line 47
    iput-object p4, p0, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->mPreferenceHelper:Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;

    .line 48
    .line 49
    iput-object p8, p0, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 50
    .line 51
    iput-object p11, p0, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->mThreadScheduler:Lcom/android/server/healthconnect/HealthConnectThreadScheduler;

    .line 52
    .line 53
    iput-object p12, p0, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->mEnvironmentDataDirectory:Ljava/io/File;

    .line 54
    .line 55
    iput-object p14, p0, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->mJobScheduler:Lcom/android/server/healthconnect/backuprestore/BackupRestore$BackupRestoreJobScheduler;

    .line 56
    .line 57
    iput-object p13, p0, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->mGrantTimeXmlHelper:Lcom/android/server/healthconnect/permission/GrantTimeXmlHelper;

    .line 58
    .line 59
    return-void
.end method

.method public static synthetic lambda$stageAllHealthConnectRemoteData$0(Ljava/io/File;Ljava/util/Map;Ljava/lang/String;Landroid/os/ParcelFileDescriptor;)V
    .registers 12

    .line 1
    const-string v0, "HealthConnectBackupRestore"

    .line 2
    .line 3
    const-string v1, "Failed to get copy to destination: "

    .line 4
    .line 5
    new-instance v2, Ljava/io/File;

    .line 6
    .line 7
    invoke-direct {v2, p0, p2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 8
    .line 9
    .line 10
    const/4 p0, 0x4

    .line 11
    :try_start_a
    new-instance v3, Ljava/io/FileInputStream;

    .line 12
    .line 13
    invoke-virtual {p3}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    .line 14
    .line 15
    .line 16
    move-result-object v4

    .line 17
    invoke-direct {v3, v4}, Ljava/io/FileInputStream;-><init>(Ljava/io/FileDescriptor;)V
    :try_end_13
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_13} :catch_47
    .catch Ljava/lang/SecurityException; {:try_start_a .. :try_end_13} :catch_45
    .catchall {:try_start_a .. :try_end_13} :catchall_42

    .line 18
    .line 19
    .line 20
    :try_start_13
    invoke-static {}, Ljava/nio/file/FileSystems;->getDefault()Ljava/nio/file/FileSystem;

    .line 21
    .line 22
    .line 23
    move-result-object v4

    .line 24
    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    .line 25
    .line 26
    .line 27
    move-result-object v5

    .line 28
    const/4 v6, 0x0

    .line 29
    new-array v7, v6, [Ljava/lang/String;

    .line 30
    .line 31
    invoke-virtual {v4, v5, v7}, Ljava/nio/file/FileSystem;->getPath(Ljava/lang/String;[Ljava/lang/String;)Ljava/nio/file/Path;

    .line 32
    .line 33
    .line 34
    move-result-object v4

    .line 35
    const/4 v5, 0x1

    .line 36
    new-array v5, v5, [Ljava/nio/file/CopyOption;

    .line 37
    .line 38
    sget-object v7, Ljava/nio/file/StandardCopyOption;->REPLACE_EXISTING:Ljava/nio/file/StandardCopyOption;

    .line 39
    .line 40
    aput-object v7, v5, v6

    .line 41
    .line 42
    invoke-static {v3, v4, v5}, Ljava/nio/file/Files;->copy(Ljava/io/InputStream;Ljava/nio/file/Path;[Ljava/nio/file/CopyOption;)J
    :try_end_2c
    .catchall {:try_start_13 .. :try_end_2c} :catchall_49

    .line 43
    .line 44
    .line 45
    :try_start_2c
    invoke-virtual {v3}, Ljava/io/FileInputStream;->close()V
    :try_end_2f
    .catch Ljava/io/IOException; {:try_start_2c .. :try_end_2f} :catch_47
    .catch Ljava/lang/SecurityException; {:try_start_2c .. :try_end_2f} :catch_45
    .catchall {:try_start_2c .. :try_end_2f} :catchall_42

    .line 46
    .line 47
    .line 48
    :try_start_2f
    invoke-virtual {p3}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_32
    .catch Ljava/io/IOException; {:try_start_2f .. :try_end_32} :catch_33

    .line 49
    .line 50
    .line 51
    return-void

    .line 52
    :catch_33
    move-exception p3

    .line 53
    new-instance v0, Landroid/health/connect/HealthConnectException;

    .line 54
    .line 55
    invoke-virtual {p3}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    .line 56
    .line 57
    .line 58
    move-result-object p3

    .line 59
    invoke-direct {v0, p0, p3}, Landroid/health/connect/HealthConnectException;-><init>(ILjava/lang/String;)V

    .line 60
    .line 61
    .line 62
    :goto_3d
    invoke-interface {p1, p2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 63
    .line 64
    .line 65
    goto/16 :goto_b6

    .line 66
    .line 67
    :catchall_42
    move-exception v0

    .line 68
    goto/16 :goto_b7

    .line 69
    .line 70
    :catch_45
    move-exception v3

    .line 71
    goto :goto_53

    .line 72
    :catch_47
    move-exception v3

    .line 73
    goto :goto_85

    .line 74
    :catchall_49
    move-exception v4

    .line 75
    :try_start_4a
    invoke-virtual {v3}, Ljava/io/FileInputStream;->close()V
    :try_end_4d
    .catchall {:try_start_4a .. :try_end_4d} :catchall_4e

    .line 76
    .line 77
    .line 78
    goto :goto_52

    .line 79
    :catchall_4e
    move-exception v3

    .line 80
    :try_start_4f
    invoke-virtual {v4, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 81
    .line 82
    .line 83
    :goto_52
    throw v4
    :try_end_53
    .catch Ljava/io/IOException; {:try_start_4f .. :try_end_53} :catch_47
    .catch Ljava/lang/SecurityException; {:try_start_4f .. :try_end_53} :catch_45
    .catchall {:try_start_4f .. :try_end_53} :catchall_42

    .line 84
    :goto_53
    :try_start_53
    new-instance v4, Ljava/lang/StringBuilder;

    .line 85
    .line 86
    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 87
    .line 88
    .line 89
    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    .line 90
    .line 91
    .line 92
    move-result-object v1

    .line 93
    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 94
    .line 95
    .line 96
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 97
    .line 98
    .line 99
    move-result-object v1

    .line 100
    invoke-static {v0, v1, v3}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 101
    .line 102
    .line 103
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    .line 104
    .line 105
    .line 106
    new-instance v0, Landroid/health/connect/HealthConnectException;

    .line 107
    .line 108
    invoke-virtual {v3}, Ljava/lang/SecurityException;->getMessage()Ljava/lang/String;

    .line 109
    .line 110
    .line 111
    move-result-object v1

    .line 112
    const/4 v2, 0x5

    .line 113
    invoke-direct {v0, v2, v1}, Landroid/health/connect/HealthConnectException;-><init>(ILjava/lang/String;)V

    .line 114
    .line 115
    .line 116
    invoke-interface {p1, p2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_76
    .catchall {:try_start_53 .. :try_end_76} :catchall_42

    .line 117
    .line 118
    .line 119
    :try_start_76
    invoke-virtual {p3}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_79
    .catch Ljava/io/IOException; {:try_start_76 .. :try_end_79} :catch_7a

    .line 120
    .line 121
    .line 122
    goto :goto_b6

    .line 123
    :catch_7a
    move-exception p3

    .line 124
    new-instance v0, Landroid/health/connect/HealthConnectException;

    .line 125
    .line 126
    invoke-virtual {p3}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    .line 127
    .line 128
    .line 129
    move-result-object p3

    .line 130
    invoke-direct {v0, p0, p3}, Landroid/health/connect/HealthConnectException;-><init>(ILjava/lang/String;)V

    .line 131
    .line 132
    .line 133
    goto :goto_3d

    .line 134
    :goto_85
    :try_start_85
    new-instance v4, Ljava/lang/StringBuilder;

    .line 135
    .line 136
    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 137
    .line 138
    .line 139
    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    .line 140
    .line 141
    .line 142
    move-result-object v1

    .line 143
    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 144
    .line 145
    .line 146
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 147
    .line 148
    .line 149
    move-result-object v1

    .line 150
    invoke-static {v0, v1, v3}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 151
    .line 152
    .line 153
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    .line 154
    .line 155
    .line 156
    new-instance v0, Landroid/health/connect/HealthConnectException;

    .line 157
    .line 158
    invoke-virtual {v3}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    .line 159
    .line 160
    .line 161
    move-result-object v1

    .line 162
    invoke-direct {v0, p0, v1}, Landroid/health/connect/HealthConnectException;-><init>(ILjava/lang/String;)V

    .line 163
    .line 164
    .line 165
    invoke-interface {p1, p2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_a7
    .catchall {:try_start_85 .. :try_end_a7} :catchall_42

    .line 166
    .line 167
    .line 168
    :try_start_a7
    invoke-virtual {p3}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_aa
    .catch Ljava/io/IOException; {:try_start_a7 .. :try_end_aa} :catch_ab

    .line 169
    .line 170
    .line 171
    goto :goto_b6

    .line 172
    :catch_ab
    move-exception p3

    .line 173
    new-instance v0, Landroid/health/connect/HealthConnectException;

    .line 174
    .line 175
    invoke-virtual {p3}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    .line 176
    .line 177
    .line 178
    move-result-object p3

    .line 179
    invoke-direct {v0, p0, p3}, Landroid/health/connect/HealthConnectException;-><init>(ILjava/lang/String;)V

    .line 180
    .line 181
    .line 182
    goto :goto_3d

    .line 183
    :goto_b6
    return-void

    .line 184
    :goto_b7
    :try_start_b7
    invoke-virtual {p3}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_ba
    .catch Ljava/io/IOException; {:try_start_b7 .. :try_end_ba} :catch_bb

    .line 185
    .line 186
    .line 187
    goto :goto_c8

    .line 188
    :catch_bb
    move-exception p3

    .line 189
    new-instance v1, Landroid/health/connect/HealthConnectException;

    .line 190
    .line 191
    invoke-virtual {p3}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    .line 192
    .line 193
    .line 194
    move-result-object p3

    .line 195
    invoke-direct {v1, p0, p3}, Landroid/health/connect/HealthConnectException;-><init>(ILjava/lang/String;)V

    .line 196
    .line 197
    .line 198
    invoke-interface {p1, p2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 199
    .line 200
    .line 201
    :goto_c8
    throw v0
.end method


# virtual methods
.method public final deleteAndResetEverything(Landroid/os/UserHandle;)V
    .registers 5

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->mContext:Landroid/content/Context;

    .line 2
    .line 3
    const-string v1, "remote_staged"

    .line 4
    .line 5
    iget-object v2, p0, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->mEnvironmentDataDirectory:Ljava/io/File;

    .line 6
    .line 7
    invoke-static {v0, p1, v1, v2}, Lcom/android/server/healthconnect/storage/HealthConnectContext;->create(Landroid/content/Context;Landroid/os/UserHandle;Ljava/lang/String;Ljava/io/File;)Lcom/android/server/healthconnect/storage/HealthConnectContext;

    .line 8
    .line 9
    .line 10
    move-result-object p1

    .line 11
    iget-object v0, p0, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->mMergingLock:Ljava/lang/Object;

    .line 12
    .line 13
    monitor-enter v0

    .line 14
    :try_start_d
    const-string v1, "healthconnect_staged.db"

    .line 15
    .line 16
    invoke-virtual {p1, v1}, Lcom/android/server/healthconnect/storage/HealthConnectContext;->deleteDatabase(Ljava/lang/String;)Z

    .line 17
    .line 18
    .line 19
    invoke-virtual {p1}, Lcom/android/server/healthconnect/storage/HealthConnectContext;->getDataDir()Ljava/io/File;

    .line 20
    .line 21
    .line 22
    move-result-object p1

    .line 23
    invoke-static {p1}, Lcom/android/server/healthconnect/utils/FilesUtil;->deleteDir(Ljava/io/File;)V

    .line 24
    .line 25
    .line 26
    monitor-exit v0
    :try_end_1a
    .catchall {:try_start_d .. :try_end_1a} :catchall_26

    .line 27
    const/4 p1, 0x0

    .line 28
    const/4 v0, 0x1

    .line 29
    invoke-virtual {p0, p1, v0}, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->setDataDownloadState(IZ)V

    .line 30
    .line 31
    .line 32
    invoke-virtual {p0, p1, v0}, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->setInternalRestoreState(IZ)V

    .line 33
    .line 34
    .line 35
    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->setDataRestoreError(I)V

    .line 36
    .line 37
    .line 38
    return-void

    .line 39
    :catchall_26
    move-exception p0

    .line 40
    :try_start_27
    monitor-exit v0
    :try_end_28
    .catchall {:try_start_27 .. :try_end_28} :catchall_26

    .line 41
    throw p0
.end method

.method public final getAllDataForBackup(Landroid/health/connect/restore/StageRemoteDataRequest;Landroid/os/UserHandle;)V
    .registers 9

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    const-string v1, "getAllDataForBackup, number of files to backup = "

    .line 4
    .line 5
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    invoke-virtual {p1}, Landroid/health/connect/restore/StageRemoteDataRequest;->getPfdsByFileName()Ljava/util/Map;

    .line 9
    .line 10
    .line 11
    move-result-object v1

    .line 12
    invoke-interface {v1}, Ljava/util/Map;->size()I

    .line 13
    .line 14
    .line 15
    move-result v1

    .line 16
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 17
    .line 18
    .line 19
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 20
    .line 21
    .line 22
    move-result-object v0

    .line 23
    const-string v1, "HealthConnectBackupRestore"

    .line 24
    .line 25
    invoke-static {v1, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 26
    .line 27
    .line 28
    invoke-virtual {p1}, Landroid/health/connect/restore/StageRemoteDataRequest;->getPfdsByFileName()Ljava/util/Map;

    .line 29
    .line 30
    .line 31
    move-result-object p1

    .line 32
    iget-object v0, p0, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 33
    .line 34
    iget-object v0, v0, Lcom/android/server/healthconnect/storage/TransactionManager;->mHealthConnectDatabase:Lcom/android/server/healthconnect/storage/HealthConnectDatabase;

    .line 35
    .line 36
    iget-object v2, v0, Lcom/android/server/healthconnect/storage/HealthConnectDatabase;->mContext:Lcom/android/server/healthconnect/storage/HealthConnectContext;

    .line 37
    .line 38
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteOpenHelper;->getDatabaseName()Ljava/lang/String;

    .line 39
    .line 40
    .line 41
    move-result-object v0

    .line 42
    invoke-virtual {v2, v0}, Lcom/android/server/healthconnect/storage/HealthConnectContext;->getDatabasePath(Ljava/lang/String;)Ljava/io/File;

    .line 43
    .line 44
    .line 45
    move-result-object v0

    .line 46
    iget-object v2, p0, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->mContext:Landroid/content/Context;

    .line 47
    .line 48
    const-string v3, "backup"

    .line 49
    .line 50
    iget-object v4, p0, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->mEnvironmentDataDirectory:Ljava/io/File;

    .line 51
    .line 52
    invoke-static {v2, p2, v3, v4}, Lcom/android/server/healthconnect/storage/HealthConnectContext;->create(Landroid/content/Context;Landroid/os/UserHandle;Ljava/lang/String;Ljava/io/File;)Lcom/android/server/healthconnect/storage/HealthConnectContext;

    .line 53
    .line 54
    .line 55
    move-result-object v2

    .line 56
    invoke-virtual {v2}, Lcom/android/server/healthconnect/storage/HealthConnectContext;->getDataDir()Ljava/io/File;

    .line 57
    .line 58
    .line 59
    move-result-object v2

    .line 60
    new-instance v3, Landroid/util/ArrayMap;

    .line 61
    .line 62
    invoke-direct {v3}, Landroid/util/ArrayMap;-><init>()V

    .line 63
    .line 64
    .line 65
    const-string v4, "healthconnect_staged.db"

    .line 66
    .line 67
    invoke-virtual {v3, v4, v0}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 68
    .line 69
    .line 70
    new-instance v0, Ljava/io/File;

    .line 71
    .line 72
    const-string v4, "health-permissions-first-grant-times.xml"

    .line 73
    .line 74
    invoke-direct {v0, v2, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 75
    .line 76
    .line 77
    :try_start_4c
    invoke-virtual {v0}, Ljava/io/File;->createNewFile()Z

    .line 78
    .line 79
    .line 80
    iget-object v5, p0, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->mGrantTimeXmlHelper:Lcom/android/server/healthconnect/permission/GrantTimeXmlHelper;

    .line 81
    .line 82
    iget-object p0, p0, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->mFirstGrantTimeManager:Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;

    .line 83
    .line 84
    invoke-virtual {p0, p2}, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;->getGrantTimeStateForUser(Landroid/os/UserHandle;)Lcom/android/server/healthconnect/permission/UserGrantTimeState;

    .line 85
    .line 86
    .line 87
    move-result-object p0

    .line 88
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 89
    .line 90
    .line 91
    invoke-static {v0, p0}, Lcom/android/server/healthconnect/permission/GrantTimeXmlHelper;->serializeGrantTimes(Ljava/io/File;Lcom/android/server/healthconnect/permission/UserGrantTimeState;)V

    .line 92
    .line 93
    .line 94
    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    .line 95
    .line 96
    .line 97
    move-result-object p0

    .line 98
    invoke-virtual {v3, p0, v0}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_64
    .catch Ljava/io/IOException; {:try_start_4c .. :try_end_64} :catch_65

    .line 99
    .line 100
    .line 101
    goto :goto_6b

    .line 102
    :catch_65
    move-exception p0

    .line 103
    const-string p2, "Could not create the grant time file for backup."

    .line 104
    .line 105
    invoke-static {v1, p2, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 106
    .line 107
    .line 108
    :goto_6b
    new-instance p0, Lcom/android/server/healthconnect/backuprestore/BackupRestore$$ExternalSyntheticLambda2;

    .line 109
    .line 110
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 111
    .line 112
    .line 113
    iput-object v3, p0, Lcom/android/server/healthconnect/backuprestore/BackupRestore$$ExternalSyntheticLambda2;->f$0:Ljava/util/Map;

    .line 114
    .line 115
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 116
    .line 117
    .line 118
    invoke-interface {p1, p0}, Ljava/util/Map;->forEach(Ljava/util/function/BiConsumer;)V

    .line 119
    .line 120
    .line 121
    new-instance p0, Ljava/io/File;

    .line 122
    .line 123
    invoke-direct {p0, v2, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 124
    .line 125
    .line 126
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    .line 127
    .line 128
    .line 129
    return-void
.end method

.method public final getDataDownloadState()I
    .registers 6

    .line 1
    const-string v0, "Exception parsing downloadStateOnDisk "

    .line 2
    .line 3
    iget-object v1, p0, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->mStatesLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 4
    .line 5
    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;

    .line 6
    .line 7
    .line 8
    move-result-object v1

    .line 9
    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;->lock()V

    .line 10
    .line 11
    .line 12
    :try_start_b
    iget-object v1, p0, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->mPreferenceHelper:Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;

    .line 13
    .line 14
    const-string v2, "data_download_state_key"

    .line 15
    .line 16
    invoke-virtual {v1, v2}, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->getPreference(Ljava/lang/String;)Ljava/lang/String;

    .line 17
    .line 18
    .line 19
    move-result-object v1
    :try_end_13
    .catchall {:try_start_b .. :try_end_13} :catchall_25

    .line 20
    const/4 v2, 0x0

    .line 21
    if-nez v1, :cond_20

    .line 22
    .line 23
    :goto_16
    iget-object p0, p0, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->mStatesLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 24
    .line 25
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;

    .line 26
    .line 27
    .line 28
    move-result-object p0

    .line 29
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;->unlock()V

    .line 30
    .line 31
    .line 32
    return v2

    .line 33
    :cond_20
    :try_start_20
    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 34
    .line 35
    .line 36
    move-result v2
    :try_end_24
    .catch Ljava/lang/Exception; {:try_start_20 .. :try_end_24} :catch_27
    .catchall {:try_start_20 .. :try_end_24} :catchall_25

    .line 37
    goto :goto_16

    .line 38
    :catchall_25
    move-exception v0

    .line 39
    goto :goto_32

    .line 40
    :catch_27
    move-exception v3

    .line 41
    :try_start_28
    const-string v4, "HealthConnectBackupRestore"

    .line 42
    .line 43
    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 44
    .line 45
    .line 46
    move-result-object v0

    .line 47
    invoke-static {v4, v0, v3}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_31
    .catchall {:try_start_28 .. :try_end_31} :catchall_25

    .line 48
    .line 49
    .line 50
    goto :goto_16

    .line 51
    :goto_32
    iget-object p0, p0, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->mStatesLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 52
    .line 53
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;

    .line 54
    .line 55
    .line 56
    move-result-object p0

    .line 57
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;->unlock()V

    .line 58
    .line 59
    .line 60
    throw v0
.end method

.method public final getDataRestoreError()I
    .registers 4

    .line 1
    iget-object p0, p0, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->mPreferenceHelper:Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;

    .line 2
    .line 3
    const-string v0, "data_restore_error_key"

    .line 4
    .line 5
    invoke-virtual {p0, v0}, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->getPreference(Ljava/lang/String;)Ljava/lang/String;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    const/4 v0, 0x0

    .line 10
    if-nez p0, :cond_c

    .line 11
    .line 12
    return v0

    .line 13
    :cond_c
    :try_start_c
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 14
    .line 15
    .line 16
    move-result p0
    :try_end_10
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_10} :catch_11

    .line 17
    return p0

    .line 18
    :catch_11
    move-exception v1

    .line 19
    const-string v2, "Exception parsing restoreErrorOnDisk "

    .line 20
    .line 21
    invoke-virtual {v2, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 22
    .line 23
    .line 24
    move-result-object p0

    .line 25
    const-string v2, "HealthConnectBackupRestore"

    .line 26
    .line 27
    invoke-static {v2, p0, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 28
    .line 29
    .line 30
    return v0
.end method

.method public final getInternalRestoreState()I
    .registers 6

    .line 1
    const-string v0, "Exception parsing restoreStateOnDisk: "

    .line 2
    .line 3
    iget-object v1, p0, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->mStatesLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 4
    .line 5
    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;

    .line 6
    .line 7
    .line 8
    move-result-object v1

    .line 9
    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;->lock()V

    .line 10
    .line 11
    .line 12
    :try_start_b
    iget-object v1, p0, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->mPreferenceHelper:Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;

    .line 13
    .line 14
    const-string v2, "data_restore_state_key"

    .line 15
    .line 16
    invoke-virtual {v1, v2}, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->getPreference(Ljava/lang/String;)Ljava/lang/String;

    .line 17
    .line 18
    .line 19
    move-result-object v1
    :try_end_13
    .catchall {:try_start_b .. :try_end_13} :catchall_25

    .line 20
    const/4 v2, 0x0

    .line 21
    if-nez v1, :cond_20

    .line 22
    .line 23
    :cond_16
    :goto_16
    iget-object p0, p0, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->mStatesLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 24
    .line 25
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;

    .line 26
    .line 27
    .line 28
    move-result-object p0

    .line 29
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;->unlock()V

    .line 30
    .line 31
    .line 32
    return v2

    .line 33
    :cond_20
    :try_start_20
    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 34
    .line 35
    .line 36
    move-result v2
    :try_end_24
    .catch Ljava/lang/Exception; {:try_start_20 .. :try_end_24} :catch_27
    .catchall {:try_start_20 .. :try_end_24} :catchall_25

    .line 37
    goto :goto_31

    .line 38
    :catchall_25
    move-exception v0

    .line 39
    goto :goto_3a

    .line 40
    :catch_27
    move-exception v3

    .line 41
    :try_start_28
    const-string v4, "HealthConnectBackupRestore"

    .line 42
    .line 43
    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 44
    .line 45
    .line 46
    move-result-object v0

    .line 47
    invoke-static {v4, v0, v3}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 48
    .line 49
    .line 50
    :goto_31
    iget-boolean v0, p0, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->mActivelyStagingRemoteData:Z
    :try_end_33
    .catchall {:try_start_28 .. :try_end_33} :catchall_25

    .line 51
    .line 52
    if-nez v0, :cond_16

    .line 53
    .line 54
    const/4 v0, 0x2

    .line 55
    if-ne v2, v0, :cond_16

    .line 56
    .line 57
    const/4 v2, 0x1

    .line 58
    goto :goto_16

    .line 59
    :goto_3a
    iget-object p0, p0, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->mStatesLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 60
    .line 61
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;

    .line 62
    .line 63
    .line 64
    move-result-object p0

    .line 65
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;->unlock()V

    .line 66
    .line 67
    .line 68
    throw v0
.end method

.method public final getRemainingTimeoutMillis(Ljava/lang/String;Ljava/lang/String;J)J
    .registers 9

    .line 1
    iget-object p0, p0, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->mPreferenceHelper:Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;

    .line 2
    .line 3
    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->getPreference(Ljava/lang/String;)Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    if-eqz p1, :cond_48

    .line 8
    .line 9
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    .line 10
    .line 11
    .line 12
    move-result-object v0

    .line 13
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    .line 14
    .line 15
    .line 16
    move-result v0

    .line 17
    if-eqz v0, :cond_13

    .line 18
    .line 19
    goto :goto_48

    .line 20
    :cond_13
    invoke-static {}, Ljava/time/Instant;->now()Ljava/time/Instant;

    .line 21
    .line 22
    .line 23
    move-result-object v0

    .line 24
    invoke-virtual {v0}, Ljava/time/Instant;->toEpochMilli()J

    .line 25
    .line 26
    .line 27
    move-result-wide v0

    .line 28
    invoke-virtual {p0, p2}, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->getPreference(Ljava/lang/String;)Ljava/lang/String;

    .line 29
    .line 30
    .line 31
    move-result-object p0

    .line 32
    const-wide/16 v2, 0x0

    .line 33
    .line 34
    if-eqz p0, :cond_3d

    .line 35
    .line 36
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    .line 37
    .line 38
    .line 39
    move-result-object p2

    .line 40
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    .line 41
    .line 42
    .line 43
    move-result p2

    .line 44
    if-eqz p2, :cond_2e

    .line 45
    .line 46
    goto :goto_3d

    .line 47
    :cond_2e
    invoke-static {p0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    .line 48
    .line 49
    .line 50
    move-result-wide v0

    .line 51
    invoke-static {p1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    .line 52
    .line 53
    .line 54
    move-result-wide p0

    .line 55
    sub-long/2addr v0, p0

    .line 56
    sub-long/2addr p3, v0

    .line 57
    invoke-static {v2, v3, p3, p4}, Ljava/lang/Math;->max(JJ)J

    .line 58
    .line 59
    .line 60
    move-result-wide p0

    .line 61
    return-wide p0

    .line 62
    :cond_3d
    :goto_3d
    invoke-static {p1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    .line 63
    .line 64
    .line 65
    move-result-wide p0

    .line 66
    sub-long/2addr v0, p0

    .line 67
    sub-long/2addr p3, v0

    .line 68
    invoke-static {v2, v3, p3, p4}, Ljava/lang/Math;->max(JJ)J

    .line 69
    .line 70
    .line 71
    move-result-wide p0

    .line 72
    return-wide p0

    .line 73
    :cond_48
    :goto_48
    return-wide p3
.end method

.method public getStagedRemoteFileNames(Landroid/os/UserHandle;)Ljava/util/Set;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/os/UserHandle;",
            ")",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->mContext:Landroid/content/Context;

    .line 2
    .line 3
    const-string v1, "remote_staged"

    .line 4
    .line 5
    iget-object p0, p0, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->mEnvironmentDataDirectory:Ljava/io/File;

    .line 6
    .line 7
    invoke-static {v0, p1, v1, p0}, Lcom/android/server/healthconnect/storage/HealthConnectContext;->create(Landroid/content/Context;Landroid/os/UserHandle;Ljava/lang/String;Ljava/io/File;)Lcom/android/server/healthconnect/storage/HealthConnectContext;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    invoke-virtual {p0}, Lcom/android/server/healthconnect/storage/HealthConnectContext;->getDataDir()Ljava/io/File;

    .line 12
    .line 13
    .line 14
    move-result-object p0

    .line 15
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    .line 16
    .line 17
    .line 18
    move-result-object p0

    .line 19
    if-nez p0, :cond_17

    .line 20
    .line 21
    sget-object p0, Ljava/util/Collections;->EMPTY_SET:Ljava/util/Set;

    .line 22
    .line 23
    return-object p0

    .line 24
    :cond_17
    invoke-static {p0}, Ljava/util/stream/Stream;->of([Ljava/lang/Object;)Ljava/util/stream/Stream;

    .line 25
    .line 26
    .line 27
    move-result-object p0

    .line 28
    new-instance p1, Lcom/android/server/healthconnect/backuprestore/BackupRestore$$ExternalSyntheticLambda0;

    .line 29
    .line 30
    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    .line 31
    .line 32
    .line 33
    invoke-interface {p0, p1}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    .line 34
    .line 35
    .line 36
    move-result-object p0

    .line 37
    new-instance p1, Lcom/android/server/healthconnect/backuprestore/BackupRestore$$ExternalSyntheticLambda1;

    .line 38
    .line 39
    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    .line 40
    .line 41
    .line 42
    invoke-interface {p0, p1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    .line 43
    .line 44
    .line 45
    move-result-object p0

    .line 46
    invoke-static {}, Ljava/util/stream/Collectors;->toSet()Ljava/util/stream/Collector;

    .line 47
    .line 48
    .line 49
    move-result-object p1

    .line 50
    invoke-interface {p0, p1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    .line 51
    .line 52
    .line 53
    move-result-object p0

    .line 54
    check-cast p0, Ljava/util/Set;

    .line 55
    .line 56
    return-object p0
.end method

.method public handleJob(Landroid/os/PersistableBundle;)Z
    .registers 15

    .line 1
    const-string v0, "job_name"

    .line 2
    .line 3
    invoke-virtual {p1, v0}, Landroid/os/PersistableBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    .line 8
    .line 9
    .line 10
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    .line 11
    .line 12
    .line 13
    move-result v0

    .line 14
    const-string v1, "data_download_timeout_key"

    .line 15
    .line 16
    const-string v2, "data_merging_timeout_key"

    .line 17
    .line 18
    const-string v3, "data_staging_timeout_key"

    .line 19
    .line 20
    const-string v4, "data_merging_key"

    .line 21
    .line 22
    const/4 v5, 0x3

    .line 23
    const/4 v6, 0x2

    .line 24
    const/4 v7, 0x1

    .line 25
    const/4 v8, 0x0

    .line 26
    const/4 v9, -0x1

    .line 27
    sparse-switch v0, :sswitch_data_120

    .line 28
    .line 29
    .line 30
    goto :goto_41

    .line 31
    :sswitch_1e
    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 32
    .line 33
    .line 34
    move-result v0

    .line 35
    if-nez v0, :cond_25

    .line 36
    .line 37
    goto :goto_41

    .line 38
    :cond_25
    move v9, v5

    .line 39
    goto :goto_41

    .line 40
    :sswitch_27
    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 41
    .line 42
    .line 43
    move-result v0

    .line 44
    if-nez v0, :cond_2e

    .line 45
    .line 46
    goto :goto_41

    .line 47
    :cond_2e
    move v9, v6

    .line 48
    goto :goto_41

    .line 49
    :sswitch_30
    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 50
    .line 51
    .line 52
    move-result v0

    .line 53
    if-nez v0, :cond_37

    .line 54
    .line 55
    goto :goto_41

    .line 56
    :cond_37
    move v9, v7

    .line 57
    goto :goto_41

    .line 58
    :sswitch_39
    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 59
    .line 60
    .line 61
    move-result v0

    .line 62
    if-nez v0, :cond_40

    .line 63
    .line 64
    goto :goto_41

    .line 65
    :cond_40
    move v9, v8

    .line 66
    :goto_41
    const/4 v0, 0x6

    .line 67
    iget-object v10, p0, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->mPreferenceHelper:Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;

    .line 68
    .line 69
    const-string v11, ""

    .line 70
    .line 71
    const-string v12, "HealthConnectBackupRestore"

    .line 72
    .line 73
    packed-switch v9, :pswitch_data_132

    .line 74
    .line 75
    .line 76
    new-instance p0, Ljava/lang/StringBuilder;

    .line 77
    .line 78
    const-string v0, "Unknown job"

    .line 79
    .line 80
    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 81
    .line 82
    .line 83
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 84
    .line 85
    .line 86
    const-string p1, " delivered."

    .line 87
    .line 88
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 89
    .line 90
    .line 91
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 92
    .line 93
    .line 94
    move-result-object p0

    .line 95
    invoke-static {v12, p0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 96
    .line 97
    .line 98
    goto/16 :goto_11f

    .line 99
    .line 100
    :pswitch_63
    invoke-virtual {p0}, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->getDataDownloadState()I

    .line 101
    .line 102
    .line 103
    move-result p1

    .line 104
    if-eq p1, v7, :cond_7f

    .line 105
    .line 106
    if-ne p1, v6, :cond_6c

    .line 107
    .line 108
    goto :goto_7f

    .line 109
    :cond_6c
    new-instance p0, Ljava/lang/StringBuilder;

    .line 110
    .line 111
    const-string v0, "Download state timeout job fired in state: "

    .line 112
    .line 113
    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 114
    .line 115
    .line 116
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 117
    .line 118
    .line 119
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 120
    .line 121
    .line 122
    move-result-object p0

    .line 123
    invoke-static {v12, p0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 124
    .line 125
    .line 126
    goto/16 :goto_11f

    .line 127
    .line 128
    :cond_7f
    :goto_7f
    const-string p1, "Executing download state timeout job"

    .line 129
    .line 130
    invoke-static {v12, p1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 131
    .line 132
    .line 133
    invoke-virtual {p0, v5, v8}, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->setDataDownloadState(IZ)V

    .line 134
    .line 135
    .line 136
    invoke-virtual {p0, v6}, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->setDataRestoreError(I)V

    .line 137
    .line 138
    .line 139
    invoke-virtual {v10, v1, v11}, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->insertOrReplacePreference(Ljava/lang/String;Ljava/lang/String;)V

    .line 140
    .line 141
    .line 142
    const-string p0, "data_download_timeout_cancelled_key"

    .line 143
    .line 144
    invoke-virtual {v10, p0, v11}, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->insertOrReplacePreference(Ljava/lang/String;Ljava/lang/String;)V

    .line 145
    .line 146
    .line 147
    goto/16 :goto_11f

    .line 148
    .line 149
    :pswitch_94
    invoke-virtual {p0}, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->getInternalRestoreState()I

    .line 150
    .line 151
    .line 152
    move-result p1

    .line 153
    const/4 v1, 0x4

    .line 154
    if-ne p1, v1, :cond_b0

    .line 155
    .line 156
    const-string p1, "Executing merging timeout job"

    .line 157
    .line 158
    invoke-static {v12, p1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 159
    .line 160
    .line 161
    invoke-virtual {p0, v0, v8}, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->setInternalRestoreState(IZ)V

    .line 162
    .line 163
    .line 164
    invoke-virtual {p0, v7}, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->setDataRestoreError(I)V

    .line 165
    .line 166
    .line 167
    invoke-virtual {v10, v2, v11}, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->insertOrReplacePreference(Ljava/lang/String;Ljava/lang/String;)V

    .line 168
    .line 169
    .line 170
    const-string p0, "data_merging_timeout_cancelled_key"

    .line 171
    .line 172
    invoke-virtual {v10, p0, v11}, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->insertOrReplacePreference(Ljava/lang/String;Ljava/lang/String;)V

    .line 173
    .line 174
    .line 175
    goto/16 :goto_11f

    .line 176
    .line 177
    :cond_b0
    new-instance p0, Ljava/lang/StringBuilder;

    .line 178
    .line 179
    const-string v0, "Merging timeout job fired in state: "

    .line 180
    .line 181
    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 182
    .line 183
    .line 184
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 185
    .line 186
    .line 187
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 188
    .line 189
    .line 190
    move-result-object p0

    .line 191
    invoke-static {v12, p0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 192
    .line 193
    .line 194
    goto :goto_11f

    .line 195
    :pswitch_c2
    invoke-virtual {p0}, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->getInternalRestoreState()I

    .line 196
    .line 197
    .line 198
    move-result p1

    .line 199
    if-eq p1, v7, :cond_dd

    .line 200
    .line 201
    if-ne p1, v6, :cond_cb

    .line 202
    .line 203
    goto :goto_dd

    .line 204
    :cond_cb
    new-instance p0, Ljava/lang/StringBuilder;

    .line 205
    .line 206
    const-string v0, "Staging timeout job fired in state: "

    .line 207
    .line 208
    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 209
    .line 210
    .line 211
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 212
    .line 213
    .line 214
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 215
    .line 216
    .line 217
    move-result-object p0

    .line 218
    invoke-static {v12, p0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 219
    .line 220
    .line 221
    goto :goto_11f

    .line 222
    :cond_dd
    :goto_dd
    const-string p1, "Executing staging timeout job"

    .line 223
    .line 224
    invoke-static {v12, p1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 225
    .line 226
    .line 227
    invoke-virtual {p0, v0, v8}, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->setInternalRestoreState(IZ)V

    .line 228
    .line 229
    .line 230
    invoke-virtual {p0, v7}, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->setDataRestoreError(I)V

    .line 231
    .line 232
    .line 233
    invoke-virtual {v10, v3, v11}, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->insertOrReplacePreference(Ljava/lang/String;Ljava/lang/String;)V

    .line 234
    .line 235
    .line 236
    const-string p0, "data_staging_timeout_cancelled_key"

    .line 237
    .line 238
    invoke-virtual {v10, p0, v11}, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->insertOrReplacePreference(Ljava/lang/String;Ljava/lang/String;)V

    .line 239
    .line 240
    .line 241
    goto :goto_11f

    .line 242
    :pswitch_f1
    invoke-virtual {p0}, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->getInternalRestoreState()I

    .line 243
    .line 244
    .line 245
    move-result p1

    .line 246
    if-ne p1, v5, :cond_10e

    .line 247
    .line 248
    const-string p1, "Executing merging job"

    .line 249
    .line 250
    invoke-static {v12, p1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 251
    .line 252
    .line 253
    invoke-virtual {p0}, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->merge()V

    .line 254
    .line 255
    .line 256
    invoke-virtual {p0}, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->getInternalRestoreState()I

    .line 257
    .line 258
    .line 259
    move-result p0

    .line 260
    if-ne p0, v0, :cond_11f

    .line 261
    .line 262
    invoke-virtual {v10, v4, v11}, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->insertOrReplacePreference(Ljava/lang/String;Ljava/lang/String;)V

    .line 263
    .line 264
    .line 265
    const-string p0, "data_merging_cancelled_key"

    .line 266
    .line 267
    invoke-virtual {v10, p0, v11}, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->insertOrReplacePreference(Ljava/lang/String;Ljava/lang/String;)V

    .line 268
    .line 269
    .line 270
    goto :goto_11f

    .line 271
    :cond_10e
    new-instance p0, Ljava/lang/StringBuilder;

    .line 272
    .line 273
    const-string v0, "Merging job fired in state: "

    .line 274
    .line 275
    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 276
    .line 277
    .line 278
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 279
    .line 280
    .line 281
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 282
    .line 283
    .line 284
    move-result-object p0

    .line 285
    invoke-static {v12, p0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 286
    .line 287
    .line 288
    :cond_11f
    :goto_11f
    return v8

    .line 289
    :sswitch_data_120
    .sparse-switch
        -0x37690300 -> :sswitch_39
        0x43687c68 -> :sswitch_30
        0x4825b022 -> :sswitch_27
        0x53d896bf -> :sswitch_1e
    .end sparse-switch

    .line 290
    .line 291
    .line 292
    .line 293
    .line 294
    .line 295
    .line 296
    .line 297
    .line 298
    .line 299
    .line 300
    .line 301
    .line 302
    .line 303
    .line 304
    .line 305
    .line 306
    .line 307
    :pswitch_data_132
    .packed-switch 0x0
        :pswitch_f1
        :pswitch_c2
        :pswitch_94
        :pswitch_63
    .end packed-switch
.end method

.method public merge()V
    .registers 11

    .line 1
    const-string v0, "Module needs upgrade for merging to version "

    .line 2
    .line 3
    const-string v1, "merging staged data, current version = "

    .line 4
    .line 5
    invoke-virtual {p0}, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->getInternalRestoreState()I

    .line 6
    .line 7
    .line 8
    move-result v2

    .line 9
    const/4 v3, 0x4

    .line 10
    if-lt v2, v3, :cond_1f

    .line 11
    .line 12
    const-string p0, "HealthConnectBackupRestore"

    .line 13
    .line 14
    new-instance v0, Ljava/lang/StringBuilder;

    .line 15
    .line 16
    const-string v1, "Not merging as internalRestoreState is "

    .line 17
    .line 18
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 19
    .line 20
    .line 21
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 22
    .line 23
    .line 24
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 25
    .line 26
    .line 27
    move-result-object v0

    .line 28
    invoke-static {p0, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 29
    .line 30
    .line 31
    return-void

    .line 32
    :cond_1f
    iget-object v2, p0, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->mMigrationStateManager:Lcom/android/server/healthconnect/migration/MigrationStateManager;

    .line 33
    .line 34
    invoke-virtual {v2}, Lcom/android/server/healthconnect/migration/MigrationStateManager;->getMigrationState()I

    .line 35
    .line 36
    .line 37
    move-result v2

    .line 38
    const/4 v4, 0x3

    .line 39
    if-ne v2, v4, :cond_36

    .line 40
    .line 41
    const-string v0, "HealthConnectBackupRestore"

    .line 42
    .line 43
    const-string v1, "Not merging as Migration in progress."

    .line 44
    .line 45
    invoke-static {v0, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 46
    .line 47
    .line 48
    const-wide/32 v0, 0x2932e00

    .line 49
    .line 50
    .line 51
    invoke-virtual {p0, v0, v1}, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->scheduleMergingJob(J)V

    .line 52
    .line 53
    .line 54
    return-void

    .line 55
    :cond_36
    iget-object v2, p0, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 56
    .line 57
    invoke-virtual {v2}, Lcom/android/server/healthconnect/storage/TransactionManager;->getReadableDb()Landroid/database/sqlite/SQLiteDatabase;

    .line 58
    .line 59
    .line 60
    move-result-object v2

    .line 61
    invoke-virtual {v2}, Landroid/database/sqlite/SQLiteDatabase;->getVersion()I

    .line 62
    .line 63
    .line 64
    move-result v2

    .line 65
    iget-object v5, p0, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->mContext:Landroid/content/Context;

    .line 66
    .line 67
    iget-object v6, p0, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->mCurrentForegroundUser:Landroid/os/UserHandle;

    .line 68
    .line 69
    const-string v7, "remote_staged"

    .line 70
    .line 71
    iget-object v8, p0, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->mEnvironmentDataDirectory:Ljava/io/File;

    .line 72
    .line 73
    invoke-static {v5, v6, v7, v8}, Lcom/android/server/healthconnect/storage/HealthConnectContext;->create(Landroid/content/Context;Landroid/os/UserHandle;Ljava/lang/String;Ljava/io/File;)Lcom/android/server/healthconnect/storage/HealthConnectContext;

    .line 74
    .line 75
    .line 76
    move-result-object v5

    .line 77
    const-string v6, "healthconnect_staged.db"

    .line 78
    .line 79
    invoke-virtual {v5, v6}, Lcom/android/server/healthconnect/storage/HealthConnectContext;->getDatabasePath(Ljava/lang/String;)Ljava/io/File;

    .line 80
    .line 81
    .line 82
    move-result-object v6

    .line 83
    invoke-virtual {v6}, Ljava/io/File;->exists()Z

    .line 84
    .line 85
    .line 86
    move-result v7

    .line 87
    if-eqz v7, :cond_ad

    .line 88
    .line 89
    new-instance v7, Landroid/database/sqlite/SQLiteDatabase$OpenParams$Builder;

    .line 90
    .line 91
    invoke-direct {v7}, Landroid/database/sqlite/SQLiteDatabase$OpenParams$Builder;-><init>()V

    .line 92
    .line 93
    .line 94
    invoke-virtual {v7}, Landroid/database/sqlite/SQLiteDatabase$OpenParams$Builder;->build()Landroid/database/sqlite/SQLiteDatabase$OpenParams;

    .line 95
    .line 96
    .line 97
    move-result-object v7

    .line 98
    invoke-static {v6, v7}, Landroid/database/sqlite/SQLiteDatabase;->openDatabase(Ljava/io/File;Landroid/database/sqlite/SQLiteDatabase$OpenParams;)Landroid/database/sqlite/SQLiteDatabase;

    .line 99
    .line 100
    .line 101
    move-result-object v6

    .line 102
    :try_start_65
    invoke-virtual {v6}, Landroid/database/sqlite/SQLiteDatabase;->getVersion()I

    .line 103
    .line 104
    .line 105
    move-result v7

    .line 106
    const-string v8, "HealthConnectBackupRestore"

    .line 107
    .line 108
    new-instance v9, Ljava/lang/StringBuilder;

    .line 109
    .line 110
    invoke-direct {v9, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 111
    .line 112
    .line 113
    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 114
    .line 115
    .line 116
    const-string v1, ", staged version = "

    .line 117
    .line 118
    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 119
    .line 120
    .line 121
    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 122
    .line 123
    .line 124
    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 125
    .line 126
    .line 127
    move-result-object v1

    .line 128
    invoke-static {v8, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 129
    .line 130
    .line 131
    if-ge v2, v7, :cond_9e

    .line 132
    .line 133
    const-string v1, "HealthConnectBackupRestore"

    .line 134
    .line 135
    new-instance v2, Ljava/lang/StringBuilder;

    .line 136
    .line 137
    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 138
    .line 139
    .line 140
    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 141
    .line 142
    .line 143
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 144
    .line 145
    .line 146
    move-result-object v0

    .line 147
    invoke-static {v1, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 148
    .line 149
    .line 150
    invoke-virtual {p0, v4}, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->setDataRestoreError(I)V
    :try_end_98
    .catchall {:try_start_65 .. :try_end_98} :catchall_9c

    .line 151
    .line 152
    .line 153
    invoke-virtual {v6}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    .line 154
    .line 155
    .line 156
    return-void

    .line 157
    :catchall_9c
    move-exception p0

    .line 158
    goto :goto_a2

    .line 159
    :cond_9e
    invoke-virtual {v6}, Landroid/database/sqlite/SQLiteDatabase;->close()V

    .line 160
    .line 161
    .line 162
    goto :goto_b4

    .line 163
    :goto_a2
    if-eqz v6, :cond_ac

    .line 164
    .line 165
    :try_start_a4
    invoke-virtual {v6}, Landroid/database/sqlite/SQLiteDatabase;->close()V
    :try_end_a7
    .catchall {:try_start_a4 .. :try_end_a7} :catchall_a8

    .line 166
    .line 167
    .line 168
    goto :goto_ac

    .line 169
    :catchall_a8
    move-exception v0

    .line 170
    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 171
    .line 172
    .line 173
    :cond_ac
    :goto_ac
    throw p0

    .line 174
    :cond_ad
    const-string v0, "HealthConnectBackupRestore"

    .line 175
    .line 176
    const-string v1, "No database file found to merge."

    .line 177
    .line 178
    invoke-static {v0, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 179
    .line 180
    .line 181
    :goto_b4
    const-string v0, "HealthConnectBackupRestore"

    .line 182
    .line 183
    const-string v1, "Starting the data merge."

    .line 184
    .line 185
    invoke-static {v0, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 186
    .line 187
    .line 188
    const/4 v0, 0x0

    .line 189
    invoke-virtual {p0, v3, v0}, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->setInternalRestoreState(IZ)V

    .line 190
    .line 191
    .line 192
    new-instance v1, Ljava/io/File;

    .line 193
    .line 194
    invoke-virtual {v5}, Lcom/android/server/healthconnect/storage/HealthConnectContext;->getDataDir()Ljava/io/File;

    .line 195
    .line 196
    .line 197
    move-result-object v2

    .line 198
    const-string v3, "health-permissions-first-grant-times.xml"

    .line 199
    .line 200
    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 201
    .line 202
    .line 203
    const-string v2, "HealthConnectBackupRestore"

    .line 204
    .line 205
    const-string v3, "Merging grant times."

    .line 206
    .line 207
    invoke-static {v2, v3}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 208
    .line 209
    .line 210
    iget-object v3, p0, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->mGrantTimeXmlHelper:Lcom/android/server/healthconnect/permission/GrantTimeXmlHelper;

    .line 211
    .line 212
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 213
    .line 214
    .line 215
    invoke-static {v1}, Lcom/android/server/healthconnect/permission/GrantTimeXmlHelper;->parseGrantTime(Ljava/io/File;)Lcom/android/server/healthconnect/permission/UserGrantTimeState;

    .line 216
    .line 217
    .line 218
    move-result-object v3

    .line 219
    if-eqz v3, :cond_10a

    .line 220
    .line 221
    iget-object v6, p0, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->mFirstGrantTimeManager:Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;

    .line 222
    .line 223
    iget-object v7, p0, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->mCurrentForegroundUser:Landroid/os/UserHandle;

    .line 224
    .line 225
    invoke-virtual {v6, v7}, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;->initAndValidateUserStateIfNeedLocked(Landroid/os/UserHandle;)V

    .line 226
    .line 227
    .line 228
    iget-object v8, v6, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;->mGrantTimeLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 229
    .line 230
    invoke-virtual {v8}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;

    .line 231
    .line 232
    .line 233
    move-result-object v8

    .line 234
    invoke-virtual {v8}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;->lock()V

    .line 235
    .line 236
    .line 237
    :try_start_ec
    iget-object v8, v6, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;->mDatastore:Lcom/android/server/healthconnect/permission/FirstGrantTimeDatastoreXmlPersistence;

    .line 238
    .line 239
    const/4 v9, 0x1

    .line 240
    invoke-virtual {v8, v3, v7, v9}, Lcom/android/server/healthconnect/permission/FirstGrantTimeDatastoreXmlPersistence;->writeForUser(Lcom/android/server/healthconnect/permission/UserGrantTimeState;Landroid/os/UserHandle;I)V

    .line 241
    .line 242
    .line 243
    invoke-virtual {v6, v7}, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;->updateGrantTimesWithStagedDataLocked(Landroid/os/UserHandle;)V
    :try_end_f5
    .catchall {:try_start_ec .. :try_end_f5} :catchall_ff

    .line 244
    .line 245
    .line 246
    iget-object v3, v6, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;->mGrantTimeLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 247
    .line 248
    invoke-virtual {v3}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;

    .line 249
    .line 250
    .line 251
    move-result-object v3

    .line 252
    invoke-virtual {v3}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;->unlock()V

    .line 253
    .line 254
    .line 255
    goto :goto_11b

    .line 256
    :catchall_ff
    move-exception p0

    .line 257
    iget-object v0, v6, Lcom/android/server/healthconnect/permission/FirstGrantTimeManager;->mGrantTimeLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 258
    .line 259
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;

    .line 260
    .line 261
    .line 262
    move-result-object v0

    .line 263
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;->unlock()V

    .line 264
    .line 265
    .line 266
    throw p0

    .line 267
    :cond_10a
    new-instance v3, Ljava/lang/StringBuilder;

    .line 268
    .line 269
    const-string v6, "Failed to find user grant times at "

    .line 270
    .line 271
    invoke-direct {v3, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 272
    .line 273
    .line 274
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 275
    .line 276
    .line 277
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 278
    .line 279
    .line 280
    move-result-object v3

    .line 281
    invoke-static {v2, v3}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 282
    .line 283
    .line 284
    :goto_11b
    const-string v3, "Deleting staged grant times after merging."

    .line 285
    .line 286
    invoke-static {v2, v3}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 287
    .line 288
    .line 289
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 290
    .line 291
    .line 292
    iget-object v1, p0, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->mMergingLock:Ljava/lang/Object;

    .line 293
    .line 294
    monitor-enter v1

    .line 295
    :try_start_126
    const-string v2, "healthconnect_staged.db"

    .line 296
    .line 297
    invoke-virtual {v5, v2}, Lcom/android/server/healthconnect/storage/HealthConnectContext;->getDatabasePath(Ljava/lang/String;)Ljava/io/File;

    .line 298
    .line 299
    .line 300
    move-result-object v2

    .line 301
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    .line 302
    .line 303
    .line 304
    move-result v2

    .line 305
    if-nez v2, :cond_13d

    .line 306
    .line 307
    const-string v2, "HealthConnectBackupRestore"

    .line 308
    .line 309
    const-string v3, "No staged db found."

    .line 310
    .line 311
    invoke-static {v2, v3}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 312
    .line 313
    .line 314
    monitor-exit v1

    .line 315
    goto :goto_15d

    .line 316
    :catchall_13b
    move-exception p0

    .line 317
    goto :goto_16b

    .line 318
    :cond_13d
    const-string v2, "HealthConnectBackupRestore"

    .line 319
    .line 320
    const-string v3, "Merging health connect db."

    .line 321
    .line 322
    invoke-static {v2, v3}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 323
    .line 324
    .line 325
    iget-object v2, p0, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->mDatabaseMerger:Lcom/android/server/healthconnect/exportimport/DatabaseMerger;

    .line 326
    .line 327
    new-instance v3, Lcom/android/server/healthconnect/storage/HealthConnectDatabase;

    .line 328
    .line 329
    const-string v6, "healthconnect_staged.db"

    .line 330
    .line 331
    invoke-direct {v3, v5, v6}, Lcom/android/server/healthconnect/storage/HealthConnectDatabase;-><init>(Lcom/android/server/healthconnect/storage/HealthConnectContext;Ljava/lang/String;)V

    .line 332
    .line 333
    .line 334
    invoke-virtual {v2, v3}, Lcom/android/server/healthconnect/exportimport/DatabaseMerger;->merge(Lcom/android/server/healthconnect/storage/HealthConnectDatabase;)V

    .line 335
    .line 336
    .line 337
    const-string v2, "HealthConnectBackupRestore"

    .line 338
    .line 339
    const-string v3, "Deleting staged db after merging."

    .line 340
    .line 341
    invoke-static {v2, v3}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 342
    .line 343
    .line 344
    const-string v2, "healthconnect_staged.db"

    .line 345
    .line 346
    invoke-virtual {v5, v2}, Lcom/android/server/healthconnect/storage/HealthConnectContext;->deleteDatabase(Ljava/lang/String;)Z

    .line 347
    .line 348
    .line 349
    monitor-exit v1
    :try_end_15d
    .catchall {:try_start_126 .. :try_end_15d} :catchall_13b

    .line 350
    :goto_15d
    const/4 v1, 0x6

    .line 351
    invoke-virtual {p0, v1, v0}, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->setInternalRestoreState(IZ)V

    .line 352
    .line 353
    .line 354
    invoke-virtual {p0}, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->getDataRestoreError()I

    .line 355
    .line 356
    .line 357
    move-result v1

    .line 358
    if-ne v1, v4, :cond_16a

    .line 359
    .line 360
    invoke-virtual {p0, v0}, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->setDataRestoreError(I)V

    .line 361
    .line 362
    .line 363
    :cond_16a
    return-void

    .line 364
    :goto_16b
    :try_start_16b
    monitor-exit v1
    :try_end_16c
    .catchall {:try_start_16b .. :try_end_16c} :catchall_13b

    .line 365
    throw p0
.end method

.method public final scheduleDownloadStateTimeoutJob()V
    .registers 11

    .line 1
    invoke-virtual {p0}, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->getDataDownloadState()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    const/4 v1, 0x1

    .line 6
    const-string v2, "HealthConnectBackupRestore"

    .line 7
    .line 8
    if-eq v0, v1, :cond_1e

    .line 9
    .line 10
    const/4 v1, 0x2

    .line 11
    if-eq v0, v1, :cond_1e

    .line 12
    .line 13
    new-instance p0, Ljava/lang/StringBuilder;

    .line 14
    .line 15
    const-string v1, "Attempt to schedule download timeout job with state: "

    .line 16
    .line 17
    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 18
    .line 19
    .line 20
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 21
    .line 22
    .line 23
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 24
    .line 25
    .line 26
    move-result-object p0

    .line 27
    invoke-static {v2, p0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 28
    .line 29
    .line 30
    return-void

    .line 31
    :cond_1e
    const-string v0, "data_download_timeout_cancelled_key"

    .line 32
    .line 33
    const-wide/32 v3, 0x48190800

    .line 34
    .line 35
    .line 36
    const-string v1, "data_download_timeout_key"

    .line 37
    .line 38
    invoke-virtual {p0, v1, v0, v3, v4}, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->getRemainingTimeoutMillis(Ljava/lang/String;Ljava/lang/String;J)J

    .line 39
    .line 40
    .line 41
    move-result-wide v3

    .line 42
    iget-object v0, p0, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->mCurrentForegroundUser:Landroid/os/UserHandle;

    .line 43
    .line 44
    invoke-virtual {v0}, Landroid/os/UserHandle;->getIdentifier()I

    .line 45
    .line 46
    .line 47
    move-result v0

    .line 48
    new-instance v5, Landroid/os/PersistableBundle;

    .line 49
    .line 50
    invoke-direct {v5}, Landroid/os/PersistableBundle;-><init>()V

    .line 51
    .line 52
    .line 53
    const-string v6, "user_id"

    .line 54
    .line 55
    invoke-virtual {v5, v6, v0}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 56
    .line 57
    .line 58
    const-string v6, "job_name"

    .line 59
    .line 60
    invoke-virtual {v5, v6, v1}, Landroid/os/PersistableBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 61
    .line 62
    .line 63
    new-instance v6, Landroid/app/job/JobInfo$Builder;

    .line 64
    .line 65
    add-int/lit16 v0, v0, 0x3e8

    .line 66
    .line 67
    new-instance v7, Landroid/content/ComponentName;

    .line 68
    .line 69
    iget-object v8, p0, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->mContext:Landroid/content/Context;

    .line 70
    .line 71
    const-class v9, Lcom/android/server/healthconnect/backuprestore/BackupRestore$BackupRestoreJobService;

    .line 72
    .line 73
    invoke-direct {v7, v8, v9}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 74
    .line 75
    .line 76
    invoke-direct {v6, v0, v7}, Landroid/app/job/JobInfo$Builder;-><init>(ILandroid/content/ComponentName;)V

    .line 77
    .line 78
    .line 79
    invoke-virtual {v6, v5}, Landroid/app/job/JobInfo$Builder;->setExtras(Landroid/os/PersistableBundle;)Landroid/app/job/JobInfo$Builder;

    .line 80
    .line 81
    .line 82
    move-result-object v0

    .line 83
    invoke-virtual {v0, v3, v4}, Landroid/app/job/JobInfo$Builder;->setMinimumLatency(J)Landroid/app/job/JobInfo$Builder;

    .line 84
    .line 85
    .line 86
    move-result-object v0

    .line 87
    new-instance v5, Ljava/lang/StringBuilder;

    .line 88
    .line 89
    const-string v6, "Scheduling download state timeout job with period: "

    .line 90
    .line 91
    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 92
    .line 93
    .line 94
    invoke-virtual {v5, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 95
    .line 96
    .line 97
    const-string v3, " millis"

    .line 98
    .line 99
    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 100
    .line 101
    .line 102
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 103
    .line 104
    .line 105
    move-result-object v3

    .line 106
    invoke-static {v2, v3}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 107
    .line 108
    .line 109
    iget-object v2, p0, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->mJobScheduler:Lcom/android/server/healthconnect/backuprestore/BackupRestore$BackupRestoreJobScheduler;

    .line 110
    .line 111
    iget-object v3, p0, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->mContext:Landroid/content/Context;

    .line 112
    .line 113
    invoke-virtual {v0}, Landroid/app/job/JobInfo$Builder;->build()Landroid/app/job/JobInfo;

    .line 114
    .line 115
    .line 116
    move-result-object v0

    .line 117
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 118
    .line 119
    .line 120
    invoke-static {v3, v0, p0}, Lcom/android/server/healthconnect/backuprestore/BackupRestore$BackupRestoreJobScheduler;->schedule(Landroid/content/Context;Landroid/app/job/JobInfo;Lcom/android/server/healthconnect/backuprestore/BackupRestore;)V

    .line 121
    .line 122
    .line 123
    iget-object p0, p0, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->mPreferenceHelper:Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;

    .line 124
    .line 125
    invoke-static {}, Ljava/time/Instant;->now()Ljava/time/Instant;

    .line 126
    .line 127
    .line 128
    move-result-object v0

    .line 129
    invoke-virtual {v0}, Ljava/time/Instant;->toEpochMilli()J

    .line 130
    .line 131
    .line 132
    move-result-wide v2

    .line 133
    invoke-static {v2, v3}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    .line 134
    .line 135
    .line 136
    move-result-object v0

    .line 137
    invoke-virtual {p0, v1, v0}, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->insertOrReplacePreference(Ljava/lang/String;Ljava/lang/String;)V

    .line 138
    .line 139
    .line 140
    return-void
.end method

.method public final scheduleMergingJob(J)V
    .registers 11

    .line 1
    invoke-virtual {p0}, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->getInternalRestoreState()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    const/4 v1, 0x3

    .line 6
    const-string v2, "HealthConnectBackupRestore"

    .line 7
    .line 8
    if-eq v0, v1, :cond_1b

    .line 9
    .line 10
    new-instance p0, Ljava/lang/StringBuilder;

    .line 11
    .line 12
    const-string p1, "Attempt to schedule merging retry job with state: "

    .line 13
    .line 14
    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 15
    .line 16
    .line 17
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 18
    .line 19
    .line 20
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 21
    .line 22
    .line 23
    move-result-object p0

    .line 24
    invoke-static {v2, p0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 25
    .line 26
    .line 27
    return-void

    .line 28
    :cond_1b
    iget-object v0, p0, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->mCurrentForegroundUser:Landroid/os/UserHandle;

    .line 29
    .line 30
    invoke-virtual {v0}, Landroid/os/UserHandle;->getIdentifier()I

    .line 31
    .line 32
    .line 33
    move-result v0

    .line 34
    new-instance v1, Landroid/os/PersistableBundle;

    .line 35
    .line 36
    invoke-direct {v1}, Landroid/os/PersistableBundle;-><init>()V

    .line 37
    .line 38
    .line 39
    const-string v3, "user_id"

    .line 40
    .line 41
    invoke-virtual {v1, v3, v0}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 42
    .line 43
    .line 44
    const-string v3, "job_name"

    .line 45
    .line 46
    const-string v4, "data_merging_key"

    .line 47
    .line 48
    invoke-virtual {v1, v3, v4}, Landroid/os/PersistableBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 49
    .line 50
    .line 51
    const-string v3, "data_merging_cancelled_key"

    .line 52
    .line 53
    invoke-virtual {p0, v4, v3, p1, p2}, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->getRemainingTimeoutMillis(Ljava/lang/String;Ljava/lang/String;J)J

    .line 54
    .line 55
    .line 56
    move-result-wide p1

    .line 57
    new-instance v3, Landroid/app/job/JobInfo$Builder;

    .line 58
    .line 59
    add-int/lit16 v0, v0, 0x3e8

    .line 60
    .line 61
    new-instance v5, Landroid/content/ComponentName;

    .line 62
    .line 63
    iget-object v6, p0, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->mContext:Landroid/content/Context;

    .line 64
    .line 65
    const-class v7, Lcom/android/server/healthconnect/backuprestore/BackupRestore$BackupRestoreJobService;

    .line 66
    .line 67
    invoke-direct {v5, v6, v7}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 68
    .line 69
    .line 70
    invoke-direct {v3, v0, v5}, Landroid/app/job/JobInfo$Builder;-><init>(ILandroid/content/ComponentName;)V

    .line 71
    .line 72
    .line 73
    invoke-virtual {v3, v1}, Landroid/app/job/JobInfo$Builder;->setExtras(Landroid/os/PersistableBundle;)Landroid/app/job/JobInfo$Builder;

    .line 74
    .line 75
    .line 76
    move-result-object v0

    .line 77
    invoke-virtual {v0, p1, p2}, Landroid/app/job/JobInfo$Builder;->setMinimumLatency(J)Landroid/app/job/JobInfo$Builder;

    .line 78
    .line 79
    .line 80
    move-result-object v0

    .line 81
    new-instance v1, Ljava/lang/StringBuilder;

    .line 82
    .line 83
    const-string v3, "Scheduling retry merging job with period: "

    .line 84
    .line 85
    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 86
    .line 87
    .line 88
    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 89
    .line 90
    .line 91
    const-string p1, " millis"

    .line 92
    .line 93
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 94
    .line 95
    .line 96
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 97
    .line 98
    .line 99
    move-result-object p1

    .line 100
    invoke-static {v2, p1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 101
    .line 102
    .line 103
    iget-object p1, p0, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->mJobScheduler:Lcom/android/server/healthconnect/backuprestore/BackupRestore$BackupRestoreJobScheduler;

    .line 104
    .line 105
    iget-object p2, p0, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->mContext:Landroid/content/Context;

    .line 106
    .line 107
    invoke-virtual {v0}, Landroid/app/job/JobInfo$Builder;->build()Landroid/app/job/JobInfo;

    .line 108
    .line 109
    .line 110
    move-result-object v0

    .line 111
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 112
    .line 113
    .line 114
    invoke-static {p2, v0, p0}, Lcom/android/server/healthconnect/backuprestore/BackupRestore$BackupRestoreJobScheduler;->schedule(Landroid/content/Context;Landroid/app/job/JobInfo;Lcom/android/server/healthconnect/backuprestore/BackupRestore;)V

    .line 115
    .line 116
    .line 117
    iget-object p0, p0, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->mPreferenceHelper:Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;

    .line 118
    .line 119
    invoke-static {}, Ljava/time/Instant;->now()Ljava/time/Instant;

    .line 120
    .line 121
    .line 122
    move-result-object p1

    .line 123
    invoke-virtual {p1}, Ljava/time/Instant;->toEpochMilli()J

    .line 124
    .line 125
    .line 126
    move-result-wide p1

    .line 127
    invoke-static {p1, p2}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    .line 128
    .line 129
    .line 130
    move-result-object p1

    .line 131
    invoke-virtual {p0, v4, p1}, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->insertOrReplacePreference(Ljava/lang/String;Ljava/lang/String;)V

    .line 132
    .line 133
    .line 134
    return-void
.end method

.method public final scheduleMergingTimeoutJob()V
    .registers 11

    .line 1
    invoke-virtual {p0}, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->getInternalRestoreState()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    const/4 v1, 0x4

    .line 6
    const-string v2, "HealthConnectBackupRestore"

    .line 7
    .line 8
    if-eq v0, v1, :cond_1b

    .line 9
    .line 10
    new-instance p0, Ljava/lang/StringBuilder;

    .line 11
    .line 12
    const-string v1, "Attempt to schedule merging timeout job with state: "

    .line 13
    .line 14
    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 15
    .line 16
    .line 17
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 18
    .line 19
    .line 20
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 21
    .line 22
    .line 23
    move-result-object p0

    .line 24
    invoke-static {v2, p0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 25
    .line 26
    .line 27
    return-void

    .line 28
    :cond_1b
    const-string v0, "data_merging_timeout_cancelled_key"

    .line 29
    .line 30
    const-wide/32 v3, 0x19bfcc00

    .line 31
    .line 32
    .line 33
    const-string v1, "data_merging_timeout_key"

    .line 34
    .line 35
    invoke-virtual {p0, v1, v0, v3, v4}, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->getRemainingTimeoutMillis(Ljava/lang/String;Ljava/lang/String;J)J

    .line 36
    .line 37
    .line 38
    move-result-wide v3

    .line 39
    iget-object v0, p0, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->mCurrentForegroundUser:Landroid/os/UserHandle;

    .line 40
    .line 41
    invoke-virtual {v0}, Landroid/os/UserHandle;->getIdentifier()I

    .line 42
    .line 43
    .line 44
    move-result v0

    .line 45
    new-instance v5, Landroid/os/PersistableBundle;

    .line 46
    .line 47
    invoke-direct {v5}, Landroid/os/PersistableBundle;-><init>()V

    .line 48
    .line 49
    .line 50
    const-string v6, "user_id"

    .line 51
    .line 52
    invoke-virtual {v5, v6, v0}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 53
    .line 54
    .line 55
    const-string v6, "job_name"

    .line 56
    .line 57
    invoke-virtual {v5, v6, v1}, Landroid/os/PersistableBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 58
    .line 59
    .line 60
    new-instance v6, Landroid/app/job/JobInfo$Builder;

    .line 61
    .line 62
    add-int/lit16 v0, v0, 0x3e8

    .line 63
    .line 64
    new-instance v7, Landroid/content/ComponentName;

    .line 65
    .line 66
    iget-object v8, p0, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->mContext:Landroid/content/Context;

    .line 67
    .line 68
    const-class v9, Lcom/android/server/healthconnect/backuprestore/BackupRestore$BackupRestoreJobService;

    .line 69
    .line 70
    invoke-direct {v7, v8, v9}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 71
    .line 72
    .line 73
    invoke-direct {v6, v0, v7}, Landroid/app/job/JobInfo$Builder;-><init>(ILandroid/content/ComponentName;)V

    .line 74
    .line 75
    .line 76
    invoke-virtual {v6, v5}, Landroid/app/job/JobInfo$Builder;->setExtras(Landroid/os/PersistableBundle;)Landroid/app/job/JobInfo$Builder;

    .line 77
    .line 78
    .line 79
    move-result-object v0

    .line 80
    invoke-virtual {v0, v3, v4}, Landroid/app/job/JobInfo$Builder;->setMinimumLatency(J)Landroid/app/job/JobInfo$Builder;

    .line 81
    .line 82
    .line 83
    move-result-object v0

    .line 84
    new-instance v5, Ljava/lang/StringBuilder;

    .line 85
    .line 86
    const-string v6, "Scheduling merging timeout job with period: "

    .line 87
    .line 88
    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 89
    .line 90
    .line 91
    invoke-virtual {v5, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 92
    .line 93
    .line 94
    const-string v3, " millis"

    .line 95
    .line 96
    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 97
    .line 98
    .line 99
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 100
    .line 101
    .line 102
    move-result-object v3

    .line 103
    invoke-static {v2, v3}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 104
    .line 105
    .line 106
    iget-object v2, p0, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->mJobScheduler:Lcom/android/server/healthconnect/backuprestore/BackupRestore$BackupRestoreJobScheduler;

    .line 107
    .line 108
    iget-object v3, p0, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->mContext:Landroid/content/Context;

    .line 109
    .line 110
    invoke-virtual {v0}, Landroid/app/job/JobInfo$Builder;->build()Landroid/app/job/JobInfo;

    .line 111
    .line 112
    .line 113
    move-result-object v0

    .line 114
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 115
    .line 116
    .line 117
    invoke-static {v3, v0, p0}, Lcom/android/server/healthconnect/backuprestore/BackupRestore$BackupRestoreJobScheduler;->schedule(Landroid/content/Context;Landroid/app/job/JobInfo;Lcom/android/server/healthconnect/backuprestore/BackupRestore;)V

    .line 118
    .line 119
    .line 120
    iget-object p0, p0, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->mPreferenceHelper:Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;

    .line 121
    .line 122
    invoke-static {}, Ljava/time/Instant;->now()Ljava/time/Instant;

    .line 123
    .line 124
    .line 125
    move-result-object v0

    .line 126
    invoke-virtual {v0}, Ljava/time/Instant;->toEpochMilli()J

    .line 127
    .line 128
    .line 129
    move-result-wide v2

    .line 130
    invoke-static {v2, v3}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    .line 131
    .line 132
    .line 133
    move-result-object v0

    .line 134
    invoke-virtual {p0, v1, v0}, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->insertOrReplacePreference(Ljava/lang/String;Ljava/lang/String;)V

    .line 135
    .line 136
    .line 137
    return-void
.end method

.method public final scheduleStagingTimeoutJob()V
    .registers 11

    .line 1
    invoke-virtual {p0}, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->getInternalRestoreState()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    const/4 v1, 0x1

    .line 6
    const-string v2, "HealthConnectBackupRestore"

    .line 7
    .line 8
    if-eq v0, v1, :cond_1e

    .line 9
    .line 10
    const/4 v1, 0x2

    .line 11
    if-eq v0, v1, :cond_1e

    .line 12
    .line 13
    new-instance p0, Ljava/lang/StringBuilder;

    .line 14
    .line 15
    const-string v1, "Attempt to schedule staging timeout job with state: "

    .line 16
    .line 17
    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 18
    .line 19
    .line 20
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 21
    .line 22
    .line 23
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 24
    .line 25
    .line 26
    move-result-object p0

    .line 27
    invoke-static {v2, p0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 28
    .line 29
    .line 30
    return-void

    .line 31
    :cond_1e
    const-string v0, "data_staging_timeout_cancelled_key"

    .line 32
    .line 33
    const-wide/32 v3, 0x5265c00

    .line 34
    .line 35
    .line 36
    const-string v1, "data_staging_timeout_key"

    .line 37
    .line 38
    invoke-virtual {p0, v1, v0, v3, v4}, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->getRemainingTimeoutMillis(Ljava/lang/String;Ljava/lang/String;J)J

    .line 39
    .line 40
    .line 41
    move-result-wide v3

    .line 42
    iget-object v0, p0, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->mCurrentForegroundUser:Landroid/os/UserHandle;

    .line 43
    .line 44
    invoke-virtual {v0}, Landroid/os/UserHandle;->getIdentifier()I

    .line 45
    .line 46
    .line 47
    move-result v0

    .line 48
    new-instance v5, Landroid/os/PersistableBundle;

    .line 49
    .line 50
    invoke-direct {v5}, Landroid/os/PersistableBundle;-><init>()V

    .line 51
    .line 52
    .line 53
    const-string v6, "user_id"

    .line 54
    .line 55
    invoke-virtual {v5, v6, v0}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 56
    .line 57
    .line 58
    const-string v6, "job_name"

    .line 59
    .line 60
    invoke-virtual {v5, v6, v1}, Landroid/os/PersistableBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 61
    .line 62
    .line 63
    new-instance v6, Landroid/app/job/JobInfo$Builder;

    .line 64
    .line 65
    add-int/lit16 v0, v0, 0x3e8

    .line 66
    .line 67
    new-instance v7, Landroid/content/ComponentName;

    .line 68
    .line 69
    iget-object v8, p0, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->mContext:Landroid/content/Context;

    .line 70
    .line 71
    const-class v9, Lcom/android/server/healthconnect/backuprestore/BackupRestore$BackupRestoreJobService;

    .line 72
    .line 73
    invoke-direct {v7, v8, v9}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 74
    .line 75
    .line 76
    invoke-direct {v6, v0, v7}, Landroid/app/job/JobInfo$Builder;-><init>(ILandroid/content/ComponentName;)V

    .line 77
    .line 78
    .line 79
    invoke-virtual {v6, v5}, Landroid/app/job/JobInfo$Builder;->setExtras(Landroid/os/PersistableBundle;)Landroid/app/job/JobInfo$Builder;

    .line 80
    .line 81
    .line 82
    move-result-object v0

    .line 83
    invoke-virtual {v0, v3, v4}, Landroid/app/job/JobInfo$Builder;->setMinimumLatency(J)Landroid/app/job/JobInfo$Builder;

    .line 84
    .line 85
    .line 86
    move-result-object v0

    .line 87
    new-instance v5, Ljava/lang/StringBuilder;

    .line 88
    .line 89
    const-string v6, "Scheduling staging timeout job with period: "

    .line 90
    .line 91
    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 92
    .line 93
    .line 94
    invoke-virtual {v5, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 95
    .line 96
    .line 97
    const-string v3, " millis"

    .line 98
    .line 99
    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 100
    .line 101
    .line 102
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 103
    .line 104
    .line 105
    move-result-object v3

    .line 106
    invoke-static {v2, v3}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 107
    .line 108
    .line 109
    iget-object v2, p0, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->mJobScheduler:Lcom/android/server/healthconnect/backuprestore/BackupRestore$BackupRestoreJobScheduler;

    .line 110
    .line 111
    iget-object v3, p0, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->mContext:Landroid/content/Context;

    .line 112
    .line 113
    invoke-virtual {v0}, Landroid/app/job/JobInfo$Builder;->build()Landroid/app/job/JobInfo;

    .line 114
    .line 115
    .line 116
    move-result-object v0

    .line 117
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 118
    .line 119
    .line 120
    invoke-static {v3, v0, p0}, Lcom/android/server/healthconnect/backuprestore/BackupRestore$BackupRestoreJobScheduler;->schedule(Landroid/content/Context;Landroid/app/job/JobInfo;Lcom/android/server/healthconnect/backuprestore/BackupRestore;)V

    .line 121
    .line 122
    .line 123
    iget-object p0, p0, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->mPreferenceHelper:Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;

    .line 124
    .line 125
    invoke-static {}, Ljava/time/Instant;->now()Ljava/time/Instant;

    .line 126
    .line 127
    .line 128
    move-result-object v0

    .line 129
    invoke-virtual {v0}, Ljava/time/Instant;->toEpochMilli()J

    .line 130
    .line 131
    .line 132
    move-result-wide v2

    .line 133
    invoke-static {v2, v3}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    .line 134
    .line 135
    .line 136
    move-result-object v0

    .line 137
    invoke-virtual {p0, v1, v0}, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->insertOrReplacePreference(Ljava/lang/String;Ljava/lang/String;)V

    .line 138
    .line 139
    .line 140
    return-void
.end method

.method public final setDataDownloadState(IZ)V
    .registers 6

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->mPreferenceHelper:Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;

    .line 2
    .line 3
    iget-object v1, p0, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->mStatesLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 4
    .line 5
    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;

    .line 6
    .line 7
    .line 8
    move-result-object v1

    .line 9
    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;->lock()V

    .line 10
    .line 11
    .line 12
    :try_start_b
    invoke-virtual {p0}, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->getDataDownloadState()I

    .line 13
    .line 14
    .line 15
    move-result v1

    .line 16
    if-nez p2, :cond_2a

    .line 17
    .line 18
    const/4 p2, 0x3

    .line 19
    if-eq v1, p2, :cond_17

    .line 20
    .line 21
    const/4 p2, 0x4

    .line 22
    if-ne v1, p2, :cond_2a

    .line 23
    .line 24
    :cond_17
    const-string p1, "HealthConnectBackupRestore"

    .line 25
    .line 26
    const-string p2, "HC data download already in terminal state."

    .line 27
    .line 28
    invoke-static {p1, p2}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1e
    .catchall {:try_start_b .. :try_end_1e} :catchall_28

    .line 29
    .line 30
    .line 31
    :cond_1e
    :goto_1e
    iget-object p0, p0, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->mStatesLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 32
    .line 33
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;

    .line 34
    .line 35
    .line 36
    move-result-object p0

    .line 37
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;->unlock()V

    .line 38
    .line 39
    .line 40
    return-void

    .line 41
    :catchall_28
    move-exception p1

    .line 42
    goto :goto_4e

    .line 43
    :cond_2a
    :try_start_2a
    const-string p2, "data_download_state_key"

    .line 44
    .line 45
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 46
    .line 47
    .line 48
    move-result-object v1

    .line 49
    invoke-virtual {v0, p2, v1}, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->insertOrReplacePreference(Ljava/lang/String;Ljava/lang/String;)V

    .line 50
    .line 51
    .line 52
    const/4 p2, 0x1

    .line 53
    if-eq p1, p2, :cond_39

    .line 54
    .line 55
    const/4 p2, 0x2

    .line 56
    if-ne p1, p2, :cond_1e

    .line 57
    .line 58
    :cond_39
    const-string p1, "data_download_timeout_key"

    .line 59
    .line 60
    invoke-static {}, Ljava/time/Instant;->now()Ljava/time/Instant;

    .line 61
    .line 62
    .line 63
    move-result-object p2

    .line 64
    invoke-virtual {p2}, Ljava/time/Instant;->toEpochMilli()J

    .line 65
    .line 66
    .line 67
    move-result-wide v1

    .line 68
    invoke-static {v1, v2}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    .line 69
    .line 70
    .line 71
    move-result-object p2

    .line 72
    invoke-virtual {v0, p1, p2}, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->insertOrReplacePreference(Ljava/lang/String;Ljava/lang/String;)V

    .line 73
    .line 74
    .line 75
    invoke-virtual {p0}, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->scheduleDownloadStateTimeoutJob()V
    :try_end_4d
    .catchall {:try_start_2a .. :try_end_4d} :catchall_28

    .line 76
    .line 77
    .line 78
    goto :goto_1e

    .line 79
    :goto_4e
    iget-object p0, p0, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->mStatesLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 80
    .line 81
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;

    .line 82
    .line 83
    .line 84
    move-result-object p0

    .line 85
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;->unlock()V

    .line 86
    .line 87
    .line 88
    throw p1
.end method

.method public final setDataRestoreError(I)V
    .registers 3

    .line 1
    const-string v0, "data_restore_error_key"

    .line 2
    .line 3
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    iget-object p0, p0, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->mPreferenceHelper:Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;

    .line 8
    .line 9
    invoke-virtual {p0, v0, p1}, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->insertOrReplacePreference(Ljava/lang/String;Ljava/lang/String;)V

    .line 10
    .line 11
    .line 12
    return-void
.end method

.method public final setInternalRestoreState(IZ)V
    .registers 6

    .line 1
    const-string v0, "Attempt to update data restore state in wrong order from "

    .line 2
    .line 3
    invoke-virtual {p0}, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->getInternalRestoreState()I

    .line 4
    .line 5
    .line 6
    move-result v1

    .line 7
    iget-object v2, p0, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->mStatesLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 8
    .line 9
    invoke-virtual {v2}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;

    .line 10
    .line 11
    .line 12
    move-result-object v2

    .line 13
    invoke-virtual {v2}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;->lock()V

    .line 14
    .line 15
    .line 16
    if-nez p2, :cond_38

    .line 17
    .line 18
    if-lt v1, p1, :cond_38

    .line 19
    .line 20
    :try_start_13
    const-string p2, "HealthConnectBackupRestore"

    .line 21
    .line 22
    new-instance v2, Ljava/lang/StringBuilder;

    .line 23
    .line 24
    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 25
    .line 26
    .line 27
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 28
    .line 29
    .line 30
    const-string v0, " to "

    .line 31
    .line 32
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 33
    .line 34
    .line 35
    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 36
    .line 37
    .line 38
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 39
    .line 40
    .line 41
    move-result-object p1

    .line 42
    invoke-static {p2, p1}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2c
    .catchall {:try_start_13 .. :try_end_2c} :catchall_36

    .line 43
    .line 44
    .line 45
    :cond_2c
    :goto_2c
    iget-object p0, p0, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->mStatesLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 46
    .line 47
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;

    .line 48
    .line 49
    .line 50
    move-result-object p0

    .line 51
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;->unlock()V

    .line 52
    .line 53
    .line 54
    return-void

    .line 55
    :catchall_36
    move-exception p1

    .line 56
    goto :goto_55

    .line 57
    :cond_38
    :try_start_38
    iget-object p2, p0, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->mPreferenceHelper:Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;

    .line 58
    .line 59
    const-string v0, "data_restore_state_key"

    .line 60
    .line 61
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 62
    .line 63
    .line 64
    move-result-object v1

    .line 65
    invoke-virtual {p2, v0, v1}, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->insertOrReplacePreference(Ljava/lang/String;Ljava/lang/String;)V

    .line 66
    .line 67
    .line 68
    const/4 p2, 0x1

    .line 69
    if-eq p1, p2, :cond_51

    .line 70
    .line 71
    const/4 p2, 0x2

    .line 72
    if-ne p1, p2, :cond_4a

    .line 73
    .line 74
    goto :goto_51

    .line 75
    :cond_4a
    const/4 p2, 0x4

    .line 76
    if-ne p1, p2, :cond_2c

    .line 77
    .line 78
    invoke-virtual {p0}, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->scheduleMergingTimeoutJob()V

    .line 79
    .line 80
    .line 81
    goto :goto_2c

    .line 82
    :cond_51
    :goto_51
    invoke-virtual {p0}, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->scheduleStagingTimeoutJob()V
    :try_end_54
    .catchall {:try_start_38 .. :try_end_54} :catchall_36

    .line 83
    .line 84
    .line 85
    goto :goto_2c

    .line 86
    :goto_55
    iget-object p0, p0, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->mStatesLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 87
    .line 88
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;

    .line 89
    .line 90
    .line 91
    move-result-object p0

    .line 92
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;->unlock()V

    .line 93
    .line 94
    .line 95
    throw p1
.end method

.method public final setJobCancelledTimeIfExists(Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 1
    iget-object p0, p0, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->mPreferenceHelper:Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;

    .line 2
    .line 3
    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->getPreference(Ljava/lang/String;)Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    if-eqz p1, :cond_17

    .line 8
    .line 9
    invoke-static {}, Ljava/time/Instant;->now()Ljava/time/Instant;

    .line 10
    .line 11
    .line 12
    move-result-object p1

    .line 13
    invoke-virtual {p1}, Ljava/time/Instant;->toEpochMilli()J

    .line 14
    .line 15
    .line 16
    move-result-wide v0

    .line 17
    invoke-static {v0, v1}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    .line 18
    .line 19
    .line 20
    move-result-object p1

    .line 21
    invoke-virtual {p0, p2, p1}, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->insertOrReplacePreference(Ljava/lang/String;Ljava/lang/String;)V

    .line 22
    .line 23
    .line 24
    :cond_17
    return-void
.end method

.method public shouldAttemptMerging()Z
    .registers 3

    .line 1
    invoke-virtual {p0}, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->getInternalRestoreState()I

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    const/4 v0, 0x3

    .line 6
    if-eq p0, v0, :cond_10

    .line 7
    .line 8
    const/4 v0, 0x4

    .line 9
    if-eq p0, v0, :cond_10

    .line 10
    .line 11
    const/4 v0, 0x5

    .line 12
    if-ne p0, v0, :cond_e

    .line 13
    .line 14
    goto :goto_10

    .line 15
    :cond_e
    const/4 p0, 0x0

    .line 16
    return p0

    .line 17
    :cond_10
    :goto_10
    new-instance v0, Ljava/lang/StringBuilder;

    .line 18
    .line 19
    const-string v1, "Should attempt merging now with state = "

    .line 20
    .line 21
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 22
    .line 23
    .line 24
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 25
    .line 26
    .line 27
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 28
    .line 29
    .line 30
    move-result-object p0

    .line 31
    const-string v0, "HealthConnectBackupRestore"

    .line 32
    .line 33
    invoke-static {v0, p0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 34
    .line 35
    .line 36
    const/4 p0, 0x1

    .line 37
    return p0
.end method

.method public final stageAllHealthConnectRemoteData(Ljava/util/Map;Ljava/util/Map;Landroid/os/UserHandle;Landroid/health/connect/aidl/IDataStagingFinishedCallback;)V
    .registers 14

    .line 1
    const-string v0, "Restore response could not be sent to the caller."

    .line 2
    .line 3
    const-string v1, "Restore response could not be sent due to conflicting AIDL definitions"

    .line 4
    .line 5
    const-string v2, "Exceptions encountered during staging."

    .line 6
    .line 7
    const-string v3, "Restore response sent successfully to caller."

    .line 8
    .line 9
    const-string v4, "HealthConnectBackupRestore"

    .line 10
    .line 11
    iget-object v5, p0, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->mContext:Landroid/content/Context;

    .line 12
    .line 13
    const-string v6, "remote_staged"

    .line 14
    .line 15
    iget-object v7, p0, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->mEnvironmentDataDirectory:Ljava/io/File;

    .line 16
    .line 17
    invoke-static {v5, p3, v6, v7}, Lcom/android/server/healthconnect/storage/HealthConnectContext;->create(Landroid/content/Context;Landroid/os/UserHandle;Ljava/lang/String;Ljava/io/File;)Lcom/android/server/healthconnect/storage/HealthConnectContext;

    .line 18
    .line 19
    .line 20
    move-result-object p3

    .line 21
    invoke-virtual {p3}, Lcom/android/server/healthconnect/storage/HealthConnectContext;->getDataDir()Ljava/io/File;

    .line 22
    .line 23
    .line 24
    move-result-object p3

    .line 25
    const/4 v5, 0x2

    .line 26
    const/4 v6, 0x3

    .line 27
    const/4 v7, 0x0

    .line 28
    :try_start_1b
    invoke-virtual {p3}, Ljava/io/File;->mkdirs()Z

    .line 29
    .line 30
    .line 31
    new-instance v8, Lcom/android/server/healthconnect/backuprestore/BackupRestore$$ExternalSyntheticLambda3;

    .line 32
    .line 33
    invoke-direct {v8}, Ljava/lang/Object;-><init>()V

    .line 34
    .line 35
    .line 36
    iput-object p3, v8, Lcom/android/server/healthconnect/backuprestore/BackupRestore$$ExternalSyntheticLambda3;->f$0:Ljava/io/File;

    .line 37
    .line 38
    iput-object p2, v8, Lcom/android/server/healthconnect/backuprestore/BackupRestore$$ExternalSyntheticLambda3;->f$1:Ljava/util/Map;

    .line 39
    .line 40
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 41
    .line 42
    .line 43
    check-cast p1, Landroid/util/ArrayMap;

    .line 44
    .line 45
    invoke-virtual {p1, v8}, Landroid/util/ArrayMap;->forEach(Ljava/util/function/BiConsumer;)V
    :try_end_2f
    .catchall {:try_start_1b .. :try_end_2f} :catchall_6b

    .line 46
    .line 47
    .line 48
    invoke-virtual {p0, v6, v7}, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->setInternalRestoreState(IZ)V

    .line 49
    .line 50
    .line 51
    iput-boolean v7, p0, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->mActivelyStagingRemoteData:Z

    .line 52
    .line 53
    :try_start_34
    check-cast p2, Landroid/util/ArrayMap;

    .line 54
    .line 55
    invoke-virtual {p2}, Landroid/util/ArrayMap;->isEmpty()Z

    .line 56
    .line 57
    .line 58
    move-result p1

    .line 59
    if-eqz p1, :cond_49

    .line 60
    .line 61
    invoke-interface {p4}, Landroid/health/connect/aidl/IDataStagingFinishedCallback;->onResult()V

    .line 62
    .line 63
    .line 64
    invoke-static {v4, v3}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 65
    .line 66
    .line 67
    goto :goto_57

    .line 68
    :catchall_43
    move-exception p1

    .line 69
    goto :goto_67

    .line 70
    :catch_45
    move-exception p1

    .line 71
    goto :goto_5b

    .line 72
    :catch_47
    move-exception p1

    .line 73
    goto :goto_62

    .line 74
    :cond_49
    invoke-static {v4, v2}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 75
    .line 76
    .line 77
    invoke-virtual {p0, v5}, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->setDataRestoreError(I)V

    .line 78
    .line 79
    .line 80
    new-instance p1, Landroid/health/connect/restore/StageRemoteDataException;

    .line 81
    .line 82
    invoke-direct {p1, p2}, Landroid/health/connect/restore/StageRemoteDataException;-><init>(Ljava/util/Map;)V

    .line 83
    .line 84
    .line 85
    invoke-interface {p4, p1}, Landroid/health/connect/aidl/IDataStagingFinishedCallback;->onError(Landroid/health/connect/restore/StageRemoteDataException;)V
    :try_end_57
    .catch Landroid/os/RemoteException; {:try_start_34 .. :try_end_57} :catch_47
    .catch Ljava/lang/SecurityException; {:try_start_34 .. :try_end_57} :catch_45
    .catchall {:try_start_34 .. :try_end_57} :catchall_43

    .line 86
    .line 87
    .line 88
    :goto_57
    invoke-virtual {p0}, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->merge()V

    .line 89
    .line 90
    .line 91
    return-void

    .line 92
    :goto_5b
    :try_start_5b
    invoke-static {v4, v1, p1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_5e
    .catchall {:try_start_5b .. :try_end_5e} :catchall_43

    .line 93
    .line 94
    .line 95
    :goto_5e
    invoke-virtual {p0}, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->merge()V

    .line 96
    .line 97
    .line 98
    goto :goto_66

    .line 99
    :goto_62
    :try_start_62
    invoke-static {v4, v0, p1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_65
    .catchall {:try_start_62 .. :try_end_65} :catchall_43

    .line 100
    .line 101
    .line 102
    goto :goto_5e

    .line 103
    :goto_66
    return-void

    .line 104
    :goto_67
    invoke-virtual {p0}, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->merge()V

    .line 105
    .line 106
    .line 107
    throw p1

    .line 108
    :catchall_6b
    move-exception p1

    .line 109
    invoke-virtual {p0, v6, v7}, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->setInternalRestoreState(IZ)V

    .line 110
    .line 111
    .line 112
    iput-boolean v7, p0, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->mActivelyStagingRemoteData:Z

    .line 113
    .line 114
    :try_start_71
    check-cast p2, Landroid/util/ArrayMap;

    .line 115
    .line 116
    invoke-virtual {p2}, Landroid/util/ArrayMap;->isEmpty()Z

    .line 117
    .line 118
    .line 119
    move-result p3

    .line 120
    if-eqz p3, :cond_86

    .line 121
    .line 122
    invoke-interface {p4}, Landroid/health/connect/aidl/IDataStagingFinishedCallback;->onResult()V

    .line 123
    .line 124
    .line 125
    invoke-static {v4, v3}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 126
    .line 127
    .line 128
    goto :goto_94

    .line 129
    :catchall_80
    move-exception p1

    .line 130
    goto :goto_a1

    .line 131
    :catch_82
    move-exception p2

    .line 132
    goto :goto_98

    .line 133
    :catch_84
    move-exception p2

    .line 134
    goto :goto_9c

    .line 135
    :cond_86
    invoke-static {v4, v2}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 136
    .line 137
    .line 138
    invoke-virtual {p0, v5}, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->setDataRestoreError(I)V

    .line 139
    .line 140
    .line 141
    new-instance p3, Landroid/health/connect/restore/StageRemoteDataException;

    .line 142
    .line 143
    invoke-direct {p3, p2}, Landroid/health/connect/restore/StageRemoteDataException;-><init>(Ljava/util/Map;)V

    .line 144
    .line 145
    .line 146
    invoke-interface {p4, p3}, Landroid/health/connect/aidl/IDataStagingFinishedCallback;->onError(Landroid/health/connect/restore/StageRemoteDataException;)V
    :try_end_94
    .catch Landroid/os/RemoteException; {:try_start_71 .. :try_end_94} :catch_84
    .catch Ljava/lang/SecurityException; {:try_start_71 .. :try_end_94} :catch_82
    .catchall {:try_start_71 .. :try_end_94} :catchall_80

    .line 147
    .line 148
    .line 149
    :goto_94
    invoke-virtual {p0}, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->merge()V

    .line 150
    .line 151
    .line 152
    goto :goto_a0

    .line 153
    :goto_98
    :try_start_98
    invoke-static {v4, v1, p2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 154
    .line 155
    .line 156
    goto :goto_94

    .line 157
    :goto_9c
    invoke-static {v4, v0, p2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_9f
    .catchall {:try_start_98 .. :try_end_9f} :catchall_80

    .line 158
    .line 159
    .line 160
    goto :goto_94

    .line 161
    :goto_a0
    throw p1

    .line 162
    :goto_a1
    invoke-virtual {p0}, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->merge()V

    .line 163
    .line 164
    .line 165
    throw p1
.end method
