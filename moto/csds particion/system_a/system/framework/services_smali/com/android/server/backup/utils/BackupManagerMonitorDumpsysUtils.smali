.class public Lcom/android/server/backup/utils/BackupManagerMonitorDumpsysUtils;
.super Ljava/lang/Object;
.source "BackupManagerMonitorDumpsysUtils.java"


# static fields
.field private static final BACKUP_PERSISTENT_DIR:Ljava/lang/String; = "backup"

.field private static final BMM_FILE_SIZE_LIMIT_BYTES:J = 0x186a000L

.field private static final INITIAL_SETUP_TIMESTAMP_KEY:Ljava/lang/String; = "initialSetupTimestamp"

.field private static final LOGS_RETENTION_PERIOD_MILLISEC:J

.field private static final TAG:Ljava/lang/String; = "BackupManagerMonitorDumpsysUtils"


# instance fields
.field private mIsAfterRetentionPeriod:Z

.field private mIsAfterRetentionPeriodCached:Z

.field private mIsFileLargerThanSizeLimit:Z


# direct methods
.method static constructor <clinit>()V
    .registers 4

    .line 59
    sget-object v0, Ljava/util/concurrent/TimeUnit;->DAYS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v1, 0x1

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v0

    const-wide/16 v2, 0x3c

    mul-long/2addr v0, v2

    sput-wide v0, Lcom/android/server/backup/utils/BackupManagerMonitorDumpsysUtils;->LOGS_RETENTION_PERIOD_MILLISEC:J

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 65
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/server/backup/utils/BackupManagerMonitorDumpsysUtils;->mIsAfterRetentionPeriodCached:Z

    .line 70
    iput-boolean v0, p0, Lcom/android/server/backup/utils/BackupManagerMonitorDumpsysUtils;->mIsFileLargerThanSizeLimit:Z

    return-void
.end method

.method private addAgentLogsIfAvailable(Landroid/os/Bundle;Ljava/io/PrintWriter;)V
    .registers 11
    .param p1, "eventBundle"    # Landroid/os/Bundle;
    .param p2, "pw"    # Ljava/io/PrintWriter;

    .line 177
    invoke-direct {p0, p1}, Lcom/android/server/backup/utils/BackupManagerMonitorDumpsysUtils;->hasAgentLogging(Landroid/os/Bundle;)Z

    move-result v0

    if-eqz v0, :cond_a6

    .line 178
    const-string v0, "\tAgent Logs:"

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 179
    nop

    .line 180
    const-string v0, "android.app.backup.extra.LOG_AGENT_LOGGING_RESULTS"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getParcelableArrayList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v0

    .line 182
    .local v0, "agentLogs":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/app/backup/BackupRestoreEventLogger$DataTypeResult;>;"
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_16
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    nop

    if-eqz v2, :cond_a6

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/app/backup/BackupRestoreEventLogger$DataTypeResult;

    .line 183
    .local v2, "result":Landroid/app/backup/BackupRestoreEventLogger$DataTypeResult;
    invoke-virtual {v2}, Landroid/app/backup/BackupRestoreEventLogger$DataTypeResult;->getFailCount()I

    move-result v3

    invoke-virtual {v2}, Landroid/app/backup/BackupRestoreEventLogger$DataTypeResult;->getSuccessCount()I

    move-result v4

    add-int/2addr v3, v4

    .line 184
    .local v3, "totalItems":I
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\t\tData Type: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Landroid/app/backup/BackupRestoreEventLogger$DataTypeResult;->getDataType()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p2, v4}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 185
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\t\t\tItem restored: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Landroid/app/backup/BackupRestoreEventLogger$DataTypeResult;->getSuccessCount()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, "/"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p2, v4}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 187
    invoke-virtual {v2}, Landroid/app/backup/BackupRestoreEventLogger$DataTypeResult;->getErrors()Ljava/util/Map;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_70
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    nop

    if-eqz v5, :cond_a4

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Map$Entry;

    .line 188
    .local v5, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/Integer;>;"
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "\t\t\tAgent Error - Category: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 189
    invoke-interface {v5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, ", Count: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v5}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 188
    invoke-virtual {p2, v6}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 190
    .end local v5    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/Integer;>;"
    goto :goto_70

    .line 191
    .end local v2    # "result":Landroid/app/backup/BackupRestoreEventLogger$DataTypeResult;
    .end local v3    # "totalItems":I
    :cond_a4
    goto/16 :goto_16

    .line 193
    .end local v0    # "agentLogs":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/app/backup/BackupRestoreEventLogger$DataTypeResult;>;"
    :cond_a6
    return-void
.end method

.method private addExtrasIfAvailable(Landroid/os/Bundle;Ljava/io/PrintWriter;)V
    .registers 8
    .param p1, "eventBundle"    # Landroid/os/Bundle;
    .param p2, "pw"    # Ljava/io/PrintWriter;

    .line 212
    const-string v0, "android.app.backup.extra.LOG_EVENT_ID"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v1

    const/16 v2, 0x1b

    if-ne v1, v2, :cond_6a

    .line 214
    const-string v1, "android.app.backup.extra.LOG_RESTORE_ANYWAY"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2a

    .line 215
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\t\tPackage supports RestoreAnyVersion: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 216
    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 215
    invoke-virtual {p2, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 218
    :cond_2a
    const-string v1, "android.app.backup.extra.LOG_RESTORE_VERSION"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_4a

    .line 219
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\t\tPackage version on source: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 220
    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getLong(Ljava/lang/String;)J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 219
    invoke-virtual {p2, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 222
    :cond_4a
    const-string v1, "android.app.backup.extra.LOG_EVENT_PACKAGE_FULL_VERSION"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_6a

    .line 224
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\t\tPackage version on target: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 225
    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getLong(Ljava/lang/String;)J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 224
    invoke-virtual {p2, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 230
    :cond_6a
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    const/16 v1, 0x48

    if-ne v0, v1, :cond_b2

    .line 232
    const-string v0, "android.app.backup.extra.V_TO_U_DENYLIST"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_92

    .line 234
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\t\tV to U Denylist : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 235
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 234
    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 239
    :cond_92
    const-string v0, "android.app.backup.extra.V_TO_U_ALLOWLIST"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_b2

    .line 241
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\t\tV to U Allowllist : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 242
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 241
    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 246
    :cond_b2
    return-void
.end method

.method private getCategory(I)Ljava/lang/String;
    .registers 4
    .param p1, "code"    # I

    .line 272
    packed-switch p1, :pswitch_data_20

    .line 277
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Unknown category code: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1d

    .line 276
    :pswitch_15
    const-string v0, "Backup Manager Policy"

    goto :goto_1d

    .line 274
    :pswitch_18
    const-string v0, "Agent"

    goto :goto_1d

    .line 273
    :pswitch_1b
    const-string v0, "Transport"

    .line 277
    :goto_1d
    nop

    .line 279
    .local v0, "category":Ljava/lang/String;
    return-object v0

    nop

    :pswitch_data_20
    .packed-switch 0x1
        :pswitch_1b
        :pswitch_18
        :pswitch_15
    .end packed-switch
.end method

.method private getId(I)Ljava/lang/String;
    .registers 4
    .param p1, "code"    # I

    .line 283
    packed-switch p1, :pswitch_data_11e

    .line 392
    :pswitch_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Unknown log event ID: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_11b

    .line 391
    :pswitch_16
    const-string v0, "Failed to read data from Transport"

    goto/16 :goto_11b

    .line 389
    :pswitch_1a
    const-string v0, "Agent failure during restore"

    goto/16 :goto_11b

    .line 387
    :pswitch_1e
    const-string v0, "Failed to send data to agent"

    goto/16 :goto_11b

    .line 385
    :pswitch_22
    const-string v0, "Agent crashed before restore data is streamed"

    goto/16 :goto_11b

    .line 383
    :pswitch_26
    const-string v0, "Unable to create Agent"

    goto/16 :goto_11b

    .line 381
    :pswitch_2a
    const-string v0, "Restore data does not belong to package"

    goto/16 :goto_11b

    .line 379
    :pswitch_2e
    const-string v0, "Pkg accepted for restore"

    goto/16 :goto_11b

    .line 377
    :pswitch_32
    const-string v0, "Skip restore at install"

    goto/16 :goto_11b

    .line 375
    :pswitch_36
    const-string v0, "Invoked restore at install"

    goto/16 :goto_11b

    .line 373
    :pswitch_3a
    const-string v0, "V to U restore lists"

    goto/16 :goto_11b

    .line 371
    :pswitch_3e
    const-string v0, "V to U restore pkg not eligible"

    goto/16 :goto_11b

    .line 369
    :pswitch_42
    const-string v0, "V to U restore pkg eligible"

    goto/16 :goto_11b

    .line 367
    :pswitch_46
    const-string v0, "Agent failure"

    goto/16 :goto_11b

    .line 365
    :pswitch_4a
    const-string v0, "Restore complete"

    goto/16 :goto_11b

    .line 366
    :pswitch_4e
    const-string v0, "Start package restore"

    goto/16 :goto_11b

    .line 364
    :pswitch_52
    const-string v0, "Transport error full restore"

    goto/16 :goto_11b

    .line 362
    :pswitch_56
    const-string v0, "Full agent error"

    goto/16 :goto_11b

    .line 361
    :pswitch_5a
    const-string v0, "No feeder thread"

    goto/16 :goto_11b

    .line 360
    :pswitch_5e
    const-string v0, "Transport error KV restore"

    goto/16 :goto_11b

    .line 358
    :pswitch_62
    const-string v0, "Package restore finished"

    goto/16 :goto_11b

    .line 356
    :pswitch_66
    const-string v0, "KV agent error"

    goto/16 :goto_11b

    .line 355
    :pswitch_6a
    const-string v0, "No next restore target"

    goto/16 :goto_11b

    .line 353
    :pswitch_6e
    const-string v0, "Full restore"

    goto/16 :goto_11b

    .line 352
    :pswitch_72
    const-string v0, "KV restore"

    goto/16 :goto_11b

    .line 351
    :pswitch_76
    const-string v0, "Unknown restore type"

    goto/16 :goto_11b

    .line 350
    :pswitch_7a
    const-string v0, "Cannot get next package name"

    goto/16 :goto_11b

    .line 348
    :pswitch_7e
    const-string v0, "Transport error during start restore"

    goto/16 :goto_11b

    .line 346
    :pswitch_82
    const-string v0, "Start restore at install"

    goto/16 :goto_11b

    .line 344
    :pswitch_86
    const-string v0, "Start system restore"

    goto/16 :goto_11b

    .line 343
    :pswitch_8a
    const-string v0, "Agent logging results"

    goto/16 :goto_11b

    .line 342
    :pswitch_8e
    const-string v0, "Transport non-incremental backup required"

    goto/16 :goto_11b

    .line 340
    :pswitch_92
    const-string v0, "Transport is null"

    goto/16 :goto_11b

    .line 339
    :pswitch_96
    const-string v0, "No packages"

    goto/16 :goto_11b

    .line 338
    :pswitch_9a
    const-string v0, "Widget unknown version"

    goto/16 :goto_11b

    .line 336
    :pswitch_9e
    const-string v0, "Widget metadata mismatch"

    goto/16 :goto_11b

    .line 334
    :pswitch_a2
    const-string v0, "Corrupt manifest"

    goto/16 :goto_11b

    .line 333
    :pswitch_a6
    const-string v0, "Full restore timeout"

    goto/16 :goto_11b

    .line 332
    :pswitch_aa
    const-string v0, "Unknown version"

    goto/16 :goto_11b

    .line 331
    :pswitch_ae
    const-string v0, "Expected different package"

    goto/16 :goto_11b

    .line 329
    :pswitch_b2
    const-string v0, "Missing signature"

    goto/16 :goto_11b

    .line 328
    :pswitch_b6
    const-string v0, "Cannot restore without APK"

    goto/16 :goto_11b

    .line 326
    :pswitch_ba
    const-string v0, "APK not installed"

    goto/16 :goto_11b

    .line 325
    :pswitch_be
    const-string v0, "Full restore allow backup false"

    goto/16 :goto_11b

    .line 323
    :pswitch_c2
    const-string v0, "System app no agent"

    goto/16 :goto_11b

    .line 322
    :pswitch_c6
    const-string v0, "Full restore signature mismatch"

    goto/16 :goto_11b

    .line 320
    :pswitch_ca
    const-string v0, "Version of backup older"

    goto/16 :goto_11b

    .line 318
    :pswitch_ce
    const-string v0, "Versions match"

    goto :goto_11b

    .line 317
    :pswitch_d1
    const-string v0, "Restore any version"

    goto :goto_11b

    .line 316
    :pswitch_d4
    const-string v0, "Key-value restore timeout"

    goto :goto_11b

    .line 314
    :pswitch_d7
    const-string v0, "Can\'t find agent"

    goto :goto_11b

    .line 313
    :pswitch_da
    const-string v0, "Signature mismatch"

    goto :goto_11b

    .line 312
    :pswitch_dd
    const-string v0, "App has no agent"

    goto :goto_11b

    .line 311
    :pswitch_e0
    const-string v0, "Restore version higher"

    goto :goto_11b

    .line 309
    :pswitch_e3
    const-string v0, "Package not present"

    goto :goto_11b

    .line 308
    :pswitch_e6
    const-string v0, "Lost transport"

    goto :goto_11b

    .line 307
    :pswitch_e9
    const-string v0, "PM agent has no metadata"

    goto :goto_11b

    .line 305
    :pswitch_ec
    const-string v0, "No PM metadata received"

    goto :goto_11b

    .line 303
    :pswitch_ef
    const-string v0, "No restore metadata available"

    goto :goto_11b

    .line 301
    :pswitch_f2
    const-string v0, "Key-value backup cancel"

    goto :goto_11b

    .line 299
    :pswitch_f5
    const-string v0, "Exception full backup"

    goto :goto_11b

    .line 298
    :pswitch_f8
    const-string v0, "Quota hit preflight"

    goto :goto_11b

    .line 297
    :pswitch_fb
    const-string v0, "Error preflight"

    goto :goto_11b

    .line 296
    :pswitch_fe
    const-string v0, "Package transport not present"

    goto :goto_11b

    .line 294
    :pswitch_101
    const-string v0, "Device not provisioned"

    goto :goto_11b

    .line 292
    :pswitch_104
    const-string v0, "Backup disabled"

    goto :goto_11b

    .line 291
    :pswitch_107
    const-string v0, "Package not found"

    goto :goto_11b

    .line 290
    :pswitch_10a
    const-string v0, "Package stopped"

    goto :goto_11b

    .line 289
    :pswitch_10d
    const-string v0, "Package key-value participant"

    goto :goto_11b

    .line 287
    :pswitch_110
    const-string v0, "Package ineligible"

    goto :goto_11b

    .line 286
    :pswitch_113
    const-string v0, "No data to send"

    goto :goto_11b

    .line 285
    :pswitch_116
    const-string v0, "Illegal key"

    goto :goto_11b

    .line 284
    :pswitch_119
    const-string v0, "Full backup cancel"

    .line 392
    :goto_11b
    nop

    .line 394
    .local v0, "id":Ljava/lang/String;
    return-object v0

    nop

    :pswitch_data_11e
    .packed-switch 0x4
        :pswitch_119
        :pswitch_116
        :pswitch_3
        :pswitch_113
        :pswitch_3
        :pswitch_110
        :pswitch_10d
        :pswitch_10a
        :pswitch_107
        :pswitch_104
        :pswitch_101
        :pswitch_fe
        :pswitch_fb
        :pswitch_3
        :pswitch_f8
        :pswitch_f5
        :pswitch_3
        :pswitch_f2
        :pswitch_ef
        :pswitch_ec
        :pswitch_e9
        :pswitch_e6
        :pswitch_e3
        :pswitch_e0
        :pswitch_dd
        :pswitch_da
        :pswitch_d7
        :pswitch_d4
        :pswitch_3
        :pswitch_3
        :pswitch_d1
        :pswitch_ce
        :pswitch_ca
        :pswitch_c6
        :pswitch_c2
        :pswitch_be
        :pswitch_ba
        :pswitch_b6
        :pswitch_b2
        :pswitch_ae
        :pswitch_aa
        :pswitch_a6
        :pswitch_a2
        :pswitch_9e
        :pswitch_9a
        :pswitch_96
        :pswitch_92
        :pswitch_8e
        :pswitch_8a
        :pswitch_86
        :pswitch_82
        :pswitch_7e
        :pswitch_7a
        :pswitch_76
        :pswitch_72
        :pswitch_6e
        :pswitch_6a
        :pswitch_66
        :pswitch_62
        :pswitch_5e
        :pswitch_5a
        :pswitch_56
        :pswitch_52
        :pswitch_4e
        :pswitch_4a
        :pswitch_46
        :pswitch_42
        :pswitch_3e
        :pswitch_3a
        :pswitch_36
        :pswitch_32
        :pswitch_2e
        :pswitch_2a
        :pswitch_26
        :pswitch_22
        :pswitch_1e
        :pswitch_1a
        :pswitch_16
    .end packed-switch
.end method

.method private hasAgentLogging(Landroid/os/Bundle;)Z
    .registers 4
    .param p1, "eventBundle"    # Landroid/os/Bundle;

    .line 158
    const-string v0, "android.app.backup.extra.LOG_AGENT_LOGGING_RESULTS"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_14

    .line 159
    nop

    .line 160
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getParcelableArrayList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v0

    .line 163
    .local v0, "agentLogs":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/app/backup/BackupRestoreEventLogger$DataTypeResult;>;"
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    return v1

    .line 165
    .end local v0    # "agentLogs":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/app/backup/BackupRestoreEventLogger$DataTypeResult;>;"
    :cond_14
    const/4 v0, 0x0

    return v0
.end method

.method static isDateAfterNMillisec(JJJ)Z
    .registers 10
    .param p0, "startTimeStamp"    # J
    .param p2, "endTimeStamp"    # J
    .param p4, "millisec"    # J
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 441
    cmp-long v0, p0, p2

    const/4 v1, 0x1

    if-lez v0, :cond_6

    .line 445
    return v1

    .line 447
    :cond_6
    sub-long v2, p2, p0

    .line 448
    .local v2, "timeDifferenceMillis":J
    cmp-long v0, v2, p4

    if-ltz v0, :cond_d

    goto :goto_e

    :cond_d
    const/4 v1, 0x0

    :goto_e
    return v1
.end method

.method private isOpTypeRestore(Landroid/os/Bundle;)Z
    .registers 4
    .param p1, "eventBundle"    # Landroid/os/Bundle;

    .line 398
    const-string v0, "android.app.backup.extra.OPERATION_TYPE"

    const/4 v1, -0x1

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v0

    packed-switch v0, :pswitch_data_e

    .line 401
    const/4 v0, 0x0

    goto :goto_d

    .line 400
    :pswitch_c
    const/4 v0, 0x1

    .line 398
    :goto_d
    return v0

    :pswitch_data_e
    .packed-switch 0x1
        :pswitch_c
    .end packed-switch
.end method

.method private timestamp()Ljava/lang/String;
    .registers 6

    .line 265
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 266
    .local v0, "currentTime":J
    new-instance v2, Ljava/util/Date;

    invoke-direct {v2, v0, v1}, Ljava/util/Date;-><init>(J)V

    .line 267
    .local v2, "date":Ljava/util/Date;
    new-instance v3, Ljava/text/SimpleDateFormat;

    const-string/jumbo v4, "yyyy-MM-dd HH:mm:ss.SSS"

    invoke-direct {v3, v4}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    .line 268
    .local v3, "dateFormat":Ljava/text/SimpleDateFormat;
    invoke-virtual {v3, v2}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v4

    return-object v4
.end method


# virtual methods
.method public deleteExpiredBMMEvents()Z
    .registers 5

    .line 510
    const/4 v0, 0x1

    :try_start_1
    invoke-virtual {p0}, Lcom/android/server/backup/utils/BackupManagerMonitorDumpsysUtils;->isAfterRetentionPeriod()Z

    move-result v1

    if-eqz v1, :cond_27

    .line 511
    invoke-virtual {p0}, Lcom/android/server/backup/utils/BackupManagerMonitorDumpsysUtils;->getBMMEventsFile()Ljava/io/File;

    move-result-object v1

    .line 512
    .local v1, "bmmEvents":Ljava/io/File;
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_26

    .line 513
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    move-result v2
    :try_end_15
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_15} :catch_1f

    const-string v3, "BackupManagerMonitorDumpsysUtils"

    if-eqz v2, :cond_21

    .line 514
    :try_start_19
    const-string v2, "Deleted expired BMM Events"

    invoke-static {v3, v2}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_26

    .line 522
    .end local v1    # "bmmEvents":Ljava/io/File;
    :catch_1f
    move-exception v1

    goto :goto_29

    .line 516
    .restart local v1    # "bmmEvents":Ljava/io/File;
    :cond_21
    const-string v2, "Unable to delete expired BMM Events"

    invoke-static {v3, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_26
    .catch Ljava/lang/Exception; {:try_start_19 .. :try_end_26} :catch_1f

    .line 519
    :cond_26
    :goto_26
    return v0

    .line 521
    .end local v1    # "bmmEvents":Ljava/io/File;
    :cond_27
    const/4 v0, 0x0

    return v0

    .line 522
    :goto_29
    nop

    .line 525
    .local v1, "e":Ljava/lang/Exception;
    return v0
.end method

.method public getBMMEventsFile()Ljava/io/File;
    .registers 4

    .line 252
    new-instance v0, Ljava/io/File;

    invoke-static {}, Landroid/os/Environment;->getDataDirectory()Ljava/io/File;

    move-result-object v1

    const-string v2, "backup"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 253
    .local v0, "dataDir":Ljava/io/File;
    new-instance v1, Ljava/io/File;

    const-string v2, "bmmevents.txt"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 254
    .local v1, "fname":Ljava/io/File;
    return-object v1
.end method

.method getBMMEventsFileSizeLimit()J
    .registers 3
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 498
    const-wide/32 v0, 0x186a000

    return-wide v0
.end method

.method getRetentionPeriodInMillisec()J
    .registers 3
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 493
    sget-wide v0, Lcom/android/server/backup/utils/BackupManagerMonitorDumpsysUtils;->LOGS_RETENTION_PERIOD_MILLISEC:J

    return-wide v0
.end method

.method getSetUpDate()Ljava/lang/String;
    .registers 7
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 428
    invoke-virtual {p0}, Lcom/android/server/backup/utils/BackupManagerMonitorDumpsysUtils;->getSetUpDateFile()Ljava/io/File;

    move-result-object v0

    .line 429
    .local v0, "fname":Ljava/io/File;
    :try_start_4
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, v0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_9} :catch_21

    .line 430
    .local v1, "inputStream":Ljava/io/FileInputStream;
    :try_start_9
    new-instance v2, Ljava/io/InputStreamReader;

    invoke-direct {v2, v1}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V
    :try_end_e
    .catchall {:try_start_9 .. :try_end_e} :catchall_23

    .line 431
    .local v2, "reader":Ljava/io/InputStreamReader;
    :try_start_e
    new-instance v3, Ljava/io/BufferedReader;

    invoke-direct {v3, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_13
    .catchall {:try_start_e .. :try_end_13} :catchall_25

    .line 432
    .local v3, "bufferedReader":Ljava/io/BufferedReader;
    :try_start_13
    invoke-virtual {v3}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v4
    :try_end_17
    .catchall {:try_start_13 .. :try_end_17} :catchall_27

    .line 433
    :try_start_17
    invoke-virtual {v3}, Ljava/io/BufferedReader;->close()V
    :try_end_1a
    .catchall {:try_start_17 .. :try_end_1a} :catchall_25

    :try_start_1a
    invoke-virtual {v2}, Ljava/io/InputStreamReader;->close()V
    :try_end_1d
    .catchall {:try_start_1a .. :try_end_1d} :catchall_23

    :try_start_1d
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_20
    .catch Ljava/lang/Exception; {:try_start_1d .. :try_end_20} :catch_21

    .line 432
    return-object v4

    .line 433
    .end local v1    # "inputStream":Ljava/io/FileInputStream;
    .end local v2    # "reader":Ljava/io/InputStreamReader;
    .end local v3    # "bufferedReader":Ljava/io/BufferedReader;
    :catch_21
    move-exception v1

    goto :goto_43

    .line 429
    .restart local v1    # "inputStream":Ljava/io/FileInputStream;
    :catchall_23
    move-exception v2

    goto :goto_3a

    .restart local v2    # "reader":Ljava/io/InputStreamReader;
    :catchall_25
    move-exception v3

    goto :goto_31

    .restart local v3    # "bufferedReader":Ljava/io/BufferedReader;
    :catchall_27
    move-exception v4

    :try_start_28
    invoke-virtual {v3}, Ljava/io/BufferedReader;->close()V
    :try_end_2b
    .catchall {:try_start_28 .. :try_end_2b} :catchall_2c

    goto :goto_30

    :catchall_2c
    move-exception v5

    :try_start_2d
    invoke-virtual {v4, v5}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v0    # "fname":Ljava/io/File;
    .end local v1    # "inputStream":Ljava/io/FileInputStream;
    .end local v2    # "reader":Ljava/io/InputStreamReader;
    .end local p0    # "this":Lcom/android/server/backup/utils/BackupManagerMonitorDumpsysUtils;
    :goto_30
    throw v4
    :try_end_31
    .catchall {:try_start_2d .. :try_end_31} :catchall_25

    .end local v3    # "bufferedReader":Ljava/io/BufferedReader;
    .restart local v0    # "fname":Ljava/io/File;
    .restart local v1    # "inputStream":Ljava/io/FileInputStream;
    .restart local v2    # "reader":Ljava/io/InputStreamReader;
    .restart local p0    # "this":Lcom/android/server/backup/utils/BackupManagerMonitorDumpsysUtils;
    :goto_31
    :try_start_31
    invoke-virtual {v2}, Ljava/io/InputStreamReader;->close()V
    :try_end_34
    .catchall {:try_start_31 .. :try_end_34} :catchall_35

    goto :goto_39

    :catchall_35
    move-exception v4

    :try_start_36
    invoke-virtual {v3, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v0    # "fname":Ljava/io/File;
    .end local v1    # "inputStream":Ljava/io/FileInputStream;
    .end local p0    # "this":Lcom/android/server/backup/utils/BackupManagerMonitorDumpsysUtils;
    :goto_39
    throw v3
    :try_end_3a
    .catchall {:try_start_36 .. :try_end_3a} :catchall_23

    .end local v2    # "reader":Ljava/io/InputStreamReader;
    .restart local v0    # "fname":Ljava/io/File;
    .restart local v1    # "inputStream":Ljava/io/FileInputStream;
    .restart local p0    # "this":Lcom/android/server/backup/utils/BackupManagerMonitorDumpsysUtils;
    :goto_3a
    :try_start_3a
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_3d
    .catchall {:try_start_3a .. :try_end_3d} :catchall_3e

    goto :goto_42

    :catchall_3e
    move-exception v3

    :try_start_3f
    invoke-virtual {v2, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v0    # "fname":Ljava/io/File;
    .end local p0    # "this":Lcom/android/server/backup/utils/BackupManagerMonitorDumpsysUtils;
    :goto_42
    throw v2
    :try_end_43
    .catch Ljava/lang/Exception; {:try_start_3f .. :try_end_43} :catch_21

    .line 433
    .end local v1    # "inputStream":Ljava/io/FileInputStream;
    .restart local v0    # "fname":Ljava/io/File;
    .restart local p0    # "this":Lcom/android/server/backup/utils/BackupManagerMonitorDumpsysUtils;
    :goto_43
    nop

    .line 434
    .local v1, "e":Ljava/lang/Exception;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "An error occurred while reading the date: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "BackupManagerMonitorDumpsysUtils"

    invoke-static {v3, v2}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 435
    const-string v2, "Could not retrieve setup date"

    return-object v2
.end method

.method getSetUpDateFile()Ljava/io/File;
    .registers 4
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 486
    new-instance v0, Ljava/io/File;

    invoke-static {}, Landroid/os/Environment;->getDataDirectory()Ljava/io/File;

    move-result-object v1

    const-string v2, "backup"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 487
    .local v0, "dataDir":Ljava/io/File;
    new-instance v1, Ljava/io/File;

    const-string/jumbo v2, "initialSetupTimestamp.txt"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 488
    .local v1, "setupDateFile":Ljava/io/File;
    return-object v1
.end method

.method isAfterRetentionPeriod()Z
    .registers 10
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 456
    iget-boolean v0, p0, Lcom/android/server/backup/utils/BackupManagerMonitorDumpsysUtils;->mIsAfterRetentionPeriodCached:Z

    if-eqz v0, :cond_7

    .line 457
    iget-boolean v0, p0, Lcom/android/server/backup/utils/BackupManagerMonitorDumpsysUtils;->mIsAfterRetentionPeriod:Z

    return v0

    .line 459
    :cond_7
    invoke-virtual {p0}, Lcom/android/server/backup/utils/BackupManagerMonitorDumpsysUtils;->getSetUpDateFile()Ljava/io/File;

    move-result-object v0

    .line 460
    .local v0, "setUpDateFile":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    const/4 v2, 0x1

    if-nez v1, :cond_1c

    .line 462
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/android/server/backup/utils/BackupManagerMonitorDumpsysUtils;->mIsAfterRetentionPeriod:Z

    .line 463
    iput-boolean v2, p0, Lcom/android/server/backup/utils/BackupManagerMonitorDumpsysUtils;->mIsAfterRetentionPeriodCached:Z

    .line 464
    return v1

    .line 467
    :cond_1c
    :try_start_1c
    invoke-virtual {p0}, Lcom/android/server/backup/utils/BackupManagerMonitorDumpsysUtils;->getSetUpDate()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v3

    .line 468
    .local v3, "setupTimestamp":J
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    .line 469
    .local v5, "currentTimestamp":J
    nop

    .line 470
    invoke-virtual {p0}, Lcom/android/server/backup/utils/BackupManagerMonitorDumpsysUtils;->getRetentionPeriodInMillisec()J

    move-result-wide v7

    .line 469
    invoke-static/range {v3 .. v8}, Lcom/android/server/backup/utils/BackupManagerMonitorDumpsysUtils;->isDateAfterNMillisec(JJJ)Z

    move-result v1

    iput-boolean v1, p0, Lcom/android/server/backup/utils/BackupManagerMonitorDumpsysUtils;->mIsAfterRetentionPeriod:Z

    .line 471
    iput-boolean v2, p0, Lcom/android/server/backup/utils/BackupManagerMonitorDumpsysUtils;->mIsAfterRetentionPeriodCached:Z

    .line 472
    iget-boolean v1, p0, Lcom/android/server/backup/utils/BackupManagerMonitorDumpsysUtils;->mIsAfterRetentionPeriod:Z
    :try_end_37
    .catch Ljava/lang/NumberFormatException; {:try_start_1c .. :try_end_37} :catch_38

    return v1

    .line 473
    .end local v3    # "setupTimestamp":J
    .end local v5    # "currentTimestamp":J
    :catch_38
    move-exception v1

    .line 477
    .local v1, "e":Ljava/lang/NumberFormatException;
    iput-boolean v2, p0, Lcom/android/server/backup/utils/BackupManagerMonitorDumpsysUtils;->mIsAfterRetentionPeriod:Z

    .line 478
    iput-boolean v2, p0, Lcom/android/server/backup/utils/BackupManagerMonitorDumpsysUtils;->mIsAfterRetentionPeriodCached:Z

    .line 479
    return v2
.end method

.method public isFileLargerThanSizeLimit(Ljava/io/File;)Z
    .registers 6
    .param p1, "events"    # Ljava/io/File;

    .line 258
    iget-boolean v0, p0, Lcom/android/server/backup/utils/BackupManagerMonitorDumpsysUtils;->mIsFileLargerThanSizeLimit:Z

    if-nez v0, :cond_15

    .line 259
    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v0

    invoke-virtual {p0}, Lcom/android/server/backup/utils/BackupManagerMonitorDumpsysUtils;->getBMMEventsFileSizeLimit()J

    move-result-wide v2

    cmp-long v0, v0, v2

    if-lez v0, :cond_12

    const/4 v0, 0x1

    goto :goto_13

    :cond_12
    const/4 v0, 0x0

    :goto_13
    iput-boolean v0, p0, Lcom/android/server/backup/utils/BackupManagerMonitorDumpsysUtils;->mIsFileLargerThanSizeLimit:Z

    .line 261
    :cond_15
    iget-boolean v0, p0, Lcom/android/server/backup/utils/BackupManagerMonitorDumpsysUtils;->mIsFileLargerThanSizeLimit:Z

    return v0
.end method

.method public parseBackupManagerMonitorRestoreEventForDumpsys(Landroid/os/Bundle;)V
    .registers 11
    .param p1, "eventBundle"    # Landroid/os/Bundle;

    .line 98
    const-string v0, "android.app.backup.extra.LOG_EVENT_PACKAGE_NAME"

    invoke-virtual {p0}, Lcom/android/server/backup/utils/BackupManagerMonitorDumpsysUtils;->isAfterRetentionPeriod()Z

    move-result v1

    if-eqz v1, :cond_9

    .line 100
    return-void

    .line 103
    :cond_9
    if-nez p1, :cond_c

    .line 104
    return-void

    .line 107
    :cond_c
    invoke-direct {p0, p1}, Lcom/android/server/backup/utils/BackupManagerMonitorDumpsysUtils;->isOpTypeRestore(Landroid/os/Bundle;)Z

    move-result v1

    if-nez v1, :cond_13

    .line 109
    return-void

    .line 112
    :cond_13
    const-string v1, "android.app.backup.extra.LOG_EVENT_ID"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v2

    const-string v3, "BackupManagerMonitorDumpsysUtils"

    nop

    if-eqz v2, :cond_e1

    .line 113
    const-string v2, "android.app.backup.extra.LOG_EVENT_CATEGORY"

    invoke-virtual {p1, v2}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_28

    goto/16 :goto_e1

    .line 117
    :cond_28
    invoke-virtual {p0}, Lcom/android/server/backup/utils/BackupManagerMonitorDumpsysUtils;->getBMMEventsFile()Ljava/io/File;

    move-result-object v4

    .line 119
    .local v4, "bmmEvents":Ljava/io/File;
    invoke-virtual {v4}, Ljava/io/File;->length()J

    move-result-wide v5

    const-wide/16 v7, 0x0

    cmp-long v5, v5, v7

    if-nez v5, :cond_39

    .line 122
    invoke-virtual {p0}, Lcom/android/server/backup/utils/BackupManagerMonitorDumpsysUtils;->recordSetUpTimestamp()V

    .line 125
    :cond_39
    invoke-virtual {p0, v4}, Lcom/android/server/backup/utils/BackupManagerMonitorDumpsysUtils;->isFileLargerThanSizeLimit(Ljava/io/File;)Z

    move-result v5

    if-eqz v5, :cond_40

    .line 127
    return-void

    .line 130
    :cond_40
    :try_start_40
    new-instance v5, Ljava/io/FileOutputStream;

    const/4 v6, 0x1

    invoke-direct {v5, v4, v6}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V
    :try_end_46
    .catch Ljava/io/IOException; {:try_start_40 .. :try_end_46} :catch_64

    .line 131
    .local v5, "out":Ljava/io/FileOutputStream;
    :try_start_46
    new-instance v6, Lcom/android/internal/util/FastPrintWriter;

    invoke-direct {v6, v5}, Lcom/android/internal/util/FastPrintWriter;-><init>(Ljava/io/OutputStream;)V
    :try_end_4b
    .catchall {:try_start_46 .. :try_end_4b} :catchall_66

    .line 133
    .local v6, "pw":Ljava/io/PrintWriter;
    :try_start_4b
    invoke-virtual {p1, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v2

    .line 134
    .local v2, "eventCategory":I
    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v1

    .line 136
    .local v1, "eventId":I
    const/16 v7, 0x34

    if-ne v1, v7, :cond_6a

    .line 137
    invoke-direct {p0, p1}, Lcom/android/server/backup/utils/BackupManagerMonitorDumpsysUtils;->hasAgentLogging(Landroid/os/Bundle;)Z

    move-result v7
    :try_end_5b
    .catchall {:try_start_4b .. :try_end_5b} :catchall_68

    if-nez v7, :cond_6a

    .line 151
    :try_start_5d
    invoke-virtual {v6}, Ljava/io/PrintWriter;->close()V
    :try_end_60
    .catchall {:try_start_5d .. :try_end_60} :catchall_66

    :try_start_60
    invoke-virtual {v5}, Ljava/io/FileOutputStream;->close()V
    :try_end_63
    .catch Ljava/io/IOException; {:try_start_60 .. :try_end_63} :catch_64

    .line 139
    return-void

    .line 151
    .end local v1    # "eventId":I
    .end local v2    # "eventCategory":I
    .end local v5    # "out":Ljava/io/FileOutputStream;
    .end local v6    # "pw":Ljava/io/PrintWriter;
    :catch_64
    move-exception v0

    goto :goto_cb

    .line 130
    .restart local v5    # "out":Ljava/io/FileOutputStream;
    :catchall_66
    move-exception v0

    goto :goto_c2

    .restart local v6    # "pw":Ljava/io/PrintWriter;
    :catchall_68
    move-exception v0

    goto :goto_b9

    .line 142
    .restart local v1    # "eventId":I
    .restart local v2    # "eventCategory":I
    :cond_6a
    :try_start_6a
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "["

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0}, Lcom/android/server/backup/utils/BackupManagerMonitorDumpsysUtils;->timestamp()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, "] - "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0, v1}, Lcom/android/server/backup/utils/BackupManagerMonitorDumpsysUtils;->getId(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 144
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_ac

    .line 145
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "\tPackage: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 146
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 145
    invoke-virtual {v6, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 149
    :cond_ac
    invoke-direct {p0, p1, v6}, Lcom/android/server/backup/utils/BackupManagerMonitorDumpsysUtils;->addAgentLogsIfAvailable(Landroid/os/Bundle;Ljava/io/PrintWriter;)V

    .line 150
    invoke-direct {p0, p1, v6}, Lcom/android/server/backup/utils/BackupManagerMonitorDumpsysUtils;->addExtrasIfAvailable(Landroid/os/Bundle;Ljava/io/PrintWriter;)V
    :try_end_b2
    .catchall {:try_start_6a .. :try_end_b2} :catchall_68

    .line 151
    .end local v1    # "eventId":I
    .end local v2    # "eventCategory":I
    :try_start_b2
    invoke-virtual {v6}, Ljava/io/PrintWriter;->close()V
    :try_end_b5
    .catchall {:try_start_b2 .. :try_end_b5} :catchall_66

    .end local v6    # "pw":Ljava/io/PrintWriter;
    :try_start_b5
    invoke-virtual {v5}, Ljava/io/FileOutputStream;->close()V
    :try_end_b8
    .catch Ljava/io/IOException; {:try_start_b5 .. :try_end_b8} :catch_64

    .line 153
    .end local v5    # "out":Ljava/io/FileOutputStream;
    goto :goto_e0

    .line 130
    .restart local v5    # "out":Ljava/io/FileOutputStream;
    .restart local v6    # "pw":Ljava/io/PrintWriter;
    :goto_b9
    :try_start_b9
    invoke-virtual {v6}, Ljava/io/PrintWriter;->close()V
    :try_end_bc
    .catchall {:try_start_b9 .. :try_end_bc} :catchall_bd

    goto :goto_c1

    :catchall_bd
    move-exception v1

    :try_start_be
    invoke-virtual {v0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v4    # "bmmEvents":Ljava/io/File;
    .end local v5    # "out":Ljava/io/FileOutputStream;
    .end local p0    # "this":Lcom/android/server/backup/utils/BackupManagerMonitorDumpsysUtils;
    .end local p1    # "eventBundle":Landroid/os/Bundle;
    :goto_c1
    throw v0
    :try_end_c2
    .catchall {:try_start_be .. :try_end_c2} :catchall_66

    .end local v6    # "pw":Ljava/io/PrintWriter;
    .restart local v4    # "bmmEvents":Ljava/io/File;
    .restart local v5    # "out":Ljava/io/FileOutputStream;
    .restart local p0    # "this":Lcom/android/server/backup/utils/BackupManagerMonitorDumpsysUtils;
    .restart local p1    # "eventBundle":Landroid/os/Bundle;
    :goto_c2
    :try_start_c2
    invoke-virtual {v5}, Ljava/io/FileOutputStream;->close()V
    :try_end_c5
    .catchall {:try_start_c2 .. :try_end_c5} :catchall_c6

    goto :goto_ca

    :catchall_c6
    move-exception v1

    :try_start_c7
    invoke-virtual {v0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v4    # "bmmEvents":Ljava/io/File;
    .end local p0    # "this":Lcom/android/server/backup/utils/BackupManagerMonitorDumpsysUtils;
    .end local p1    # "eventBundle":Landroid/os/Bundle;
    :goto_ca
    throw v0
    :try_end_cb
    .catch Ljava/io/IOException; {:try_start_c7 .. :try_end_cb} :catch_64

    .line 151
    .end local v5    # "out":Ljava/io/FileOutputStream;
    .restart local v4    # "bmmEvents":Ljava/io/File;
    .restart local p0    # "this":Lcom/android/server/backup/utils/BackupManagerMonitorDumpsysUtils;
    .restart local p1    # "eventBundle":Landroid/os/Bundle;
    :goto_cb
    nop

    .line 152
    .local v0, "e":Ljava/io/IOException;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "IO Exception when writing BMM events to file: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 155
    .end local v0    # "e":Ljava/io/IOException;
    :goto_e0
    return-void

    .line 114
    .end local v4    # "bmmEvents":Ljava/io/File;
    :cond_e1
    :goto_e1
    const-string v0, "Event id and category are not optional fields."

    invoke-static {v3, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 115
    return-void
.end method

.method recordSetUpTimestamp()V
    .registers 6
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 411
    invoke-virtual {p0}, Lcom/android/server/backup/utils/BackupManagerMonitorDumpsysUtils;->getSetUpDateFile()Ljava/io/File;

    move-result-object v0

    .line 413
    .local v0, "setupDateFile":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-nez v1, :cond_59

    .line 414
    :try_start_e
    new-instance v1, Ljava/io/FileOutputStream;

    const/4 v2, 0x1

    invoke-direct {v1, v0, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V
    :try_end_14
    .catch Ljava/io/IOException; {:try_start_e .. :try_end_14} :catch_27

    .line 415
    .local v1, "out":Ljava/io/FileOutputStream;
    :try_start_14
    new-instance v2, Lcom/android/internal/util/FastPrintWriter;

    invoke-direct {v2, v1}, Lcom/android/internal/util/FastPrintWriter;-><init>(Ljava/io/OutputStream;)V
    :try_end_19
    .catchall {:try_start_14 .. :try_end_19} :catchall_29

    .line 416
    .local v2, "pw":Ljava/io/PrintWriter;
    :try_start_19
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    .line 417
    .local v3, "currentDate":J
    invoke-virtual {v2, v3, v4}, Ljava/io/PrintWriter;->println(J)V
    :try_end_20
    .catchall {:try_start_19 .. :try_end_20} :catchall_2b

    .line 418
    .end local v3    # "currentDate":J
    :try_start_20
    invoke-virtual {v2}, Ljava/io/PrintWriter;->close()V
    :try_end_23
    .catchall {:try_start_20 .. :try_end_23} :catchall_29

    .end local v2    # "pw":Ljava/io/PrintWriter;
    :try_start_23
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_26
    .catch Ljava/io/IOException; {:try_start_23 .. :try_end_26} :catch_27

    .line 421
    .end local v1    # "out":Ljava/io/FileOutputStream;
    goto :goto_59

    .line 418
    :catch_27
    move-exception v1

    goto :goto_3e

    .line 414
    .restart local v1    # "out":Ljava/io/FileOutputStream;
    :catchall_29
    move-exception v2

    goto :goto_35

    .restart local v2    # "pw":Ljava/io/PrintWriter;
    :catchall_2b
    move-exception v3

    :try_start_2c
    invoke-virtual {v2}, Ljava/io/PrintWriter;->close()V
    :try_end_2f
    .catchall {:try_start_2c .. :try_end_2f} :catchall_30

    goto :goto_34

    :catchall_30
    move-exception v4

    :try_start_31
    invoke-virtual {v3, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v0    # "setupDateFile":Ljava/io/File;
    .end local v1    # "out":Ljava/io/FileOutputStream;
    .end local p0    # "this":Lcom/android/server/backup/utils/BackupManagerMonitorDumpsysUtils;
    :goto_34
    throw v3
    :try_end_35
    .catchall {:try_start_31 .. :try_end_35} :catchall_29

    .end local v2    # "pw":Ljava/io/PrintWriter;
    .restart local v0    # "setupDateFile":Ljava/io/File;
    .restart local v1    # "out":Ljava/io/FileOutputStream;
    .restart local p0    # "this":Lcom/android/server/backup/utils/BackupManagerMonitorDumpsysUtils;
    :goto_35
    :try_start_35
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_38
    .catchall {:try_start_35 .. :try_end_38} :catchall_39

    goto :goto_3d

    :catchall_39
    move-exception v3

    :try_start_3a
    invoke-virtual {v2, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v0    # "setupDateFile":Ljava/io/File;
    .end local p0    # "this":Lcom/android/server/backup/utils/BackupManagerMonitorDumpsysUtils;
    :goto_3d
    throw v2
    :try_end_3e
    .catch Ljava/io/IOException; {:try_start_3a .. :try_end_3e} :catch_27

    .line 418
    .end local v1    # "out":Ljava/io/FileOutputStream;
    .restart local v0    # "setupDateFile":Ljava/io/File;
    .restart local p0    # "this":Lcom/android/server/backup/utils/BackupManagerMonitorDumpsysUtils;
    :goto_3e
    nop

    .line 419
    .local v1, "e":Ljava/io/IOException;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "An error occurred while recording the setup date: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 420
    invoke-virtual {v1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 419
    const-string v3, "BackupManagerMonitorDumpsysUtils"

    invoke-static {v3, v2}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 424
    .end local v1    # "e":Ljava/io/IOException;
    :cond_59
    :goto_59
    return-void
.end method
