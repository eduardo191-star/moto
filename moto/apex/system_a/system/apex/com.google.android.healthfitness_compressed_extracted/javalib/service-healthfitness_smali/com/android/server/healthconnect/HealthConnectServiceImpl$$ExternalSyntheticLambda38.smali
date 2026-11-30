.class public final synthetic Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda38;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Lcom/android/server/healthconnect/HealthConnectServiceImpl$Task;


# instance fields
.field public synthetic f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

.field public synthetic f$1:Landroid/os/UserHandle;

.field public synthetic f$2:I

.field public synthetic f$3:I

.field public synthetic f$4:Ljava/lang/String;

.field public synthetic f$5:Z

.field public synthetic f$6:Landroid/health/connect/aidl/IEmptyResponseCallback;


# virtual methods
.method public final execute()V
    .registers 9

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda38;->f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

    .line 2
    .line 3
    iget-object v1, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda38;->f$1:Landroid/os/UserHandle;

    .line 4
    .line 5
    iget v2, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda38;->f$2:I

    .line 6
    .line 7
    iget v3, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda38;->f$3:I

    .line 8
    .line 9
    iget-object v4, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda38;->f$4:Ljava/lang/String;

    .line 10
    .line 11
    iget-boolean v5, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda38;->f$5:Z

    .line 12
    .line 13
    iget-object p0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda38;->f$6:Landroid/health/connect/aidl/IEmptyResponseCallback;

    .line 14
    .line 15
    invoke-virtual {v0, v1}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->enforceIsForegroundUser(Landroid/os/UserHandle;)V

    .line 16
    .line 17
    .line 18
    iget-object v1, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mContext:Landroid/content/Context;

    .line 19
    .line 20
    const-string v6, "android.permission.MANAGE_HEALTH_DATA"

    .line 21
    .line 22
    const/4 v7, 0x0

    .line 23
    invoke-virtual {v1, v6, v2, v3, v7}, Landroid/content/Context;->enforcePermission(Ljava/lang/String;IILjava/lang/String;)V

    .line 24
    .line 25
    .line 26
    iget-object v1, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mPreferenceHelper:Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;

    .line 27
    .line 28
    invoke-static {v5}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    .line 29
    .line 30
    .line 31
    move-result-object v2

    .line 32
    invoke-virtual {v1, v4, v2}, Lcom/android/server/healthconnect/common/preferences/PreferenceHelper;->insertOrReplacePreference(Ljava/lang/String;Ljava/lang/String;)V

    .line 33
    .line 34
    .line 35
    iget-object v0, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->mTrackerManager:Lcom/android/server/healthconnect/device/tracker/TrackerManagerImpl;

    .line 36
    .line 37
    invoke-virtual {v0}, Lcom/android/server/healthconnect/device/tracker/TrackerManagerImpl;->initializeOrRefresh()V

    .line 38
    .line 39
    .line 40
    invoke-interface {p0}, Landroid/health/connect/aidl/IEmptyResponseCallback;->onResult()V

    .line 41
    .line 42
    .line 43
    return-void
.end method
