.class public final synthetic Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda74;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Lcom/android/server/healthconnect/HealthConnectServiceImpl$Task;


# instance fields
.field public final synthetic $r8$classId:I

.field public synthetic f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

.field public synthetic f$1:Landroid/os/UserHandle;

.field public synthetic f$2:I

.field public synthetic f$3:I

.field public synthetic f$4:I

.field public synthetic f$5:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    .line 1
    iput p1, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda74;->$r8$classId:I

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final execute()V
    .registers 8

    .line 1
    iget v0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda74;->$r8$classId:I

    .line 2
    .line 3
    packed-switch v0, :pswitch_data_6a

    .line 4
    .line 5
    .line 6
    iget-object v0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda74;->f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

    .line 7
    .line 8
    iget-object v1, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda74;->f$1:Landroid/os/UserHandle;

    .line 9
    .line 10
    iget v2, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda74;->f$2:I

    .line 11
    .line 12
    iget v3, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda74;->f$3:I

    .line 13
    .line 14
    iget-object v4, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda74;->f$5:Ljava/lang/Object;

    .line 15
    .line 16
    check-cast v4, Landroid/health/connect/aidl/ICanRestoreResponseCallback;

    .line 17
    .line 18
    iget p0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda74;->f$4:I

    .line 19
    .line 20
    invoke-static {}, Lcom/android/healthfitness/flags/AconfigFlagHelper;->isCloudBackupRestoreEnabled()Z

    .line 21
    .line 22
    .line 23
    move-result v5

    .line 24
    if-eqz v5, :cond_34

    .line 25
    .line 26
    invoke-virtual {v0, v1}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->enforceIsForegroundUser(Landroid/os/UserHandle;)V

    .line 27
    .line 28
    .line 29
    iget-object v1, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mContext:Landroid/content/Context;

    .line 30
    .line 31
    const-string v5, "android.permission.RESTORE_HEALTH_CONNECT_DATA_AND_SETTINGS"

    .line 32
    .line 33
    const-string v6, "Caller does not have permission to call canRestore."

    .line 34
    .line 35
    invoke-virtual {v1, v5, v2, v3, v6}, Landroid/content/Context;->enforcePermission(Ljava/lang/String;IILjava/lang/String;)V

    .line 36
    .line 37
    .line 38
    iget-object v0, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mCloudRestoreManager:Lcom/android/server/healthconnect/backuprestore/CloudRestoreManager;

    .line 39
    .line 40
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 41
    .line 42
    .line 43
    const/4 v0, 0x4

    .line 44
    if-gt p0, v0, :cond_2f

    .line 45
    .line 46
    const/4 p0, 0x1

    .line 47
    goto :goto_30

    .line 48
    :cond_2f
    const/4 p0, 0x0

    .line 49
    :goto_30
    invoke-interface {v4, p0}, Landroid/health/connect/aidl/ICanRestoreResponseCallback;->onResult(Z)V

    .line 50
    .line 51
    .line 52
    return-void

    .line 53
    :cond_34
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    .line 54
    .line 55
    const-string v0, "canRestore is not supported."

    .line 56
    .line 57
    invoke-direct {p0, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    .line 58
    .line 59
    .line 60
    throw p0

    .line 61
    :pswitch_3c
    iget-object v0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda74;->f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

    .line 62
    .line 63
    iget-object v1, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda74;->f$1:Landroid/os/UserHandle;

    .line 64
    .line 65
    iget v2, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda74;->f$2:I

    .line 66
    .line 67
    iget v3, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda74;->f$3:I

    .line 68
    .line 69
    iget v4, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda74;->f$4:I

    .line 70
    .line 71
    iget-object p0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda74;->f$5:Ljava/lang/Object;

    .line 72
    .line 73
    check-cast p0, Landroid/health/connect/aidl/IEmptyResponseCallback;

    .line 74
    .line 75
    invoke-virtual {v0, v1}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->enforceIsForegroundUser(Landroid/os/UserHandle;)V

    .line 76
    .line 77
    .line 78
    iget-object v1, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mContext:Landroid/content/Context;

    .line 79
    .line 80
    const-string v5, "android.permission.MANAGE_HEALTH_DATA"

    .line 81
    .line 82
    const/4 v6, 0x0

    .line 83
    invoke-virtual {v1, v5, v2, v3, v6}, Landroid/content/Context;->enforcePermission(Ljava/lang/String;IILjava/lang/String;)V

    .line 84
    .line 85
    .line 86
    invoke-virtual {v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->throwExceptionIfDataSyncInProgress()V

    .line 87
    .line 88
    .line 89
    iget-object v0, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mPreferencesManager:Lcom/android/server/healthconnect/common/preferences/PreferencesManager;

    .line 90
    .line 91
    iget-object v0, v0, Lcom/android/server/healthconnect/common/preferences/PreferencesManager;->mPreferenceHelper:Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;

    .line 92
    .line 93
    const-string v1, "auto_delete_duration_records_key"

    .line 94
    .line 95
    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 96
    .line 97
    .line 98
    move-result-object v2

    .line 99
    invoke-virtual {v0, v1, v2}, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->insertOrReplacePreference(Ljava/lang/String;Ljava/lang/String;)V

    .line 100
    .line 101
    .line 102
    invoke-interface {p0}, Landroid/health/connect/aidl/IEmptyResponseCallback;->onResult()V

    .line 103
    .line 104
    .line 105
    return-void

    .line 106
    nop

    .line 107
    :pswitch_data_6a
    .packed-switch 0x0
        :pswitch_3c
    .end packed-switch
.end method
