.class public final Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$VmDataUnlocker;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# instance fields
.field public mConsecutiveVmDataUnlockDoeErrorsLocked:I

.field public mIsUserUnlocked:Z

.field public mIsVmAvailable:Z

.field public synthetic this$0:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;


# virtual methods
.method public final tryVmDataUnlock()V
    .registers 6

    .line 1
    iget-boolean v0, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$VmDataUnlocker;->mIsVmAvailable:Z

    .line 2
    .line 3
    const-string v1, "IsolatedStorageServiceM"

    .line 4
    .line 5
    if-eqz v0, :cond_55

    .line 6
    .line 7
    iget-boolean v0, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$VmDataUnlocker;->mIsUserUnlocked:Z

    .line 8
    .line 9
    if-nez v0, :cond_b

    .line 10
    .line 11
    goto :goto_55

    .line 12
    :cond_b
    const-string v0, "signaling VM to unlock"

    .line 13
    .line 14
    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 15
    .line 16
    .line 17
    const/4 v0, 0x0

    .line 18
    :try_start_11
    iget-object v2, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$VmDataUnlocker;->this$0:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 19
    .line 20
    iget-object v2, v2, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->mVmIsolatedStorageServiceLocked:Lcom/android/isolated_storage_service/IIsolatedStorageService;

    .line 21
    .line 22
    check-cast v2, Lcom/android/isolated_storage_service/IIsolatedStorageService$Stub$Proxy;

    .line 23
    .line 24
    invoke-virtual {v2}, Lcom/android/isolated_storage_service/IIsolatedStorageService$Stub$Proxy;->onUserUnlocking()V

    .line 25
    .line 26
    .line 27
    iput v0, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$VmDataUnlocker;->mConsecutiveVmDataUnlockDoeErrorsLocked:I

    .line 28
    .line 29
    const-string v2, "VM unlocked"

    .line 30
    .line 31
    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_21
    .catch Landroid/os/DeadObjectException; {:try_start_11 .. :try_end_21} :catch_24
    .catch Landroid/os/RemoteException; {:try_start_11 .. :try_end_21} :catch_22

    .line 32
    .line 33
    .line 34
    return-void

    .line 35
    :catch_22
    move-exception v2

    .line 36
    goto :goto_26

    .line 37
    :catch_24
    move-exception v2

    .line 38
    goto :goto_2e

    .line 39
    :goto_26
    const-string v3, "failed to signal VM to unlock"

    .line 40
    .line 41
    invoke-static {v1, v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 42
    .line 43
    .line 44
    iput v0, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$VmDataUnlocker;->mConsecutiveVmDataUnlockDoeErrorsLocked:I

    .line 45
    .line 46
    throw v2

    .line 47
    :goto_2e
    iget v3, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$VmDataUnlocker;->mConsecutiveVmDataUnlockDoeErrorsLocked:I

    .line 48
    .line 49
    add-int/lit8 v3, v3, 0x1

    .line 50
    .line 51
    iput v3, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$VmDataUnlocker;->mConsecutiveVmDataUnlockDoeErrorsLocked:I

    .line 52
    .line 53
    const/4 v4, 0x4

    .line 54
    if-lt v3, v4, :cond_54

    .line 55
    .line 56
    sget-boolean v3, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->IS_DEBUG_BUILD:Z

    .line 57
    .line 58
    if-nez v3, :cond_4f

    .line 59
    .line 60
    iget-object v3, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$VmDataUnlocker;->this$0:Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 61
    .line 62
    iget-object v3, v3, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;->mIsolatedStorageService:Lcom/android/server/appsearch/isolated_storage_service/IIsolatedStorageService;

    .line 63
    .line 64
    check-cast v3, Lcom/android/server/appsearch/isolated_storage_service/IIsolatedStorageService$Stub$Proxy;

    .line 65
    .line 66
    invoke-virtual {v3}, Lcom/android/server/appsearch/isolated_storage_service/IIsolatedStorageService$Stub$Proxy;->deleteVm()Z

    .line 67
    .line 68
    .line 69
    move-result v3

    .line 70
    if-eqz v3, :cond_54

    .line 71
    .line 72
    iput v0, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$VmDataUnlocker;->mConsecutiveVmDataUnlockDoeErrorsLocked:I

    .line 73
    .line 74
    const-string p0, "Deleted the VM due to consecutive DOE errors when trying to unlock vm data"

    .line 75
    .line 76
    invoke-static {v1, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 77
    .line 78
    .line 79
    goto :goto_54

    .line 80
    :cond_4f
    const-string p0, "Saw at least 4 consecutive DOE errors when trying to unlock vm data"

    .line 81
    .line 82
    invoke-static {v1, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 83
    .line 84
    .line 85
    :cond_54
    :goto_54
    throw v2

    .line 86
    :cond_55
    :goto_55
    new-instance v0, Ljava/lang/StringBuilder;

    .line 87
    .line 88
    const-string v2, "not ready to unlock isVmAvailable="

    .line 89
    .line 90
    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 91
    .line 92
    .line 93
    iget-boolean v2, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$VmDataUnlocker;->mIsVmAvailable:Z

    .line 94
    .line 95
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 96
    .line 97
    .line 98
    const-string v2, " isUserUnlocked="

    .line 99
    .line 100
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 101
    .line 102
    .line 103
    iget-boolean p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager$VmDataUnlocker;->mIsUserUnlocked:Z

    .line 104
    .line 105
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 106
    .line 107
    .line 108
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 109
    .line 110
    .line 111
    move-result-object p0

    .line 112
    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 113
    .line 114
    .line 115
    return-void
.end method
