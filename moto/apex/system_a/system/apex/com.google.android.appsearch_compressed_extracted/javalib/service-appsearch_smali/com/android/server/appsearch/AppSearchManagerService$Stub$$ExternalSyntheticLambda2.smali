.class public final synthetic Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic $r8$classId:I

.field public synthetic f$0:Lcom/android/server/appsearch/AppSearchManagerService$Stub;

.field public synthetic f$1:Landroid/os/UserHandle;

.field public synthetic f$2:Ljava/lang/String;

.field public synthetic f$3:Ljava/lang/Object;

.field public synthetic f$4:Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

.field public synthetic f$5:Landroid/app/appsearch/aidl/IAppSearchResultCallback;

.field public synthetic f$6:J

.field public synthetic f$7:J

.field public synthetic f$8:I

.field public synthetic f$9:J


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    .line 1
    iput p1, p0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda2;->$r8$classId:I

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final run()V
    .registers 29

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    iget v1, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda2;->$r8$classId:I

    .line 4
    .line 5
    packed-switch v1, :pswitch_data_4e

    .line 6
    .line 7
    .line 8
    iget-object v2, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda2;->f$0:Lcom/android/server/appsearch/AppSearchManagerService$Stub;

    .line 9
    .line 10
    iget-object v3, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda2;->f$1:Landroid/os/UserHandle;

    .line 11
    .line 12
    iget-object v1, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda2;->f$3:Ljava/lang/Object;

    .line 13
    .line 14
    move-object v4, v1

    .line 15
    check-cast v4, Landroid/app/appsearch/aidl/ReportUsageAidlRequest;

    .line 16
    .line 17
    iget-object v5, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda2;->f$2:Ljava/lang/String;

    .line 18
    .line 19
    iget-object v6, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda2;->f$4:Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 20
    .line 21
    iget-object v7, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda2;->f$5:Landroid/app/appsearch/aidl/IAppSearchResultCallback;

    .line 22
    .line 23
    iget-wide v8, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda2;->f$6:J

    .line 24
    .line 25
    iget-wide v10, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda2;->f$7:J

    .line 26
    .line 27
    iget v12, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda2;->f$8:I

    .line 28
    .line 29
    iget-wide v13, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda2;->f$9:J

    .line 30
    .line 31
    invoke-virtual/range {v2 .. v14}, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->lambda$reportUsage$17(Landroid/os/UserHandle;Landroid/app/appsearch/aidl/ReportUsageAidlRequest;Ljava/lang/String;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;Landroid/app/appsearch/aidl/IAppSearchResultCallback;JJIJ)V

    .line 32
    .line 33
    .line 34
    return-void

    .line 35
    :pswitch_22
    iget-object v15, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda2;->f$0:Lcom/android/server/appsearch/AppSearchManagerService$Stub;

    .line 36
    .line 37
    iget-object v1, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda2;->f$1:Landroid/os/UserHandle;

    .line 38
    .line 39
    iget-object v2, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda2;->f$2:Ljava/lang/String;

    .line 40
    .line 41
    iget-object v3, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda2;->f$3:Ljava/lang/Object;

    .line 42
    .line 43
    move-object/from16 v18, v3

    .line 44
    .line 45
    check-cast v18, Landroid/app/appsearch/aidl/GetSchemaAidlRequest;

    .line 46
    .line 47
    iget-object v3, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda2;->f$4:Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 48
    .line 49
    iget-object v4, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda2;->f$5:Landroid/app/appsearch/aidl/IAppSearchResultCallback;

    .line 50
    .line 51
    iget-wide v5, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda2;->f$6:J

    .line 52
    .line 53
    iget-wide v7, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda2;->f$7:J

    .line 54
    .line 55
    iget v9, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda2;->f$8:I

    .line 56
    .line 57
    iget-wide v10, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda2;->f$9:J

    .line 58
    .line 59
    move-object/from16 v16, v1

    .line 60
    .line 61
    move-object/from16 v17, v2

    .line 62
    .line 63
    move-object/from16 v19, v3

    .line 64
    .line 65
    move-object/from16 v20, v4

    .line 66
    .line 67
    move-wide/from16 v21, v5

    .line 68
    .line 69
    move-wide/from16 v23, v7

    .line 70
    .line 71
    move/from16 v25, v9

    .line 72
    .line 73
    move-wide/from16 v26, v10

    .line 74
    .line 75
    invoke-virtual/range {v15 .. v27}, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->lambda$getSchema$1(Landroid/os/UserHandle;Ljava/lang/String;Landroid/app/appsearch/aidl/GetSchemaAidlRequest;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;Landroid/app/appsearch/aidl/IAppSearchResultCallback;JJIJ)V

    .line 76
    .line 77
    .line 78
    return-void

    .line 79
    :pswitch_data_4e
    .packed-switch 0x0
        :pswitch_22
    .end packed-switch
.end method
