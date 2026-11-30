.class public final synthetic Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda69;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public synthetic f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

.field public synthetic f$1:Landroid/health/connect/aidl/IDataStagingFinishedCallback;

.field public synthetic f$2:Ljava/util/Map;

.field public synthetic f$3:Ljava/util/Map;

.field public synthetic f$4:Landroid/os/UserHandle;


# virtual methods
.method public final run()V
    .registers 11

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda69;->f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

    .line 2
    .line 3
    iget-object v1, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda69;->f$1:Landroid/health/connect/aidl/IDataStagingFinishedCallback;

    .line 4
    .line 5
    iget-object v2, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda69;->f$2:Ljava/util/Map;

    .line 6
    .line 7
    iget-object v3, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda69;->f$3:Ljava/util/Map;

    .line 8
    .line 9
    iget-object p0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda69;->f$4:Landroid/os/UserHandle;

    .line 10
    .line 11
    iget-object v4, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mBackupRestore:Lcom/android/server/healthconnect/backuprestore/BackupRestore;

    .line 12
    .line 13
    const-string v5, "HealthConnectBackupRestore"

    .line 14
    .line 15
    const-string v6, "Staging is already done. Cur state "

    .line 16
    .line 17
    iget-object v7, v4, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->mStatesLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 18
    .line 19
    invoke-virtual {v7}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;

    .line 20
    .line 21
    .line 22
    move-result-object v7

    .line 23
    invoke-virtual {v7}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;->lock()V

    .line 24
    .line 25
    .line 26
    :try_start_19
    const-string v7, "Prepping for staging."

    .line 27
    .line 28
    invoke-static {v5, v7}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 29
    .line 30
    .line 31
    const/4 v7, 0x4

    .line 32
    const/4 v8, 0x0

    .line 33
    invoke-virtual {v4, v7, v8}, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->setDataDownloadState(IZ)V

    .line 34
    .line 35
    .line 36
    invoke-virtual {v4}, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->getInternalRestoreState()I

    .line 37
    .line 38
    .line 39
    move-result v7

    .line 40
    const/4 v9, 0x2

    .line 41
    if-lt v7, v9, :cond_5a

    .line 42
    .line 43
    const/4 p0, 0x3

    .line 44
    if-lt v7, p0, :cond_3f

    .line 45
    .line 46
    new-instance p0, Ljava/lang/StringBuilder;

    .line 47
    .line 48
    invoke-direct {p0, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 49
    .line 50
    .line 51
    invoke-virtual {p0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 52
    .line 53
    .line 54
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 55
    .line 56
    .line 57
    move-result-object p0

    .line 58
    invoke-static {v5, p0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 59
    .line 60
    .line 61
    goto :goto_44

    .line 62
    :catchall_3d
    move-exception p0

    .line 63
    goto :goto_6f

    .line 64
    :cond_3f
    const-string p0, "Already in the process of staging."

    .line 65
    .line 66
    invoke-static {v5, p0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_44
    .catchall {:try_start_19 .. :try_end_44} :catchall_3d

    .line 67
    .line 68
    .line 69
    :goto_44
    iget-object p0, v4, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->mStatesLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 70
    .line 71
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;

    .line 72
    .line 73
    .line 74
    move-result-object p0

    .line 75
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;->unlock()V

    .line 76
    .line 77
    .line 78
    :try_start_4d
    invoke-interface {v1}, Landroid/health/connect/aidl/IDataStagingFinishedCallback;->onResult()V
    :try_end_50
    .catch Landroid/os/RemoteException; {:try_start_4d .. :try_end_50} :catch_51

    .line 79
    .line 80
    .line 81
    return-void

    .line 82
    :catch_51
    move-exception p0

    .line 83
    const-string v0, "HealthConnectService"

    .line 84
    .line 85
    const-string v1, "Restore response could not be sent to the caller."

    .line 86
    .line 87
    invoke-static {v0, v1, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 88
    .line 89
    .line 90
    return-void

    .line 91
    :cond_5a
    const/4 v5, 0x1

    .line 92
    :try_start_5b
    iput-boolean v5, v4, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->mActivelyStagingRemoteData:Z

    .line 93
    .line 94
    invoke-virtual {v4, v9, v8}, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->setInternalRestoreState(IZ)V
    :try_end_60
    .catchall {:try_start_5b .. :try_end_60} :catchall_3d

    .line 95
    .line 96
    .line 97
    iget-object v4, v4, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->mStatesLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 98
    .line 99
    invoke-virtual {v4}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;

    .line 100
    .line 101
    .line 102
    move-result-object v4

    .line 103
    invoke-virtual {v4}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;->unlock()V

    .line 104
    .line 105
    .line 106
    iget-object v0, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mBackupRestore:Lcom/android/server/healthconnect/backuprestore/BackupRestore;

    .line 107
    .line 108
    invoke-virtual {v0, v2, v3, p0, v1}, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->stageAllHealthConnectRemoteData(Ljava/util/Map;Ljava/util/Map;Landroid/os/UserHandle;Landroid/health/connect/aidl/IDataStagingFinishedCallback;)V

    .line 109
    .line 110
    .line 111
    return-void

    .line 112
    :goto_6f
    iget-object v0, v4, Lcom/android/server/healthconnect/backuprestore/BackupRestore;->mStatesLock:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 113
    .line 114
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;

    .line 115
    .line 116
    .line 117
    move-result-object v0

    .line 118
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock$WriteLock;->unlock()V

    .line 119
    .line 120
    .line 121
    throw p0
.end method
