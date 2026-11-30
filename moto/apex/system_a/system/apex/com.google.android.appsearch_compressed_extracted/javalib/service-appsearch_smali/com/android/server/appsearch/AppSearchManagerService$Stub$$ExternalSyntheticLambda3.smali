.class public final synthetic Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic $r8$classId:I

.field public synthetic f$0:Lcom/android/server/appsearch/AppSearchManagerService$Stub;

.field public synthetic f$1:Landroid/os/UserHandle;

.field public synthetic f$2:Ljava/lang/Object;

.field public synthetic f$3:Ljava/lang/String;

.field public synthetic f$4:Ljava/lang/String;

.field public synthetic f$5:Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

.field public synthetic f$6:Landroid/app/appsearch/aidl/IAppSearchResultCallback;

.field public synthetic f$7:J

.field public synthetic f$8:J

.field public synthetic f$9:J


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    .line 1
    iput p1, p0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda3;->$r8$classId:I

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
    .registers 35

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    iget v1, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda3;->$r8$classId:I

    .line 4
    .line 5
    packed-switch v1, :pswitch_data_aa

    .line 6
    .line 7
    .line 8
    iget-object v2, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda3;->f$0:Lcom/android/server/appsearch/AppSearchManagerService$Stub;

    .line 9
    .line 10
    iget-object v3, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda3;->f$1:Landroid/os/UserHandle;

    .line 11
    .line 12
    iget-object v1, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda3;->f$2:Ljava/lang/Object;

    .line 13
    .line 14
    move-object v4, v1

    .line 15
    check-cast v4, Landroid/app/appsearch/aidl/CommitBlobAidlRequest;

    .line 16
    .line 17
    iget-object v5, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda3;->f$3:Ljava/lang/String;

    .line 18
    .line 19
    iget-object v6, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda3;->f$4:Ljava/lang/String;

    .line 20
    .line 21
    iget-object v7, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda3;->f$5:Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 22
    .line 23
    iget-object v8, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda3;->f$6:Landroid/app/appsearch/aidl/IAppSearchResultCallback;

    .line 24
    .line 25
    iget-wide v9, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda3;->f$7:J

    .line 26
    .line 27
    iget-wide v11, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda3;->f$8:J

    .line 28
    .line 29
    iget-wide v13, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda3;->f$9:J

    .line 30
    .line 31
    invoke-virtual/range {v2 .. v14}, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->lambda$commitBlob$7(Landroid/os/UserHandle;Landroid/app/appsearch/aidl/CommitBlobAidlRequest;Ljava/lang/String;Ljava/lang/String;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;Landroid/app/appsearch/aidl/IAppSearchResultCallback;JJJ)V

    .line 32
    .line 33
    .line 34
    return-void

    .line 35
    :pswitch_22
    iget-object v15, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda3;->f$0:Lcom/android/server/appsearch/AppSearchManagerService$Stub;

    .line 36
    .line 37
    iget-object v1, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda3;->f$1:Landroid/os/UserHandle;

    .line 38
    .line 39
    iget-object v2, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda3;->f$2:Ljava/lang/Object;

    .line 40
    .line 41
    move-object/from16 v17, v2

    .line 42
    .line 43
    check-cast v17, Landroid/app/appsearch/aidl/SetBlobVisibilityAidlRequest;

    .line 44
    .line 45
    iget-object v2, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda3;->f$3:Ljava/lang/String;

    .line 46
    .line 47
    iget-object v3, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda3;->f$4:Ljava/lang/String;

    .line 48
    .line 49
    iget-object v4, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda3;->f$5:Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 50
    .line 51
    iget-object v5, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda3;->f$6:Landroid/app/appsearch/aidl/IAppSearchResultCallback;

    .line 52
    .line 53
    iget-wide v6, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda3;->f$7:J

    .line 54
    .line 55
    iget-wide v8, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda3;->f$8:J

    .line 56
    .line 57
    iget-wide v10, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda3;->f$9:J

    .line 58
    .line 59
    move-object/from16 v16, v1

    .line 60
    .line 61
    move-object/from16 v18, v2

    .line 62
    .line 63
    move-object/from16 v19, v3

    .line 64
    .line 65
    move-object/from16 v20, v4

    .line 66
    .line 67
    move-object/from16 v21, v5

    .line 68
    .line 69
    move-wide/from16 v22, v6

    .line 70
    .line 71
    move-wide/from16 v24, v8

    .line 72
    .line 73
    move-wide/from16 v26, v10

    .line 74
    .line 75
    invoke-virtual/range {v15 .. v27}, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->lambda$setBlobVisibility$9(Landroid/os/UserHandle;Landroid/app/appsearch/aidl/SetBlobVisibilityAidlRequest;Ljava/lang/String;Ljava/lang/String;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;Landroid/app/appsearch/aidl/IAppSearchResultCallback;JJJ)V

    .line 76
    .line 77
    .line 78
    return-void

    .line 79
    :pswitch_4e
    iget-object v1, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda3;->f$0:Lcom/android/server/appsearch/AppSearchManagerService$Stub;

    .line 80
    .line 81
    iget-object v2, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda3;->f$1:Landroid/os/UserHandle;

    .line 82
    .line 83
    iget-object v3, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda3;->f$2:Ljava/lang/Object;

    .line 84
    .line 85
    move-object/from16 v20, v3

    .line 86
    .line 87
    check-cast v20, Landroid/app/appsearch/aidl/RemoveBlobAidlRequest;

    .line 88
    .line 89
    iget-object v3, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda3;->f$3:Ljava/lang/String;

    .line 90
    .line 91
    iget-object v4, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda3;->f$4:Ljava/lang/String;

    .line 92
    .line 93
    iget-object v5, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda3;->f$5:Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 94
    .line 95
    iget-object v6, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda3;->f$6:Landroid/app/appsearch/aidl/IAppSearchResultCallback;

    .line 96
    .line 97
    iget-wide v7, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda3;->f$7:J

    .line 98
    .line 99
    iget-wide v9, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda3;->f$8:J

    .line 100
    .line 101
    iget-wide v11, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda3;->f$9:J

    .line 102
    .line 103
    move-object/from16 v18, v1

    .line 104
    .line 105
    move-object/from16 v19, v2

    .line 106
    .line 107
    move-object/from16 v21, v3

    .line 108
    .line 109
    move-object/from16 v22, v4

    .line 110
    .line 111
    move-object/from16 v23, v5

    .line 112
    .line 113
    move-object/from16 v24, v6

    .line 114
    .line 115
    move-wide/from16 v25, v7

    .line 116
    .line 117
    move-wide/from16 v27, v9

    .line 118
    .line 119
    move-wide/from16 v29, v11

    .line 120
    .line 121
    invoke-virtual/range {v18 .. v30}, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->lambda$removeBlob$6(Landroid/os/UserHandle;Landroid/app/appsearch/aidl/RemoveBlobAidlRequest;Ljava/lang/String;Ljava/lang/String;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;Landroid/app/appsearch/aidl/IAppSearchResultCallback;JJJ)V

    .line 122
    .line 123
    .line 124
    return-void

    .line 125
    :pswitch_7c
    iget-object v1, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda3;->f$0:Lcom/android/server/appsearch/AppSearchManagerService$Stub;

    .line 126
    .line 127
    iget-object v2, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda3;->f$1:Landroid/os/UserHandle;

    .line 128
    .line 129
    iget-object v3, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda3;->f$2:Ljava/lang/Object;

    .line 130
    .line 131
    move-object/from16 v23, v3

    .line 132
    .line 133
    check-cast v23, Landroid/app/appsearch/aidl/OpenBlobForWriteAidlRequest;

    .line 134
    .line 135
    iget-object v3, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda3;->f$3:Ljava/lang/String;

    .line 136
    .line 137
    iget-object v4, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda3;->f$4:Ljava/lang/String;

    .line 138
    .line 139
    iget-object v5, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda3;->f$5:Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 140
    .line 141
    iget-object v6, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda3;->f$6:Landroid/app/appsearch/aidl/IAppSearchResultCallback;

    .line 142
    .line 143
    iget-wide v7, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda3;->f$7:J

    .line 144
    .line 145
    iget-wide v9, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda3;->f$8:J

    .line 146
    .line 147
    iget-wide v11, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda3;->f$9:J

    .line 148
    .line 149
    move-object/from16 v21, v1

    .line 150
    .line 151
    move-object/from16 v22, v2

    .line 152
    .line 153
    move-object/from16 v24, v3

    .line 154
    .line 155
    move-object/from16 v25, v4

    .line 156
    .line 157
    move-object/from16 v26, v5

    .line 158
    .line 159
    move-object/from16 v27, v6

    .line 160
    .line 161
    move-wide/from16 v28, v7

    .line 162
    .line 163
    move-wide/from16 v30, v9

    .line 164
    .line 165
    move-wide/from16 v32, v11

    .line 166
    .line 167
    invoke-virtual/range {v21 .. v33}, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->lambda$openBlobForWrite$5(Landroid/os/UserHandle;Landroid/app/appsearch/aidl/OpenBlobForWriteAidlRequest;Ljava/lang/String;Ljava/lang/String;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;Landroid/app/appsearch/aidl/IAppSearchResultCallback;JJJ)V

    .line 168
    .line 169
    .line 170
    return-void

    .line 171
    :pswitch_data_aa
    .packed-switch 0x0
        :pswitch_7c
        :pswitch_4e
        :pswitch_22
    .end packed-switch
.end method
