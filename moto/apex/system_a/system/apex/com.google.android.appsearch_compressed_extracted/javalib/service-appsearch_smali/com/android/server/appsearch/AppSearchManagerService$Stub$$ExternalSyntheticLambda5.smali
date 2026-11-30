.class public final synthetic Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;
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

.field public synthetic f$4:Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

.field public synthetic f$5:Ljava/lang/Object;

.field public synthetic f$6:J

.field public synthetic f$7:J

.field public synthetic f$8:J


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    .line 1
    iput p1, p0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->$r8$classId:I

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
    .registers 36

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    iget v1, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->$r8$classId:I

    .line 4
    .line 5
    packed-switch v1, :pswitch_data_1bc

    .line 6
    .line 7
    .line 8
    iget-object v2, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$0:Lcom/android/server/appsearch/AppSearchManagerService$Stub;

    .line 9
    .line 10
    iget-object v3, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$1:Landroid/os/UserHandle;

    .line 11
    .line 12
    iget-object v1, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$2:Ljava/lang/Object;

    .line 13
    .line 14
    move-object v4, v1

    .line 15
    check-cast v4, Landroid/app/appsearch/aidl/RemoveByDocumentIdAidlRequest;

    .line 16
    .line 17
    iget-object v1, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$5:Ljava/lang/Object;

    .line 18
    .line 19
    move-object v5, v1

    .line 20
    check-cast v5, Landroid/app/appsearch/aidl/IAppSearchBatchResultCallback;

    .line 21
    .line 22
    iget-object v6, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$3:Ljava/lang/String;

    .line 23
    .line 24
    iget-object v7, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$4:Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 25
    .line 26
    iget-wide v8, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$6:J

    .line 27
    .line 28
    iget-wide v10, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$7:J

    .line 29
    .line 30
    iget-wide v12, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$8:J

    .line 31
    .line 32
    invoke-virtual/range {v2 .. v13}, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->lambda$removeByDocumentId$18(Landroid/os/UserHandle;Landroid/app/appsearch/aidl/RemoveByDocumentIdAidlRequest;Landroid/app/appsearch/aidl/IAppSearchBatchResultCallback;Ljava/lang/String;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;JJJ)V

    .line 33
    .line 34
    .line 35
    return-void

    .line 36
    :pswitch_23
    iget-object v14, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$0:Lcom/android/server/appsearch/AppSearchManagerService$Stub;

    .line 37
    .line 38
    iget-object v15, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$1:Landroid/os/UserHandle;

    .line 39
    .line 40
    iget-object v1, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$3:Ljava/lang/String;

    .line 41
    .line 42
    iget-object v2, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$2:Ljava/lang/Object;

    .line 43
    .line 44
    move-object/from16 v17, v2

    .line 45
    .line 46
    check-cast v17, Landroid/app/appsearch/aidl/GlobalSearchAidlRequest;

    .line 47
    .line 48
    iget-object v2, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$4:Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 49
    .line 50
    iget-object v3, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$5:Ljava/lang/Object;

    .line 51
    .line 52
    move-object/from16 v19, v3

    .line 53
    .line 54
    check-cast v19, Landroid/app/appsearch/aidl/IAppSearchResultCallback;

    .line 55
    .line 56
    iget-wide v3, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$6:J

    .line 57
    .line 58
    iget-wide v5, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$7:J

    .line 59
    .line 60
    iget-wide v7, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$8:J

    .line 61
    .line 62
    move-object/from16 v16, v1

    .line 63
    .line 64
    move-object/from16 v18, v2

    .line 65
    .line 66
    move-wide/from16 v20, v3

    .line 67
    .line 68
    move-wide/from16 v22, v5

    .line 69
    .line 70
    move-wide/from16 v24, v7

    .line 71
    .line 72
    invoke-virtual/range {v14 .. v25}, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->lambda$globalSearch$11(Landroid/os/UserHandle;Ljava/lang/String;Landroid/app/appsearch/aidl/GlobalSearchAidlRequest;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;Landroid/app/appsearch/aidl/IAppSearchResultCallback;JJJ)V

    .line 73
    .line 74
    .line 75
    return-void

    .line 76
    :pswitch_4b
    iget-object v1, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$0:Lcom/android/server/appsearch/AppSearchManagerService$Stub;

    .line 77
    .line 78
    iget-object v2, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$1:Landroid/os/UserHandle;

    .line 79
    .line 80
    iget-object v3, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$3:Ljava/lang/String;

    .line 81
    .line 82
    iget-object v4, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$2:Ljava/lang/Object;

    .line 83
    .line 84
    move-object/from16 v23, v4

    .line 85
    .line 86
    check-cast v23, Landroid/app/appsearch/aidl/RemoveByQueryAidlRequest;

    .line 87
    .line 88
    iget-object v4, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$4:Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 89
    .line 90
    iget-object v5, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$5:Ljava/lang/Object;

    .line 91
    .line 92
    move-object/from16 v25, v5

    .line 93
    .line 94
    check-cast v25, Landroid/app/appsearch/aidl/IAppSearchResultCallback;

    .line 95
    .line 96
    iget-wide v5, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$6:J

    .line 97
    .line 98
    iget-wide v7, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$7:J

    .line 99
    .line 100
    iget-wide v9, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$8:J

    .line 101
    .line 102
    move-object/from16 v20, v1

    .line 103
    .line 104
    move-object/from16 v21, v2

    .line 105
    .line 106
    move-object/from16 v22, v3

    .line 107
    .line 108
    move-object/from16 v24, v4

    .line 109
    .line 110
    move-wide/from16 v26, v5

    .line 111
    .line 112
    move-wide/from16 v28, v7

    .line 113
    .line 114
    move-wide/from16 v30, v9

    .line 115
    .line 116
    invoke-virtual/range {v20 .. v31}, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->lambda$removeByQuery$19(Landroid/os/UserHandle;Ljava/lang/String;Landroid/app/appsearch/aidl/RemoveByQueryAidlRequest;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;Landroid/app/appsearch/aidl/IAppSearchResultCallback;JJJ)V

    .line 117
    .line 118
    .line 119
    return-void

    .line 120
    :pswitch_77
    iget-object v11, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$0:Lcom/android/server/appsearch/AppSearchManagerService$Stub;

    .line 121
    .line 122
    iget-object v12, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$1:Landroid/os/UserHandle;

    .line 123
    .line 124
    iget-object v13, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$3:Ljava/lang/String;

    .line 125
    .line 126
    iget-object v1, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$2:Ljava/lang/Object;

    .line 127
    .line 128
    move-object v14, v1

    .line 129
    check-cast v14, Landroid/app/appsearch/aidl/GetNamespacesAidlRequest;

    .line 130
    .line 131
    iget-object v15, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$4:Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 132
    .line 133
    iget-object v1, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$5:Ljava/lang/Object;

    .line 134
    .line 135
    move-object/from16 v16, v1

    .line 136
    .line 137
    check-cast v16, Landroid/app/appsearch/aidl/IAppSearchResultCallback;

    .line 138
    .line 139
    iget-wide v1, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$6:J

    .line 140
    .line 141
    iget-wide v3, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$7:J

    .line 142
    .line 143
    iget-wide v5, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$8:J

    .line 144
    .line 145
    move-wide/from16 v17, v1

    .line 146
    .line 147
    move-wide/from16 v19, v3

    .line 148
    .line 149
    move-wide/from16 v21, v5

    .line 150
    .line 151
    invoke-virtual/range {v11 .. v22}, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->lambda$getNamespaces$2(Landroid/os/UserHandle;Ljava/lang/String;Landroid/app/appsearch/aidl/GetNamespacesAidlRequest;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;Landroid/app/appsearch/aidl/IAppSearchResultCallback;JJJ)V

    .line 152
    .line 153
    .line 154
    return-void

    .line 155
    :pswitch_9a
    iget-object v1, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$0:Lcom/android/server/appsearch/AppSearchManagerService$Stub;

    .line 156
    .line 157
    iget-object v2, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$2:Ljava/lang/Object;

    .line 158
    .line 159
    move-object/from16 v18, v2

    .line 160
    .line 161
    check-cast v18, Landroid/app/appsearch/aidl/PutDocumentsFromFileAidlRequest;

    .line 162
    .line 163
    iget-object v2, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$1:Landroid/os/UserHandle;

    .line 164
    .line 165
    iget-object v3, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$3:Ljava/lang/String;

    .line 166
    .line 167
    iget-object v4, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$4:Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 168
    .line 169
    iget-object v5, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$5:Ljava/lang/Object;

    .line 170
    .line 171
    move-object/from16 v22, v5

    .line 172
    .line 173
    check-cast v22, Landroid/app/appsearch/aidl/IAppSearchResultCallback;

    .line 174
    .line 175
    iget-wide v5, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$6:J

    .line 176
    .line 177
    iget-wide v7, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$7:J

    .line 178
    .line 179
    iget-wide v9, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$8:J

    .line 180
    .line 181
    move-object/from16 v17, v1

    .line 182
    .line 183
    move-object/from16 v19, v2

    .line 184
    .line 185
    move-object/from16 v20, v3

    .line 186
    .line 187
    move-object/from16 v21, v4

    .line 188
    .line 189
    move-wide/from16 v23, v5

    .line 190
    .line 191
    move-wide/from16 v25, v7

    .line 192
    .line 193
    move-wide/from16 v27, v9

    .line 194
    .line 195
    invoke-virtual/range {v17 .. v28}, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->lambda$putDocumentsFromFile$15(Landroid/app/appsearch/aidl/PutDocumentsFromFileAidlRequest;Landroid/os/UserHandle;Ljava/lang/String;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;Landroid/app/appsearch/aidl/IAppSearchResultCallback;JJJ)V

    .line 196
    .line 197
    .line 198
    return-void

    .line 199
    :pswitch_c6
    iget-object v1, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$0:Lcom/android/server/appsearch/AppSearchManagerService$Stub;

    .line 200
    .line 201
    iget-object v2, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$2:Ljava/lang/Object;

    .line 202
    .line 203
    move-object/from16 v24, v2

    .line 204
    .line 205
    check-cast v24, Landroid/app/appsearch/aidl/InitializeAidlRequest;

    .line 206
    .line 207
    iget-object v2, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$1:Landroid/os/UserHandle;

    .line 208
    .line 209
    iget-object v3, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$3:Ljava/lang/String;

    .line 210
    .line 211
    iget-object v4, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$5:Ljava/lang/Object;

    .line 212
    .line 213
    move-object/from16 v27, v4

    .line 214
    .line 215
    check-cast v27, Landroid/app/appsearch/aidl/IAppSearchResultCallback;

    .line 216
    .line 217
    iget-wide v4, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$6:J

    .line 218
    .line 219
    iget-object v6, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$4:Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 220
    .line 221
    iget-wide v7, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$7:J

    .line 222
    .line 223
    iget-wide v9, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$8:J

    .line 224
    .line 225
    move-object/from16 v23, v1

    .line 226
    .line 227
    move-object/from16 v25, v2

    .line 228
    .line 229
    move-object/from16 v26, v3

    .line 230
    .line 231
    move-wide/from16 v28, v4

    .line 232
    .line 233
    move-object/from16 v30, v6

    .line 234
    .line 235
    move-wide/from16 v31, v7

    .line 236
    .line 237
    move-wide/from16 v33, v9

    .line 238
    .line 239
    invoke-virtual/range {v23 .. v34}, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->lambda$initialize$23(Landroid/app/appsearch/aidl/InitializeAidlRequest;Landroid/os/UserHandle;Ljava/lang/String;Landroid/app/appsearch/aidl/IAppSearchResultCallback;JLcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;JJ)V

    .line 240
    .line 241
    .line 242
    return-void

    .line 243
    :pswitch_f2
    iget-object v11, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$0:Lcom/android/server/appsearch/AppSearchManagerService$Stub;

    .line 244
    .line 245
    iget-object v12, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$1:Landroid/os/UserHandle;

    .line 246
    .line 247
    iget-object v1, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$2:Ljava/lang/Object;

    .line 248
    .line 249
    move-object v13, v1

    .line 250
    check-cast v13, Landroid/app/appsearch/aidl/PutDocumentsAidlRequest;

    .line 251
    .line 252
    iget-object v14, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$3:Ljava/lang/String;

    .line 253
    .line 254
    iget-object v15, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$4:Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 255
    .line 256
    iget-object v1, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$5:Ljava/lang/Object;

    .line 257
    .line 258
    move-object/from16 v16, v1

    .line 259
    .line 260
    check-cast v16, Landroid/app/appsearch/aidl/IAppSearchBatchResultCallback;

    .line 261
    .line 262
    iget-wide v1, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$6:J

    .line 263
    .line 264
    iget-wide v3, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$7:J

    .line 265
    .line 266
    iget-wide v5, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$8:J

    .line 267
    .line 268
    move-wide/from16 v17, v1

    .line 269
    .line 270
    move-wide/from16 v19, v3

    .line 271
    .line 272
    move-wide/from16 v21, v5

    .line 273
    .line 274
    invoke-virtual/range {v11 .. v22}, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->lambda$putDocuments$3(Landroid/os/UserHandle;Landroid/app/appsearch/aidl/PutDocumentsAidlRequest;Ljava/lang/String;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;Landroid/app/appsearch/aidl/IAppSearchBatchResultCallback;JJJ)V

    .line 275
    .line 276
    .line 277
    return-void

    .line 278
    :pswitch_115
    iget-object v1, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$0:Lcom/android/server/appsearch/AppSearchManagerService$Stub;

    .line 279
    .line 280
    iget-object v2, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$1:Landroid/os/UserHandle;

    .line 281
    .line 282
    iget-object v3, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$3:Ljava/lang/String;

    .line 283
    .line 284
    iget-object v4, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$2:Ljava/lang/Object;

    .line 285
    .line 286
    move-object/from16 v20, v4

    .line 287
    .line 288
    check-cast v20, Landroid/app/appsearch/aidl/GetStorageInfoAidlRequest;

    .line 289
    .line 290
    iget-object v4, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$4:Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 291
    .line 292
    iget-object v5, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$5:Ljava/lang/Object;

    .line 293
    .line 294
    move-object/from16 v22, v5

    .line 295
    .line 296
    check-cast v22, Landroid/app/appsearch/aidl/IAppSearchResultCallback;

    .line 297
    .line 298
    iget-wide v5, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$6:J

    .line 299
    .line 300
    iget-wide v7, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$7:J

    .line 301
    .line 302
    iget-wide v9, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$8:J

    .line 303
    .line 304
    move-object/from16 v17, v1

    .line 305
    .line 306
    move-object/from16 v18, v2

    .line 307
    .line 308
    move-object/from16 v19, v3

    .line 309
    .line 310
    move-object/from16 v21, v4

    .line 311
    .line 312
    move-wide/from16 v23, v5

    .line 313
    .line 314
    move-wide/from16 v25, v7

    .line 315
    .line 316
    move-wide/from16 v27, v9

    .line 317
    .line 318
    invoke-virtual/range {v17 .. v28}, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->lambda$getStorageInfo$20(Landroid/os/UserHandle;Ljava/lang/String;Landroid/app/appsearch/aidl/GetStorageInfoAidlRequest;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;Landroid/app/appsearch/aidl/IAppSearchResultCallback;JJJ)V

    .line 319
    .line 320
    .line 321
    return-void

    .line 322
    :pswitch_141
    iget-object v1, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$0:Lcom/android/server/appsearch/AppSearchManagerService$Stub;

    .line 323
    .line 324
    iget-object v2, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$1:Landroid/os/UserHandle;

    .line 325
    .line 326
    iget-object v3, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$3:Ljava/lang/String;

    .line 327
    .line 328
    iget-object v4, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$2:Ljava/lang/Object;

    .line 329
    .line 330
    move-object/from16 v26, v4

    .line 331
    .line 332
    check-cast v26, Landroid/app/appsearch/aidl/SearchAidlRequest;

    .line 333
    .line 334
    iget-object v4, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$4:Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 335
    .line 336
    iget-object v5, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$5:Ljava/lang/Object;

    .line 337
    .line 338
    move-object/from16 v28, v5

    .line 339
    .line 340
    check-cast v28, Landroid/app/appsearch/aidl/IAppSearchResultCallback;

    .line 341
    .line 342
    iget-wide v5, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$6:J

    .line 343
    .line 344
    iget-wide v7, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$7:J

    .line 345
    .line 346
    iget-wide v9, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$8:J

    .line 347
    .line 348
    move-object/from16 v23, v1

    .line 349
    .line 350
    move-object/from16 v24, v2

    .line 351
    .line 352
    move-object/from16 v25, v3

    .line 353
    .line 354
    move-object/from16 v27, v4

    .line 355
    .line 356
    move-wide/from16 v29, v5

    .line 357
    .line 358
    move-wide/from16 v31, v7

    .line 359
    .line 360
    move-wide/from16 v33, v9

    .line 361
    .line 362
    invoke-virtual/range {v23 .. v34}, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->lambda$search$10(Landroid/os/UserHandle;Ljava/lang/String;Landroid/app/appsearch/aidl/SearchAidlRequest;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;Landroid/app/appsearch/aidl/IAppSearchResultCallback;JJJ)V

    .line 363
    .line 364
    .line 365
    return-void

    .line 366
    :pswitch_16d
    iget-object v11, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$0:Lcom/android/server/appsearch/AppSearchManagerService$Stub;

    .line 367
    .line 368
    iget-object v12, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$1:Landroid/os/UserHandle;

    .line 369
    .line 370
    iget-object v13, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$3:Ljava/lang/String;

    .line 371
    .line 372
    iget-object v1, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$2:Ljava/lang/Object;

    .line 373
    .line 374
    move-object v14, v1

    .line 375
    check-cast v14, Landroid/app/appsearch/aidl/SearchSuggestionAidlRequest;

    .line 376
    .line 377
    iget-object v15, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$4:Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 378
    .line 379
    iget-object v1, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$5:Ljava/lang/Object;

    .line 380
    .line 381
    move-object/from16 v16, v1

    .line 382
    .line 383
    check-cast v16, Landroid/app/appsearch/aidl/IAppSearchResultCallback;

    .line 384
    .line 385
    iget-wide v1, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$6:J

    .line 386
    .line 387
    iget-wide v3, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$7:J

    .line 388
    .line 389
    iget-wide v5, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$8:J

    .line 390
    .line 391
    move-wide/from16 v17, v1

    .line 392
    .line 393
    move-wide/from16 v19, v3

    .line 394
    .line 395
    move-wide/from16 v21, v5

    .line 396
    .line 397
    invoke-virtual/range {v11 .. v22}, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->lambda$searchSuggestion$16(Landroid/os/UserHandle;Ljava/lang/String;Landroid/app/appsearch/aidl/SearchSuggestionAidlRequest;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;Landroid/app/appsearch/aidl/IAppSearchResultCallback;JJJ)V

    .line 398
    .line 399
    .line 400
    return-void

    .line 401
    :pswitch_190
    iget-object v1, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$0:Lcom/android/server/appsearch/AppSearchManagerService$Stub;

    .line 402
    .line 403
    iget-object v2, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$1:Landroid/os/UserHandle;

    .line 404
    .line 405
    iget-object v3, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$2:Ljava/lang/Object;

    .line 406
    .line 407
    move-object/from16 v19, v3

    .line 408
    .line 409
    check-cast v19, Landroid/app/appsearch/aidl/WriteSearchResultsToFileAidlRequest;

    .line 410
    .line 411
    iget-object v3, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$3:Ljava/lang/String;

    .line 412
    .line 413
    iget-object v4, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$4:Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 414
    .line 415
    iget-object v5, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$5:Ljava/lang/Object;

    .line 416
    .line 417
    move-object/from16 v22, v5

    .line 418
    .line 419
    check-cast v22, Landroid/app/appsearch/aidl/IAppSearchResultCallback;

    .line 420
    .line 421
    iget-wide v5, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$6:J

    .line 422
    .line 423
    iget-wide v7, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$7:J

    .line 424
    .line 425
    iget-wide v9, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$8:J

    .line 426
    .line 427
    move-object/from16 v17, v1

    .line 428
    .line 429
    move-object/from16 v18, v2

    .line 430
    .line 431
    move-object/from16 v20, v3

    .line 432
    .line 433
    move-object/from16 v21, v4

    .line 434
    .line 435
    move-wide/from16 v23, v5

    .line 436
    .line 437
    move-wide/from16 v25, v7

    .line 438
    .line 439
    move-wide/from16 v27, v9

    .line 440
    .line 441
    invoke-virtual/range {v17 .. v28}, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->lambda$writeSearchResultsToFile$14(Landroid/os/UserHandle;Landroid/app/appsearch/aidl/WriteSearchResultsToFileAidlRequest;Ljava/lang/String;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;Landroid/app/appsearch/aidl/IAppSearchResultCallback;JJJ)V

    .line 442
    .line 443
    .line 444
    return-void

    .line 445
    :pswitch_data_1bc
    .packed-switch 0x0
        :pswitch_190
        :pswitch_16d
        :pswitch_141
        :pswitch_115
        :pswitch_f2
        :pswitch_c6
        :pswitch_9a
        :pswitch_77
        :pswitch_4b
        :pswitch_23
    .end packed-switch
.end method
