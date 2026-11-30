.class public final synthetic Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda6;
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

.field public synthetic f$5:Landroid/health/connect/aidl/AggregateDataRequestParcel;

.field public synthetic f$6:Z

.field public synthetic f$7:I

.field public synthetic f$8:Landroid/health/connect/aidl/IAggregateRecordsResponseCallback;


# virtual methods
.method public final execute()V
    .registers 10

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda6;->f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

    .line 2
    .line 3
    iget-object v1, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda6;->f$1:Landroid/os/UserHandle;

    .line 4
    .line 5
    iget v2, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda6;->f$2:I

    .line 6
    .line 7
    iget-object v3, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda6;->f$3:Landroid/content/AttributionSource;

    .line 8
    .line 9
    iget-object v4, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda6;->f$4:Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;

    .line 10
    .line 11
    iget-object v5, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda6;->f$5:Landroid/health/connect/aidl/AggregateDataRequestParcel;

    .line 12
    .line 13
    iget-boolean v6, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda6;->f$6:Z

    .line 14
    .line 15
    iget v7, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda6;->f$7:I

    .line 16
    .line 17
    iget-object v8, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda6;->f$8:Landroid/health/connect/aidl/IAggregateRecordsResponseCallback;

    .line 18
    .line 19
    invoke-virtual/range {v0 .. v8}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->lambda$aggregateRecords$1(Landroid/os/UserHandle;ILandroid/content/AttributionSource;Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;Landroid/health/connect/aidl/AggregateDataRequestParcel;ZILandroid/health/connect/aidl/IAggregateRecordsResponseCallback;)V

    .line 20
    .line 21
    .line 22
    return-void
.end method
