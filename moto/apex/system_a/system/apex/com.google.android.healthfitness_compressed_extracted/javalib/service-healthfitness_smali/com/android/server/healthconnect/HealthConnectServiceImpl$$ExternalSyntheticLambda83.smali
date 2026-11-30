.class public final synthetic Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda83;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Lcom/android/server/healthconnect/HealthConnectServiceImpl$Task;


# instance fields
.field public synthetic f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

.field public synthetic f$1:Landroid/os/UserHandle;

.field public synthetic f$2:I

.field public synthetic f$3:Landroid/content/AttributionSource;

.field public synthetic f$4:I

.field public synthetic f$5:I

.field public synthetic f$6:Ljava/lang/String;

.field public synthetic f$7:Landroid/health/connect/aidl/IGetPriorityResponseCallback;


# virtual methods
.method public final execute()V
    .registers 9

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda83;->f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

    .line 2
    .line 3
    iget-object v1, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda83;->f$1:Landroid/os/UserHandle;

    .line 4
    .line 5
    iget v2, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda83;->f$2:I

    .line 6
    .line 7
    iget-object v3, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda83;->f$3:Landroid/content/AttributionSource;

    .line 8
    .line 9
    iget v4, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda83;->f$4:I

    .line 10
    .line 11
    iget v5, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda83;->f$5:I

    .line 12
    .line 13
    iget-object v6, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda83;->f$6:Ljava/lang/String;

    .line 14
    .line 15
    iget-object v7, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda83;->f$7:Landroid/health/connect/aidl/IGetPriorityResponseCallback;

    .line 16
    .line 17
    invoke-virtual/range {v0 .. v7}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->lambda$getCurrentPriority$17(Landroid/os/UserHandle;ILandroid/content/AttributionSource;IILjava/lang/String;Landroid/health/connect/aidl/IGetPriorityResponseCallback;)V

    .line 18
    .line 19
    .line 20
    return-void
.end method
