.class public final synthetic Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda14;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic $r8$classId:I

.field public synthetic f$0:Lcom/android/server/appsearch/AppSearchManagerService$Stub;

.field public synthetic f$1:Landroid/os/UserHandle;

.field public synthetic f$10:J

.field public synthetic f$2:Ljava/lang/Object;

.field public synthetic f$3:Z

.field public synthetic f$4:Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

.field public synthetic f$5:Ljava/lang/Object;

.field public synthetic f$6:J

.field public synthetic f$7:Ljava/lang/String;

.field public synthetic f$8:J

.field public synthetic f$9:I


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    .line 1
    iput p1, p0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda14;->$r8$classId:I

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
    .registers 31

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    iget v1, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda14;->$r8$classId:I

    .line 4
    .line 5
    packed-switch v1, :pswitch_data_5c

    .line 6
    .line 7
    .line 8
    iget-object v2, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda14;->f$0:Lcom/android/server/appsearch/AppSearchManagerService$Stub;

    .line 9
    .line 10
    iget-boolean v3, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda14;->f$3:Z

    .line 11
    .line 12
    iget-object v4, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda14;->f$7:Ljava/lang/String;

    .line 13
    .line 14
    iget-object v1, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda14;->f$2:Ljava/lang/Object;

    .line 15
    .line 16
    move-object v5, v1

    .line 17
    check-cast v5, Landroid/app/appsearch/aidl/GetNextPageAidlRequest;

    .line 18
    .line 19
    iget-object v6, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda14;->f$1:Landroid/os/UserHandle;

    .line 20
    .line 21
    iget-object v7, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda14;->f$4:Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 22
    .line 23
    iget-object v1, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda14;->f$5:Ljava/lang/Object;

    .line 24
    .line 25
    move-object v8, v1

    .line 26
    check-cast v8, Landroid/app/appsearch/aidl/IAppSearchResultCallback;

    .line 27
    .line 28
    iget-wide v9, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda14;->f$6:J

    .line 29
    .line 30
    iget-wide v11, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda14;->f$8:J

    .line 31
    .line 32
    iget v13, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda14;->f$9:I

    .line 33
    .line 34
    iget-wide v14, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda14;->f$10:J

    .line 35
    .line 36
    invoke-virtual/range {v2 .. v15}, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->lambda$getNextPage$12(ZLjava/lang/String;Landroid/app/appsearch/aidl/GetNextPageAidlRequest;Landroid/os/UserHandle;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;Landroid/app/appsearch/aidl/IAppSearchResultCallback;JJIJ)V

    .line 37
    .line 38
    .line 39
    return-void

    .line 40
    :pswitch_27
    iget-object v1, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda14;->f$0:Lcom/android/server/appsearch/AppSearchManagerService$Stub;

    .line 41
    .line 42
    iget-object v2, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda14;->f$1:Landroid/os/UserHandle;

    .line 43
    .line 44
    iget-object v3, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda14;->f$2:Ljava/lang/Object;

    .line 45
    .line 46
    move-object/from16 v18, v3

    .line 47
    .line 48
    check-cast v18, Landroid/app/appsearch/aidl/GetDocumentsAidlRequest;

    .line 49
    .line 50
    iget-boolean v3, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda14;->f$3:Z

    .line 51
    .line 52
    iget-object v4, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda14;->f$4:Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 53
    .line 54
    iget-object v5, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda14;->f$5:Ljava/lang/Object;

    .line 55
    .line 56
    move-object/from16 v21, v5

    .line 57
    .line 58
    check-cast v21, Landroid/app/appsearch/aidl/IAppSearchBatchResultCallback;

    .line 59
    .line 60
    iget-wide v5, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda14;->f$6:J

    .line 61
    .line 62
    iget-object v7, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda14;->f$7:Ljava/lang/String;

    .line 63
    .line 64
    iget-wide v8, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda14;->f$8:J

    .line 65
    .line 66
    iget v10, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda14;->f$9:I

    .line 67
    .line 68
    iget-wide v11, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda14;->f$10:J

    .line 69
    .line 70
    move-object/from16 v16, v1

    .line 71
    .line 72
    move-object/from16 v17, v2

    .line 73
    .line 74
    move/from16 v19, v3

    .line 75
    .line 76
    move-object/from16 v20, v4

    .line 77
    .line 78
    move-wide/from16 v22, v5

    .line 79
    .line 80
    move-object/from16 v24, v7

    .line 81
    .line 82
    move-wide/from16 v25, v8

    .line 83
    .line 84
    move/from16 v27, v10

    .line 85
    .line 86
    move-wide/from16 v28, v11

    .line 87
    .line 88
    invoke-virtual/range {v16 .. v29}, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->lambda$getDocuments$4(Landroid/os/UserHandle;Landroid/app/appsearch/aidl/GetDocumentsAidlRequest;ZLcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;Landroid/app/appsearch/aidl/IAppSearchBatchResultCallback;JLjava/lang/String;JIJ)V

    .line 89
    .line 90
    .line 91
    return-void

    .line 92
    nop

    .line 93
    :pswitch_data_5c
    .packed-switch 0x0
        :pswitch_27
    .end packed-switch
.end method
