.class public final synthetic Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda81;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public synthetic f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

.field public synthetic f$1:Landroid/os/UserHandle;

.field public synthetic f$2:I

.field public synthetic f$3:I

.field public synthetic f$4:Landroid/health/connect/aidl/IGetHealthConnectMigrationUiStateCallback;


# virtual methods
.method public final run()V
    .registers 5

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda81;->f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

    .line 2
    .line 3
    iget-object v1, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda81;->f$1:Landroid/os/UserHandle;

    .line 4
    .line 5
    iget v2, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda81;->f$2:I

    .line 6
    .line 7
    iget v3, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda81;->f$3:I

    .line 8
    .line 9
    iget-object p0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda81;->f$4:Landroid/health/connect/aidl/IGetHealthConnectMigrationUiStateCallback;

    .line 10
    .line 11
    invoke-virtual {v0, v1, v2, v3, p0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->lambda$getHealthConnectMigrationUiState$31(Landroid/os/UserHandle;IILandroid/health/connect/aidl/IGetHealthConnectMigrationUiStateCallback;)V

    .line 12
    .line 13
    .line 14
    return-void
.end method
