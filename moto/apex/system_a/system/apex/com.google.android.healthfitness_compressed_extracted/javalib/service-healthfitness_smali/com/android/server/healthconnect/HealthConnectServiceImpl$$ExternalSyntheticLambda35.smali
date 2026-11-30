.class public final synthetic Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda35;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic $r8$classId:I

.field public synthetic f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

.field public synthetic f$1:Landroid/os/UserHandle;

.field public synthetic f$2:I

.field public synthetic f$3:I

.field public synthetic f$4:Ljava/lang/String;

.field public synthetic f$5:Landroid/health/connect/aidl/IMigrationCallback;


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    .line 1
    iput p1, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda35;->$r8$classId:I

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final run()V
    .registers 10

    .line 1
    iget v0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda35;->$r8$classId:I

    .line 2
    .line 3
    packed-switch v0, :pswitch_data_f4

    .line 4
    .line 5
    .line 6
    iget-object v0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda35;->f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

    .line 7
    .line 8
    iget-object v1, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda35;->f$1:Landroid/os/UserHandle;

    .line 9
    .line 10
    iget v2, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda35;->f$2:I

    .line 11
    .line 12
    iget v3, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda35;->f$3:I

    .line 13
    .line 14
    iget-object v4, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda35;->f$4:Ljava/lang/String;

    .line 15
    .line 16
    iget-object p0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda35;->f$5:Landroid/health/connect/aidl/IMigrationCallback;

    .line 17
    .line 18
    :try_start_11
    invoke-virtual {v0, v1}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->enforceIsForegroundUser(Landroid/os/UserHandle;)V

    .line 19
    .line 20
    .line 21
    iget-object v1, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mContext:Landroid/content/Context;

    .line 22
    .line 23
    const-string v5, "android.permission.MIGRATE_HEALTH_CONNECT_DATA"

    .line 24
    .line 25
    const-string v6, "Caller does not have android.permission.MIGRATE_HEALTH_CONNECT_DATA"

    .line 26
    .line 27
    invoke-virtual {v1, v5, v2, v3, v6}, Landroid/content/Context;->enforcePermission(Ljava/lang/String;IILjava/lang/String;)V

    .line 28
    .line 29
    .line 30
    invoke-virtual {v0, v4, v3}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->enforceShowMigrationInfoIntent(Ljava/lang/String;I)V

    .line 31
    .line 32
    .line 33
    iget-object v1, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mMigrationStateManager:Lcom/android/server/healthconnect/migration/MigrationStateManager;

    .line 34
    .line 35
    iget-object v2, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mContext:Landroid/content/Context;

    .line 36
    .line 37
    iget-object v3, v1, Lcom/android/server/healthconnect/migration/MigrationStateManager;->mLock:Ljava/lang/Object;

    .line 38
    .line 39
    monitor-enter v3
    :try_end_27
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_27} :catch_52

    .line 40
    :try_start_27
    invoke-virtual {v1}, Lcom/android/server/healthconnect/migration/MigrationStateManager;->throwIfMigrationIsComplete()V

    .line 41
    .line 42
    .line 43
    invoke-virtual {v1}, Lcom/android/server/healthconnect/migration/MigrationStateManager;->getMigrationState()I

    .line 44
    .line 45
    .line 46
    move-result v4

    .line 47
    const/4 v5, 0x3

    .line 48
    if-eq v4, v5, :cond_43

    .line 49
    .line 50
    invoke-virtual {v1}, Lcom/android/server/healthconnect/migration/MigrationStateManager;->getMigrationState()I

    .line 51
    .line 52
    .line 53
    move-result v4

    .line 54
    const/4 v5, 0x4

    .line 55
    if-ne v4, v5, :cond_39

    .line 56
    .line 57
    goto :goto_43

    .line 58
    :cond_39
    new-instance v0, Lcom/android/server/healthconnect/migration/MigrationStateManager$IllegalMigrationStateException;

    .line 59
    .line 60
    const-string v1, "Migration is not started."

    .line 61
    .line 62
    invoke-direct {v0, v1}, Lcom/android/server/healthconnect/migration/MigrationStateManager$IllegalMigrationStateException;-><init>(Ljava/lang/String;)V

    .line 63
    .line 64
    .line 65
    throw v0

    .line 66
    :catchall_41
    move-exception v0

    .line 67
    goto :goto_54

    .line 68
    :cond_43
    :goto_43
    const/4 v4, 0x5

    .line 69
    const/4 v5, 0x0

    .line 70
    invoke-virtual {v1, v2, v4, v5}, Lcom/android/server/healthconnect/migration/MigrationStateManager;->updateMigrationStateGuarded(Landroid/content/Context;IZ)V

    .line 71
    .line 72
    .line 73
    monitor-exit v3
    :try_end_49
    .catchall {:try_start_27 .. :try_end_49} :catchall_41

    .line 74
    :try_start_49
    iget-object v0, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mAppInfoHelper:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

    .line 75
    .line 76
    invoke-virtual {v0}, Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;->syncAppInfoRecordTypesUsed()V

    .line 77
    .line 78
    .line 79
    invoke-interface {p0}, Landroid/health/connect/aidl/IMigrationCallback;->onSuccess()V
    :try_end_51
    .catch Ljava/lang/Exception; {:try_start_49 .. :try_end_51} :catch_52

    .line 80
    .line 81
    .line 82
    goto :goto_62

    .line 83
    :catch_52
    move-exception v0

    .line 84
    goto :goto_56

    .line 85
    :goto_54
    :try_start_54
    monitor-exit v3
    :try_end_55
    .catchall {:try_start_54 .. :try_end_55} :catchall_41

    .line 86
    :try_start_55
    throw v0
    :try_end_56
    .catch Ljava/lang/Exception; {:try_start_55 .. :try_end_56} :catch_52

    .line 87
    :goto_56
    const-string v1, "HealthConnectService"

    .line 88
    .line 89
    const-string v2, "Exception: "

    .line 90
    .line 91
    invoke-static {v1, v2, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 92
    .line 93
    .line 94
    const/4 v1, 0x1

    .line 95
    const/4 v2, 0x0

    .line 96
    invoke-static {p0, v0, v1, v2}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->tryAndThrowException(Landroid/health/connect/aidl/IMigrationCallback;Ljava/lang/Exception;ILjava/lang/String;)V

    .line 97
    .line 98
    .line 99
    :goto_62
    return-void

    .line 100
    :pswitch_63
    iget-object v0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda35;->f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

    .line 101
    .line 102
    iget-object v1, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda35;->f$1:Landroid/os/UserHandle;

    .line 103
    .line 104
    iget v2, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda35;->f$2:I

    .line 105
    .line 106
    iget v3, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda35;->f$3:I

    .line 107
    .line 108
    iget-object v4, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda35;->f$4:Ljava/lang/String;

    .line 109
    .line 110
    iget-object p0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda35;->f$5:Landroid/health/connect/aidl/IMigrationCallback;

    .line 111
    .line 112
    const/4 v5, 0x0

    .line 113
    const/4 v6, 0x1

    .line 114
    :try_start_71
    invoke-virtual {v0, v1}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->enforceIsForegroundUser(Landroid/os/UserHandle;)V

    .line 115
    .line 116
    .line 117
    iget-object v1, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mContext:Landroid/content/Context;

    .line 118
    .line 119
    const-string v7, "android.permission.MIGRATE_HEALTH_CONNECT_DATA"

    .line 120
    .line 121
    const-string v8, "Caller does not have android.permission.MIGRATE_HEALTH_CONNECT_DATA"

    .line 122
    .line 123
    invoke-virtual {v1, v7, v2, v3, v8}, Landroid/content/Context;->enforcePermission(Ljava/lang/String;IILjava/lang/String;)V

    .line 124
    .line 125
    .line 126
    invoke-virtual {v0, v4, v3}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->enforceShowMigrationInfoIntent(Ljava/lang/String;I)V

    .line 127
    .line 128
    .line 129
    iget-object v1, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mBackupRestore:Lcom/android/server/healthconnect/backuprestore/BackupRestore;

    .line 130
    .line 131
    iget-object v2, v1, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->mStatesLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 132
    .line 133
    invoke-virtual {v2}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;

    .line 134
    .line 135
    .line 136
    move-result-object v2

    .line 137
    invoke-virtual {v2}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;->lock()V
    :try_end_8b
    .catch Ljava/lang/Exception; {:try_start_71 .. :try_end_8b} :catch_ce

    .line 138
    .line 139
    .line 140
    :try_start_8b
    iget-object v2, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mBackupRestore:Lcom/android/server/healthconnect/backuprestore/BackupRestore;

    .line 141
    .line 142
    invoke-virtual {v2}, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->getInternalRestoreState()I

    .line 143
    .line 144
    .line 145
    move-result v2

    .line 146
    const/4 v3, 0x4

    .line 147
    const/4 v4, 0x0

    .line 148
    if-ne v2, v3, :cond_97

    .line 149
    .line 150
    move v2, v6

    .line 151
    goto :goto_98

    .line 152
    :cond_97
    move v2, v4

    .line 153
    :goto_98
    if-nez v2, :cond_d5

    .line 154
    .line 155
    iget-object v2, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mMigrationStateManager:Lcom/android/server/healthconnect/migration/MigrationStateManager;

    .line 156
    .line 157
    iget-object v3, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mContext:Landroid/content/Context;

    .line 158
    .line 159
    iget-object v7, v2, Lcom/android/server/healthconnect/migration/MigrationStateManager;->mLock:Ljava/lang/Object;

    .line 160
    .line 161
    monitor-enter v7
    :try_end_a1
    .catchall {:try_start_8b .. :try_end_a1} :catchall_dd

    .line 162
    :try_start_a1
    invoke-virtual {v2}, Lcom/android/server/healthconnect/migration/MigrationStateManager;->throwIfMigrationIsComplete()V

    .line 163
    .line 164
    .line 165
    const/4 v8, 0x3

    .line 166
    invoke-virtual {v2, v3, v8, v4}, Lcom/android/server/healthconnect/migration/MigrationStateManager;->updateMigrationStateGuarded(Landroid/content/Context;IZ)V

    .line 167
    .line 168
    .line 169
    monitor-exit v7
    :try_end_a9
    .catchall {:try_start_a1 .. :try_end_a9} :catchall_d2

    .line 170
    :try_start_a9
    iget-object v1, v1, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->mStatesLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 171
    .line 172
    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;

    .line 173
    .line 174
    .line 175
    move-result-object v1

    .line 176
    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;->unlock()V

    .line 177
    .line 178
    .line 179
    iget-object v0, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mPriorityMigrationHelper:Lcom/android/server/healthconnect/migration/PriorityMigrationHelper;

    .line 180
    .line 181
    monitor-enter v0
    :try_end_b5
    .catch Ljava/lang/Exception; {:try_start_a9 .. :try_end_b5} :catch_ce

    .line 182
    :try_start_b5
    iget-object v1, v0, Lcom/android/server/healthconnect/migration/PriorityMigrationHelper;->mTransactionManager:Lcom/android/server/healthconnect/storage/TransactionManager;

    .line 183
    .line 184
    const-string v2, "pre_migration_category_priority_table"

    .line 185
    .line 186
    invoke-virtual {v1, v2}, Lcom/android/server/healthconnect/storage/TransactionManager;->queryNumEntries(Ljava/lang/String;)J

    .line 187
    .line 188
    .line 189
    move-result-wide v1

    .line 190
    const-wide/16 v3, 0x0

    .line 191
    .line 192
    cmp-long v1, v1, v3

    .line 193
    .line 194
    if-nez v1, :cond_c9

    .line 195
    .line 196
    invoke-virtual {v0}, Lcom/android/server/healthconnect/migration/PriorityMigrationHelper;->populatePreMigrationTable()V
    :try_end_c6
    .catchall {:try_start_b5 .. :try_end_c6} :catchall_c7

    .line 197
    .line 198
    .line 199
    goto :goto_c9

    .line 200
    :catchall_c7
    move-exception v1

    .line 201
    goto :goto_d0

    .line 202
    :cond_c9
    :goto_c9
    :try_start_c9
    monitor-exit v0

    .line 203
    invoke-interface {p0}, Landroid/health/connect/aidl/IMigrationCallback;->onSuccess()V
    :try_end_cd
    .catch Ljava/lang/Exception; {:try_start_c9 .. :try_end_cd} :catch_ce

    .line 204
    .line 205
    .line 206
    goto :goto_f2

    .line 207
    :catch_ce
    move-exception v0

    .line 208
    goto :goto_e8

    .line 209
    :goto_d0
    :try_start_d0
    monitor-exit v0
    :try_end_d1
    .catchall {:try_start_d0 .. :try_end_d1} :catchall_c7

    .line 210
    :try_start_d1
    throw v1
    :try_end_d2
    .catch Ljava/lang/Exception; {:try_start_d1 .. :try_end_d2} :catch_ce

    .line 211
    :catchall_d2
    move-exception v0

    .line 212
    :try_start_d3
    monitor-exit v7
    :try_end_d4
    .catchall {:try_start_d3 .. :try_end_d4} :catchall_d2

    .line 213
    :try_start_d4
    throw v0

    .line 214
    :cond_d5
    new-instance v0, Landroid/health/connect/migration/MigrationException;

    .line 215
    .line 216
    const-string v2, "Cannot start data migration. Backup and restore in progress."

    .line 217
    .line 218
    invoke-direct {v0, v2, v6, v5}, Landroid/health/connect/migration/MigrationException;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    .line 219
    .line 220
    .line 221
    throw v0
    :try_end_dd
    .catchall {:try_start_d4 .. :try_end_dd} :catchall_dd

    .line 222
    :catchall_dd
    move-exception v0

    .line 223
    :try_start_de
    iget-object v1, v1, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->mStatesLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 224
    .line 225
    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;

    .line 226
    .line 227
    .line 228
    move-result-object v1

    .line 229
    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$ReadLock;->unlock()V

    .line 230
    .line 231
    .line 232
    throw v0
    :try_end_e8
    .catch Ljava/lang/Exception; {:try_start_de .. :try_end_e8} :catch_ce

    .line 233
    :goto_e8
    const-string v1, "HealthConnectService"

    .line 234
    .line 235
    const-string v2, "Exception: "

    .line 236
    .line 237
    invoke-static {v1, v2, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 238
    .line 239
    .line 240
    invoke-static {p0, v0, v6, v5}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->tryAndThrowException(Landroid/health/connect/aidl/IMigrationCallback;Ljava/lang/Exception;ILjava/lang/String;)V

    .line 241
    .line 242
    .line 243
    :goto_f2
    return-void

    .line 244
    nop

    .line 245
    :pswitch_data_f4
    .packed-switch 0x0
        :pswitch_63
    .end packed-switch
.end method
