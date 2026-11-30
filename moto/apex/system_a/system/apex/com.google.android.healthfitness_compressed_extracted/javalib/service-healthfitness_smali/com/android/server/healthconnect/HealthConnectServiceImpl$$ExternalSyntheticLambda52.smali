.class public final synthetic Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda52;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Lcom/android/server/healthconnect/HealthConnectServiceImpl$Task;


# instance fields
.field public final synthetic $r8$classId:I

.field public synthetic f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

.field public synthetic f$1:Ljava/util/List;

.field public synthetic f$10:Ljava/lang/Object;

.field public synthetic f$2:Ljava/lang/Object;

.field public synthetic f$3:Landroid/os/UserHandle;

.field public synthetic f$4:I

.field public synthetic f$5:Landroid/content/AttributionSource;

.field public synthetic f$6:Z

.field public synthetic f$7:Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;

.field public synthetic f$8:I

.field public synthetic f$9:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    .line 1
    iput p1, p0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda52;->$r8$classId:I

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
    .registers 25

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    iget v1, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda52;->$r8$classId:I

    .line 4
    .line 5
    packed-switch v1, :pswitch_data_56

    .line 6
    .line 7
    .line 8
    iget-object v2, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda52;->f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

    .line 9
    .line 10
    iget-object v3, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda52;->f$1:Ljava/util/List;

    .line 11
    .line 12
    iget-object v1, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda52;->f$2:Ljava/lang/Object;

    .line 13
    .line 14
    move-object v4, v1

    .line 15
    check-cast v4, Landroid/health/connect/aidl/IReadMedicalResourcesResponseCallback;

    .line 16
    .line 17
    iget-object v1, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda52;->f$10:Ljava/lang/Object;

    .line 18
    .line 19
    move-object v5, v1

    .line 20
    check-cast v5, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;

    .line 21
    .line 22
    iget-object v6, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda52;->f$3:Landroid/os/UserHandle;

    .line 23
    .line 24
    iget v7, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda52;->f$4:I

    .line 25
    .line 26
    iget-object v8, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda52;->f$5:Landroid/content/AttributionSource;

    .line 27
    .line 28
    iget-boolean v9, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda52;->f$6:Z

    .line 29
    .line 30
    iget-object v10, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda52;->f$7:Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;

    .line 31
    .line 32
    iget v11, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda52;->f$8:I

    .line 33
    .line 34
    iget-object v12, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda52;->f$9:Ljava/lang/String;

    .line 35
    .line 36
    invoke-virtual/range {v2 .. v12}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->lambda$readMedicalResourcesByIds$45(Ljava/util/List;Landroid/health/connect/aidl/IReadMedicalResourcesResponseCallback;Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;Landroid/os/UserHandle;ILandroid/content/AttributionSource;ZLcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;ILjava/lang/String;)V

    .line 37
    .line 38
    .line 39
    return-void

    .line 40
    :pswitch_27
    iget-object v13, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda52;->f$0:Lcom/android/server/healthconnect/HealthConnectServiceImpl;

    .line 41
    .line 42
    iget-object v14, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda52;->f$1:Ljava/util/List;

    .line 43
    .line 44
    iget-object v1, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda52;->f$2:Ljava/lang/Object;

    .line 45
    .line 46
    move-object v15, v1

    .line 47
    check-cast v15, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;

    .line 48
    .line 49
    iget-object v1, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda52;->f$3:Landroid/os/UserHandle;

    .line 50
    .line 51
    iget v2, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda52;->f$4:I

    .line 52
    .line 53
    iget-object v3, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda52;->f$5:Landroid/content/AttributionSource;

    .line 54
    .line 55
    iget-boolean v4, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda52;->f$6:Z

    .line 56
    .line 57
    iget-object v5, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda52;->f$7:Lcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;

    .line 58
    .line 59
    iget v6, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda52;->f$8:I

    .line 60
    .line 61
    iget-object v7, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda52;->f$9:Ljava/lang/String;

    .line 62
    .line 63
    iget-object v0, v0, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda52;->f$10:Ljava/lang/Object;

    .line 64
    .line 65
    move-object/from16 v23, v0

    .line 66
    .line 67
    check-cast v23, Landroid/health/connect/aidl/IMedicalDataSourcesResponseCallback;

    .line 68
    .line 69
    move-object/from16 v16, v1

    .line 70
    .line 71
    move/from16 v17, v2

    .line 72
    .line 73
    move-object/from16 v18, v3

    .line 74
    .line 75
    move/from16 v19, v4

    .line 76
    .line 77
    move-object/from16 v20, v5

    .line 78
    .line 79
    move/from16 v21, v6

    .line 80
    .line 81
    move-object/from16 v22, v7

    .line 82
    .line 83
    invoke-virtual/range {v13 .. v23}, Lcom/android/server/healthconnect/HealthConnectServiceImpl;->lambda$getMedicalDataSourcesByIds$41(Ljava/util/List;Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticLambda1;Landroid/os/UserHandle;ILandroid/content/AttributionSource;ZLcom/android/server/healthconnect/common/logging/HealthConnectServiceLogger$Builder;ILjava/lang/String;Landroid/health/connect/aidl/IMedicalDataSourcesResponseCallback;)V

    .line 84
    .line 85
    .line 86
    return-void

    .line 87
    :pswitch_data_56
    .packed-switch 0x0
        :pswitch_27
    .end packed-switch
.end method
