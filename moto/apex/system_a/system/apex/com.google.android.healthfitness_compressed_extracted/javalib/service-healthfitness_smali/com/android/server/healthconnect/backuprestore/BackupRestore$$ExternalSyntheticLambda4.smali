.class public final synthetic Lcom/android/server/healthconnect/backuprestore/BackupRestore$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public synthetic f$0:Lcom/android/server/healthconnect/backuprestore/BackupRestore;


# virtual methods
.method public final run()V
    .registers 4

    .line 1
    iget-object p0, p0, Lcom/android/server/healthconnect/backuprestore/BackupRestore$$ExternalSyntheticLambda4;->f$0:Lcom/android/server/healthconnect/backuprestore/BackupRestore;

    .line 2
    .line 3
    iget-object v0, p0, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->mPreferenceHelper:Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;

    .line 4
    .line 5
    invoke-virtual {p0}, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->scheduleDownloadStateTimeoutJob()V

    .line 6
    .line 7
    .line 8
    invoke-virtual {p0}, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->scheduleStagingTimeoutJob()V

    .line 9
    .line 10
    .line 11
    invoke-virtual {p0}, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->scheduleMergingTimeoutJob()V

    .line 12
    .line 13
    .line 14
    invoke-virtual {p0}, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->shouldAttemptMerging()Z

    .line 15
    .line 16
    .line 17
    move-result v1

    .line 18
    if-eqz v1, :cond_31

    .line 19
    .line 20
    const-string v1, "HealthConnectBackupRestore"

    .line 21
    .line 22
    const-string v2, "Attempting merging."

    .line 23
    .line 24
    invoke-static {v1, v2}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 25
    .line 26
    .line 27
    const-string v1, "data_merging_key"

    .line 28
    .line 29
    const-string v2, ""

    .line 30
    .line 31
    invoke-virtual {v0, v1, v2}, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->insertOrReplacePreference(Ljava/lang/String;Ljava/lang/String;)V

    .line 32
    .line 33
    .line 34
    const-string v1, "data_merging_cancelled_key"

    .line 35
    .line 36
    invoke-virtual {v0, v1, v2}, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->insertOrReplacePreference(Ljava/lang/String;Ljava/lang/String;)V

    .line 37
    .line 38
    .line 39
    const/4 v0, 0x3

    .line 40
    const/4 v1, 0x1

    .line 41
    invoke-virtual {p0, v0, v1}, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->setInternalRestoreState(IZ)V

    .line 42
    .line 43
    .line 44
    const-wide/32 v0, 0x493e0

    .line 45
    .line 46
    .line 47
    invoke-virtual {p0, v0, v1}, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->scheduleMergingJob(J)V

    .line 48
    .line 49
    .line 50
    :cond_31
    return-void
.end method
