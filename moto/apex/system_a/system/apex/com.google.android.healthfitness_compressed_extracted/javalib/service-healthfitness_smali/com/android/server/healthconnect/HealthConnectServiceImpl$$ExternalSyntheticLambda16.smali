.class public final synthetic Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda16;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Lcom/android/server/healthconnect/HealthConnectServiceImpl$Task;


# instance fields
.field public synthetic f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

.field public synthetic f$1:Landroid/os/UserHandle;

.field public synthetic f$2:I

.field public synthetic f$3:Landroid/content/AttributionSource;

.field public synthetic f$4:Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;

.field public synthetic f$5:Landroid/health/connect/changelog/ChangeLogTokenRequest;

.field public synthetic f$6:Landroid/health/connect/aidl/IGetChangeLogTokenCallback;


# virtual methods
.method public final execute()V
    .registers 8

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda16;->f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

    .line 2
    .line 3
    iget-object v1, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda16;->f$1:Landroid/os/UserHandle;

    .line 4
    .line 5
    iget v2, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda16;->f$2:I

    .line 6
    .line 7
    iget-object v3, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda16;->f$3:Landroid/content/AttributionSource;

    .line 8
    .line 9
    iget-object v4, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda16;->f$4:Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;

    .line 10
    .line 11
    iget-object v5, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda16;->f$5:Landroid/health/connect/changelog/ChangeLogTokenRequest;

    .line 12
    .line 13
    iget-object v6, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda16;->f$6:Landroid/health/connect/aidl/IGetChangeLogTokenCallback;

    .line 14
    .line 15
    invoke-virtual/range {v0 .. v6}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->lambda$getChangeLogToken$7(Landroid/os/UserHandle;ILandroid/content/AttributionSource;Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;Landroid/health/connect/changelog/ChangeLogTokenRequest;Landroid/health/connect/aidl/IGetChangeLogTokenCallback;)V

    .line 16
    .line 17
    .line 18
    return-void
.end method
