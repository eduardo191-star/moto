.class public final Lcom/android/server/appsearch/AppSearchManagerService$Stub;
.super Landroid/app/appsearch/aidl/IAppSearchManager$Stub;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# instance fields
.field public final synthetic this$0:Lcom/android/server/appsearch/AppSearchManagerService;


# direct methods
.method public constructor <init>(Lcom/android/server/appsearch/AppSearchManagerService;)V
    .registers 2

    .line 1
    iput-object p1, p0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 2
    .line 3
    invoke-direct {p0}, Landroid/app/appsearch/aidl/IAppSearchManager$Stub;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final commitBlob(Landroid/app/appsearch/aidl/CommitBlobAidlRequest;Landroid/app/appsearch/aidl/IAppSearchResultCallback;)V
    .registers 17

    .line 1
    move-object/from16 v2, p2

    .line 2
    .line 3
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 7
    .line 8
    .line 9
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 10
    .line 11
    .line 12
    move-result-wide v11

    .line 13
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 14
    .line 15
    .line 16
    move-result-wide v7

    .line 17
    iget-object v0, p0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 18
    .line 19
    invoke-static {v0}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmServiceImplHelper(Lcom/android/server/appsearch/AppSearchManagerService;)Lcom/android/server/appsearch/util/ServiceImplHelper;

    .line 20
    .line 21
    .line 22
    move-result-object v0

    .line 23
    invoke-virtual {p1}, Landroid/app/appsearch/aidl/CommitBlobAidlRequest;->getCallerAttributionSource()Landroid/app/appsearch/aidl/AppSearchAttributionSource;

    .line 24
    .line 25
    .line 26
    move-result-object v1

    .line 27
    invoke-virtual {p1}, Landroid/app/appsearch/aidl/CommitBlobAidlRequest;->getUserHandle()Landroid/os/UserHandle;

    .line 28
    .line 29
    .line 30
    move-result-object v3

    .line 31
    invoke-virtual {v0, v1, v3, v2}, Lcom/android/server/appsearch/util/ServiceImplHelper;->verifyIncomingCallWithCallback(Landroid/app/appsearch/aidl/AppSearchAttributionSource;Landroid/os/UserHandle;Landroid/app/appsearch/aidl/IAppSearchResultCallback;)Landroid/os/UserHandle;

    .line 32
    .line 33
    .line 34
    move-result-object v1

    .line 35
    invoke-virtual {p1}, Landroid/app/appsearch/aidl/CommitBlobAidlRequest;->getCallerAttributionSource()Landroid/app/appsearch/aidl/AppSearchAttributionSource;

    .line 36
    .line 37
    .line 38
    move-result-object v0

    .line 39
    invoke-virtual {v0}, Landroid/app/appsearch/aidl/AppSearchAttributionSource;->getPackageName()Ljava/lang/String;

    .line 40
    .line 41
    .line 42
    move-result-object v3

    .line 43
    invoke-virtual {p1}, Landroid/app/appsearch/aidl/CommitBlobAidlRequest;->getCallingDatabaseName()Ljava/lang/String;

    .line 44
    .line 45
    .line 46
    move-result-object v2

    .line 47
    if-nez v1, :cond_32

    .line 48
    .line 49
    goto/16 :goto_a9

    .line 50
    .line 51
    :cond_32
    iget-object v0, p0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 52
    .line 53
    move-wide v8, v7

    .line 54
    invoke-virtual {p1}, Landroid/app/appsearch/aidl/CommitBlobAidlRequest;->getBinderCallStartTimeMillis()J

    .line 55
    .line 56
    .line 57
    move-result-wide v6

    .line 58
    invoke-virtual {p1}, Landroid/app/appsearch/aidl/CommitBlobAidlRequest;->getBlobHandles()Ljava/util/List;

    .line 59
    .line 60
    .line 61
    move-result-object v4

    .line 62
    invoke-interface {v4}, Ljava/util/List;->size()I

    .line 63
    .line 64
    .line 65
    move-result v10

    .line 66
    move-object v4, v1

    .line 67
    move-object v1, v3

    .line 68
    const/16 v3, 0x21

    .line 69
    .line 70
    move-object v5, v4

    .line 71
    move-object/from16 v4, p2

    .line 72
    .line 73
    invoke-static/range {v0 .. v10}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$mcheckCallDenied(Lcom/android/server/appsearch/AppSearchManagerService;Ljava/lang/String;Ljava/lang/String;ILandroid/app/appsearch/aidl/IAppSearchResultCallback;Landroid/os/UserHandle;JJI)Z

    .line 74
    .line 75
    .line 76
    move-result v0

    .line 77
    move-object v3, v2

    .line 78
    move-object v2, v4

    .line 79
    move-object v4, v5

    .line 80
    if-eqz v0, :cond_52

    .line 81
    .line 82
    goto :goto_a9

    .line 83
    :cond_52
    new-instance v0, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 84
    .line 85
    invoke-direct {v0}, Landroid/app/appsearch/stats/BaseStats$Builder;-><init>()V

    .line 86
    .line 87
    .line 88
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 89
    .line 90
    .line 91
    move-result-wide v6

    .line 92
    iget-object v5, p0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 93
    .line 94
    invoke-static {v5}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmExecutorManager(Lcom/android/server/appsearch/AppSearchManagerService;)Lcom/android/server/appsearch/util/ExecutorManager;

    .line 95
    .line 96
    .line 97
    move-result-object v5

    .line 98
    move-object v10, v5

    .line 99
    new-instance v5, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda3;

    .line 100
    .line 101
    const/4 v13, 0x3

    .line 102
    invoke-direct {v5, v13}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda3;-><init>(I)V

    .line 103
    .line 104
    .line 105
    iput-object p0, v5, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda3;->f$0:Lcom/android/server/appsearch/AppSearchManagerService$Stub;

    .line 106
    .line 107
    iput-object v4, v5, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda3;->f$1:Landroid/os/UserHandle;

    .line 108
    .line 109
    iput-object p1, v5, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda3;->f$2:Ljava/lang/Object;

    .line 110
    .line 111
    iput-object v1, v5, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda3;->f$3:Ljava/lang/String;

    .line 112
    .line 113
    iput-object v3, v5, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda3;->f$4:Ljava/lang/String;

    .line 114
    .line 115
    iput-object v0, v5, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda3;->f$5:Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 116
    .line 117
    iput-object v2, v5, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda3;->f$6:Landroid/app/appsearch/aidl/IAppSearchResultCallback;

    .line 118
    .line 119
    iput-wide v8, v5, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda3;->f$7:J

    .line 120
    .line 121
    iput-wide v11, v5, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda3;->f$8:J

    .line 122
    .line 123
    iput-wide v6, v5, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda3;->f$9:J

    .line 124
    .line 125
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 126
    .line 127
    .line 128
    move-object v3, v1

    .line 129
    move-object v1, v4

    .line 130
    const/16 v4, 0x21

    .line 131
    .line 132
    move-object v0, v10

    .line 133
    invoke-virtual/range {v0 .. v5}, Lcom/android/server/appsearch/util/ExecutorManager;->executeLambdaForUserAsync(Landroid/os/UserHandle;Landroid/app/appsearch/aidl/IAppSearchResultCallback;Ljava/lang/String;ILjava/lang/Runnable;)Z

    .line 134
    .line 135
    .line 136
    move-result v0

    .line 137
    move-object v4, v1

    .line 138
    move-object v1, v3

    .line 139
    if-nez v0, :cond_a9

    .line 140
    .line 141
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 142
    .line 143
    .line 144
    move-result-wide v2

    .line 145
    sub-long/2addr v2, v6

    .line 146
    long-to-int v0, v2

    .line 147
    iget-object p0, p0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 148
    .line 149
    invoke-virtual {p1}, Landroid/app/appsearch/aidl/CommitBlobAidlRequest;->getBinderCallStartTimeMillis()J

    .line 150
    .line 151
    .line 152
    move-result-wide v5

    .line 153
    invoke-virtual {p1}, Landroid/app/appsearch/aidl/CommitBlobAidlRequest;->getBlobHandles()Ljava/util/List;

    .line 154
    .line 155
    .line 156
    move-result-object v2

    .line 157
    invoke-interface {v2}, Ljava/util/List;->size()I

    .line 158
    .line 159
    .line 160
    move-result v10

    .line 161
    const/4 v2, 0x0

    .line 162
    const/16 v3, 0x21

    .line 163
    .line 164
    move-wide v7, v8

    .line 165
    move v9, v0

    .line 166
    move-object v0, p0

    .line 167
    invoke-static/range {v0 .. v10}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$mlogRateLimitedOrCallDeniedCallStats(Lcom/android/server/appsearch/AppSearchManagerService;Ljava/lang/String;Ljava/lang/String;ILandroid/os/UserHandle;JJII)V

    .line 168
    .line 169
    .line 170
    :cond_a9
    :goto_a9
    return-void
.end method

.method public final dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 9

    .line 1
    iget-object p1, p0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 2
    .line 3
    invoke-static {p1}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmContext(Lcom/android/server/appsearch/AppSearchManagerService;)Landroid/content/Context;

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    const-string v0, "android.permission.DUMP"

    .line 8
    .line 9
    invoke-virtual {p1, v0}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    .line 10
    .line 11
    .line 12
    move-result p1

    .line 13
    if-eqz p1, :cond_35

    .line 14
    .line 15
    new-instance p0, Ljava/lang/StringBuilder;

    .line 16
    .line 17
    const-string p1, "Permission Denial: can\'t dump AppSearchManagerService from pid="

    .line 18
    .line 19
    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 20
    .line 21
    .line 22
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    .line 23
    .line 24
    .line 25
    move-result p1

    .line 26
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 27
    .line 28
    .line 29
    const-string p1, ", uid="

    .line 30
    .line 31
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 32
    .line 33
    .line 34
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    .line 35
    .line 36
    .line 37
    move-result p1

    .line 38
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 39
    .line 40
    .line 41
    const-string p1, " due to missing android.permission.DUMP permission"

    .line 42
    .line 43
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 44
    .line 45
    .line 46
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 47
    .line 48
    .line 49
    move-result-object p0

    .line 50
    invoke-virtual {p2, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 51
    .line 52
    .line 53
    return-void

    .line 54
    :cond_35
    const/4 p1, 0x0

    .line 55
    if-eqz p3, :cond_125

    .line 56
    .line 57
    move v0, p1

    .line 58
    move v1, v0

    .line 59
    :goto_3a
    array-length v2, p3

    .line 60
    if-ge v0, v2, :cond_126

    .line 61
    .line 62
    aget-object v2, p3, v0

    .line 63
    .line 64
    const-string v3, "-h"

    .line 65
    .line 66
    invoke-static {v2, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 67
    .line 68
    .line 69
    move-result v3

    .line 70
    if-eqz v3, :cond_52

    .line 71
    .line 72
    const-string p0, "Dumps the internal state of AppSearch platform storage and AppSearch Contacts Indexer for the current user."

    .line 73
    .line 74
    invoke-virtual {p2, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 75
    .line 76
    .line 77
    const-string p0, "-v, verbose mode"

    .line 78
    .line 79
    invoke-virtual {p2, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 80
    .line 81
    .line 82
    return-void

    .line 83
    :cond_52
    const-string v3, "-v"

    .line 84
    .line 85
    invoke-static {v2, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 86
    .line 87
    .line 88
    move-result v3

    .line 89
    const/4 v4, 0x1

    .line 90
    if-nez v3, :cond_120

    .line 91
    .line 92
    const-string v3, "-a"

    .line 93
    .line 94
    invoke-static {v2, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 95
    .line 96
    .line 97
    move-result v3

    .line 98
    if-eqz v3, :cond_65

    .line 99
    .line 100
    goto/16 :goto_120

    .line 101
    .line 102
    :cond_65
    const-string v3, "--query"

    .line 103
    .line 104
    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 105
    .line 106
    .line 107
    move-result v3

    .line 108
    if-eqz v3, :cond_109

    .line 109
    .line 110
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    .line 111
    .line 112
    .line 113
    move-result p1

    .line 114
    if-eqz p1, :cond_79

    .line 115
    .line 116
    const-string p0, "Query requires root."

    .line 117
    .line 118
    invoke-virtual {p2, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 119
    .line 120
    .line 121
    return-void

    .line 122
    :cond_79
    const-string p1, "eng"

    .line 123
    .line 124
    sget-object v1, Landroid/os/Build;->TYPE:Ljava/lang/String;

    .line 125
    .line 126
    invoke-virtual {p1, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 127
    .line 128
    .line 129
    move-result p1

    .line 130
    if-nez p1, :cond_91

    .line 131
    .line 132
    const-string p1, "userdebug"

    .line 133
    .line 134
    invoke-virtual {p1, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 135
    .line 136
    .line 137
    move-result p1

    .line 138
    if-nez p1, :cond_91

    .line 139
    .line 140
    const-string p0, "Query requires eng or userdebug build."

    .line 141
    .line 142
    invoke-virtual {p2, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 143
    .line 144
    .line 145
    return-void

    .line 146
    :cond_91
    const/4 p1, 0x7

    .line 147
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    .line 148
    .line 149
    .line 150
    move-result v1

    .line 151
    invoke-virtual {v2, p1, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    .line 152
    .line 153
    .line 154
    move-result-object p1

    .line 155
    const-string v1, "="

    .line 156
    .line 157
    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 158
    .line 159
    .line 160
    move-result v1

    .line 161
    if-eqz v1, :cond_aa

    .line 162
    .line 163
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    .line 164
    .line 165
    .line 166
    move-result v1

    .line 167
    invoke-virtual {p1, v4, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    .line 168
    .line 169
    .line 170
    move-result-object p1

    .line 171
    :cond_aa
    const-string v1, "\""

    .line 172
    .line 173
    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 174
    .line 175
    .line 176
    move-result v1

    .line 177
    if-eqz v1, :cond_c9

    .line 178
    .line 179
    const-string v1, "\""

    .line 180
    .line 181
    invoke-virtual {p1, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    .line 182
    .line 183
    .line 184
    move-result v1

    .line 185
    if-eqz v1, :cond_c9

    .line 186
    .line 187
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    .line 188
    .line 189
    .line 190
    move-result v1

    .line 191
    if-le v1, v4, :cond_c9

    .line 192
    .line 193
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    .line 194
    .line 195
    .line 196
    move-result v1

    .line 197
    sub-int/2addr v1, v4

    .line 198
    invoke-virtual {p1, v4, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    .line 199
    .line 200
    .line 201
    move-result-object p1

    .line 202
    :cond_c9
    add-int/2addr v0, v4

    .line 203
    :goto_ca
    array-length v1, p3

    .line 204
    if-ge v0, v1, :cond_ed

    .line 205
    .line 206
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    .line 207
    .line 208
    .line 209
    move-result v1

    .line 210
    if-lez v1, :cond_d9

    .line 211
    .line 212
    const-string v1, " "

    .line 213
    .line 214
    invoke-virtual {p1, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 215
    .line 216
    .line 217
    move-result-object p1

    .line 218
    :cond_d9
    new-instance v1, Ljava/lang/StringBuilder;

    .line 219
    .line 220
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 221
    .line 222
    .line 223
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 224
    .line 225
    .line 226
    aget-object p1, p3, v0

    .line 227
    .line 228
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 229
    .line 230
    .line 231
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 232
    .line 233
    .line 234
    move-result-object p1

    .line 235
    add-int/lit8 v0, v0, 0x1

    .line 236
    .line 237
    goto :goto_ca

    .line 238
    :cond_ed
    new-instance p3, Ljava/lang/StringBuilder;

    .line 239
    .line 240
    const-string v0, "Dump with query: \""

    .line 241
    .line 242
    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 243
    .line 244
    .line 245
    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 246
    .line 247
    .line 248
    const-string v0, "\""

    .line 249
    .line 250
    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 251
    .line 252
    .line 253
    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 254
    .line 255
    .line 256
    move-result-object p3

    .line 257
    invoke-virtual {p2, p3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 258
    .line 259
    .line 260
    iget-object p0, p0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 261
    .line 262
    invoke-static {p0, p2, p1}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$mrunCommandLineQuery(Lcom/android/server/appsearch/AppSearchManagerService;Ljava/io/PrintWriter;Ljava/lang/String;)V

    .line 263
    .line 264
    .line 265
    return-void

    .line 266
    :cond_109
    new-instance v3, Ljava/lang/StringBuilder;

    .line 267
    .line 268
    const-string v4, "AppSearch unrecognized arg: \""

    .line 269
    .line 270
    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 271
    .line 272
    .line 273
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 274
    .line 275
    .line 276
    const-string v2, "\"."

    .line 277
    .line 278
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 279
    .line 280
    .line 281
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 282
    .line 283
    .line 284
    move-result-object v2

    .line 285
    invoke-virtual {p2, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 286
    .line 287
    .line 288
    goto :goto_121

    .line 289
    :cond_120
    :goto_120
    move v1, v4

    .line 290
    :goto_121
    add-int/lit8 v0, v0, 0x1

    .line 291
    .line 292
    goto/16 :goto_3a

    .line 293
    .line 294
    :cond_125
    move v1, p1

    .line 295
    :cond_126
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 296
    .line 297
    .line 298
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    .line 299
    .line 300
    .line 301
    move-result p3

    .line 302
    invoke-static {p3}, Landroid/os/UserHandle;->getUserHandleForUid(I)Landroid/os/UserHandle;

    .line 303
    .line 304
    .line 305
    move-result-object p3

    .line 306
    :try_start_131
    iget-object v0, p0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 307
    .line 308
    invoke-static {v0}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmAppSearchUserInstanceManager(Lcom/android/server/appsearch/AppSearchManagerService;)Lcom/android/server/appsearch/AppSearchUserInstanceManager;

    .line 309
    .line 310
    .line 311
    move-result-object v0

    .line 312
    invoke-virtual {v0, p3}, Lcom/android/server/appsearch/AppSearchUserInstanceManager;->getUserInstance(Landroid/os/UserHandle;)Lcom/android/server/appsearch/AppSearchUserInstance;

    .line 313
    .line 314
    .line 315
    move-result-object v0

    .line 316
    iget-object v2, v0, Lcom/android/server/appsearch/AppSearchUserInstance;->mLogger:Lcom/android/server/appsearch/InternalAppSearchLogger;

    .line 317
    .line 318
    check-cast v2, Lcom/android/server/appsearch/stats/PlatformLogger;

    .line 319
    .line 320
    iget-object v3, v2, Lcom/android/server/appsearch/stats/PlatformLogger;->mLock:Ljava/lang/Object;

    .line 321
    .line 322
    monitor-enter v3
    :try_end_142
    .catch Ljava/lang/Exception; {:try_start_131 .. :try_end_142} :catch_168

    .line 323
    :try_start_142
    invoke-virtual {v2}, Lcom/android/server/appsearch/stats/PlatformLogger;->trimExcessStatsQueueLocked()V

    .line 324
    .line 325
    .line 326
    new-instance v4, Ljava/util/ArrayList;

    .line 327
    .line 328
    iget-object v2, v2, Lcom/android/server/appsearch/stats/PlatformLogger;->mLastNCalls:Ljava/util/ArrayDeque;

    .line 329
    .line 330
    invoke-direct {v4, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 331
    .line 332
    .line 333
    monitor-exit v3
    :try_end_14d
    .catchall {:try_start_142 .. :try_end_14d} :catchall_1fa

    .line 334
    :try_start_14d
    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    .line 335
    .line 336
    .line 337
    move-result v2

    .line 338
    if-nez v2, :cond_16e

    .line 339
    .line 340
    const-string v2, "Last Called APIs:"

    .line 341
    .line 342
    invoke-virtual {p2, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 343
    .line 344
    .line 345
    :goto_158
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    .line 346
    .line 347
    .line 348
    move-result v2

    .line 349
    if-ge p1, v2, :cond_16b

    .line 350
    .line 351
    invoke-virtual {v4, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 352
    .line 353
    .line 354
    move-result-object v2

    .line 355
    invoke-virtual {p2, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    .line 356
    .line 357
    .line 358
    add-int/lit8 p1, p1, 0x1

    .line 359
    .line 360
    goto :goto_158

    .line 361
    :catch_168
    move-exception p1

    .line 362
    goto/16 :goto_1fd

    .line 363
    .line 364
    :cond_16b
    invoke-virtual {p2}, Ljava/io/PrintWriter;->println()V

    .line 365
    .line 366
    .line 367
    :cond_16e
    iget-object p1, v0, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 368
    .line 369
    if-eqz v1, :cond_175

    .line 370
    .line 371
    sget-object v0, Lcom/android/server/appsearch/icing/proto/DebugInfoVerbosity$Code;->DETAILED:Lcom/android/server/appsearch/icing/proto/DebugInfoVerbosity$Code;

    .line 372
    .line 373
    goto :goto_177

    .line 374
    :cond_175
    sget-object v0, Lcom/android/server/appsearch/icing/proto/DebugInfoVerbosity$Code;->BASIC:Lcom/android/server/appsearch/icing/proto/DebugInfoVerbosity$Code;

    .line 375
    .line 376
    :goto_177
    invoke-virtual {p1, v0}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->getRawDebugInfoProto(Lcom/android/server/appsearch/icing/proto/DebugInfoVerbosity$Code;)Lcom/android/server/appsearch/icing/proto/DebugInfoProto;

    .line 377
    .line 378
    .line 379
    move-result-object p1

    .line 380
    invoke-static {p1}, Lcom/android/server/appsearch/util/AdbDumpUtil;->desensitizeDebugInfo(Lcom/android/server/appsearch/icing/proto/DebugInfoProto;)Lcom/android/server/appsearch/icing/proto/DebugInfoProto;

    .line 381
    .line 382
    .line 383
    move-result-object p1

    .line 384
    invoke-virtual {p1}, Lcom/android/server/appsearch/icing/proto/DebugInfoProto;->getIndexInfo()Lcom/android/server/appsearch/icing/proto/IndexDebugInfoProto;

    .line 385
    .line 386
    .line 387
    move-result-object v0

    .line 388
    invoke-virtual {v0}, Lcom/android/server/appsearch/icing/proto/IndexDebugInfoProto;->getIndexStorageInfo()Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;

    .line 389
    .line 390
    .line 391
    move-result-object v0

    .line 392
    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    .line 393
    .line 394
    .line 395
    invoke-virtual {p2}, Ljava/io/PrintWriter;->println()V

    .line 396
    .line 397
    .line 398
    const-string v0, "lite_index_info:"

    .line 399
    .line 400
    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 401
    .line 402
    .line 403
    invoke-virtual {p1}, Lcom/android/server/appsearch/icing/proto/DebugInfoProto;->getIndexInfo()Lcom/android/server/appsearch/icing/proto/IndexDebugInfoProto;

    .line 404
    .line 405
    .line 406
    move-result-object v0

    .line 407
    invoke-virtual {v0}, Lcom/android/server/appsearch/icing/proto/IndexDebugInfoProto;->getLiteIndexInfo()Ljava/lang/String;

    .line 408
    .line 409
    .line 410
    move-result-object v0

    .line 411
    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 412
    .line 413
    .line 414
    invoke-virtual {p2}, Ljava/io/PrintWriter;->println()V

    .line 415
    .line 416
    .line 417
    const-string v0, "main_index_info:"

    .line 418
    .line 419
    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 420
    .line 421
    .line 422
    invoke-virtual {p1}, Lcom/android/server/appsearch/icing/proto/DebugInfoProto;->getIndexInfo()Lcom/android/server/appsearch/icing/proto/IndexDebugInfoProto;

    .line 423
    .line 424
    .line 425
    move-result-object v0

    .line 426
    invoke-virtual {v0}, Lcom/android/server/appsearch/icing/proto/IndexDebugInfoProto;->getMainIndexInfo()Ljava/lang/String;

    .line 427
    .line 428
    .line 429
    move-result-object v0

    .line 430
    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 431
    .line 432
    .line 433
    invoke-virtual {p2}, Ljava/io/PrintWriter;->println()V

    .line 434
    .line 435
    .line 436
    invoke-virtual {p1}, Lcom/android/server/appsearch/icing/proto/DebugInfoProto;->getDocumentInfo()Lcom/android/server/appsearch/icing/proto/DocumentDebugInfoProto;

    .line 437
    .line 438
    .line 439
    move-result-object v0

    .line 440
    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    .line 441
    .line 442
    .line 443
    invoke-virtual {p2}, Ljava/io/PrintWriter;->println()V

    .line 444
    .line 445
    .line 446
    invoke-virtual {p1}, Lcom/android/server/appsearch/icing/proto/DebugInfoProto;->getSchemaInfo()Lcom/android/server/appsearch/icing/proto/SchemaDebugInfoProto;

    .line 447
    .line 448
    .line 449
    move-result-object p1

    .line 450
    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    .line 451
    .line 452
    .line 453
    invoke-virtual {p2}, Ljava/io/PrintWriter;->println()V

    .line 454
    .line 455
    .line 456
    invoke-static {}, Landroid/app/appsearch/AppSearchEnvironmentFactory;->getEnvironmentInstance()Landroid/app/appsearch/AppSearchEnvironment;

    .line 457
    .line 458
    .line 459
    move-result-object p1

    .line 460
    iget-object v0, p0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 461
    .line 462
    invoke-static {v0}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmContext(Lcom/android/server/appsearch/AppSearchManagerService;)Landroid/content/Context;

    .line 463
    .line 464
    .line 465
    move-result-object v0

    .line 466
    invoke-interface {p1, v0, p3}, Landroid/app/appsearch/AppSearchEnvironment;->getAppSearchDir(Landroid/content/Context;Landroid/os/UserHandle;)Ljava/io/File;

    .line 467
    .line 468
    .line 469
    move-result-object p1

    .line 470
    new-instance v0, Ljava/io/File;

    .line 471
    .line 472
    const-string v2, "data_migration_status"

    .line 473
    .line 474
    invoke-direct {v0, p1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 475
    .line 476
    .line 477
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    .line 478
    .line 479
    .line 480
    move-result p1
    :try_end_1e0
    .catch Ljava/lang/Exception; {:try_start_14d .. :try_end_1e0} :catch_168

    .line 481
    if-eqz p1, :cond_213

    .line 482
    .line 483
    :try_start_1e2
    new-instance p1, Lcom/android/server/appsearch/isolated_storage_service/DataMigrationStats;

    .line 484
    .line 485
    invoke-direct {p1}, Lcom/android/server/appsearch/isolated_storage_service/DataMigrationStats;-><init>()V

    .line 486
    .line 487
    .line 488
    invoke-static {v0}, Lcom/android/server/appsearch/indexer/PersistableBundleSettingsStore;->readBundle(Ljava/io/File;)Landroid/os/PersistableBundle;

    .line 489
    .line 490
    .line 491
    move-result-object v0

    .line 492
    iput-object v0, p1, Lcom/android/server/appsearch/isolated_storage_service/DataMigrationStats;->mBundle:Landroid/os/PersistableBundle;

    .line 493
    .line 494
    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V
    :try_end_1f0
    .catch Ljava/io/IOException; {:try_start_1e2 .. :try_end_1f0} :catch_1f1
    .catch Ljava/lang/Exception; {:try_start_1e2 .. :try_end_1f0} :catch_168

    .line 495
    .line 496
    .line 497
    goto :goto_213

    .line 498
    :catch_1f1
    move-exception p1

    .line 499
    :try_start_1f2
    const-string v0, "AppSearchManagerService"

    .line 500
    .line 501
    const-string v2, "Fail to read data migration stats."

    .line 502
    .line 503
    invoke-static {v0, v2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_1f9
    .catch Ljava/lang/Exception; {:try_start_1f2 .. :try_end_1f9} :catch_168

    .line 504
    .line 505
    .line 506
    goto :goto_213

    .line 507
    :catchall_1fa
    move-exception p1

    .line 508
    :try_start_1fb
    monitor-exit v3
    :try_end_1fc
    .catchall {:try_start_1fb .. :try_end_1fc} :catchall_1fa

    .line 509
    :try_start_1fc
    throw p1
    :try_end_1fd
    .catch Ljava/lang/Exception; {:try_start_1fc .. :try_end_1fd} :catch_168

    .line 510
    :goto_1fd
    new-instance v0, Ljava/lang/StringBuilder;

    .line 511
    .line 512
    const-string v2, "Unable to dump the internal state for the user: "

    .line 513
    .line 514
    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 515
    .line 516
    .line 517
    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 518
    .line 519
    .line 520
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 521
    .line 522
    .line 523
    move-result-object p3

    .line 524
    const-string v0, "AppSearchManagerService"

    .line 525
    .line 526
    invoke-static {v0, p3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 527
    .line 528
    .line 529
    invoke-virtual {p2, p3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 530
    .line 531
    .line 532
    :cond_213
    :goto_213
    const-string p1, "ContactsIndexer stats for "

    .line 533
    .line 534
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    .line 535
    .line 536
    .line 537
    move-result p3

    .line 538
    invoke-static {p3}, Landroid/os/UserHandle;->getUserHandleForUid(I)Landroid/os/UserHandle;

    .line 539
    .line 540
    .line 541
    move-result-object p3

    .line 542
    :try_start_21d
    new-instance v0, Ljava/lang/StringBuilder;

    .line 543
    .line 544
    invoke-direct {v0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 545
    .line 546
    .line 547
    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 548
    .line 549
    .line 550
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 551
    .line 552
    .line 553
    move-result-object p1

    .line 554
    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 555
    .line 556
    .line 557
    iget-object p1, p0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 558
    .line 559
    invoke-static {p1}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmLifecycle(Lcom/android/server/appsearch/AppSearchManagerService;)Lcom/android/server/appsearch/AppSearchModule$Lifecycle;

    .line 560
    .line 561
    .line 562
    move-result-object p1

    .line 563
    invoke-virtual {p1, p3, p2, v1}, Lcom/android/server/appsearch/AppSearchModule$Lifecycle;->dumpContactsIndexerForUser(Landroid/os/UserHandle;Ljava/io/PrintWriter;Z)V
    :try_end_235
    .catch Ljava/lang/Exception; {:try_start_21d .. :try_end_235} :catch_236

    .line 564
    .line 565
    .line 566
    goto :goto_24d

    .line 567
    :catch_236
    move-exception p1

    .line 568
    new-instance v0, Ljava/lang/StringBuilder;

    .line 569
    .line 570
    const-string v1, "Unable to dump the internal contacts indexer state for the user: "

    .line 571
    .line 572
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 573
    .line 574
    .line 575
    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 576
    .line 577
    .line 578
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 579
    .line 580
    .line 581
    move-result-object p3

    .line 582
    const-string v0, "AppSearchManagerService"

    .line 583
    .line 584
    invoke-static {v0, p3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 585
    .line 586
    .line 587
    invoke-virtual {p2, p3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 588
    .line 589
    .line 590
    :goto_24d
    const-string p1, "AppsIndexer stats for "

    .line 591
    .line 592
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    .line 593
    .line 594
    .line 595
    move-result p3

    .line 596
    invoke-static {p3}, Landroid/os/UserHandle;->getUserHandleForUid(I)Landroid/os/UserHandle;

    .line 597
    .line 598
    .line 599
    move-result-object p3

    .line 600
    :try_start_257
    new-instance v0, Ljava/lang/StringBuilder;

    .line 601
    .line 602
    invoke-direct {v0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 603
    .line 604
    .line 605
    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 606
    .line 607
    .line 608
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 609
    .line 610
    .line 611
    move-result-object p1

    .line 612
    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 613
    .line 614
    .line 615
    iget-object p1, p0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 616
    .line 617
    invoke-static {p1}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmLifecycle(Lcom/android/server/appsearch/AppSearchManagerService;)Lcom/android/server/appsearch/AppSearchModule$Lifecycle;

    .line 618
    .line 619
    .line 620
    move-result-object p1

    .line 621
    invoke-virtual {p1, p3, p2}, Lcom/android/server/appsearch/AppSearchModule$Lifecycle;->dumpAppsIndexerForUser(Landroid/os/UserHandle;Ljava/io/PrintWriter;)V
    :try_end_26f
    .catch Ljava/lang/Exception; {:try_start_257 .. :try_end_26f} :catch_270

    .line 622
    .line 623
    .line 624
    goto :goto_287

    .line 625
    :catch_270
    move-exception p1

    .line 626
    new-instance v0, Ljava/lang/StringBuilder;

    .line 627
    .line 628
    const-string v1, "Unable to dump the internal app indexer state for the user: "

    .line 629
    .line 630
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 631
    .line 632
    .line 633
    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 634
    .line 635
    .line 636
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 637
    .line 638
    .line 639
    move-result-object p3

    .line 640
    const-string v0, "AppSearchManagerService"

    .line 641
    .line 642
    invoke-static {v0, p3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 643
    .line 644
    .line 645
    invoke-virtual {p2, p3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 646
    .line 647
    .line 648
    :goto_287
    const-string p1, "AppOpenEventIndexer stats for "

    .line 649
    .line 650
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    .line 651
    .line 652
    .line 653
    move-result p3

    .line 654
    invoke-static {p3}, Landroid/os/UserHandle;->getUserHandleForUid(I)Landroid/os/UserHandle;

    .line 655
    .line 656
    .line 657
    move-result-object p3

    .line 658
    :try_start_291
    new-instance v0, Ljava/lang/StringBuilder;

    .line 659
    .line 660
    invoke-direct {v0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 661
    .line 662
    .line 663
    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 664
    .line 665
    .line 666
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 667
    .line 668
    .line 669
    move-result-object p1

    .line 670
    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 671
    .line 672
    .line 673
    iget-object p0, p0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 674
    .line 675
    invoke-static {p0}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmLifecycle(Lcom/android/server/appsearch/AppSearchManagerService;)Lcom/android/server/appsearch/AppSearchModule$Lifecycle;

    .line 676
    .line 677
    .line 678
    move-result-object p0

    .line 679
    invoke-virtual {p0, p3, p2}, Lcom/android/server/appsearch/AppSearchModule$Lifecycle;->dumpAppOpenEventIndexerForUser(Landroid/os/UserHandle;Ljava/io/PrintWriter;)V
    :try_end_2a9
    .catch Ljava/lang/Exception; {:try_start_291 .. :try_end_2a9} :catch_2aa

    .line 680
    .line 681
    .line 682
    goto :goto_2c1

    .line 683
    :catch_2aa
    move-exception p0

    .line 684
    new-instance p1, Ljava/lang/StringBuilder;

    .line 685
    .line 686
    const-string v0, "Unable to dump the internal app open event indexer state for the user: "

    .line 687
    .line 688
    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 689
    .line 690
    .line 691
    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 692
    .line 693
    .line 694
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 695
    .line 696
    .line 697
    move-result-object p1

    .line 698
    const-string p3, "AppSearchManagerService"

    .line 699
    .line 700
    invoke-static {p3, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 701
    .line 702
    .line 703
    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 704
    .line 705
    .line 706
    :goto_2c1
    return-void
.end method

.method public final getDocuments(Landroid/app/appsearch/aidl/GetDocumentsAidlRequest;Landroid/app/appsearch/aidl/IAppSearchBatchResultCallback;)V
    .registers 22

    .line 1
    move-object/from16 v1, p0

    .line 2
    .line 3
    move-object/from16 v4, p2

    .line 4
    .line 5
    invoke-static/range {p1 .. p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 6
    .line 7
    .line 8
    invoke-static {v4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 9
    .line 10
    .line 11
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 12
    .line 13
    .line 14
    move-result-wide v13

    .line 15
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 16
    .line 17
    .line 18
    move-result-wide v7

    .line 19
    iget-object v0, v1, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 20
    .line 21
    invoke-static {v0}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmServiceImplHelper(Lcom/android/server/appsearch/AppSearchManagerService;)Lcom/android/server/appsearch/util/ServiceImplHelper;

    .line 22
    .line 23
    .line 24
    move-result-object v0

    .line 25
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/GetDocumentsAidlRequest;->getCallerAttributionSource()Landroid/app/appsearch/aidl/AppSearchAttributionSource;

    .line 26
    .line 27
    .line 28
    move-result-object v2

    .line 29
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/GetDocumentsAidlRequest;->getUserHandle()Landroid/os/UserHandle;

    .line 30
    .line 31
    .line 32
    move-result-object v3

    .line 33
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 34
    .line 35
    .line 36
    const/4 v5, 0x0

    .line 37
    :try_start_24
    invoke-virtual {v0, v2, v3}, Lcom/android/server/appsearch/util/ServiceImplHelper;->verifyIncomingCall(Landroid/app/appsearch/aidl/AppSearchAttributionSource;Landroid/os/UserHandle;)Landroid/os/UserHandle;

    .line 38
    .line 39
    .line 40
    move-result-object v0
    :try_end_28
    .catchall {:try_start_24 .. :try_end_28} :catchall_2a

    .line 41
    move-object v3, v0

    .line 42
    goto :goto_2f

    .line 43
    :catchall_2a
    move-exception v0

    .line 44
    invoke-static {v4, v0}, Lcom/android/server/appsearch/util/ServiceImplHelper;->invokeCallbackOnError(Landroid/app/appsearch/aidl/IAppSearchBatchResultCallback;Ljava/lang/Throwable;)V

    .line 45
    .line 46
    .line 47
    move-object v3, v5

    .line 48
    :goto_2f
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/GetDocumentsAidlRequest;->getCallerAttributionSource()Landroid/app/appsearch/aidl/AppSearchAttributionSource;

    .line 49
    .line 50
    .line 51
    move-result-object v0

    .line 52
    invoke-virtual {v0}, Landroid/app/appsearch/aidl/AppSearchAttributionSource;->getPackageName()Ljava/lang/String;

    .line 53
    .line 54
    .line 55
    move-result-object v0

    .line 56
    if-nez v3, :cond_3b

    .line 57
    .line 58
    goto/16 :goto_148

    .line 59
    .line 60
    :cond_3b
    iget-object v2, v1, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 61
    .line 62
    invoke-static {v2}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmServiceImplHelper(Lcom/android/server/appsearch/AppSearchManagerService;)Lcom/android/server/appsearch/util/ServiceImplHelper;

    .line 63
    .line 64
    .line 65
    move-result-object v2

    .line 66
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/GetDocumentsAidlRequest;->isForEnterprise()Z

    .line 67
    .line 68
    .line 69
    move-result v6

    .line 70
    invoke-virtual {v2, v3, v6}, Lcom/android/server/appsearch/util/ServiceImplHelper;->getUserToQuery(Landroid/os/UserHandle;Z)Landroid/os/UserHandle;

    .line 71
    .line 72
    .line 73
    move-result-object v15

    .line 74
    if-nez v15, :cond_9c

    .line 75
    .line 76
    new-instance v0, Landroid/app/appsearch/AppSearchBatchResult$Builder;

    .line 77
    .line 78
    invoke-direct {v0}, Landroid/app/appsearch/AppSearchBatchResult$Builder;-><init>()V

    .line 79
    .line 80
    .line 81
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/GetDocumentsAidlRequest;->getGetByDocumentIdRequest()Landroid/app/appsearch/GetByDocumentIdRequest;

    .line 82
    .line 83
    .line 84
    move-result-object v1

    .line 85
    invoke-virtual {v1}, Landroid/app/appsearch/GetByDocumentIdRequest;->getNamespace()Ljava/lang/String;

    .line 86
    .line 87
    .line 88
    move-result-object v1

    .line 89
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/GetDocumentsAidlRequest;->getGetByDocumentIdRequest()Landroid/app/appsearch/GetByDocumentIdRequest;

    .line 90
    .line 91
    .line 92
    move-result-object v2

    .line 93
    invoke-virtual {v2}, Landroid/app/appsearch/GetByDocumentIdRequest;->getIds()Ljava/util/Set;

    .line 94
    .line 95
    .line 96
    move-result-object v2

    .line 97
    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 98
    .line 99
    .line 100
    move-result-object v2

    .line 101
    :goto_64
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 102
    .line 103
    .line 104
    move-result v3

    .line 105
    if-eqz v3, :cond_90

    .line 106
    .line 107
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 108
    .line 109
    .line 110
    move-result-object v3

    .line 111
    check-cast v3, Ljava/lang/String;

    .line 112
    .line 113
    new-instance v5, Ljava/lang/StringBuilder;

    .line 114
    .line 115
    const-string v6, "Document ("

    .line 116
    .line 117
    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 118
    .line 119
    .line 120
    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 121
    .line 122
    .line 123
    const-string v6, ", "

    .line 124
    .line 125
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 126
    .line 127
    .line 128
    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 129
    .line 130
    .line 131
    const-string v6, ") not found."

    .line 132
    .line 133
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 134
    .line 135
    .line 136
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 137
    .line 138
    .line 139
    move-result-object v5

    .line 140
    const/4 v6, 0x6

    .line 141
    invoke-virtual {v0, v3, v6, v5}, Landroid/app/appsearch/AppSearchBatchResult$Builder;->setFailure(Ljava/lang/Object;ILjava/lang/String;)Landroid/app/appsearch/AppSearchBatchResult$Builder;

    .line 142
    .line 143
    .line 144
    goto :goto_64

    .line 145
    :cond_90
    invoke-virtual {v0}, Landroid/app/appsearch/AppSearchBatchResult$Builder;->build()Landroid/app/appsearch/AppSearchBatchResult;

    .line 146
    .line 147
    .line 148
    move-result-object v0

    .line 149
    invoke-static {v0}, Landroid/app/appsearch/aidl/AppSearchBatchResultParcel;->fromStringToGenericDocumentParcel(Landroid/app/appsearch/AppSearchBatchResult;)Landroid/app/appsearch/aidl/AppSearchBatchResultParcel;

    .line 150
    .line 151
    .line 152
    move-result-object v0

    .line 153
    invoke-static {v4, v0}, Lcom/android/server/appsearch/util/ServiceImplHelper;->invokeCallbackOnResult(Landroid/app/appsearch/aidl/IAppSearchBatchResultCallback;Landroid/app/appsearch/aidl/AppSearchBatchResultParcel;)V

    .line 154
    .line 155
    .line 156
    return-void

    .line 157
    :cond_9c
    iget-object v2, v1, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 158
    .line 159
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/GetDocumentsAidlRequest;->getTargetPackageName()Ljava/lang/String;

    .line 160
    .line 161
    .line 162
    move-result-object v6

    .line 163
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/GetDocumentsAidlRequest;->isForEnterprise()Z

    .line 164
    .line 165
    .line 166
    move-result v9

    .line 167
    invoke-static {v2, v0, v6, v9}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$misGlobalCall(Lcom/android/server/appsearch/AppSearchManagerService;Ljava/lang/String;Ljava/lang/String;Z)Z

    .line 168
    .line 169
    .line 170
    move-result v2

    .line 171
    if-eqz v2, :cond_ad

    .line 172
    .line 173
    goto :goto_b1

    .line 174
    :cond_ad
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/GetDocumentsAidlRequest;->getDatabaseName()Ljava/lang/String;

    .line 175
    .line 176
    .line 177
    move-result-object v5

    .line 178
    :goto_b1
    if-eqz v2, :cond_b7

    .line 179
    .line 180
    const/16 v6, 0xf

    .line 181
    .line 182
    :goto_b5
    move v9, v2

    .line 183
    goto :goto_b9

    .line 184
    :cond_b7
    const/4 v6, 0x4

    .line 185
    goto :goto_b5

    .line 186
    :goto_b9
    iget-object v2, v1, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 187
    .line 188
    move-wide v10, v7

    .line 189
    move v7, v9

    .line 190
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/GetDocumentsAidlRequest;->getBinderCallStartTimeMillis()J

    .line 191
    .line 192
    .line 193
    move-result-wide v8

    .line 194
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/GetDocumentsAidlRequest;->getGetByDocumentIdRequest()Landroid/app/appsearch/GetByDocumentIdRequest;

    .line 195
    .line 196
    .line 197
    move-result-object v12

    .line 198
    invoke-virtual {v12}, Landroid/app/appsearch/GetByDocumentIdRequest;->getIds()Ljava/util/Set;

    .line 199
    .line 200
    .line 201
    move-result-object v12

    .line 202
    invoke-interface {v12}, Ljava/util/Set;->size()I

    .line 203
    .line 204
    .line 205
    move-result v12

    .line 206
    move-object/from16 v18, v3

    .line 207
    .line 208
    move-object v3, v0

    .line 209
    move v0, v7

    .line 210
    move-object/from16 v7, v18

    .line 211
    .line 212
    move/from16 v18, v6

    .line 213
    .line 214
    move-object v6, v4

    .line 215
    move-object v4, v5

    .line 216
    move/from16 v5, v18

    .line 217
    .line 218
    invoke-static/range {v2 .. v12}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$mcheckCallDenied(Lcom/android/server/appsearch/AppSearchManagerService;Ljava/lang/String;Ljava/lang/String;ILandroid/app/appsearch/aidl/IAppSearchBatchResultCallback;Landroid/os/UserHandle;JJI)Z

    .line 219
    .line 220
    .line 221
    move-result v2

    .line 222
    move-object v8, v4

    .line 223
    move-object v4, v6

    .line 224
    move v6, v5

    .line 225
    move-object v5, v3

    .line 226
    move-object v3, v7

    .line 227
    if-eqz v2, :cond_e5

    .line 228
    .line 229
    goto :goto_148

    .line 230
    :cond_e5
    new-instance v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 231
    .line 232
    invoke-direct {v2}, Landroid/app/appsearch/stats/BaseStats$Builder;-><init>()V

    .line 233
    .line 234
    .line 235
    move-object v12, v8

    .line 236
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 237
    .line 238
    .line 239
    move-result-wide v8

    .line 240
    iget-object v7, v1, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 241
    .line 242
    invoke-static {v7}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmExecutorManager(Lcom/android/server/appsearch/AppSearchManagerService;)Lcom/android/server/appsearch/util/ExecutorManager;

    .line 243
    .line 244
    .line 245
    move-result-object v7

    .line 246
    move-object/from16 v16, v7

    .line 247
    .line 248
    new-instance v7, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda14;

    .line 249
    .line 250
    move-object/from16 v17, v3

    .line 251
    .line 252
    const/4 v3, 0x0

    .line 253
    invoke-direct {v7, v3}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda14;-><init>(I)V

    .line 254
    .line 255
    .line 256
    iput-object v1, v7, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda14;->f$0:Lcom/android/server/appsearch/AppSearchManagerService$Stub;

    .line 257
    .line 258
    iput-object v15, v7, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda14;->f$1:Landroid/os/UserHandle;

    .line 259
    .line 260
    move-object/from16 v15, p1

    .line 261
    .line 262
    iput-object v15, v7, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda14;->f$2:Ljava/lang/Object;

    .line 263
    .line 264
    iput-boolean v0, v7, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda14;->f$3:Z

    .line 265
    .line 266
    iput-object v2, v7, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda14;->f$4:Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 267
    .line 268
    iput-object v4, v7, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda14;->f$5:Ljava/lang/Object;

    .line 269
    .line 270
    iput-wide v10, v7, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda14;->f$6:J

    .line 271
    .line 272
    iput-object v5, v7, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda14;->f$7:Ljava/lang/String;

    .line 273
    .line 274
    iput-wide v13, v7, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda14;->f$8:J

    .line 275
    .line 276
    iput v6, v7, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda14;->f$9:I

    .line 277
    .line 278
    iput-wide v8, v7, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda14;->f$10:J

    .line 279
    .line 280
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 281
    .line 282
    .line 283
    move-object/from16 v2, v16

    .line 284
    .line 285
    move-object/from16 v3, v17

    .line 286
    .line 287
    invoke-virtual/range {v2 .. v7}, Lcom/android/server/appsearch/util/ExecutorManager;->executeLambdaForUserAsync(Landroid/os/UserHandle;Landroid/app/appsearch/aidl/IAppSearchBatchResultCallback;Ljava/lang/String;ILjava/lang/Runnable;)Z

    .line 288
    .line 289
    .line 290
    move-result v0

    .line 291
    if-nez v0, :cond_148

    .line 292
    .line 293
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 294
    .line 295
    .line 296
    move-result-wide v13

    .line 297
    sub-long/2addr v13, v8

    .line 298
    long-to-int v9, v13

    .line 299
    iget-object v0, v1, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 300
    .line 301
    move-object/from16 v17, v3

    .line 302
    .line 303
    move-object v1, v5

    .line 304
    move v3, v6

    .line 305
    invoke-virtual {v15}, Landroid/app/appsearch/aidl/GetDocumentsAidlRequest;->getBinderCallStartTimeMillis()J

    .line 306
    .line 307
    .line 308
    move-result-wide v5

    .line 309
    invoke-virtual {v15}, Landroid/app/appsearch/aidl/GetDocumentsAidlRequest;->getGetByDocumentIdRequest()Landroid/app/appsearch/GetByDocumentIdRequest;

    .line 310
    .line 311
    .line 312
    move-result-object v2

    .line 313
    invoke-virtual {v2}, Landroid/app/appsearch/GetByDocumentIdRequest;->getIds()Ljava/util/Set;

    .line 314
    .line 315
    .line 316
    move-result-object v2

    .line 317
    invoke-interface {v2}, Ljava/util/Set;->size()I

    .line 318
    .line 319
    .line 320
    move-result v2

    .line 321
    move-wide v7, v10

    .line 322
    move-object/from16 v4, v17

    .line 323
    .line 324
    move v10, v2

    .line 325
    move-object v2, v12

    .line 326
    invoke-static/range {v0 .. v10}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$mlogRateLimitedOrCallDeniedCallStats(Lcom/android/server/appsearch/AppSearchManagerService;Ljava/lang/String;Ljava/lang/String;ILandroid/os/UserHandle;JJII)V

    .line 327
    .line 328
    .line 329
    :cond_148
    :goto_148
    return-void
.end method

.method public final getNamespaces(Landroid/app/appsearch/aidl/GetNamespacesAidlRequest;Landroid/app/appsearch/aidl/IAppSearchResultCallback;)V
    .registers 19

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v3, p2

    .line 4
    .line 5
    invoke-static/range {p1 .. p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 6
    .line 7
    .line 8
    invoke-static {v3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 9
    .line 10
    .line 11
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 12
    .line 13
    .line 14
    move-result-wide v12

    .line 15
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 16
    .line 17
    .line 18
    move-result-wide v7

    .line 19
    iget-object v1, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 20
    .line 21
    invoke-static {v1}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmServiceImplHelper(Lcom/android/server/appsearch/AppSearchManagerService;)Lcom/android/server/appsearch/util/ServiceImplHelper;

    .line 22
    .line 23
    .line 24
    move-result-object v1

    .line 25
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/GetNamespacesAidlRequest;->getCallerAttributionSource()Landroid/app/appsearch/aidl/AppSearchAttributionSource;

    .line 26
    .line 27
    .line 28
    move-result-object v2

    .line 29
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/GetNamespacesAidlRequest;->getUserHandle()Landroid/os/UserHandle;

    .line 30
    .line 31
    .line 32
    move-result-object v4

    .line 33
    invoke-virtual {v1, v2, v4, v3}, Lcom/android/server/appsearch/util/ServiceImplHelper;->verifyIncomingCallWithCallback(Landroid/app/appsearch/aidl/AppSearchAttributionSource;Landroid/os/UserHandle;Landroid/app/appsearch/aidl/IAppSearchResultCallback;)Landroid/os/UserHandle;

    .line 34
    .line 35
    .line 36
    move-result-object v2

    .line 37
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/GetNamespacesAidlRequest;->getCallerAttributionSource()Landroid/app/appsearch/aidl/AppSearchAttributionSource;

    .line 38
    .line 39
    .line 40
    move-result-object v1

    .line 41
    invoke-virtual {v1}, Landroid/app/appsearch/aidl/AppSearchAttributionSource;->getPackageName()Ljava/lang/String;

    .line 42
    .line 43
    .line 44
    move-result-object v1

    .line 45
    if-nez v2, :cond_30

    .line 46
    .line 47
    goto/16 :goto_a4

    .line 48
    .line 49
    :cond_30
    move-object v4, v1

    .line 50
    iget-object v1, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 51
    .line 52
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/GetNamespacesAidlRequest;->getDatabaseName()Ljava/lang/String;

    .line 53
    .line 54
    .line 55
    move-result-object v3

    .line 56
    move-wide v9, v7

    .line 57
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/GetNamespacesAidlRequest;->getBinderCallStartTimeMillis()J

    .line 58
    .line 59
    .line 60
    move-result-wide v7

    .line 61
    const/4 v11, 0x1

    .line 62
    move-object v6, v2

    .line 63
    move-object v2, v4

    .line 64
    const/16 v4, 0x13

    .line 65
    .line 66
    move-object/from16 v5, p2

    .line 67
    .line 68
    invoke-static/range {v1 .. v11}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$mcheckCallDenied(Lcom/android/server/appsearch/AppSearchManagerService;Ljava/lang/String;Ljava/lang/String;ILandroid/app/appsearch/aidl/IAppSearchResultCallback;Landroid/os/UserHandle;JJI)Z

    .line 69
    .line 70
    .line 71
    move-result v1

    .line 72
    move-object v3, v5

    .line 73
    if-eqz v1, :cond_4b

    .line 74
    .line 75
    goto :goto_a4

    .line 76
    :cond_4b
    new-instance v1, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 77
    .line 78
    invoke-direct {v1}, Landroid/app/appsearch/stats/BaseStats$Builder;-><init>()V

    .line 79
    .line 80
    .line 81
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 82
    .line 83
    .line 84
    move-result-wide v7

    .line 85
    iget-object v4, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 86
    .line 87
    invoke-static {v4}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmExecutorManager(Lcom/android/server/appsearch/AppSearchManagerService;)Lcom/android/server/appsearch/util/ExecutorManager;

    .line 88
    .line 89
    .line 90
    move-result-object v4

    .line 91
    new-instance v5, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;

    .line 92
    .line 93
    const/4 v11, 0x7

    .line 94
    invoke-direct {v5, v11}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;-><init>(I)V

    .line 95
    .line 96
    .line 97
    iput-object v0, v5, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$0:Lcom/android/server/appsearch/AppSearchManagerService$Stub;

    .line 98
    .line 99
    iput-object v6, v5, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$1:Landroid/os/UserHandle;

    .line 100
    .line 101
    iput-object v2, v5, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$3:Ljava/lang/String;

    .line 102
    .line 103
    move-object/from16 v11, p1

    .line 104
    .line 105
    iput-object v11, v5, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$2:Ljava/lang/Object;

    .line 106
    .line 107
    iput-object v1, v5, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$4:Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 108
    .line 109
    iput-object v3, v5, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$5:Ljava/lang/Object;

    .line 110
    .line 111
    iput-wide v9, v5, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$6:J

    .line 112
    .line 113
    iput-wide v12, v5, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$7:J

    .line 114
    .line 115
    iput-wide v7, v5, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$8:J

    .line 116
    .line 117
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 118
    .line 119
    .line 120
    move-object v1, v2

    .line 121
    move-object v2, v6

    .line 122
    move-object v6, v5

    .line 123
    const/16 v5, 0x13

    .line 124
    .line 125
    move-object v14, v4

    .line 126
    move-object v4, v1

    .line 127
    move-object v1, v14

    .line 128
    invoke-virtual/range {v1 .. v6}, Lcom/android/server/appsearch/util/ExecutorManager;->executeLambdaForUserAsync(Landroid/os/UserHandle;Landroid/app/appsearch/aidl/IAppSearchResultCallback;Ljava/lang/String;ILjava/lang/Runnable;)Z

    .line 129
    .line 130
    .line 131
    move-result v1

    .line 132
    move-object v6, v2

    .line 133
    move-object v2, v4

    .line 134
    if-nez v1, :cond_a4

    .line 135
    .line 136
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 137
    .line 138
    .line 139
    move-result-wide v3

    .line 140
    sub-long/2addr v3, v7

    .line 141
    long-to-int v1, v3

    .line 142
    iget-object v0, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 143
    .line 144
    move-object v4, v2

    .line 145
    invoke-virtual {v11}, Landroid/app/appsearch/aidl/GetNamespacesAidlRequest;->getDatabaseName()Ljava/lang/String;

    .line 146
    .line 147
    .line 148
    move-result-object v2

    .line 149
    invoke-virtual {v11}, Landroid/app/appsearch/aidl/GetNamespacesAidlRequest;->getBinderCallStartTimeMillis()J

    .line 150
    .line 151
    .line 152
    move-result-wide v7

    .line 153
    move-wide v14, v9

    .line 154
    move v9, v1

    .line 155
    move-object v1, v4

    .line 156
    move-object v4, v6

    .line 157
    move-wide v5, v7

    .line 158
    move-wide v7, v14

    .line 159
    const/4 v10, 0x1

    .line 160
    const/16 v3, 0x13

    .line 161
    .line 162
    invoke-static/range {v0 .. v10}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$mlogRateLimitedOrCallDeniedCallStats(Lcom/android/server/appsearch/AppSearchManagerService;Ljava/lang/String;Ljava/lang/String;ILandroid/os/UserHandle;JJII)V

    .line 163
    .line 164
    .line 165
    :cond_a4
    :goto_a4
    return-void
.end method

.method public final getNextPage(Landroid/app/appsearch/aidl/GetNextPageAidlRequest;Landroid/app/appsearch/aidl/IAppSearchResultCallback;)V
    .registers 22

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v3, p2

    .line 4
    .line 5
    invoke-static/range {p1 .. p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 6
    .line 7
    .line 8
    invoke-static {v3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 9
    .line 10
    .line 11
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 12
    .line 13
    .line 14
    move-result-wide v12

    .line 15
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 16
    .line 17
    .line 18
    move-result-wide v7

    .line 19
    iget-object v1, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 20
    .line 21
    invoke-static {v1}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmServiceImplHelper(Lcom/android/server/appsearch/AppSearchManagerService;)Lcom/android/server/appsearch/util/ServiceImplHelper;

    .line 22
    .line 23
    .line 24
    move-result-object v1

    .line 25
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/GetNextPageAidlRequest;->getCallerAttributionSource()Landroid/app/appsearch/aidl/AppSearchAttributionSource;

    .line 26
    .line 27
    .line 28
    move-result-object v2

    .line 29
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/GetNextPageAidlRequest;->getUserHandle()Landroid/os/UserHandle;

    .line 30
    .line 31
    .line 32
    move-result-object v4

    .line 33
    invoke-virtual {v1, v2, v4, v3}, Lcom/android/server/appsearch/util/ServiceImplHelper;->verifyIncomingCallWithCallback(Landroid/app/appsearch/aidl/AppSearchAttributionSource;Landroid/os/UserHandle;Landroid/app/appsearch/aidl/IAppSearchResultCallback;)Landroid/os/UserHandle;

    .line 34
    .line 35
    .line 36
    move-result-object v2

    .line 37
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/GetNextPageAidlRequest;->getCallerAttributionSource()Landroid/app/appsearch/aidl/AppSearchAttributionSource;

    .line 38
    .line 39
    .line 40
    move-result-object v1

    .line 41
    invoke-virtual {v1}, Landroid/app/appsearch/aidl/AppSearchAttributionSource;->getPackageName()Ljava/lang/String;

    .line 42
    .line 43
    .line 44
    move-result-object v1

    .line 45
    if-nez v2, :cond_30

    .line 46
    .line 47
    goto/16 :goto_df

    .line 48
    .line 49
    :cond_30
    iget-object v4, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 50
    .line 51
    invoke-static {v4}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmServiceImplHelper(Lcom/android/server/appsearch/AppSearchManagerService;)Lcom/android/server/appsearch/util/ServiceImplHelper;

    .line 52
    .line 53
    .line 54
    move-result-object v4

    .line 55
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/GetNextPageAidlRequest;->isForEnterprise()Z

    .line 56
    .line 57
    .line 58
    move-result v5

    .line 59
    invoke-virtual {v4, v2, v5}, Lcom/android/server/appsearch/util/ServiceImplHelper;->getUserToQuery(Landroid/os/UserHandle;Z)Landroid/os/UserHandle;

    .line 60
    .line 61
    .line 62
    move-result-object v14

    .line 63
    if-nez v14, :cond_4d

    .line 64
    .line 65
    new-instance v0, Landroid/app/appsearch/SearchResultPage;

    .line 66
    .line 67
    invoke-direct {v0}, Landroid/app/appsearch/SearchResultPage;-><init>()V

    .line 68
    .line 69
    .line 70
    invoke-static {v0}, Landroid/app/appsearch/aidl/AppSearchResultParcel;->fromSearchResultPage(Landroid/app/appsearch/SearchResultPage;)Landroid/app/appsearch/aidl/AppSearchResultParcel;

    .line 71
    .line 72
    .line 73
    move-result-object v0

    .line 74
    invoke-static {v3, v0}, Lcom/android/server/appsearch/util/ServiceImplHelper;->invokeCallbackOnResult(Landroid/app/appsearch/aidl/IAppSearchResultCallback;Landroid/app/appsearch/aidl/AppSearchResultParcel;)V

    .line 75
    .line 76
    .line 77
    return-void

    .line 78
    :cond_4d
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/GetNextPageAidlRequest;->getDatabaseName()Ljava/lang/String;

    .line 79
    .line 80
    .line 81
    move-result-object v4

    .line 82
    const/4 v15, 0x1

    .line 83
    if-eqz v4, :cond_5d

    .line 84
    .line 85
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/GetNextPageAidlRequest;->isForEnterprise()Z

    .line 86
    .line 87
    .line 88
    move-result v4

    .line 89
    if-eqz v4, :cond_5b

    .line 90
    .line 91
    goto :goto_5d

    .line 92
    :cond_5b
    const/4 v4, 0x0

    .line 93
    goto :goto_5e

    .line 94
    :cond_5d
    :goto_5d
    move v4, v15

    .line 95
    :goto_5e
    if-eqz v4, :cond_65

    .line 96
    .line 97
    const/16 v5, 0x1e

    .line 98
    .line 99
    :goto_62
    move-object v6, v2

    .line 100
    move-object v2, v1

    .line 101
    goto :goto_68

    .line 102
    :cond_65
    const/16 v5, 0x14

    .line 103
    .line 104
    goto :goto_62

    .line 105
    :goto_68
    iget-object v1, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 106
    .line 107
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/GetNextPageAidlRequest;->getDatabaseName()Ljava/lang/String;

    .line 108
    .line 109
    .line 110
    move-result-object v3

    .line 111
    move-wide v9, v7

    .line 112
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/GetNextPageAidlRequest;->getBinderCallStartTimeMillis()J

    .line 113
    .line 114
    .line 115
    move-result-wide v7

    .line 116
    const/4 v11, 0x1

    .line 117
    move/from16 v16, v4

    .line 118
    .line 119
    move v4, v5

    .line 120
    move-object/from16 v5, p2

    .line 121
    .line 122
    invoke-static/range {v1 .. v11}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$mcheckCallDenied(Lcom/android/server/appsearch/AppSearchManagerService;Ljava/lang/String;Ljava/lang/String;ILandroid/app/appsearch/aidl/IAppSearchResultCallback;Landroid/os/UserHandle;JJI)Z

    .line 123
    .line 124
    .line 125
    move-result v1

    .line 126
    move-object v3, v5

    .line 127
    if-eqz v1, :cond_82

    .line 128
    .line 129
    goto/16 :goto_df

    .line 130
    .line 131
    :cond_82
    new-instance v1, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 132
    .line 133
    invoke-direct {v1}, Landroid/app/appsearch/stats/BaseStats$Builder;-><init>()V

    .line 134
    .line 135
    .line 136
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 137
    .line 138
    .line 139
    move-result-wide v7

    .line 140
    iget-object v5, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 141
    .line 142
    invoke-static {v5}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmExecutorManager(Lcom/android/server/appsearch/AppSearchManagerService;)Lcom/android/server/appsearch/util/ExecutorManager;

    .line 143
    .line 144
    .line 145
    move-result-object v5

    .line 146
    move-object v11, v6

    .line 147
    new-instance v6, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda14;

    .line 148
    .line 149
    invoke-direct {v6, v15}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda14;-><init>(I)V

    .line 150
    .line 151
    .line 152
    iput-object v0, v6, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda14;->f$0:Lcom/android/server/appsearch/AppSearchManagerService$Stub;

    .line 153
    .line 154
    move/from16 v15, v16

    .line 155
    .line 156
    iput-boolean v15, v6, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda14;->f$3:Z

    .line 157
    .line 158
    iput-object v2, v6, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda14;->f$7:Ljava/lang/String;

    .line 159
    .line 160
    move-object/from16 v15, p1

    .line 161
    .line 162
    iput-object v15, v6, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda14;->f$2:Ljava/lang/Object;

    .line 163
    .line 164
    iput-object v14, v6, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda14;->f$1:Landroid/os/UserHandle;

    .line 165
    .line 166
    iput-object v1, v6, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda14;->f$4:Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 167
    .line 168
    iput-object v3, v6, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda14;->f$5:Ljava/lang/Object;

    .line 169
    .line 170
    iput-wide v9, v6, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda14;->f$6:J

    .line 171
    .line 172
    iput-wide v12, v6, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda14;->f$8:J

    .line 173
    .line 174
    iput v4, v6, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda14;->f$9:I

    .line 175
    .line 176
    iput-wide v7, v6, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda14;->f$10:J

    .line 177
    .line 178
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 179
    .line 180
    .line 181
    move-object v1, v5

    .line 182
    move v5, v4

    .line 183
    move-object v4, v2

    .line 184
    move-object v2, v11

    .line 185
    invoke-virtual/range {v1 .. v6}, Lcom/android/server/appsearch/util/ExecutorManager;->executeLambdaForUserAsync(Landroid/os/UserHandle;Landroid/app/appsearch/aidl/IAppSearchResultCallback;Ljava/lang/String;ILjava/lang/Runnable;)Z

    .line 186
    .line 187
    .line 188
    move-result v1

    .line 189
    move-object v6, v2

    .line 190
    move-object v2, v4

    .line 191
    move v4, v5

    .line 192
    if-nez v1, :cond_df

    .line 193
    .line 194
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 195
    .line 196
    .line 197
    move-result-wide v11

    .line 198
    sub-long/2addr v11, v7

    .line 199
    long-to-int v1, v11

    .line 200
    iget-object v0, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 201
    .line 202
    move-wide v7, v9

    .line 203
    move v9, v1

    .line 204
    move-object v1, v2

    .line 205
    invoke-virtual {v15}, Landroid/app/appsearch/aidl/GetNextPageAidlRequest;->getDatabaseName()Ljava/lang/String;

    .line 206
    .line 207
    .line 208
    move-result-object v2

    .line 209
    invoke-virtual {v15}, Landroid/app/appsearch/aidl/GetNextPageAidlRequest;->getBinderCallStartTimeMillis()J

    .line 210
    .line 211
    .line 212
    move-result-wide v10

    .line 213
    move-wide/from16 v17, v10

    .line 214
    .line 215
    move-object v11, v6

    .line 216
    move-wide/from16 v5, v17

    .line 217
    .line 218
    const/4 v10, 0x1

    .line 219
    move v3, v4

    .line 220
    move-object v4, v11

    .line 221
    invoke-static/range {v0 .. v10}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$mlogRateLimitedOrCallDeniedCallStats(Lcom/android/server/appsearch/AppSearchManagerService;Ljava/lang/String;Ljava/lang/String;ILandroid/os/UserHandle;JJII)V

    .line 222
    .line 223
    .line 224
    :cond_df
    :goto_df
    return-void
.end method

.method public final getSchema(Landroid/app/appsearch/aidl/GetSchemaAidlRequest;Landroid/app/appsearch/aidl/IAppSearchResultCallback;)V
    .registers 21

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v3, p2

    .line 4
    .line 5
    invoke-static/range {p1 .. p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 6
    .line 7
    .line 8
    invoke-static {v3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 9
    .line 10
    .line 11
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 12
    .line 13
    .line 14
    move-result-wide v12

    .line 15
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 16
    .line 17
    .line 18
    move-result-wide v7

    .line 19
    iget-object v1, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 20
    .line 21
    invoke-static {v1}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmServiceImplHelper(Lcom/android/server/appsearch/AppSearchManagerService;)Lcom/android/server/appsearch/util/ServiceImplHelper;

    .line 22
    .line 23
    .line 24
    move-result-object v1

    .line 25
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/GetSchemaAidlRequest;->getCallerAttributionSource()Landroid/app/appsearch/aidl/AppSearchAttributionSource;

    .line 26
    .line 27
    .line 28
    move-result-object v2

    .line 29
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/GetSchemaAidlRequest;->getUserHandle()Landroid/os/UserHandle;

    .line 30
    .line 31
    .line 32
    move-result-object v4

    .line 33
    invoke-virtual {v1, v2, v4, v3}, Lcom/android/server/appsearch/util/ServiceImplHelper;->verifyIncomingCallWithCallback(Landroid/app/appsearch/aidl/AppSearchAttributionSource;Landroid/os/UserHandle;Landroid/app/appsearch/aidl/IAppSearchResultCallback;)Landroid/os/UserHandle;

    .line 34
    .line 35
    .line 36
    move-result-object v2

    .line 37
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/GetSchemaAidlRequest;->getCallerAttributionSource()Landroid/app/appsearch/aidl/AppSearchAttributionSource;

    .line 38
    .line 39
    .line 40
    move-result-object v1

    .line 41
    invoke-virtual {v1}, Landroid/app/appsearch/aidl/AppSearchAttributionSource;->getPackageName()Ljava/lang/String;

    .line 42
    .line 43
    .line 44
    move-result-object v1

    .line 45
    if-nez v2, :cond_30

    .line 46
    .line 47
    goto/16 :goto_df

    .line 48
    .line 49
    :cond_30
    iget-object v4, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 50
    .line 51
    invoke-static {v4}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmServiceImplHelper(Lcom/android/server/appsearch/AppSearchManagerService;)Lcom/android/server/appsearch/util/ServiceImplHelper;

    .line 52
    .line 53
    .line 54
    move-result-object v4

    .line 55
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/GetSchemaAidlRequest;->isForEnterprise()Z

    .line 56
    .line 57
    .line 58
    move-result v5

    .line 59
    invoke-virtual {v4, v2, v5}, Lcom/android/server/appsearch/util/ServiceImplHelper;->getUserToQuery(Landroid/os/UserHandle;Z)Landroid/os/UserHandle;

    .line 60
    .line 61
    .line 62
    move-result-object v14

    .line 63
    if-nez v14, :cond_51

    .line 64
    .line 65
    new-instance v0, Landroid/app/appsearch/GetSchemaResponse$Builder;

    .line 66
    .line 67
    invoke-direct {v0}, Landroid/app/appsearch/GetSchemaResponse$Builder;-><init>()V

    .line 68
    .line 69
    .line 70
    invoke-virtual {v0}, Landroid/app/appsearch/GetSchemaResponse$Builder;->build()Landroid/app/appsearch/GetSchemaResponse;

    .line 71
    .line 72
    .line 73
    move-result-object v0

    .line 74
    invoke-static {v0}, Landroid/app/appsearch/aidl/AppSearchResultParcel;->fromGetSchemaResponse(Landroid/app/appsearch/GetSchemaResponse;)Landroid/app/appsearch/aidl/AppSearchResultParcel;

    .line 75
    .line 76
    .line 77
    move-result-object v0

    .line 78
    invoke-static {v3, v0}, Lcom/android/server/appsearch/util/ServiceImplHelper;->invokeCallbackOnResult(Landroid/app/appsearch/aidl/IAppSearchResultCallback;Landroid/app/appsearch/aidl/AppSearchResultParcel;)V

    .line 79
    .line 80
    .line 81
    return-void

    .line 82
    :cond_51
    iget-object v4, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 83
    .line 84
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/GetSchemaAidlRequest;->getTargetPackageName()Ljava/lang/String;

    .line 85
    .line 86
    .line 87
    move-result-object v5

    .line 88
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/GetSchemaAidlRequest;->isForEnterprise()Z

    .line 89
    .line 90
    .line 91
    move-result v6

    .line 92
    invoke-static {v4, v1, v5, v6}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$misGlobalCall(Lcom/android/server/appsearch/AppSearchManagerService;Ljava/lang/String;Ljava/lang/String;Z)Z

    .line 93
    .line 94
    .line 95
    move-result v4

    .line 96
    if-eqz v4, :cond_63

    .line 97
    .line 98
    const/4 v5, 0x0

    .line 99
    goto :goto_67

    .line 100
    :cond_63
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/GetSchemaAidlRequest;->getDatabaseName()Ljava/lang/String;

    .line 101
    .line 102
    .line 103
    move-result-object v5

    .line 104
    :goto_67
    if-eqz v4, :cond_6e

    .line 105
    .line 106
    const/16 v4, 0x11

    .line 107
    .line 108
    :goto_6b
    move-object v6, v2

    .line 109
    move-object v2, v1

    .line 110
    goto :goto_71

    .line 111
    :cond_6e
    const/16 v4, 0x12

    .line 112
    .line 113
    goto :goto_6b

    .line 114
    :goto_71
    iget-object v1, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 115
    .line 116
    move-wide v9, v7

    .line 117
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/GetSchemaAidlRequest;->getBinderCallStartTimeMillis()J

    .line 118
    .line 119
    .line 120
    move-result-wide v7

    .line 121
    const/4 v11, 0x1

    .line 122
    move-object/from16 v17, v5

    .line 123
    .line 124
    move-object v5, v3

    .line 125
    move-object/from16 v3, v17

    .line 126
    .line 127
    invoke-static/range {v1 .. v11}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$mcheckCallDenied(Lcom/android/server/appsearch/AppSearchManagerService;Ljava/lang/String;Ljava/lang/String;ILandroid/app/appsearch/aidl/IAppSearchResultCallback;Landroid/os/UserHandle;JJI)Z

    .line 128
    .line 129
    .line 130
    move-result v1

    .line 131
    move-object v7, v3

    .line 132
    move-object v3, v5

    .line 133
    if-eqz v1, :cond_87

    .line 134
    .line 135
    goto :goto_df

    .line 136
    :cond_87
    new-instance v1, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 137
    .line 138
    invoke-direct {v1}, Landroid/app/appsearch/stats/BaseStats$Builder;-><init>()V

    .line 139
    .line 140
    .line 141
    move-object v11, v7

    .line 142
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 143
    .line 144
    .line 145
    move-result-wide v7

    .line 146
    iget-object v5, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 147
    .line 148
    invoke-static {v5}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmExecutorManager(Lcom/android/server/appsearch/AppSearchManagerService;)Lcom/android/server/appsearch/util/ExecutorManager;

    .line 149
    .line 150
    .line 151
    move-result-object v5

    .line 152
    move-object v15, v6

    .line 153
    new-instance v6, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda2;

    .line 154
    .line 155
    move-object/from16 v16, v5

    .line 156
    .line 157
    const/4 v5, 0x0

    .line 158
    invoke-direct {v6, v5}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda2;-><init>(I)V

    .line 159
    .line 160
    .line 161
    iput-object v0, v6, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda2;->f$0:Lcom/android/server/appsearch/AppSearchManagerService$Stub;

    .line 162
    .line 163
    iput-object v14, v6, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda2;->f$1:Landroid/os/UserHandle;

    .line 164
    .line 165
    iput-object v2, v6, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda2;->f$2:Ljava/lang/String;

    .line 166
    .line 167
    move-object/from16 v14, p1

    .line 168
    .line 169
    iput-object v14, v6, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda2;->f$3:Ljava/lang/Object;

    .line 170
    .line 171
    iput-object v1, v6, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda2;->f$4:Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 172
    .line 173
    iput-object v3, v6, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda2;->f$5:Landroid/app/appsearch/aidl/IAppSearchResultCallback;

    .line 174
    .line 175
    iput-wide v9, v6, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda2;->f$6:J

    .line 176
    .line 177
    iput-wide v12, v6, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda2;->f$7:J

    .line 178
    .line 179
    iput v4, v6, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda2;->f$8:I

    .line 180
    .line 181
    iput-wide v7, v6, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda2;->f$9:J

    .line 182
    .line 183
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 184
    .line 185
    .line 186
    move v5, v4

    .line 187
    move-object/from16 v1, v16

    .line 188
    .line 189
    move-object v4, v2

    .line 190
    move-object v2, v15

    .line 191
    invoke-virtual/range {v1 .. v6}, Lcom/android/server/appsearch/util/ExecutorManager;->executeLambdaForUserAsync(Landroid/os/UserHandle;Landroid/app/appsearch/aidl/IAppSearchResultCallback;Ljava/lang/String;ILjava/lang/Runnable;)Z

    .line 192
    .line 193
    .line 194
    move-result v1

    .line 195
    move-object v6, v2

    .line 196
    move-object v2, v4

    .line 197
    move v4, v5

    .line 198
    if-nez v1, :cond_df

    .line 199
    .line 200
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 201
    .line 202
    .line 203
    move-result-wide v12

    .line 204
    sub-long/2addr v12, v7

    .line 205
    long-to-int v1, v12

    .line 206
    iget-object v0, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 207
    .line 208
    invoke-virtual {v14}, Landroid/app/appsearch/aidl/GetSchemaAidlRequest;->getBinderCallStartTimeMillis()J

    .line 209
    .line 210
    .line 211
    move-result-wide v7

    .line 212
    move-object v15, v6

    .line 213
    move-wide v5, v7

    .line 214
    move-wide v7, v9

    .line 215
    const/4 v10, 0x1

    .line 216
    move v9, v1

    .line 217
    move-object v1, v2

    .line 218
    move v3, v4

    .line 219
    move-object v2, v11

    .line 220
    move-object v4, v15

    .line 221
    invoke-static/range {v0 .. v10}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$mlogRateLimitedOrCallDeniedCallStats(Lcom/android/server/appsearch/AppSearchManagerService;Ljava/lang/String;Ljava/lang/String;ILandroid/os/UserHandle;JJII)V

    .line 222
    .line 223
    .line 224
    :cond_df
    :goto_df
    return-void
.end method

.method public final getStorageInfo(Landroid/app/appsearch/aidl/GetStorageInfoAidlRequest;Landroid/app/appsearch/aidl/IAppSearchResultCallback;)V
    .registers 19

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v3, p2

    .line 4
    .line 5
    invoke-static/range {p1 .. p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 6
    .line 7
    .line 8
    invoke-static {v3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 9
    .line 10
    .line 11
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 12
    .line 13
    .line 14
    move-result-wide v12

    .line 15
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 16
    .line 17
    .line 18
    move-result-wide v7

    .line 19
    iget-object v1, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 20
    .line 21
    invoke-static {v1}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmServiceImplHelper(Lcom/android/server/appsearch/AppSearchManagerService;)Lcom/android/server/appsearch/util/ServiceImplHelper;

    .line 22
    .line 23
    .line 24
    move-result-object v1

    .line 25
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/GetStorageInfoAidlRequest;->getCallerAttributionSource()Landroid/app/appsearch/aidl/AppSearchAttributionSource;

    .line 26
    .line 27
    .line 28
    move-result-object v2

    .line 29
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/GetStorageInfoAidlRequest;->getUserHandle()Landroid/os/UserHandle;

    .line 30
    .line 31
    .line 32
    move-result-object v4

    .line 33
    invoke-virtual {v1, v2, v4, v3}, Lcom/android/server/appsearch/util/ServiceImplHelper;->verifyIncomingCallWithCallback(Landroid/app/appsearch/aidl/AppSearchAttributionSource;Landroid/os/UserHandle;Landroid/app/appsearch/aidl/IAppSearchResultCallback;)Landroid/os/UserHandle;

    .line 34
    .line 35
    .line 36
    move-result-object v2

    .line 37
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/GetStorageInfoAidlRequest;->getCallerAttributionSource()Landroid/app/appsearch/aidl/AppSearchAttributionSource;

    .line 38
    .line 39
    .line 40
    move-result-object v1

    .line 41
    invoke-virtual {v1}, Landroid/app/appsearch/aidl/AppSearchAttributionSource;->getPackageName()Ljava/lang/String;

    .line 42
    .line 43
    .line 44
    move-result-object v1

    .line 45
    if-nez v2, :cond_30

    .line 46
    .line 47
    goto/16 :goto_a4

    .line 48
    .line 49
    :cond_30
    move-object v4, v1

    .line 50
    iget-object v1, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 51
    .line 52
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/GetStorageInfoAidlRequest;->getDatabaseName()Ljava/lang/String;

    .line 53
    .line 54
    .line 55
    move-result-object v3

    .line 56
    move-wide v9, v7

    .line 57
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/GetStorageInfoAidlRequest;->getBinderCallStartTimeMillis()J

    .line 58
    .line 59
    .line 60
    move-result-wide v7

    .line 61
    const/4 v11, 0x1

    .line 62
    move-object v6, v2

    .line 63
    move-object v2, v4

    .line 64
    const/16 v4, 0x1b

    .line 65
    .line 66
    move-object/from16 v5, p2

    .line 67
    .line 68
    invoke-static/range {v1 .. v11}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$mcheckCallDenied(Lcom/android/server/appsearch/AppSearchManagerService;Ljava/lang/String;Ljava/lang/String;ILandroid/app/appsearch/aidl/IAppSearchResultCallback;Landroid/os/UserHandle;JJI)Z

    .line 69
    .line 70
    .line 71
    move-result v1

    .line 72
    move-object v3, v5

    .line 73
    if-eqz v1, :cond_4b

    .line 74
    .line 75
    goto :goto_a4

    .line 76
    :cond_4b
    new-instance v1, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 77
    .line 78
    invoke-direct {v1}, Landroid/app/appsearch/stats/BaseStats$Builder;-><init>()V

    .line 79
    .line 80
    .line 81
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 82
    .line 83
    .line 84
    move-result-wide v7

    .line 85
    iget-object v4, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 86
    .line 87
    invoke-static {v4}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmExecutorManager(Lcom/android/server/appsearch/AppSearchManagerService;)Lcom/android/server/appsearch/util/ExecutorManager;

    .line 88
    .line 89
    .line 90
    move-result-object v4

    .line 91
    new-instance v5, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;

    .line 92
    .line 93
    const/4 v11, 0x3

    .line 94
    invoke-direct {v5, v11}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;-><init>(I)V

    .line 95
    .line 96
    .line 97
    iput-object v0, v5, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$0:Lcom/android/server/appsearch/AppSearchManagerService$Stub;

    .line 98
    .line 99
    iput-object v6, v5, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$1:Landroid/os/UserHandle;

    .line 100
    .line 101
    iput-object v2, v5, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$3:Ljava/lang/String;

    .line 102
    .line 103
    move-object/from16 v11, p1

    .line 104
    .line 105
    iput-object v11, v5, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$2:Ljava/lang/Object;

    .line 106
    .line 107
    iput-object v1, v5, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$4:Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 108
    .line 109
    iput-object v3, v5, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$5:Ljava/lang/Object;

    .line 110
    .line 111
    iput-wide v9, v5, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$6:J

    .line 112
    .line 113
    iput-wide v12, v5, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$7:J

    .line 114
    .line 115
    iput-wide v7, v5, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$8:J

    .line 116
    .line 117
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 118
    .line 119
    .line 120
    move-object v1, v2

    .line 121
    move-object v2, v6

    .line 122
    move-object v6, v5

    .line 123
    const/16 v5, 0x1b

    .line 124
    .line 125
    move-object v14, v4

    .line 126
    move-object v4, v1

    .line 127
    move-object v1, v14

    .line 128
    invoke-virtual/range {v1 .. v6}, Lcom/android/server/appsearch/util/ExecutorManager;->executeLambdaForUserAsync(Landroid/os/UserHandle;Landroid/app/appsearch/aidl/IAppSearchResultCallback;Ljava/lang/String;ILjava/lang/Runnable;)Z

    .line 129
    .line 130
    .line 131
    move-result v1

    .line 132
    move-object v6, v2

    .line 133
    move-object v2, v4

    .line 134
    if-nez v1, :cond_a4

    .line 135
    .line 136
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 137
    .line 138
    .line 139
    move-result-wide v3

    .line 140
    sub-long/2addr v3, v7

    .line 141
    long-to-int v1, v3

    .line 142
    iget-object v0, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 143
    .line 144
    move-object v4, v2

    .line 145
    invoke-virtual {v11}, Landroid/app/appsearch/aidl/GetStorageInfoAidlRequest;->getDatabaseName()Ljava/lang/String;

    .line 146
    .line 147
    .line 148
    move-result-object v2

    .line 149
    invoke-virtual {v11}, Landroid/app/appsearch/aidl/GetStorageInfoAidlRequest;->getBinderCallStartTimeMillis()J

    .line 150
    .line 151
    .line 152
    move-result-wide v7

    .line 153
    move-wide v14, v9

    .line 154
    move v9, v1

    .line 155
    move-object v1, v4

    .line 156
    move-object v4, v6

    .line 157
    move-wide v5, v7

    .line 158
    move-wide v7, v14

    .line 159
    const/4 v10, 0x1

    .line 160
    const/16 v3, 0x1b

    .line 161
    .line 162
    invoke-static/range {v0 .. v10}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$mlogRateLimitedOrCallDeniedCallStats(Lcom/android/server/appsearch/AppSearchManagerService;Ljava/lang/String;Ljava/lang/String;ILandroid/os/UserHandle;JJII)V

    .line 163
    .line 164
    .line 165
    :cond_a4
    :goto_a4
    return-void
.end method

.method public final globalSearch(Landroid/app/appsearch/aidl/GlobalSearchAidlRequest;Landroid/app/appsearch/aidl/IAppSearchResultCallback;)V
    .registers 28

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v3, p2

    .line 4
    .line 5
    invoke-static/range {p1 .. p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 6
    .line 7
    .line 8
    invoke-static {v3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 9
    .line 10
    .line 11
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 12
    .line 13
    .line 14
    move-result-wide v12

    .line 15
    iget-object v1, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 16
    .line 17
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/GlobalSearchAidlRequest;->getSearchSpec()Landroid/app/appsearch/SearchSpec;

    .line 18
    .line 19
    .line 20
    move-result-object v2

    .line 21
    invoke-static {v1, v2}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$mcheckUnsupportedEmbeddingUse(Lcom/android/server/appsearch/AppSearchManagerService;Landroid/app/appsearch/SearchSpec;)V

    .line 22
    .line 23
    .line 24
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 25
    .line 26
    .line 27
    move-result-wide v21

    .line 28
    iget-object v1, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 29
    .line 30
    invoke-static {v1}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmServiceImplHelper(Lcom/android/server/appsearch/AppSearchManagerService;)Lcom/android/server/appsearch/util/ServiceImplHelper;

    .line 31
    .line 32
    .line 33
    move-result-object v1

    .line 34
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/GlobalSearchAidlRequest;->getCallerAttributionSource()Landroid/app/appsearch/aidl/AppSearchAttributionSource;

    .line 35
    .line 36
    .line 37
    move-result-object v2

    .line 38
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/GlobalSearchAidlRequest;->getUserHandle()Landroid/os/UserHandle;

    .line 39
    .line 40
    .line 41
    move-result-object v4

    .line 42
    invoke-virtual {v1, v2, v4, v3}, Lcom/android/server/appsearch/util/ServiceImplHelper;->verifyIncomingCallWithCallback(Landroid/app/appsearch/aidl/AppSearchAttributionSource;Landroid/os/UserHandle;Landroid/app/appsearch/aidl/IAppSearchResultCallback;)Landroid/os/UserHandle;

    .line 43
    .line 44
    .line 45
    move-result-object v2

    .line 46
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/GlobalSearchAidlRequest;->getCallerAttributionSource()Landroid/app/appsearch/aidl/AppSearchAttributionSource;

    .line 47
    .line 48
    .line 49
    move-result-object v1

    .line 50
    invoke-virtual {v1}, Landroid/app/appsearch/aidl/AppSearchAttributionSource;->getPackageName()Ljava/lang/String;

    .line 51
    .line 52
    .line 53
    move-result-object v15

    .line 54
    if-nez v2, :cond_39

    .line 55
    .line 56
    goto/16 :goto_c1

    .line 57
    .line 58
    :cond_39
    iget-object v1, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 59
    .line 60
    invoke-static {v1}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmServiceImplHelper(Lcom/android/server/appsearch/AppSearchManagerService;)Lcom/android/server/appsearch/util/ServiceImplHelper;

    .line 61
    .line 62
    .line 63
    move-result-object v1

    .line 64
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/GlobalSearchAidlRequest;->isForEnterprise()Z

    .line 65
    .line 66
    .line 67
    move-result v4

    .line 68
    invoke-virtual {v1, v2, v4}, Lcom/android/server/appsearch/util/ServiceImplHelper;->getUserToQuery(Landroid/os/UserHandle;Z)Landroid/os/UserHandle;

    .line 69
    .line 70
    .line 71
    move-result-object v14

    .line 72
    if-nez v14, :cond_56

    .line 73
    .line 74
    new-instance v0, Landroid/app/appsearch/SearchResultPage;

    .line 75
    .line 76
    invoke-direct {v0}, Landroid/app/appsearch/SearchResultPage;-><init>()V

    .line 77
    .line 78
    .line 79
    invoke-static {v0}, Landroid/app/appsearch/aidl/AppSearchResultParcel;->fromSearchResultPage(Landroid/app/appsearch/SearchResultPage;)Landroid/app/appsearch/aidl/AppSearchResultParcel;

    .line 80
    .line 81
    .line 82
    move-result-object v0

    .line 83
    invoke-static {v3, v0}, Lcom/android/server/appsearch/util/ServiceImplHelper;->invokeCallbackOnResult(Landroid/app/appsearch/aidl/IAppSearchResultCallback;Landroid/app/appsearch/aidl/AppSearchResultParcel;)V

    .line 84
    .line 85
    .line 86
    return-void

    .line 87
    :cond_56
    iget-object v1, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 88
    .line 89
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/GlobalSearchAidlRequest;->getBinderCallStartTimeMillis()J

    .line 90
    .line 91
    .line 92
    move-result-wide v7

    .line 93
    const/4 v11, 0x1

    .line 94
    const/4 v3, 0x0

    .line 95
    const/16 v4, 0xc

    .line 96
    .line 97
    move-object/from16 v5, p2

    .line 98
    .line 99
    move-object v6, v2

    .line 100
    move-object v2, v15

    .line 101
    move-wide/from16 v9, v21

    .line 102
    .line 103
    invoke-static/range {v1 .. v11}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$mcheckCallDenied(Lcom/android/server/appsearch/AppSearchManagerService;Ljava/lang/String;Ljava/lang/String;ILandroid/app/appsearch/aidl/IAppSearchResultCallback;Landroid/os/UserHandle;JJI)Z

    .line 104
    .line 105
    .line 106
    move-result v1

    .line 107
    move-object v3, v5

    .line 108
    move-object v2, v6

    .line 109
    if-eqz v1, :cond_6f

    .line 110
    .line 111
    goto :goto_c1

    .line 112
    :cond_6f
    new-instance v1, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 113
    .line 114
    invoke-direct {v1}, Landroid/app/appsearch/stats/BaseStats$Builder;-><init>()V

    .line 115
    .line 116
    .line 117
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 118
    .line 119
    .line 120
    move-result-wide v7

    .line 121
    iget-object v4, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 122
    .line 123
    invoke-static {v4}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmExecutorManager(Lcom/android/server/appsearch/AppSearchManagerService;)Lcom/android/server/appsearch/util/ExecutorManager;

    .line 124
    .line 125
    .line 126
    move-result-object v4

    .line 127
    new-instance v6, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;

    .line 128
    .line 129
    const/16 v5, 0x9

    .line 130
    .line 131
    invoke-direct {v6, v5}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;-><init>(I)V

    .line 132
    .line 133
    .line 134
    iput-object v0, v6, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$0:Lcom/android/server/appsearch/AppSearchManagerService$Stub;

    .line 135
    .line 136
    iput-object v14, v6, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$1:Landroid/os/UserHandle;

    .line 137
    .line 138
    iput-object v15, v6, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$3:Ljava/lang/String;

    .line 139
    .line 140
    move-object/from16 v11, p1

    .line 141
    .line 142
    iput-object v11, v6, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$2:Ljava/lang/Object;

    .line 143
    .line 144
    iput-object v1, v6, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$4:Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 145
    .line 146
    iput-object v3, v6, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$5:Ljava/lang/Object;

    .line 147
    .line 148
    iput-wide v9, v6, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$6:J

    .line 149
    .line 150
    iput-wide v12, v6, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$7:J

    .line 151
    .line 152
    iput-wide v7, v6, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$8:J

    .line 153
    .line 154
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 155
    .line 156
    .line 157
    const/16 v5, 0xc

    .line 158
    .line 159
    move-object v1, v4

    .line 160
    move-object v4, v15

    .line 161
    invoke-virtual/range {v1 .. v6}, Lcom/android/server/appsearch/util/ExecutorManager;->executeLambdaForUserAsync(Landroid/os/UserHandle;Landroid/app/appsearch/aidl/IAppSearchResultCallback;Ljava/lang/String;ILjava/lang/Runnable;)Z

    .line 162
    .line 163
    .line 164
    move-result v1

    .line 165
    if-nez v1, :cond_c1

    .line 166
    .line 167
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 168
    .line 169
    .line 170
    move-result-wide v3

    .line 171
    sub-long/2addr v3, v7

    .line 172
    long-to-int v1, v3

    .line 173
    iget-object v14, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 174
    .line 175
    invoke-virtual {v11}, Landroid/app/appsearch/aidl/GlobalSearchAidlRequest;->getBinderCallStartTimeMillis()J

    .line 176
    .line 177
    .line 178
    move-result-wide v19

    .line 179
    const/16 v24, 0x1

    .line 180
    .line 181
    const/16 v16, 0x0

    .line 182
    .line 183
    const/16 v17, 0xc

    .line 184
    .line 185
    move/from16 v23, v1

    .line 186
    .line 187
    move-object/from16 v18, v2

    .line 188
    .line 189
    move-wide/from16 v21, v9

    .line 190
    .line 191
    invoke-static/range {v14 .. v24}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$mlogRateLimitedOrCallDeniedCallStats(Lcom/android/server/appsearch/AppSearchManagerService;Ljava/lang/String;Ljava/lang/String;ILandroid/os/UserHandle;JJII)V

    .line 192
    .line 193
    .line 194
    :cond_c1
    :goto_c1
    return-void
.end method

.method public final initialize(Landroid/app/appsearch/aidl/InitializeAidlRequest;Landroid/app/appsearch/aidl/IAppSearchResultCallback;)V
    .registers 16

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 5
    .line 6
    .line 7
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 8
    .line 9
    .line 10
    move-result-wide v0

    .line 11
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 12
    .line 13
    .line 14
    move-result-wide v2

    .line 15
    iget-object v4, p0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 16
    .line 17
    invoke-static {v4}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmServiceImplHelper(Lcom/android/server/appsearch/AppSearchManagerService;)Lcom/android/server/appsearch/util/ServiceImplHelper;

    .line 18
    .line 19
    .line 20
    move-result-object v4

    .line 21
    invoke-virtual {p1}, Landroid/app/appsearch/aidl/InitializeAidlRequest;->getCallerAttributionSource()Landroid/app/appsearch/aidl/AppSearchAttributionSource;

    .line 22
    .line 23
    .line 24
    move-result-object v5

    .line 25
    invoke-virtual {p1}, Landroid/app/appsearch/aidl/InitializeAidlRequest;->getUserHandle()Landroid/os/UserHandle;

    .line 26
    .line 27
    .line 28
    move-result-object v6

    .line 29
    invoke-virtual {v4, v5, v6, p2}, Lcom/android/server/appsearch/util/ServiceImplHelper;->verifyIncomingCallWithCallback(Landroid/app/appsearch/aidl/AppSearchAttributionSource;Landroid/os/UserHandle;Landroid/app/appsearch/aidl/IAppSearchResultCallback;)Landroid/os/UserHandle;

    .line 30
    .line 31
    .line 32
    move-result-object v8

    .line 33
    invoke-virtual {p1}, Landroid/app/appsearch/aidl/InitializeAidlRequest;->getCallerAttributionSource()Landroid/app/appsearch/aidl/AppSearchAttributionSource;

    .line 34
    .line 35
    .line 36
    move-result-object v4

    .line 37
    invoke-virtual {v4}, Landroid/app/appsearch/aidl/AppSearchAttributionSource;->getPackageName()Ljava/lang/String;

    .line 38
    .line 39
    .line 40
    move-result-object v10

    .line 41
    if-nez v8, :cond_2b

    .line 42
    .line 43
    return-void

    .line 44
    :cond_2b
    iget-object v4, p0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 45
    .line 46
    invoke-static {v4}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmAppSearchConfig(Lcom/android/server/appsearch/AppSearchManagerService;)Lcom/android/server/appsearch/ServiceAppSearchConfig;

    .line 47
    .line 48
    .line 49
    move-result-object v4

    .line 50
    check-cast v4, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;

    .line 51
    .line 52
    iget-object v5, v4, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mLock:Ljava/lang/Object;

    .line 53
    .line 54
    monitor-enter v5

    .line 55
    :try_start_36
    invoke-virtual {v4}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->throwIfClosedLocked()V

    .line 56
    .line 57
    .line 58
    iget-object v4, v4, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mDenylistLocked:Lcom/android/server/appsearch/Denylist;

    .line 59
    .line 60
    monitor-exit v5
    :try_end_3c
    .catchall {:try_start_36 .. :try_end_3c} :catchall_82

    .line 61
    const/4 v5, 0x1

    .line 62
    invoke-virtual {v4, v10, v5}, Lcom/android/server/appsearch/Denylist;->checkDeniedPackage(Ljava/lang/String;I)Z

    .line 63
    .line 64
    .line 65
    move-result v4

    .line 66
    if-eqz v4, :cond_52

    .line 67
    .line 68
    const/16 p0, 0x9

    .line 69
    .line 70
    const/4 p1, 0x0

    .line 71
    invoke-static {p0, p1}, Landroid/app/appsearch/AppSearchResult;->newFailedResult(ILjava/lang/String;)Landroid/app/appsearch/AppSearchResult;

    .line 72
    .line 73
    .line 74
    move-result-object p0

    .line 75
    invoke-static {p0}, Landroid/app/appsearch/aidl/AppSearchResultParcel;->fromFailedResult(Landroid/app/appsearch/AppSearchResult;)Landroid/app/appsearch/aidl/AppSearchResultParcel;

    .line 76
    .line 77
    .line 78
    move-result-object p0

    .line 79
    invoke-static {p2, p0}, Lcom/android/server/appsearch/util/ServiceImplHelper;->invokeCallbackOnResult(Landroid/app/appsearch/aidl/IAppSearchResultCallback;Landroid/app/appsearch/aidl/AppSearchResultParcel;)V

    .line 80
    .line 81
    .line 82
    return-void

    .line 83
    :cond_52
    new-instance v4, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 84
    .line 85
    invoke-direct {v4}, Landroid/app/appsearch/stats/BaseStats$Builder;-><init>()V

    .line 86
    .line 87
    .line 88
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 89
    .line 90
    .line 91
    move-result-wide v5

    .line 92
    iget-object v7, p0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 93
    .line 94
    invoke-static {v7}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmExecutorManager(Lcom/android/server/appsearch/AppSearchManagerService;)Lcom/android/server/appsearch/util/ExecutorManager;

    .line 95
    .line 96
    .line 97
    move-result-object v7

    .line 98
    new-instance v12, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;

    .line 99
    .line 100
    const/4 v9, 0x5

    .line 101
    invoke-direct {v12, v9}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;-><init>(I)V

    .line 102
    .line 103
    .line 104
    iput-object p0, v12, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$0:Lcom/android/server/appsearch/AppSearchManagerService$Stub;

    .line 105
    .line 106
    iput-object p1, v12, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$2:Ljava/lang/Object;

    .line 107
    .line 108
    iput-object v8, v12, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$1:Landroid/os/UserHandle;

    .line 109
    .line 110
    iput-object v10, v12, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$3:Ljava/lang/String;

    .line 111
    .line 112
    iput-object p2, v12, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$5:Ljava/lang/Object;

    .line 113
    .line 114
    iput-wide v2, v12, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$6:J

    .line 115
    .line 116
    iput-object v4, v12, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$4:Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 117
    .line 118
    iput-wide v0, v12, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$7:J

    .line 119
    .line 120
    iput-wide v5, v12, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$8:J

    .line 121
    .line 122
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 123
    .line 124
    .line 125
    const/4 v11, 0x1

    .line 126
    move-object v9, p2

    .line 127
    invoke-virtual/range {v7 .. v12}, Lcom/android/server/appsearch/util/ExecutorManager;->executeLambdaForUserAsync(Landroid/os/UserHandle;Landroid/app/appsearch/aidl/IAppSearchResultCallback;Ljava/lang/String;ILjava/lang/Runnable;)Z

    .line 128
    .line 129
    .line 130
    return-void

    .line 131
    :catchall_82
    move-exception v0

    .line 132
    move-object p0, v0

    .line 133
    :try_start_84
    monitor-exit v5
    :try_end_85
    .catchall {:try_start_84 .. :try_end_85} :catchall_82

    .line 134
    throw p0
.end method

.method public final invalidateNextPageToken(Landroid/app/appsearch/aidl/InvalidateNextPageTokenAidlRequest;)V
    .registers 15

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 5
    .line 6
    .line 7
    move-result-wide v0

    .line 8
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 9
    .line 10
    .line 11
    move-result-wide v8

    .line 12
    :try_start_b
    iget-object v2, p0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 13
    .line 14
    invoke-static {v2}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmServiceImplHelper(Lcom/android/server/appsearch/AppSearchManagerService;)Lcom/android/server/appsearch/util/ServiceImplHelper;

    .line 15
    .line 16
    .line 17
    move-result-object v2

    .line 18
    invoke-virtual {p1}, Landroid/app/appsearch/aidl/InvalidateNextPageTokenAidlRequest;->getCallerAttributionSource()Landroid/app/appsearch/aidl/AppSearchAttributionSource;

    .line 19
    .line 20
    .line 21
    move-result-object v3

    .line 22
    invoke-virtual {p1}, Landroid/app/appsearch/aidl/InvalidateNextPageTokenAidlRequest;->getUserHandle()Landroid/os/UserHandle;

    .line 23
    .line 24
    .line 25
    move-result-object v4

    .line 26
    invoke-virtual {v2, v3, v4}, Lcom/android/server/appsearch/util/ServiceImplHelper;->verifyIncomingCall(Landroid/app/appsearch/aidl/AppSearchAttributionSource;Landroid/os/UserHandle;)Landroid/os/UserHandle;

    .line 27
    .line 28
    .line 29
    move-result-object v5

    .line 30
    iget-object v2, p0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 31
    .line 32
    invoke-static {v2}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmServiceImplHelper(Lcom/android/server/appsearch/AppSearchManagerService;)Lcom/android/server/appsearch/util/ServiceImplHelper;

    .line 33
    .line 34
    .line 35
    move-result-object v2

    .line 36
    invoke-virtual {p1}, Landroid/app/appsearch/aidl/InvalidateNextPageTokenAidlRequest;->isForEnterprise()Z

    .line 37
    .line 38
    .line 39
    move-result v3

    .line 40
    invoke-virtual {v2, v5, v3}, Lcom/android/server/appsearch/util/ServiceImplHelper;->getUserToQuery(Landroid/os/UserHandle;Z)Landroid/os/UserHandle;

    .line 41
    .line 42
    .line 43
    move-result-object v10

    .line 44
    if-nez v10, :cond_2f

    .line 45
    .line 46
    goto/16 :goto_a7

    .line 47
    .line 48
    :cond_2f
    invoke-virtual {p1}, Landroid/app/appsearch/aidl/InvalidateNextPageTokenAidlRequest;->getCallerAttributionSource()Landroid/app/appsearch/aidl/AppSearchAttributionSource;

    .line 49
    .line 50
    .line 51
    move-result-object v2

    .line 52
    invoke-virtual {v2}, Landroid/app/appsearch/aidl/AppSearchAttributionSource;->getPackageName()Ljava/lang/String;

    .line 53
    .line 54
    .line 55
    move-result-object v3

    .line 56
    iget-object v2, p0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 57
    .line 58
    invoke-virtual {p1}, Landroid/app/appsearch/aidl/InvalidateNextPageTokenAidlRequest;->getBinderCallStartTimeMillis()J

    .line 59
    .line 60
    .line 61
    move-result-wide v6

    .line 62
    const/16 v4, 0x15

    .line 63
    .line 64
    invoke-static/range {v2 .. v9}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$mcheckCallDenied(Lcom/android/server/appsearch/AppSearchManagerService;Ljava/lang/String;ILandroid/os/UserHandle;JJ)Z

    .line 65
    .line 66
    .line 67
    move-result v2

    .line 68
    if-eqz v2, :cond_46

    .line 69
    .line 70
    goto :goto_a7

    .line 71
    :cond_46
    new-instance v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 72
    .line 73
    invoke-direct {v2}, Landroid/app/appsearch/stats/BaseStats$Builder;-><init>()V

    .line 74
    .line 75
    .line 76
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 77
    .line 78
    .line 79
    move-result-wide v6

    .line 80
    iget-object v4, p0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 81
    .line 82
    invoke-static {v4}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmExecutorManager(Lcom/android/server/appsearch/AppSearchManagerService;)Lcom/android/server/appsearch/util/ExecutorManager;

    .line 83
    .line 84
    .line 85
    move-result-object v4

    .line 86
    new-instance v11, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda20;

    .line 87
    .line 88
    invoke-direct {v11}, Ljava/lang/Object;-><init>()V

    .line 89
    .line 90
    .line 91
    iput-object p0, v11, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda20;->f$0:Lcom/android/server/appsearch/AppSearchManagerService$Stub;

    .line 92
    .line 93
    iput-object v10, v11, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda20;->f$1:Landroid/os/UserHandle;

    .line 94
    .line 95
    iput-object v3, v11, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda20;->f$2:Ljava/lang/String;

    .line 96
    .line 97
    iput-object p1, v11, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda20;->f$3:Landroid/app/appsearch/aidl/InvalidateNextPageTokenAidlRequest;

    .line 98
    .line 99
    iput-object v2, v11, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda20;->f$4:Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 100
    .line 101
    iput-wide v8, v11, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda20;->f$5:J

    .line 102
    .line 103
    iput-wide v0, v11, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda20;->f$6:J

    .line 104
    .line 105
    iput-wide v6, v11, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda20;->f$7:J

    .line 106
    .line 107
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 108
    .line 109
    .line 110
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 111
    .line 112
    .line 113
    invoke-static {v5}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 114
    .line 115
    .line 116
    invoke-static {v3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 117
    .line 118
    .line 119
    const/16 v0, 0x15

    .line 120
    .line 121
    invoke-static {v0}, Lcom/android/server/appsearch/util/ExecutorManager;->isReadOnlyCall(I)Z

    .line 122
    .line 123
    .line 124
    move-result v1

    .line 125
    invoke-virtual {v4, v5, v1}, Lcom/android/server/appsearch/util/ExecutorManager;->getOrCreateUserExecutor(Landroid/os/UserHandle;Z)Ljava/util/concurrent/Executor;

    .line 126
    .line 127
    .line 128
    move-result-object v1

    .line 129
    instance-of v2, v1, Lcom/android/server/appsearch/util/RateLimitedExecutor;

    .line 130
    .line 131
    if-eqz v2, :cond_8b

    .line 132
    .line 133
    check-cast v1, Lcom/android/server/appsearch/util/RateLimitedExecutor;

    .line 134
    .line 135
    invoke-virtual {v1, v11, v3, v0}, Lcom/android/server/appsearch/util/RateLimitedExecutor;->execute(Ljava/lang/Runnable;Ljava/lang/String;I)Z

    .line 136
    .line 137
    .line 138
    move-result v0

    .line 139
    goto :goto_8f

    .line 140
    :cond_8b
    invoke-interface {v1, v11}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 141
    .line 142
    .line 143
    const/4 v0, 0x1

    .line 144
    :goto_8f
    if-nez v0, :cond_a7

    .line 145
    .line 146
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 147
    .line 148
    .line 149
    move-result-wide v0

    .line 150
    sub-long/2addr v0, v6

    .line 151
    long-to-int v11, v0

    .line 152
    iget-object v2, p0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 153
    .line 154
    invoke-virtual {p1}, Landroid/app/appsearch/aidl/InvalidateNextPageTokenAidlRequest;->getBinderCallStartTimeMillis()J

    .line 155
    .line 156
    .line 157
    move-result-wide p0

    .line 158
    const/4 v12, 0x1

    .line 159
    const/4 v4, 0x0

    .line 160
    move-object v6, v5

    .line 161
    const/16 v5, 0x15

    .line 162
    .line 163
    move-wide v9, v8

    .line 164
    move-wide v7, p0

    .line 165
    invoke-static/range {v2 .. v12}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$mlogRateLimitedOrCallDeniedCallStats(Lcom/android/server/appsearch/AppSearchManagerService;Ljava/lang/String;Ljava/lang/String;ILandroid/os/UserHandle;JJII)V
    :try_end_a7
    .catch Ljava/lang/RuntimeException; {:try_start_b .. :try_end_a7} :catch_a8

    .line 166
    .line 167
    .line 168
    :cond_a7
    :goto_a7
    return-void

    .line 169
    :catch_a8
    move-exception v0

    .line 170
    move-object p0, v0

    .line 171
    const-string p1, "AppSearchManagerService"

    .line 172
    .line 173
    const-string v0, "Unable to invalidate the query page token"

    .line 174
    .line 175
    invoke-static {p1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 176
    .line 177
    .line 178
    invoke-static {p0}, Landroid/app/appsearch/util/ExceptionUtil;->handleException(Ljava/lang/Exception;)V

    .line 179
    .line 180
    .line 181
    return-void
.end method

.method public final lambda$commitBlob$7(Landroid/os/UserHandle;Landroid/app/appsearch/aidl/CommitBlobAidlRequest;Ljava/lang/String;Ljava/lang/String;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;Landroid/app/appsearch/aidl/IAppSearchResultCallback;JJJ)V
    .registers 32

    .line 1
    move-object/from16 v1, p0

    .line 2
    .line 3
    move-object/from16 v2, p1

    .line 4
    .line 5
    move-object/from16 v3, p3

    .line 6
    .line 7
    move-object/from16 v4, p5

    .line 8
    .line 9
    move-object/from16 v5, p6

    .line 10
    .line 11
    move-wide/from16 v6, p9

    .line 12
    .line 13
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 14
    .line 15
    .line 16
    move-result-wide v8

    .line 17
    :try_start_10
    new-instance v13, Landroid/app/appsearch/AppSearchBatchResult$Builder;

    .line 18
    .line 19
    invoke-direct {v13}, Landroid/app/appsearch/AppSearchBatchResult$Builder;-><init>()V

    .line 20
    .line 21
    .line 22
    iget-object v0, v1, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 23
    .line 24
    invoke-static {v0}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmAppSearchUserInstanceManager(Lcom/android/server/appsearch/AppSearchManagerService;)Lcom/android/server/appsearch/AppSearchUserInstanceManager;

    .line 25
    .line 26
    .line 27
    move-result-object v0

    .line 28
    invoke-virtual {v0, v2}, Lcom/android/server/appsearch/AppSearchUserInstanceManager;->getUserInstance(Landroid/os/UserHandle;)Lcom/android/server/appsearch/AppSearchUserInstance;

    .line 29
    .line 30
    .line 31
    move-result-object v14
    :try_end_1f
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_10 .. :try_end_1f} :catch_101
    .catch Ljava/lang/RuntimeException; {:try_start_10 .. :try_end_1f} :catch_101
    .catch Ljava/lang/InterruptedException; {:try_start_10 .. :try_end_1f} :catch_101
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_10 .. :try_end_1f} :catch_101
    .catchall {:try_start_10 .. :try_end_1f} :catchall_fb

    .line 32
    :try_start_1f
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/CommitBlobAidlRequest;->getBlobHandles()Ljava/util/List;

    .line 33
    .line 34
    .line 35
    move-result-object v15
    :try_end_23
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_1f .. :try_end_23} :catch_f3
    .catch Ljava/lang/RuntimeException; {:try_start_1f .. :try_end_23} :catch_f3
    .catch Ljava/lang/InterruptedException; {:try_start_1f .. :try_end_23} :catch_f3
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_1f .. :try_end_23} :catch_f3
    .catchall {:try_start_1f .. :try_end_23} :catchall_eb

    .line 36
    const/4 v10, 0x0

    .line 37
    const/4 v11, 0x0

    .line 38
    const/16 v16, 0x0

    .line 39
    .line 40
    :goto_27
    :try_start_27
    invoke-interface {v15}, Ljava/util/List;->size()I

    .line 41
    .line 42
    .line 43
    move-result v0
    :try_end_2b
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_27 .. :try_end_2b} :catch_e7
    .catch Ljava/lang/RuntimeException; {:try_start_27 .. :try_end_2b} :catch_e7
    .catch Ljava/lang/InterruptedException; {:try_start_27 .. :try_end_2b} :catch_e7
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_27 .. :try_end_2b} :catch_e7
    .catchall {:try_start_27 .. :try_end_2b} :catchall_e3

    .line 44
    if-ge v11, v0, :cond_73

    .line 45
    .line 46
    :try_start_2d
    invoke-interface {v15, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 47
    .line 48
    .line 49
    move-result-object v0

    .line 50
    move-object v12, v0

    .line 51
    check-cast v12, Landroid/app/appsearch/AppSearchBlobHandle;
    :try_end_34
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_2d .. :try_end_34} :catch_55
    .catch Ljava/lang/RuntimeException; {:try_start_2d .. :try_end_34} :catch_55
    .catch Ljava/lang/InterruptedException; {:try_start_2d .. :try_end_34} :catch_55
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_2d .. :try_end_34} :catch_55
    .catchall {:try_start_2d .. :try_end_34} :catchall_51

    .line 52
    .line 53
    :try_start_34
    iget-object v0, v14, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;
    :try_end_36
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_34 .. :try_end_36} :catch_59
    .catch Ljava/io/IOException; {:try_start_34 .. :try_end_36} :catch_59
    .catch Ljava/lang/RuntimeException; {:try_start_34 .. :try_end_36} :catch_55
    .catch Ljava/lang/InterruptedException; {:try_start_34 .. :try_end_36} :catch_55
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_34 .. :try_end_36} :catch_55
    .catchall {:try_start_34 .. :try_end_36} :catchall_51

    .line 54
    .line 55
    move-wide/from16 v17, v8

    .line 56
    .line 57
    move-object/from16 v8, p4

    .line 58
    .line 59
    :try_start_3a
    invoke-virtual {v0, v3, v8, v12, v4}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->commitBlob(Ljava/lang/String;Ljava/lang/String;Landroid/app/appsearch/AppSearchBlobHandle;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V
    :try_end_3d
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_3a .. :try_end_3d} :catch_4e
    .catch Ljava/io/IOException; {:try_start_3a .. :try_end_3d} :catch_4e
    .catch Ljava/lang/RuntimeException; {:try_start_3a .. :try_end_3d} :catch_48
    .catch Ljava/lang/InterruptedException; {:try_start_3a .. :try_end_3d} :catch_48
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_3a .. :try_end_3d} :catch_48
    .catchall {:try_start_3a .. :try_end_3d} :catchall_42

    .line 60
    .line 61
    .line 62
    const/4 v9, 0x0

    .line 63
    :try_start_3e
    invoke-virtual {v13, v12, v9}, Landroid/app/appsearch/AppSearchBatchResult$Builder;->setSuccess(Ljava/lang/Object;Ljava/lang/Object;)Landroid/app/appsearch/AppSearchBatchResult$Builder;
    :try_end_41
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_3e .. :try_end_41} :catch_4c
    .catch Ljava/io/IOException; {:try_start_3e .. :try_end_41} :catch_4c
    .catch Ljava/lang/RuntimeException; {:try_start_3e .. :try_end_41} :catch_48
    .catch Ljava/lang/InterruptedException; {:try_start_3e .. :try_end_41} :catch_48
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_3e .. :try_end_41} :catch_48
    .catchall {:try_start_3e .. :try_end_41} :catchall_42

    .line 64
    .line 65
    .line 66
    goto :goto_6e

    .line 67
    :catchall_42
    move-exception v0

    .line 68
    :goto_43
    move-object v12, v14

    .line 69
    :goto_44
    move/from16 v11, v16

    .line 70
    .line 71
    goto/16 :goto_15f

    .line 72
    .line 73
    :catch_48
    move-exception v0

    .line 74
    :goto_49
    move-object v12, v14

    .line 75
    goto/16 :goto_107

    .line 76
    .line 77
    :catch_4c
    move-exception v0

    .line 78
    goto :goto_5f

    .line 79
    :catch_4e
    move-exception v0

    .line 80
    const/4 v9, 0x0

    .line 81
    goto :goto_5f

    .line 82
    :catchall_51
    move-exception v0

    .line 83
    move-wide/from16 v17, v8

    .line 84
    .line 85
    goto :goto_43

    .line 86
    :catch_55
    move-exception v0

    .line 87
    move-wide/from16 v17, v8

    .line 88
    .line 89
    goto :goto_49

    .line 90
    :catch_59
    move-exception v0

    .line 91
    move-wide/from16 v17, v8

    .line 92
    .line 93
    const/4 v9, 0x0

    .line 94
    move-object/from16 v8, p4

    .line 95
    .line 96
    :goto_5f
    :try_start_5f
    invoke-static {v0}, Landroid/app/appsearch/AppSearchResult;->throwableToFailedResult(Ljava/lang/Throwable;)Landroid/app/appsearch/AppSearchResult;

    .line 97
    .line 98
    .line 99
    move-result-object v0

    .line 100
    invoke-virtual {v13, v12, v0}, Landroid/app/appsearch/AppSearchBatchResult$Builder;->setResult(Ljava/lang/Object;Landroid/app/appsearch/AppSearchResult;)Landroid/app/appsearch/AppSearchBatchResult$Builder;

    .line 101
    .line 102
    .line 103
    invoke-virtual {v0}, Landroid/app/appsearch/AppSearchResult;->getResultCode()I

    .line 104
    .line 105
    .line 106
    move-result v0
    :try_end_6a
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_5f .. :try_end_6a} :catch_48
    .catch Ljava/lang/RuntimeException; {:try_start_5f .. :try_end_6a} :catch_48
    .catch Ljava/lang/InterruptedException; {:try_start_5f .. :try_end_6a} :catch_48
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_5f .. :try_end_6a} :catch_48
    .catchall {:try_start_5f .. :try_end_6a} :catchall_42

    .line 107
    add-int/lit8 v10, v10, 0x1

    .line 108
    .line 109
    move/from16 v16, v0

    .line 110
    .line 111
    :goto_6e
    add-int/lit8 v11, v11, 0x1

    .line 112
    .line 113
    move-wide/from16 v8, v17

    .line 114
    .line 115
    goto :goto_27

    .line 116
    :cond_73
    move-wide/from16 v17, v8

    .line 117
    .line 118
    :try_start_75
    new-instance v0, Landroid/app/appsearch/CommitBlobResponse;

    .line 119
    .line 120
    invoke-virtual {v13}, Landroid/app/appsearch/AppSearchBatchResult$Builder;->build()Landroid/app/appsearch/AppSearchBatchResult;

    .line 121
    .line 122
    .line 123
    move-result-object v8

    .line 124
    invoke-direct {v0, v8}, Landroid/app/appsearch/CommitBlobResponse;-><init>(Landroid/app/appsearch/AppSearchBatchResult;)V

    .line 125
    .line 126
    .line 127
    invoke-static {v0}, Landroid/app/appsearch/aidl/AppSearchResultParcelV2;->fromCommitBlobResponseParcel(Landroid/app/appsearch/CommitBlobResponse;)Landroid/app/appsearch/aidl/AppSearchResultParcelV2;

    .line 128
    .line 129
    .line 130
    move-result-object v0

    .line 131
    invoke-static {v5, v0}, Lcom/android/server/appsearch/util/ServiceImplHelper;->invokeCallbackOnResult(Landroid/app/appsearch/aidl/IAppSearchResultCallback;Landroid/app/appsearch/aidl/AppSearchResultParcelV2;)V
    :try_end_85
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_75 .. :try_end_85} :catch_de
    .catch Ljava/lang/RuntimeException; {:try_start_75 .. :try_end_85} :catch_de
    .catch Ljava/lang/InterruptedException; {:try_start_75 .. :try_end_85} :catch_de
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_75 .. :try_end_85} :catch_de
    .catchall {:try_start_75 .. :try_end_85} :catchall_d8

    .line 132
    .line 133
    .line 134
    if-eqz v14, :cond_158

    .line 135
    .line 136
    iget-object v0, v1, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 137
    .line 138
    invoke-static {v0, v2}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$mdropStorageInfoCacheForUser(Lcom/android/server/appsearch/AppSearchManagerService;Landroid/os/UserHandle;)V

    .line 139
    .line 140
    .line 141
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/CommitBlobAidlRequest;->getBinderCallStartTimeMillis()J

    .line 142
    .line 143
    .line 144
    move-result-wide v0

    .line 145
    sub-long v0, p7, v0

    .line 146
    .line 147
    long-to-int v0, v0

    .line 148
    mul-int/lit8 v0, v0, 0x2

    .line 149
    .line 150
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 151
    .line 152
    .line 153
    move-result-wide v1

    .line 154
    sub-long v8, v1, v17

    .line 155
    .line 156
    long-to-int v5, v8

    .line 157
    sub-long v1, v1, p7

    .line 158
    .line 159
    long-to-int v1, v1

    .line 160
    iget-object v2, v14, Lcom/android/server/appsearch/AppSearchUserInstance;->mLogger:Lcom/android/server/appsearch/InternalAppSearchLogger;

    .line 161
    .line 162
    iput-object v3, v4, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mPackageName:Ljava/lang/String;

    .line 163
    .line 164
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/CommitBlobAidlRequest;->getCallingDatabaseName()Ljava/lang/String;

    .line 165
    .line 166
    .line 167
    move-result-object v3

    .line 168
    iput-object v3, v4, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mDatabase:Ljava/lang/String;

    .line 169
    .line 170
    const/16 v3, 0x21

    .line 171
    .line 172
    iput v3, v4, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallType:I

    .line 173
    .line 174
    move/from16 v11, v16

    .line 175
    .line 176
    iput v11, v4, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mStatusCode:I

    .line 177
    .line 178
    iput-wide v6, v4, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallReceivedTimestampMillis:J

    .line 179
    .line 180
    iput v1, v4, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mTotalLatencyMillis:I

    .line 181
    .line 182
    sub-long v8, v17, p11

    .line 183
    .line 184
    long-to-int v1, v8

    .line 185
    iput v1, v4, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mExecutorAcquisitionLatencyMillis:I

    .line 186
    .line 187
    iput v5, v4, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mOnExecutorLatencyMillis:I

    .line 188
    .line 189
    iput v0, v4, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mEstimatedBinderLatencyMillis:I

    .line 190
    .line 191
    const/4 v1, 0x0

    .line 192
    iput v1, v4, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsSucceeded:I

    .line 193
    .line 194
    iput v10, v4, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsFailed:I

    .line 195
    .line 196
    iget-object v0, v14, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 197
    .line 198
    :goto_c5
    iget-boolean v0, v0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIsVMEnabled:Z

    .line 199
    .line 200
    invoke-virtual {v4, v0}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLaunchVMEnabled(Z)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 201
    .line 202
    .line 203
    move-result-object v0

    .line 204
    check-cast v0, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 205
    .line 206
    invoke-static {v0, v0}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticOutline0;->m(Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Lcom/android/server/appsearch/external/localstorage/stats/CallStats;

    .line 207
    .line 208
    .line 209
    move-result-object v0

    .line 210
    check-cast v2, Lcom/android/server/appsearch/stats/PlatformLogger;

    .line 211
    .line 212
    invoke-virtual {v2, v0}, Lcom/android/server/appsearch/stats/PlatformLogger;->logStats(Lcom/android/server/appsearch/external/localstorage/stats/CallStats;)V

    .line 213
    .line 214
    .line 215
    goto/16 :goto_158

    .line 216
    .line 217
    :catchall_d8
    move-exception v0

    .line 218
    :goto_d9
    move/from16 v11, v16

    .line 219
    .line 220
    move-object v12, v14

    .line 221
    goto/16 :goto_15f

    .line 222
    .line 223
    :catch_de
    move-exception v0

    .line 224
    :goto_df
    move/from16 v11, v16

    .line 225
    .line 226
    goto/16 :goto_49

    .line 227
    .line 228
    :catchall_e3
    move-exception v0

    .line 229
    move-wide/from16 v17, v8

    .line 230
    .line 231
    goto :goto_d9

    .line 232
    :catch_e7
    move-exception v0

    .line 233
    move-wide/from16 v17, v8

    .line 234
    .line 235
    goto :goto_df

    .line 236
    :catchall_eb
    move-exception v0

    .line 237
    move-wide/from16 v17, v8

    .line 238
    .line 239
    move-object v12, v14

    .line 240
    :goto_ef
    const/4 v10, 0x0

    .line 241
    const/4 v11, 0x0

    .line 242
    goto/16 :goto_15f

    .line 243
    .line 244
    :catch_f3
    move-exception v0

    .line 245
    move-wide/from16 v17, v8

    .line 246
    .line 247
    move-object v12, v14

    .line 248
    :goto_f7
    const/4 v10, 0x0

    .line 249
    const/16 v16, 0x0

    .line 250
    .line 251
    goto :goto_107

    .line 252
    :catchall_fb
    move-exception v0

    .line 253
    move-wide/from16 v17, v8

    .line 254
    .line 255
    const/4 v9, 0x0

    .line 256
    move-object v12, v9

    .line 257
    goto :goto_ef

    .line 258
    :catch_101
    move-exception v0

    .line 259
    move-wide/from16 v17, v8

    .line 260
    .line 261
    const/4 v9, 0x0

    .line 262
    move-object v12, v9

    .line 263
    goto :goto_f7

    .line 264
    :goto_107
    add-int/lit8 v10, v10, 0x1

    .line 265
    .line 266
    :try_start_109
    invoke-static {v0}, Landroid/app/appsearch/AppSearchResult;->throwableToFailedResult(Ljava/lang/Throwable;)Landroid/app/appsearch/AppSearchResult;

    .line 267
    .line 268
    .line 269
    move-result-object v0

    .line 270
    invoke-virtual {v0}, Landroid/app/appsearch/AppSearchResult;->getResultCode()I

    .line 271
    .line 272
    .line 273
    move-result v8
    :try_end_111
    .catchall {:try_start_109 .. :try_end_111} :catchall_15c

    .line 274
    :try_start_111
    invoke-static {v0}, Landroid/app/appsearch/aidl/AppSearchResultParcelV2;->fromFailedResult(Landroid/app/appsearch/AppSearchResult;)Landroid/app/appsearch/aidl/AppSearchResultParcelV2;

    .line 275
    .line 276
    .line 277
    move-result-object v0

    .line 278
    invoke-static {v5, v0}, Lcom/android/server/appsearch/util/ServiceImplHelper;->invokeCallbackOnResult(Landroid/app/appsearch/aidl/IAppSearchResultCallback;Landroid/app/appsearch/aidl/AppSearchResultParcelV2;)V
    :try_end_118
    .catchall {:try_start_111 .. :try_end_118} :catchall_159

    .line 279
    .line 280
    .line 281
    if-eqz v12, :cond_158

    .line 282
    .line 283
    iget-object v0, v1, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 284
    .line 285
    invoke-static {v0, v2}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$mdropStorageInfoCacheForUser(Lcom/android/server/appsearch/AppSearchManagerService;Landroid/os/UserHandle;)V

    .line 286
    .line 287
    .line 288
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/CommitBlobAidlRequest;->getBinderCallStartTimeMillis()J

    .line 289
    .line 290
    .line 291
    move-result-wide v0

    .line 292
    sub-long v0, p7, v0

    .line 293
    .line 294
    long-to-int v0, v0

    .line 295
    mul-int/lit8 v0, v0, 0x2

    .line 296
    .line 297
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 298
    .line 299
    .line 300
    move-result-wide v1

    .line 301
    sub-long v13, v1, v17

    .line 302
    .line 303
    long-to-int v5, v13

    .line 304
    sub-long v1, v1, p7

    .line 305
    .line 306
    long-to-int v1, v1

    .line 307
    iget-object v2, v12, Lcom/android/server/appsearch/AppSearchUserInstance;->mLogger:Lcom/android/server/appsearch/InternalAppSearchLogger;

    .line 308
    .line 309
    iput-object v3, v4, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mPackageName:Ljava/lang/String;

    .line 310
    .line 311
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/CommitBlobAidlRequest;->getCallingDatabaseName()Ljava/lang/String;

    .line 312
    .line 313
    .line 314
    move-result-object v3

    .line 315
    iput-object v3, v4, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mDatabase:Ljava/lang/String;

    .line 316
    .line 317
    const/16 v3, 0x21

    .line 318
    .line 319
    iput v3, v4, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallType:I

    .line 320
    .line 321
    iput v8, v4, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mStatusCode:I

    .line 322
    .line 323
    iput-wide v6, v4, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallReceivedTimestampMillis:J

    .line 324
    .line 325
    iput v1, v4, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mTotalLatencyMillis:I

    .line 326
    .line 327
    sub-long v8, v17, p11

    .line 328
    .line 329
    long-to-int v1, v8

    .line 330
    iput v1, v4, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mExecutorAcquisitionLatencyMillis:I

    .line 331
    .line 332
    iput v5, v4, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mOnExecutorLatencyMillis:I

    .line 333
    .line 334
    iput v0, v4, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mEstimatedBinderLatencyMillis:I

    .line 335
    .line 336
    const/4 v1, 0x0

    .line 337
    iput v1, v4, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsSucceeded:I

    .line 338
    .line 339
    iput v10, v4, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsFailed:I

    .line 340
    .line 341
    iget-object v0, v12, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 342
    .line 343
    goto/16 :goto_c5

    .line 344
    .line 345
    :cond_158
    :goto_158
    return-void

    .line 346
    :catchall_159
    move-exception v0

    .line 347
    move v11, v8

    .line 348
    goto :goto_15f

    .line 349
    :catchall_15c
    move-exception v0

    .line 350
    goto/16 :goto_44

    .line 351
    .line 352
    :goto_15f
    if-eqz v12, :cond_1ae

    .line 353
    .line 354
    iget-object v1, v1, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 355
    .line 356
    invoke-static {v1, v2}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$mdropStorageInfoCacheForUser(Lcom/android/server/appsearch/AppSearchManagerService;Landroid/os/UserHandle;)V

    .line 357
    .line 358
    .line 359
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/CommitBlobAidlRequest;->getBinderCallStartTimeMillis()J

    .line 360
    .line 361
    .line 362
    move-result-wide v1

    .line 363
    sub-long v1, p7, v1

    .line 364
    .line 365
    long-to-int v1, v1

    .line 366
    mul-int/lit8 v1, v1, 0x2

    .line 367
    .line 368
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 369
    .line 370
    .line 371
    move-result-wide v8

    .line 372
    sub-long v13, v8, v17

    .line 373
    .line 374
    long-to-int v2, v13

    .line 375
    sub-long v8, v8, p7

    .line 376
    .line 377
    long-to-int v5, v8

    .line 378
    iget-object v8, v12, Lcom/android/server/appsearch/AppSearchUserInstance;->mLogger:Lcom/android/server/appsearch/InternalAppSearchLogger;

    .line 379
    .line 380
    iput-object v3, v4, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mPackageName:Ljava/lang/String;

    .line 381
    .line 382
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/CommitBlobAidlRequest;->getCallingDatabaseName()Ljava/lang/String;

    .line 383
    .line 384
    .line 385
    move-result-object v3

    .line 386
    iput-object v3, v4, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mDatabase:Ljava/lang/String;

    .line 387
    .line 388
    const/16 v3, 0x21

    .line 389
    .line 390
    iput v3, v4, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallType:I

    .line 391
    .line 392
    iput v11, v4, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mStatusCode:I

    .line 393
    .line 394
    iput-wide v6, v4, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallReceivedTimestampMillis:J

    .line 395
    .line 396
    iput v5, v4, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mTotalLatencyMillis:I

    .line 397
    .line 398
    sub-long v5, v17, p11

    .line 399
    .line 400
    long-to-int v3, v5

    .line 401
    iput v3, v4, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mExecutorAcquisitionLatencyMillis:I

    .line 402
    .line 403
    iput v2, v4, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mOnExecutorLatencyMillis:I

    .line 404
    .line 405
    iput v1, v4, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mEstimatedBinderLatencyMillis:I

    .line 406
    .line 407
    const/4 v1, 0x0

    .line 408
    iput v1, v4, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsSucceeded:I

    .line 409
    .line 410
    iput v10, v4, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsFailed:I

    .line 411
    .line 412
    iget-object v1, v12, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 413
    .line 414
    iget-boolean v1, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIsVMEnabled:Z

    .line 415
    .line 416
    invoke-virtual {v4, v1}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLaunchVMEnabled(Z)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 417
    .line 418
    .line 419
    move-result-object v1

    .line 420
    check-cast v1, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 421
    .line 422
    invoke-static {v1, v1}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticOutline0;->m(Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Lcom/android/server/appsearch/external/localstorage/stats/CallStats;

    .line 423
    .line 424
    .line 425
    move-result-object v1

    .line 426
    check-cast v8, Lcom/android/server/appsearch/stats/PlatformLogger;

    .line 427
    .line 428
    invoke-virtual {v8, v1}, Lcom/android/server/appsearch/stats/PlatformLogger;->logStats(Lcom/android/server/appsearch/external/localstorage/stats/CallStats;)V

    .line 429
    .line 430
    .line 431
    :cond_1ae
    throw v0
.end method

.method public final lambda$getDocuments$4(Landroid/os/UserHandle;Landroid/app/appsearch/aidl/GetDocumentsAidlRequest;ZLcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;Landroid/app/appsearch/aidl/IAppSearchBatchResultCallback;JLjava/lang/String;JIJ)V
    .registers 34

    move-object/from16 v6, p5

    move-object/from16 v7, p8

    move-wide/from16 v8, p9

    move/from16 v10, p11

    .line 1
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v11

    const/4 v1, 0x0

    move-object/from16 v0, p0

    .line 2
    :try_start_f
    iget-object v0, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    invoke-static {v0}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmAppSearchUserInstanceManager(Lcom/android/server/appsearch/AppSearchManagerService;)Lcom/android/server/appsearch/AppSearchUserInstanceManager;

    move-result-object v0

    move-object/from16 v2, p1

    invoke-virtual {v0, v2}, Lcom/android/server/appsearch/AppSearchUserInstanceManager;->getUserInstance(Landroid/os/UserHandle;)Lcom/android/server/appsearch/AppSearchUserInstance;

    move-result-object v14
    :try_end_1b
    .catch Ljava/lang/RuntimeException; {:try_start_f .. :try_end_1b} :catch_1f4
    .catch Ljava/lang/InterruptedException; {:try_start_f .. :try_end_1b} :catch_1f4
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_f .. :try_end_1b} :catch_1f4
    .catchall {:try_start_f .. :try_end_1b} :catchall_1ed

    .line 3
    :try_start_1b
    new-instance v15, Landroid/app/appsearch/AppSearchBatchResult$Builder;

    invoke-direct {v15}, Landroid/app/appsearch/AppSearchBatchResult$Builder;-><init>()V

    .line 4
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/GetDocumentsAidlRequest;->getGetByDocumentIdRequest()Landroid/app/appsearch/GetByDocumentIdRequest;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/appsearch/GetByDocumentIdRequest;->getIds()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_183

    if-eqz p3, :cond_c7

    .line 5
    iget-object v0, v14, Lcom/android/server/appsearch/AppSearchUserInstance;->mVisibilityChecker:Lcom/android/server/appsearch/visibilitystore/VisibilityCheckerImpl;

    .line 6
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/GetDocumentsAidlRequest;->getCallerAttributionSource()Landroid/app/appsearch/aidl/AppSearchAttributionSource;

    move-result-object v1

    .line 7
    invoke-virtual {v1}, Landroid/app/appsearch/aidl/AppSearchAttributionSource;->getPackageName()Ljava/lang/String;

    move-result-object v1

    .line 8
    invoke-virtual {v0, v1}, Lcom/android/server/appsearch/visibilitystore/VisibilityCheckerImpl;->doesCallerHaveSystemAccess(Ljava/lang/String;)Z

    move-result v0

    .line 9
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/GetDocumentsAidlRequest;->getGetByDocumentIdRequest()Landroid/app/appsearch/GetByDocumentIdRequest;

    move-result-object v1

    .line 10
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/GetDocumentsAidlRequest;->isForEnterprise()Z

    move-result v2

    if-eqz v2, :cond_9e

    .line 11
    new-instance v2, Landroid/app/appsearch/GetByDocumentIdRequest$Builder;

    .line 12
    invoke-virtual {v1}, Landroid/app/appsearch/GetByDocumentIdRequest;->getNamespace()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/app/appsearch/GetByDocumentIdRequest$Builder;-><init>(Ljava/lang/String;)V

    .line 13
    invoke-virtual {v1}, Landroid/app/appsearch/GetByDocumentIdRequest;->getIds()Ljava/util/Set;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/app/appsearch/GetByDocumentIdRequest$Builder;->addIds(Ljava/util/Collection;)Landroid/app/appsearch/GetByDocumentIdRequest$Builder;

    .line 14
    invoke-virtual {v1}, Landroid/app/appsearch/GetByDocumentIdRequest;->getProjections()Ljava/util/Map;

    move-result-object v1

    .line 15
    invoke-static {v1}, Lcom/android/server/appsearch/transformer/EnterpriseSearchSpecTransformer;->transformPropertiesMap(Ljava/util/Map;)V

    .line 16
    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_67
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_9a

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    .line 17
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Collection;

    invoke-virtual {v2, v4, v3}, Landroid/app/appsearch/GetByDocumentIdRequest$Builder;->addProjection(Ljava/lang/String;Ljava/util/Collection;)Landroid/app/appsearch/GetByDocumentIdRequest$Builder;

    goto :goto_67

    :catchall_83
    move-exception v0

    move-object/from16 v5, p4

    :goto_86
    move-wide/from16 v17, v11

    move-object v1, v14

    :goto_89
    const/4 v2, 0x0

    :goto_8a
    const/4 v3, 0x0

    const/4 v13, 0x0

    goto/16 :goto_25b

    :catch_8e
    move-exception v0

    move-object/from16 v5, p4

    :goto_91
    move-wide/from16 v17, v11

    move-object v1, v14

    :goto_94
    const/4 v2, 0x0

    :goto_95
    const/4 v13, 0x0

    const/16 v16, 0x0

    goto/16 :goto_1fb

    .line 18
    :cond_9a
    invoke-virtual {v2}, Landroid/app/appsearch/GetByDocumentIdRequest$Builder;->build()Landroid/app/appsearch/GetByDocumentIdRequest;

    move-result-object v1

    :cond_9e
    move-object v3, v1

    .line 19
    iget-object v1, v14, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    move-object v2, v1

    .line 20
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/GetDocumentsAidlRequest;->getTargetPackageName()Ljava/lang/String;

    move-result-object v1

    move-object v4, v2

    .line 21
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/GetDocumentsAidlRequest;->getDatabaseName()Ljava/lang/String;

    move-result-object v2

    move-object v5, v4

    new-instance v4, Lcom/android/server/appsearch/visibilitystore/FrameworkCallerAccess;

    .line 22
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/GetDocumentsAidlRequest;->getCallerAttributionSource()Landroid/app/appsearch/aidl/AppSearchAttributionSource;

    move-result-object v13

    move-object/from16 p0, v1

    .line 23
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/GetDocumentsAidlRequest;->isForEnterprise()Z

    move-result v1

    invoke-direct {v4, v13, v0, v1}, Lcom/android/server/appsearch/visibilitystore/FrameworkCallerAccess;-><init>(Landroid/app/appsearch/aidl/AppSearchAttributionSource;ZZ)V

    move-object/from16 v1, p0

    move-object v0, v5

    move-object/from16 v5, p4

    .line 24
    invoke-virtual/range {v0 .. v5}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->batchGetDocuments(Ljava/lang/String;Ljava/lang/String;Landroid/app/appsearch/GetByDocumentIdRequest;Lcom/android/server/appsearch/visibilitystore/FrameworkCallerAccess;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Landroid/app/appsearch/AppSearchBatchResult;

    move-result-object v0

    move-object/from16 v5, p4

    goto :goto_dc

    .line 25
    :cond_c7
    iget-object v0, v14, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 26
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/GetDocumentsAidlRequest;->getTargetPackageName()Ljava/lang/String;

    move-result-object v1

    .line 27
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/GetDocumentsAidlRequest;->getDatabaseName()Ljava/lang/String;

    move-result-object v2

    .line 28
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/GetDocumentsAidlRequest;->getGetByDocumentIdRequest()Landroid/app/appsearch/GetByDocumentIdRequest;

    move-result-object v3
    :try_end_d5
    .catch Ljava/lang/RuntimeException; {:try_start_1b .. :try_end_d5} :catch_8e
    .catch Ljava/lang/InterruptedException; {:try_start_1b .. :try_end_d5} :catch_8e
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_1b .. :try_end_d5} :catch_8e
    .catchall {:try_start_1b .. :try_end_d5} :catchall_83

    const/4 v4, 0x0

    move-object/from16 v5, p4

    .line 29
    :try_start_d8
    invoke-virtual/range {v0 .. v5}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->batchGetDocuments(Ljava/lang/String;Ljava/lang/String;Landroid/app/appsearch/GetByDocumentIdRequest;Lcom/android/server/appsearch/visibilitystore/FrameworkCallerAccess;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Landroid/app/appsearch/AppSearchBatchResult;

    move-result-object v0

    .line 30
    :goto_dc
    invoke-virtual {v0}, Landroid/app/appsearch/AppSearchBatchResult;->getSuccesses()Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1
    :try_end_e8
    .catch Ljava/lang/RuntimeException; {:try_start_d8 .. :try_end_e8} :catch_180
    .catch Ljava/lang/InterruptedException; {:try_start_d8 .. :try_end_e8} :catch_180
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_d8 .. :try_end_e8} :catch_180
    .catchall {:try_start_d8 .. :try_end_e8} :catchall_17d

    const/4 v2, 0x0

    :goto_e9
    :try_start_e9
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_130

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    .line 31
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/app/appsearch/GenericDocument;

    .line 32
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/GetDocumentsAidlRequest;->isForEnterprise()Z

    move-result v13

    if-eqz v13, :cond_11c

    .line 33
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/GetDocumentsAidlRequest;->getTargetPackageName()Ljava/lang/String;

    move-result-object v13

    move-object/from16 p0, v0

    .line 34
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/GetDocumentsAidlRequest;->getDatabaseName()Ljava/lang/String;

    move-result-object v0

    .line 35
    invoke-static {v13, v0, v4}, Lcom/android/server/appsearch/transformer/EnterpriseSearchResultPageTransformer;->transformDocument(Ljava/lang/String;Ljava/lang/String;Landroid/app/appsearch/GenericDocument;)Landroid/app/appsearch/GenericDocument;

    move-result-object v4

    goto :goto_11e

    :catchall_110
    move-exception v0

    move-wide/from16 v17, v11

    move-object v1, v14

    goto/16 :goto_8a

    :catch_116
    move-exception v0

    move-wide/from16 v17, v11

    move-object v1, v14

    goto/16 :goto_95

    :cond_11c
    move-object/from16 p0, v0

    :goto_11e
    add-int/lit8 v2, v2, 0x1

    .line 36
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v4}, Landroid/app/appsearch/GenericDocument;->getDocumentParcel()Landroid/app/appsearch/safeparcel/GenericDocumentParcel;

    move-result-object v3

    invoke-virtual {v15, v0, v3}, Landroid/app/appsearch/AppSearchBatchResult$Builder;->setSuccess(Ljava/lang/Object;Ljava/lang/Object;)Landroid/app/appsearch/AppSearchBatchResult$Builder;

    move-object/from16 v0, p0

    goto :goto_e9

    :cond_130
    move-object/from16 p0, v0

    .line 37
    invoke-virtual/range {p0 .. p0}, Landroid/app/appsearch/AppSearchBatchResult;->getFailures()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0
    :try_end_13e
    .catch Ljava/lang/RuntimeException; {:try_start_e9 .. :try_end_13e} :catch_116
    .catch Ljava/lang/InterruptedException; {:try_start_e9 .. :try_end_13e} :catch_116
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_e9 .. :try_end_13e} :catch_116
    .catchall {:try_start_e9 .. :try_end_13e} :catchall_110

    const/4 v13, 0x0

    const/16 v16, 0x0

    :goto_141
    :try_start_141
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_17a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 38
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/app/appsearch/AppSearchResult;

    add-int/lit8 v16, v16, 0x1

    .line 39
    invoke-virtual {v3}, Landroid/app/appsearch/AppSearchResult;->getResultCode()I

    move-result v13

    .line 40
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 41
    invoke-static {v3}, Landroid/app/appsearch/AppSearchResult;->newFailedResult(Landroid/app/appsearch/AppSearchResult;)Landroid/app/appsearch/AppSearchResult;

    move-result-object v3

    .line 42
    invoke-virtual {v15, v1, v3}, Landroid/app/appsearch/AppSearchBatchResult$Builder;->setResult(Ljava/lang/Object;Landroid/app/appsearch/AppSearchResult;)Landroid/app/appsearch/AppSearchBatchResult$Builder;
    :try_end_166
    .catch Ljava/lang/RuntimeException; {:try_start_141 .. :try_end_166} :catch_16f
    .catch Ljava/lang/InterruptedException; {:try_start_141 .. :try_end_166} :catch_16f
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_141 .. :try_end_166} :catch_16f
    .catchall {:try_start_141 .. :try_end_166} :catchall_167

    goto :goto_141

    :catchall_167
    move-exception v0

    move-wide/from16 v17, v11

    move-object v1, v14

    move/from16 v3, v16

    goto/16 :goto_25b

    :catch_16f
    move-exception v0

    move/from16 v1, v16

    move/from16 v16, v13

    move v13, v1

    move-wide/from16 v17, v11

    :goto_177
    move-object v1, v14

    goto/16 :goto_1fb

    :cond_17a
    move/from16 v1, v16

    goto :goto_188

    :catchall_17d
    move-exception v0

    goto/16 :goto_86

    :catch_180
    move-exception v0

    goto/16 :goto_91

    :cond_183
    move-object/from16 v5, p4

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v13, 0x0

    .line 43
    :goto_188
    :try_start_188
    invoke-virtual {v15}, Landroid/app/appsearch/AppSearchBatchResult$Builder;->build()Landroid/app/appsearch/AppSearchBatchResult;

    move-result-object v0

    invoke-static {v0}, Landroid/app/appsearch/aidl/AppSearchBatchResultParcel;->fromStringToGenericDocumentParcel(Landroid/app/appsearch/AppSearchBatchResult;)Landroid/app/appsearch/aidl/AppSearchBatchResultParcel;

    move-result-object v0

    .line 44
    invoke-static {v6, v0}, Lcom/android/server/appsearch/util/ServiceImplHelper;->invokeCallbackOnResult(Landroid/app/appsearch/aidl/IAppSearchBatchResultCallback;Landroid/app/appsearch/aidl/AppSearchBatchResultParcel;)V
    :try_end_193
    .catch Ljava/lang/RuntimeException; {:try_start_188 .. :try_end_193} :catch_1e6
    .catch Ljava/lang/InterruptedException; {:try_start_188 .. :try_end_193} :catch_1e6
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_188 .. :try_end_193} :catch_1e6
    .catchall {:try_start_188 .. :try_end_193} :catchall_1df

    if-eqz v14, :cond_24f

    .line 45
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/GetDocumentsAidlRequest;->getBinderCallStartTimeMillis()J

    move-result-wide v3

    sub-long v3, p6, v3

    long-to-int v0, v3

    mul-int/lit8 v0, v0, 0x2

    .line 46
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    move-wide/from16 p0, v3

    sub-long v3, p0, v11

    long-to-int v3, v3

    move-wide/from16 v17, v11

    sub-long v11, p0, p6

    long-to-int v4, v11

    .line 47
    iget-object v6, v14, Lcom/android/server/appsearch/AppSearchUserInstance;->mLogger:Lcom/android/server/appsearch/InternalAppSearchLogger;

    .line 48
    iput-object v7, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mPackageName:Ljava/lang/String;

    .line 49
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/GetDocumentsAidlRequest;->getDatabaseName()Ljava/lang/String;

    move-result-object v7

    .line 50
    iput-object v7, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mDatabase:Ljava/lang/String;

    .line 51
    iput v13, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mStatusCode:I

    .line 52
    iput v4, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mTotalLatencyMillis:I

    .line 53
    iput-wide v8, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallReceivedTimestampMillis:J

    .line 54
    iput v10, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallType:I

    sub-long v11, v17, p12

    long-to-int v4, v11

    .line 55
    iput v4, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mExecutorAcquisitionLatencyMillis:I

    .line 56
    iput v3, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mOnExecutorLatencyMillis:I

    .line 57
    iput v0, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mEstimatedBinderLatencyMillis:I

    .line 58
    iput v2, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsSucceeded:I

    .line 59
    iput v1, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsFailed:I

    .line 60
    iget-object v0, v14, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 61
    iget-boolean v0, v0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIsVMEnabled:Z

    .line 62
    invoke-virtual {v5, v0}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLaunchVMEnabled(Z)Landroid/app/appsearch/stats/BaseStats$Builder;

    move-result-object v0

    check-cast v0, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 63
    invoke-static {v0, v0}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticOutline0;->m(Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Lcom/android/server/appsearch/external/localstorage/stats/CallStats;

    move-result-object v0

    .line 64
    check-cast v6, Lcom/android/server/appsearch/stats/PlatformLogger;

    invoke-virtual {v6, v0}, Lcom/android/server/appsearch/stats/PlatformLogger;->logStats(Lcom/android/server/appsearch/external/localstorage/stats/CallStats;)V

    return-void

    :catchall_1df
    move-exception v0

    move-wide/from16 v17, v11

    move v3, v1

    move-object v1, v14

    goto/16 :goto_25b

    :catch_1e6
    move-exception v0

    move-wide/from16 v17, v11

    move/from16 v16, v13

    move v13, v1

    goto :goto_177

    :catchall_1ed
    move-exception v0

    move-object/from16 v5, p4

    move-wide/from16 v17, v11

    goto/16 :goto_89

    :catch_1f4
    move-exception v0

    move-object/from16 v5, p4

    move-wide/from16 v17, v11

    goto/16 :goto_94

    :goto_1fb
    add-int/lit8 v13, v13, 0x1

    .line 65
    :try_start_1fd
    invoke-static {v0}, Landroid/app/appsearch/AppSearchResult;->throwableToFailedResult(Ljava/lang/Throwable;)Landroid/app/appsearch/AppSearchResult;

    move-result-object v0

    .line 66
    invoke-virtual {v0}, Landroid/app/appsearch/AppSearchResult;->getResultCode()I

    move-result v3
    :try_end_205
    .catchall {:try_start_1fd .. :try_end_205} :catchall_257

    .line 67
    :try_start_205
    invoke-static {v6, v0}, Lcom/android/server/appsearch/util/ServiceImplHelper;->invokeCallbackOnError(Landroid/app/appsearch/aidl/IAppSearchBatchResultCallback;Landroid/app/appsearch/AppSearchResult;)V
    :try_end_208
    .catchall {:try_start_205 .. :try_end_208} :catchall_250

    if-eqz v1, :cond_24f

    .line 68
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/GetDocumentsAidlRequest;->getBinderCallStartTimeMillis()J

    move-result-wide v11

    sub-long v11, p6, v11

    long-to-int v0, v11

    mul-int/lit8 v0, v0, 0x2

    .line 69
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v11

    sub-long v14, v11, v17

    long-to-int v4, v14

    sub-long v11, v11, p6

    long-to-int v6, v11

    .line 70
    iget-object v11, v1, Lcom/android/server/appsearch/AppSearchUserInstance;->mLogger:Lcom/android/server/appsearch/InternalAppSearchLogger;

    .line 71
    iput-object v7, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mPackageName:Ljava/lang/String;

    .line 72
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/GetDocumentsAidlRequest;->getDatabaseName()Ljava/lang/String;

    move-result-object v7

    .line 73
    iput-object v7, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mDatabase:Ljava/lang/String;

    .line 74
    iput v3, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mStatusCode:I

    .line 75
    iput v6, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mTotalLatencyMillis:I

    .line 76
    iput-wide v8, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallReceivedTimestampMillis:J

    .line 77
    iput v10, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallType:I

    sub-long v6, v17, p12

    long-to-int v3, v6

    .line 78
    iput v3, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mExecutorAcquisitionLatencyMillis:I

    .line 79
    iput v4, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mOnExecutorLatencyMillis:I

    .line 80
    iput v0, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mEstimatedBinderLatencyMillis:I

    .line 81
    iput v2, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsSucceeded:I

    .line 82
    iput v13, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsFailed:I

    .line 83
    iget-object v0, v1, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 84
    iget-boolean v0, v0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIsVMEnabled:Z

    .line 85
    invoke-virtual {v5, v0}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLaunchVMEnabled(Z)Landroid/app/appsearch/stats/BaseStats$Builder;

    move-result-object v0

    check-cast v0, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 86
    invoke-static {v0, v0}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticOutline0;->m(Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Lcom/android/server/appsearch/external/localstorage/stats/CallStats;

    move-result-object v0

    .line 87
    check-cast v11, Lcom/android/server/appsearch/stats/PlatformLogger;

    invoke-virtual {v11, v0}, Lcom/android/server/appsearch/stats/PlatformLogger;->logStats(Lcom/android/server/appsearch/external/localstorage/stats/CallStats;)V

    :cond_24f
    return-void

    :catchall_250
    move-exception v0

    move/from16 v19, v13

    move v13, v3

    move/from16 v3, v19

    goto :goto_25b

    :catchall_257
    move-exception v0

    move v3, v13

    move/from16 v13, v16

    :goto_25b
    if-eqz v1, :cond_2a2

    .line 88
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/GetDocumentsAidlRequest;->getBinderCallStartTimeMillis()J

    move-result-wide v11

    sub-long v11, p6, v11

    long-to-int v4, v11

    mul-int/lit8 v4, v4, 0x2

    .line 89
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v11

    sub-long v14, v11, v17

    long-to-int v6, v14

    sub-long v11, v11, p6

    long-to-int v11, v11

    .line 90
    iget-object v12, v1, Lcom/android/server/appsearch/AppSearchUserInstance;->mLogger:Lcom/android/server/appsearch/InternalAppSearchLogger;

    .line 91
    iput-object v7, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mPackageName:Ljava/lang/String;

    .line 92
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/GetDocumentsAidlRequest;->getDatabaseName()Ljava/lang/String;

    move-result-object v7

    .line 93
    iput-object v7, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mDatabase:Ljava/lang/String;

    .line 94
    iput v13, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mStatusCode:I

    .line 95
    iput v11, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mTotalLatencyMillis:I

    .line 96
    iput-wide v8, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallReceivedTimestampMillis:J

    .line 97
    iput v10, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallType:I

    sub-long v7, v17, p12

    long-to-int v7, v7

    .line 98
    iput v7, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mExecutorAcquisitionLatencyMillis:I

    .line 99
    iput v6, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mOnExecutorLatencyMillis:I

    .line 100
    iput v4, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mEstimatedBinderLatencyMillis:I

    .line 101
    iput v2, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsSucceeded:I

    .line 102
    iput v3, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsFailed:I

    .line 103
    iget-object v1, v1, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 104
    iget-boolean v1, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIsVMEnabled:Z

    .line 105
    invoke-virtual {v5, v1}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLaunchVMEnabled(Z)Landroid/app/appsearch/stats/BaseStats$Builder;

    move-result-object v1

    check-cast v1, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 106
    invoke-static {v1, v1}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticOutline0;->m(Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Lcom/android/server/appsearch/external/localstorage/stats/CallStats;

    move-result-object v1

    .line 107
    check-cast v12, Lcom/android/server/appsearch/stats/PlatformLogger;

    invoke-virtual {v12, v1}, Lcom/android/server/appsearch/stats/PlatformLogger;->logStats(Lcom/android/server/appsearch/external/localstorage/stats/CallStats;)V

    .line 108
    :cond_2a2
    throw v0
.end method

.method public final lambda$getNamespaces$2(Landroid/os/UserHandle;Ljava/lang/String;Landroid/app/appsearch/aidl/GetNamespacesAidlRequest;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;Landroid/app/appsearch/aidl/IAppSearchResultCallback;JJJ)V
    .registers 28

    .line 1
    move-object/from16 v1, p2

    .line 2
    .line 3
    move-object/from16 v2, p4

    .line 4
    .line 5
    move-object/from16 v3, p5

    .line 6
    .line 7
    move-wide/from16 v4, p8

    .line 8
    .line 9
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 10
    .line 11
    .line 12
    move-result-wide v6

    .line 13
    const/4 v8, 0x1

    .line 14
    const/16 v9, 0x13

    .line 15
    .line 16
    const/4 v10, 0x0

    .line 17
    const/4 v11, 0x0

    .line 18
    move-object/from16 v0, p0

    .line 19
    .line 20
    :try_start_13
    iget-object v0, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 21
    .line 22
    invoke-static {v0}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmAppSearchUserInstanceManager(Lcom/android/server/appsearch/AppSearchManagerService;)Lcom/android/server/appsearch/AppSearchUserInstanceManager;

    .line 23
    .line 24
    .line 25
    move-result-object v0

    .line 26
    move-object/from16 v12, p1

    .line 27
    .line 28
    invoke-virtual {v0, v12}, Lcom/android/server/appsearch/AppSearchUserInstanceManager;->getUserInstance(Landroid/os/UserHandle;)Lcom/android/server/appsearch/AppSearchUserInstance;

    .line 29
    .line 30
    .line 31
    move-result-object v11

    .line 32
    iget-object v0, v11, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 33
    .line 34
    invoke-virtual/range {p3 .. p3}, Landroid/app/appsearch/aidl/GetNamespacesAidlRequest;->getDatabaseName()Ljava/lang/String;

    .line 35
    .line 36
    .line 37
    move-result-object v12

    .line 38
    invoke-virtual {v0, v1, v12, v2}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->getNamespaces(Ljava/lang/String;Ljava/lang/String;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Ljava/util/List;

    .line 39
    .line 40
    .line 41
    move-result-object v0
    :try_end_29
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_13 .. :try_end_29} :catch_81
    .catch Ljava/lang/RuntimeException; {:try_start_13 .. :try_end_29} :catch_81
    .catch Ljava/lang/InterruptedException; {:try_start_13 .. :try_end_29} :catch_81
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_13 .. :try_end_29} :catch_81
    .catchall {:try_start_13 .. :try_end_29} :catchall_7d

    .line 42
    :try_start_29
    invoke-static {v0}, Landroid/app/appsearch/aidl/AppSearchResultParcel;->fromStringList(Ljava/util/List;)Landroid/app/appsearch/aidl/AppSearchResultParcel;

    .line 43
    .line 44
    .line 45
    move-result-object v0

    .line 46
    invoke-static {v3, v0}, Lcom/android/server/appsearch/util/ServiceImplHelper;->invokeCallbackOnResult(Landroid/app/appsearch/aidl/IAppSearchResultCallback;Landroid/app/appsearch/aidl/AppSearchResultParcel;)V
    :try_end_30
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_29 .. :try_end_30} :catch_7a
    .catch Ljava/lang/RuntimeException; {:try_start_29 .. :try_end_30} :catch_7a
    .catch Ljava/lang/InterruptedException; {:try_start_29 .. :try_end_30} :catch_7a
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_29 .. :try_end_30} :catch_7a
    .catchall {:try_start_29 .. :try_end_30} :catchall_76

    .line 47
    .line 48
    .line 49
    invoke-virtual/range {p3 .. p3}, Landroid/app/appsearch/aidl/GetNamespacesAidlRequest;->getBinderCallStartTimeMillis()J

    .line 50
    .line 51
    .line 52
    move-result-wide v12

    .line 53
    sub-long v12, p6, v12

    .line 54
    .line 55
    long-to-int v0, v12

    .line 56
    mul-int/lit8 v0, v0, 0x2

    .line 57
    .line 58
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 59
    .line 60
    .line 61
    move-result-wide v12

    .line 62
    sub-long v14, v12, v6

    .line 63
    .line 64
    long-to-int v3, v14

    .line 65
    sub-long v12, v12, p6

    .line 66
    .line 67
    long-to-int v12, v12

    .line 68
    iget-object v13, v11, Lcom/android/server/appsearch/AppSearchUserInstance;->mLogger:Lcom/android/server/appsearch/InternalAppSearchLogger;

    .line 69
    .line 70
    iput-object v1, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mPackageName:Ljava/lang/String;

    .line 71
    .line 72
    invoke-virtual/range {p3 .. p3}, Landroid/app/appsearch/aidl/GetNamespacesAidlRequest;->getDatabaseName()Ljava/lang/String;

    .line 73
    .line 74
    .line 75
    move-result-object v1

    .line 76
    iput-object v1, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mDatabase:Ljava/lang/String;

    .line 77
    .line 78
    iput v10, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mStatusCode:I

    .line 79
    .line 80
    iput v12, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mTotalLatencyMillis:I

    .line 81
    .line 82
    iput-wide v4, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallReceivedTimestampMillis:J

    .line 83
    .line 84
    iput v9, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallType:I

    .line 85
    .line 86
    sub-long v6, v6, p10

    .line 87
    .line 88
    long-to-int v1, v6

    .line 89
    iput v1, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mExecutorAcquisitionLatencyMillis:I

    .line 90
    .line 91
    iput v3, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mOnExecutorLatencyMillis:I

    .line 92
    .line 93
    iput v0, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mEstimatedBinderLatencyMillis:I

    .line 94
    .line 95
    iput v8, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsSucceeded:I

    .line 96
    .line 97
    iput v10, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsFailed:I

    .line 98
    .line 99
    iget-object v0, v11, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 100
    .line 101
    iget-boolean v0, v0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIsVMEnabled:Z

    .line 102
    .line 103
    invoke-virtual {v2, v0}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLaunchVMEnabled(Z)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 104
    .line 105
    .line 106
    move-result-object v0

    .line 107
    check-cast v0, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 108
    .line 109
    invoke-static {v0, v0}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticOutline0;->m(Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Lcom/android/server/appsearch/external/localstorage/stats/CallStats;

    .line 110
    .line 111
    .line 112
    move-result-object v0

    .line 113
    check-cast v13, Lcom/android/server/appsearch/stats/PlatformLogger;

    .line 114
    .line 115
    invoke-virtual {v13, v0}, Lcom/android/server/appsearch/stats/PlatformLogger;->logStats(Lcom/android/server/appsearch/external/localstorage/stats/CallStats;)V

    .line 116
    .line 117
    .line 118
    return-void

    .line 119
    :catchall_76
    move-exception v0

    .line 120
    move v9, v10

    .line 121
    goto/16 :goto_e2

    .line 122
    .line 123
    :catch_7a
    move-exception v0

    .line 124
    move v12, v8

    .line 125
    goto :goto_83

    .line 126
    :catchall_7d
    move-exception v0

    .line 127
    move v8, v10

    .line 128
    move v9, v8

    .line 129
    goto :goto_e2

    .line 130
    :catch_81
    move-exception v0

    .line 131
    move v12, v10

    .line 132
    :goto_83
    :try_start_83
    invoke-static {v0}, Landroid/app/appsearch/AppSearchResult;->throwableToFailedResult(Ljava/lang/Throwable;)Landroid/app/appsearch/AppSearchResult;

    .line 133
    .line 134
    .line 135
    move-result-object v0

    .line 136
    invoke-virtual {v0}, Landroid/app/appsearch/AppSearchResult;->getResultCode()I

    .line 137
    .line 138
    .line 139
    move-result v10

    .line 140
    invoke-static {v0}, Landroid/app/appsearch/aidl/AppSearchResultParcel;->fromFailedResult(Landroid/app/appsearch/AppSearchResult;)Landroid/app/appsearch/aidl/AppSearchResultParcel;

    .line 141
    .line 142
    .line 143
    move-result-object v0

    .line 144
    invoke-static {v3, v0}, Lcom/android/server/appsearch/util/ServiceImplHelper;->invokeCallbackOnResult(Landroid/app/appsearch/aidl/IAppSearchResultCallback;Landroid/app/appsearch/aidl/AppSearchResultParcel;)V
    :try_end_92
    .catchall {:try_start_83 .. :try_end_92} :catchall_dd

    .line 145
    .line 146
    .line 147
    if-eqz v11, :cond_dc

    .line 148
    .line 149
    invoke-virtual/range {p3 .. p3}, Landroid/app/appsearch/aidl/GetNamespacesAidlRequest;->getBinderCallStartTimeMillis()J

    .line 150
    .line 151
    .line 152
    move-result-wide v13

    .line 153
    sub-long v13, p6, v13

    .line 154
    .line 155
    long-to-int v0, v13

    .line 156
    mul-int/lit8 v0, v0, 0x2

    .line 157
    .line 158
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 159
    .line 160
    .line 161
    move-result-wide v13

    .line 162
    sub-long v8, v13, v6

    .line 163
    .line 164
    long-to-int v8, v8

    .line 165
    sub-long v13, v13, p6

    .line 166
    .line 167
    long-to-int v9, v13

    .line 168
    iget-object v13, v11, Lcom/android/server/appsearch/AppSearchUserInstance;->mLogger:Lcom/android/server/appsearch/InternalAppSearchLogger;

    .line 169
    .line 170
    iput-object v1, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mPackageName:Ljava/lang/String;

    .line 171
    .line 172
    invoke-virtual/range {p3 .. p3}, Landroid/app/appsearch/aidl/GetNamespacesAidlRequest;->getDatabaseName()Ljava/lang/String;

    .line 173
    .line 174
    .line 175
    move-result-object v1

    .line 176
    iput-object v1, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mDatabase:Ljava/lang/String;

    .line 177
    .line 178
    iput v10, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mStatusCode:I

    .line 179
    .line 180
    iput v9, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mTotalLatencyMillis:I

    .line 181
    .line 182
    iput-wide v4, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallReceivedTimestampMillis:J

    .line 183
    .line 184
    const/16 v3, 0x13

    .line 185
    .line 186
    iput v3, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallType:I

    .line 187
    .line 188
    sub-long v6, v6, p10

    .line 189
    .line 190
    long-to-int v1, v6

    .line 191
    iput v1, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mExecutorAcquisitionLatencyMillis:I

    .line 192
    .line 193
    iput v8, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mOnExecutorLatencyMillis:I

    .line 194
    .line 195
    iput v0, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mEstimatedBinderLatencyMillis:I

    .line 196
    .line 197
    iput v12, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsSucceeded:I

    .line 198
    .line 199
    const/4 v15, 0x1

    .line 200
    iput v15, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsFailed:I

    .line 201
    .line 202
    iget-object v0, v11, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 203
    .line 204
    iget-boolean v0, v0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIsVMEnabled:Z

    .line 205
    .line 206
    invoke-virtual {v2, v0}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLaunchVMEnabled(Z)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 207
    .line 208
    .line 209
    move-result-object v0

    .line 210
    check-cast v0, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 211
    .line 212
    invoke-static {v0, v0}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticOutline0;->m(Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Lcom/android/server/appsearch/external/localstorage/stats/CallStats;

    .line 213
    .line 214
    .line 215
    move-result-object v0

    .line 216
    check-cast v13, Lcom/android/server/appsearch/stats/PlatformLogger;

    .line 217
    .line 218
    invoke-virtual {v13, v0}, Lcom/android/server/appsearch/stats/PlatformLogger;->logStats(Lcom/android/server/appsearch/external/localstorage/stats/CallStats;)V

    .line 219
    .line 220
    .line 221
    :cond_dc
    return-void

    .line 222
    :catchall_dd
    move-exception v0

    .line 223
    move v15, v8

    .line 224
    move v9, v10

    .line 225
    move v8, v12

    .line 226
    move v10, v15

    .line 227
    :goto_e2
    if-eqz v11, :cond_12d

    .line 228
    .line 229
    invoke-virtual/range {p3 .. p3}, Landroid/app/appsearch/aidl/GetNamespacesAidlRequest;->getBinderCallStartTimeMillis()J

    .line 230
    .line 231
    .line 232
    move-result-wide v12

    .line 233
    sub-long v12, p6, v12

    .line 234
    .line 235
    long-to-int v12, v12

    .line 236
    mul-int/lit8 v12, v12, 0x2

    .line 237
    .line 238
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 239
    .line 240
    .line 241
    move-result-wide v13

    .line 242
    sub-long v3, v13, v6

    .line 243
    .line 244
    long-to-int v3, v3

    .line 245
    sub-long v13, v13, p6

    .line 246
    .line 247
    long-to-int v4, v13

    .line 248
    iget-object v5, v11, Lcom/android/server/appsearch/AppSearchUserInstance;->mLogger:Lcom/android/server/appsearch/InternalAppSearchLogger;

    .line 249
    .line 250
    iput-object v1, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mPackageName:Ljava/lang/String;

    .line 251
    .line 252
    invoke-virtual/range {p3 .. p3}, Landroid/app/appsearch/aidl/GetNamespacesAidlRequest;->getDatabaseName()Ljava/lang/String;

    .line 253
    .line 254
    .line 255
    move-result-object v1

    .line 256
    iput-object v1, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mDatabase:Ljava/lang/String;

    .line 257
    .line 258
    iput v9, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mStatusCode:I

    .line 259
    .line 260
    iput v4, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mTotalLatencyMillis:I

    .line 261
    .line 262
    move-wide/from16 v13, p8

    .line 263
    .line 264
    iput-wide v13, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallReceivedTimestampMillis:J

    .line 265
    .line 266
    const/16 v1, 0x13

    .line 267
    .line 268
    iput v1, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallType:I

    .line 269
    .line 270
    sub-long v6, v6, p10

    .line 271
    .line 272
    long-to-int v1, v6

    .line 273
    iput v1, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mExecutorAcquisitionLatencyMillis:I

    .line 274
    .line 275
    iput v3, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mOnExecutorLatencyMillis:I

    .line 276
    .line 277
    iput v12, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mEstimatedBinderLatencyMillis:I

    .line 278
    .line 279
    iput v8, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsSucceeded:I

    .line 280
    .line 281
    iput v10, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsFailed:I

    .line 282
    .line 283
    iget-object v1, v11, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 284
    .line 285
    iget-boolean v1, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIsVMEnabled:Z

    .line 286
    .line 287
    invoke-virtual {v2, v1}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLaunchVMEnabled(Z)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 288
    .line 289
    .line 290
    move-result-object v1

    .line 291
    check-cast v1, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 292
    .line 293
    invoke-static {v1, v1}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticOutline0;->m(Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Lcom/android/server/appsearch/external/localstorage/stats/CallStats;

    .line 294
    .line 295
    .line 296
    move-result-object v1

    .line 297
    check-cast v5, Lcom/android/server/appsearch/stats/PlatformLogger;

    .line 298
    .line 299
    invoke-virtual {v5, v1}, Lcom/android/server/appsearch/stats/PlatformLogger;->logStats(Lcom/android/server/appsearch/external/localstorage/stats/CallStats;)V

    .line 300
    .line 301
    .line 302
    :cond_12d
    throw v0
.end method

.method public final lambda$getNextPage$12(ZLjava/lang/String;Landroid/app/appsearch/aidl/GetNextPageAidlRequest;Landroid/os/UserHandle;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;Landroid/app/appsearch/aidl/IAppSearchResultCallback;JJIJ)V
    .registers 33

    move-object/from16 v1, p2

    move-object/from16 v6, p6

    move-wide/from16 v7, p9

    move/from16 v9, p11

    .line 1
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v10

    const/4 v12, 0x1

    const/4 v13, 0x2

    if-eqz p1, :cond_1d

    .line 2
    new-instance v0, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;

    invoke-direct {v0, v1, v13}, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;-><init>(Ljava/lang/String;I)V

    .line 3
    invoke-virtual/range {p3 .. p3}, Landroid/app/appsearch/aidl/GetNextPageAidlRequest;->getJoinType()I

    move-result v2

    .line 4
    iput v2, v0, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;->mJoinType:I

    :goto_1b
    move-object v4, v0

    goto :goto_2f

    .line 5
    :cond_1d
    new-instance v0, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;

    invoke-direct {v0, v1, v12}, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;-><init>(Ljava/lang/String;I)V

    .line 6
    invoke-virtual/range {p3 .. p3}, Landroid/app/appsearch/aidl/GetNextPageAidlRequest;->getDatabaseName()Ljava/lang/String;

    move-result-object v2

    .line 7
    iput-object v2, v0, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;->mDatabase:Ljava/lang/String;

    .line 8
    invoke-virtual/range {p3 .. p3}, Landroid/app/appsearch/aidl/GetNextPageAidlRequest;->getJoinType()I

    move-result v2

    .line 9
    iput v2, v0, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;->mJoinType:I

    goto :goto_1b

    :goto_2f
    const/4 v14, 0x0

    const/4 v2, 0x0

    move-object/from16 v0, p0

    .line 10
    :try_start_33
    iget-object v0, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    invoke-static {v0}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmAppSearchUserInstanceManager(Lcom/android/server/appsearch/AppSearchManagerService;)Lcom/android/server/appsearch/AppSearchUserInstanceManager;

    move-result-object v0

    move-object/from16 v3, p4

    invoke-virtual {v0, v3}, Lcom/android/server/appsearch/AppSearchUserInstanceManager;->getUserInstance(Landroid/os/UserHandle;)Lcom/android/server/appsearch/AppSearchUserInstance;

    move-result-object v15
    :try_end_3f
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_33 .. :try_end_3f} :catch_c4
    .catch Ljava/lang/RuntimeException; {:try_start_33 .. :try_end_3f} :catch_c4
    .catch Ljava/lang/InterruptedException; {:try_start_33 .. :try_end_3f} :catch_c4
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_33 .. :try_end_3f} :catch_c4
    .catchall {:try_start_33 .. :try_end_3f} :catchall_c0

    .line 11
    :try_start_3f
    iget-object v0, v15, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 12
    invoke-virtual/range {p3 .. p3}, Landroid/app/appsearch/aidl/GetNextPageAidlRequest;->getNextPageToken()J

    move-result-wide v2

    move-object/from16 v5, p5

    .line 13
    invoke-virtual/range {v0 .. v5}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->getNextPage(Ljava/lang/String;JLcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Landroid/app/appsearch/SearchResultPage;

    move-result-object v0

    .line 14
    invoke-virtual/range {p3 .. p3}, Landroid/app/appsearch/aidl/GetNextPageAidlRequest;->isForEnterprise()Z

    move-result v2

    if-eqz v2, :cond_60

    .line 15
    invoke-static {v0}, Lcom/android/server/appsearch/transformer/EnterpriseSearchResultPageTransformer;->transformSearchResultPage(Landroid/app/appsearch/SearchResultPage;)Landroid/app/appsearch/SearchResultPage;

    move-result-object v0
    :try_end_55
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_3f .. :try_end_55} :catch_5c
    .catch Ljava/lang/RuntimeException; {:try_start_3f .. :try_end_55} :catch_5c
    .catch Ljava/lang/InterruptedException; {:try_start_3f .. :try_end_55} :catch_5c
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_3f .. :try_end_55} :catch_5c
    .catchall {:try_start_3f .. :try_end_55} :catchall_56

    goto :goto_60

    :catchall_56
    move-exception v0

    move v3, v14

    move v12, v3

    :goto_59
    move-object v2, v15

    goto/16 :goto_130

    :catch_5c
    move-exception v0

    move v3, v14

    :goto_5e
    move-object v2, v15

    goto :goto_c6

    .line 16
    :cond_60
    :goto_60
    :try_start_60
    invoke-static {v0}, Landroid/app/appsearch/aidl/AppSearchResultParcel;->fromSearchResultPage(Landroid/app/appsearch/SearchResultPage;)Landroid/app/appsearch/aidl/AppSearchResultParcel;

    move-result-object v0

    .line 17
    invoke-static {v6, v0}, Lcom/android/server/appsearch/util/ServiceImplHelper;->invokeCallbackOnResult(Landroid/app/appsearch/aidl/IAppSearchResultCallback;Landroid/app/appsearch/aidl/AppSearchResultParcel;)V
    :try_end_67
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_60 .. :try_end_67} :catch_bd
    .catch Ljava/lang/RuntimeException; {:try_start_60 .. :try_end_67} :catch_bd
    .catch Ljava/lang/InterruptedException; {:try_start_60 .. :try_end_67} :catch_bd
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_60 .. :try_end_67} :catch_bd
    .catchall {:try_start_60 .. :try_end_67} :catchall_ba

    .line 18
    invoke-virtual/range {p3 .. p3}, Landroid/app/appsearch/aidl/GetNextPageAidlRequest;->getBinderCallStartTimeMillis()J

    move-result-wide v2

    sub-long v2, p7, v2

    long-to-int v0, v2

    mul-int/2addr v0, v13

    .line 19
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    sub-long v5, v2, v10

    long-to-int v5, v5

    sub-long v2, v2, p7

    long-to-int v2, v2

    .line 20
    new-instance v3, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 21
    invoke-direct {v3}, Landroid/app/appsearch/stats/BaseStats$Builder;-><init>()V

    .line 22
    iput-object v1, v3, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mPackageName:Ljava/lang/String;

    .line 23
    invoke-virtual/range {p3 .. p3}, Landroid/app/appsearch/aidl/GetNextPageAidlRequest;->getDatabaseName()Ljava/lang/String;

    move-result-object v1

    .line 24
    iput-object v1, v3, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mDatabase:Ljava/lang/String;

    .line 25
    iput v14, v3, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mStatusCode:I

    .line 26
    iput v2, v3, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mTotalLatencyMillis:I

    .line 27
    iput-wide v7, v3, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallReceivedTimestampMillis:J

    .line 28
    iput v9, v3, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallType:I

    sub-long v10, v10, p12

    long-to-int v1, v10

    .line 29
    iput v1, v3, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mExecutorAcquisitionLatencyMillis:I

    .line 30
    iput v5, v3, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mOnExecutorLatencyMillis:I

    .line 31
    iput v0, v3, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mEstimatedBinderLatencyMillis:I

    .line 32
    iput v12, v3, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsSucceeded:I

    .line 33
    iput v14, v3, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsFailed:I

    .line 34
    iget-object v0, v15, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 35
    iget-boolean v0, v0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIsVMEnabled:Z

    .line 36
    invoke-virtual {v3, v0}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLaunchVMEnabled(Z)Landroid/app/appsearch/stats/BaseStats$Builder;

    move-result-object v0

    check-cast v0, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 37
    iget-object v1, v15, Lcom/android/server/appsearch/AppSearchUserInstance;->mLogger:Lcom/android/server/appsearch/InternalAppSearchLogger;

    .line 38
    invoke-static {v0, v0}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticOutline0;->m(Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Lcom/android/server/appsearch/external/localstorage/stats/CallStats;

    move-result-object v0

    .line 39
    check-cast v1, Lcom/android/server/appsearch/stats/PlatformLogger;

    invoke-virtual {v1, v0}, Lcom/android/server/appsearch/stats/PlatformLogger;->logStats(Lcom/android/server/appsearch/external/localstorage/stats/CallStats;)V

    .line 40
    iget-object v0, v15, Lcom/android/server/appsearch/AppSearchUserInstance;->mLogger:Lcom/android/server/appsearch/InternalAppSearchLogger;

    .line 41
    invoke-virtual {v4}, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;->build()Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/android/server/appsearch/InternalAppSearchLogger;->logStats(Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;)V

    return-void

    :catchall_ba
    move-exception v0

    move v3, v14

    goto :goto_59

    :catch_bd
    move-exception v0

    move v3, v12

    goto :goto_5e

    :catchall_c0
    move-exception v0

    move v3, v14

    move v12, v3

    goto :goto_130

    :catch_c4
    move-exception v0

    move v3, v14

    .line 42
    :goto_c6
    :try_start_c6
    invoke-static {v0}, Landroid/app/appsearch/AppSearchResult;->throwableToFailedResult(Ljava/lang/Throwable;)Landroid/app/appsearch/AppSearchResult;

    move-result-object v0

    .line 43
    invoke-virtual {v0}, Landroid/app/appsearch/AppSearchResult;->getResultCode()I

    move-result v14

    .line 44
    invoke-static {v0}, Landroid/app/appsearch/aidl/AppSearchResultParcel;->fromFailedResult(Landroid/app/appsearch/AppSearchResult;)Landroid/app/appsearch/aidl/AppSearchResultParcel;

    move-result-object v0

    invoke-static {v6, v0}, Lcom/android/server/appsearch/util/ServiceImplHelper;->invokeCallbackOnResult(Landroid/app/appsearch/aidl/IAppSearchResultCallback;Landroid/app/appsearch/aidl/AppSearchResultParcel;)V
    :try_end_d5
    .catchall {:try_start_c6 .. :try_end_d5} :catchall_12b

    if-eqz v2, :cond_12a

    .line 45
    invoke-virtual/range {p3 .. p3}, Landroid/app/appsearch/aidl/GetNextPageAidlRequest;->getBinderCallStartTimeMillis()J

    move-result-wide v5

    sub-long v5, p7, v5

    long-to-int v0, v5

    mul-int/2addr v0, v13

    .line 46
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    sub-long v12, v5, v10

    long-to-int v12, v12

    sub-long v5, v5, p7

    long-to-int v5, v5

    .line 47
    new-instance v6, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 48
    invoke-direct {v6}, Landroid/app/appsearch/stats/BaseStats$Builder;-><init>()V

    .line 49
    iput-object v1, v6, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mPackageName:Ljava/lang/String;

    .line 50
    invoke-virtual/range {p3 .. p3}, Landroid/app/appsearch/aidl/GetNextPageAidlRequest;->getDatabaseName()Ljava/lang/String;

    move-result-object v1

    .line 51
    iput-object v1, v6, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mDatabase:Ljava/lang/String;

    .line 52
    iput v14, v6, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mStatusCode:I

    .line 53
    iput v5, v6, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mTotalLatencyMillis:I

    .line 54
    iput-wide v7, v6, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallReceivedTimestampMillis:J

    .line 55
    iput v9, v6, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallType:I

    sub-long v10, v10, p12

    long-to-int v1, v10

    .line 56
    iput v1, v6, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mExecutorAcquisitionLatencyMillis:I

    .line 57
    iput v12, v6, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mOnExecutorLatencyMillis:I

    .line 58
    iput v0, v6, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mEstimatedBinderLatencyMillis:I

    .line 59
    iput v3, v6, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsSucceeded:I

    const/4 v15, 0x1

    .line 60
    iput v15, v6, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsFailed:I

    .line 61
    iget-object v0, v2, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 62
    iget-boolean v0, v0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIsVMEnabled:Z

    .line 63
    invoke-virtual {v6, v0}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLaunchVMEnabled(Z)Landroid/app/appsearch/stats/BaseStats$Builder;

    move-result-object v0

    check-cast v0, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 64
    iget-object v1, v2, Lcom/android/server/appsearch/AppSearchUserInstance;->mLogger:Lcom/android/server/appsearch/InternalAppSearchLogger;

    .line 65
    invoke-static {v0, v0}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticOutline0;->m(Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Lcom/android/server/appsearch/external/localstorage/stats/CallStats;

    move-result-object v0

    .line 66
    check-cast v1, Lcom/android/server/appsearch/stats/PlatformLogger;

    invoke-virtual {v1, v0}, Lcom/android/server/appsearch/stats/PlatformLogger;->logStats(Lcom/android/server/appsearch/external/localstorage/stats/CallStats;)V

    .line 67
    iget-object v0, v2, Lcom/android/server/appsearch/AppSearchUserInstance;->mLogger:Lcom/android/server/appsearch/InternalAppSearchLogger;

    .line 68
    invoke-virtual {v4}, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;->build()Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/android/server/appsearch/InternalAppSearchLogger;->logStats(Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;)V

    :cond_12a
    return-void

    :catchall_12b
    move-exception v0

    move v15, v12

    move v12, v3

    move v3, v14

    move v14, v15

    :goto_130
    if-eqz v2, :cond_186

    .line 69
    invoke-virtual/range {p3 .. p3}, Landroid/app/appsearch/aidl/GetNextPageAidlRequest;->getBinderCallStartTimeMillis()J

    move-result-wide v5

    sub-long v5, p7, v5

    long-to-int v5, v5

    mul-int/2addr v5, v13

    .line 70
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v15

    move-wide/from16 v17, v10

    sub-long v10, v15, v17

    long-to-int v6, v10

    sub-long v10, v15, p7

    long-to-int v10, v10

    .line 71
    new-instance v11, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 72
    invoke-direct {v11}, Landroid/app/appsearch/stats/BaseStats$Builder;-><init>()V

    .line 73
    iput-object v1, v11, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mPackageName:Ljava/lang/String;

    .line 74
    invoke-virtual/range {p3 .. p3}, Landroid/app/appsearch/aidl/GetNextPageAidlRequest;->getDatabaseName()Ljava/lang/String;

    move-result-object v1

    .line 75
    iput-object v1, v11, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mDatabase:Ljava/lang/String;

    .line 76
    iput v3, v11, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mStatusCode:I

    .line 77
    iput v10, v11, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mTotalLatencyMillis:I

    .line 78
    iput-wide v7, v11, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallReceivedTimestampMillis:J

    .line 79
    iput v9, v11, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallType:I

    sub-long v7, v17, p12

    long-to-int v1, v7

    .line 80
    iput v1, v11, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mExecutorAcquisitionLatencyMillis:I

    .line 81
    iput v6, v11, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mOnExecutorLatencyMillis:I

    .line 82
    iput v5, v11, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mEstimatedBinderLatencyMillis:I

    .line 83
    iput v12, v11, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsSucceeded:I

    .line 84
    iput v14, v11, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsFailed:I

    .line 85
    iget-object v1, v2, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 86
    iget-boolean v1, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIsVMEnabled:Z

    .line 87
    invoke-virtual {v11, v1}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLaunchVMEnabled(Z)Landroid/app/appsearch/stats/BaseStats$Builder;

    move-result-object v1

    check-cast v1, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 88
    iget-object v3, v2, Lcom/android/server/appsearch/AppSearchUserInstance;->mLogger:Lcom/android/server/appsearch/InternalAppSearchLogger;

    .line 89
    invoke-static {v1, v1}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticOutline0;->m(Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Lcom/android/server/appsearch/external/localstorage/stats/CallStats;

    move-result-object v1

    .line 90
    check-cast v3, Lcom/android/server/appsearch/stats/PlatformLogger;

    invoke-virtual {v3, v1}, Lcom/android/server/appsearch/stats/PlatformLogger;->logStats(Lcom/android/server/appsearch/external/localstorage/stats/CallStats;)V

    .line 91
    iget-object v1, v2, Lcom/android/server/appsearch/AppSearchUserInstance;->mLogger:Lcom/android/server/appsearch/InternalAppSearchLogger;

    .line 92
    invoke-virtual {v4}, Lcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;->build()Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;

    move-result-object v2

    invoke-interface {v1, v2}, Lcom/android/server/appsearch/InternalAppSearchLogger;->logStats(Lcom/android/server/appsearch/external/localstorage/stats/QueryStats;)V

    .line 93
    :cond_186
    throw v0
.end method

.method public final lambda$getSchema$1(Landroid/os/UserHandle;Ljava/lang/String;Landroid/app/appsearch/aidl/GetSchemaAidlRequest;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;Landroid/app/appsearch/aidl/IAppSearchResultCallback;JJIJ)V
    .registers 30

    .line 1
    move-object/from16 v1, p2

    .line 2
    .line 3
    move-object/from16 v2, p4

    .line 4
    .line 5
    move-object/from16 v3, p5

    .line 6
    .line 7
    move-wide/from16 v4, p8

    .line 8
    .line 9
    move/from16 v6, p10

    .line 10
    .line 11
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 12
    .line 13
    .line 14
    move-result-wide v7

    .line 15
    const/4 v11, 0x0

    .line 16
    move-object/from16 v0, p0

    .line 17
    .line 18
    :try_start_11
    iget-object v0, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 19
    .line 20
    invoke-static {v0}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmAppSearchUserInstanceManager(Lcom/android/server/appsearch/AppSearchManagerService;)Lcom/android/server/appsearch/AppSearchUserInstanceManager;

    .line 21
    .line 22
    .line 23
    move-result-object v0

    .line 24
    move-object/from16 v12, p1

    .line 25
    .line 26
    invoke-virtual {v0, v12}, Lcom/android/server/appsearch/AppSearchUserInstanceManager;->getUserInstance(Landroid/os/UserHandle;)Lcom/android/server/appsearch/AppSearchUserInstance;

    .line 27
    .line 28
    .line 29
    move-result-object v11

    .line 30
    iget-object v0, v11, Lcom/android/server/appsearch/AppSearchUserInstance;->mVisibilityChecker:Lcom/android/server/appsearch/visibilitystore/VisibilityCheckerImpl;

    .line 31
    .line 32
    invoke-virtual {v0, v1}, Lcom/android/server/appsearch/visibilitystore/VisibilityCheckerImpl;->doesCallerHaveSystemAccess(Ljava/lang/String;)Z

    .line 33
    .line 34
    .line 35
    move-result v0

    .line 36
    iget-object v12, v11, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 37
    .line 38
    invoke-virtual/range {p3 .. p3}, Landroid/app/appsearch/aidl/GetSchemaAidlRequest;->getTargetPackageName()Ljava/lang/String;

    .line 39
    .line 40
    .line 41
    move-result-object v13

    .line 42
    invoke-virtual/range {p3 .. p3}, Landroid/app/appsearch/aidl/GetSchemaAidlRequest;->getDatabaseName()Ljava/lang/String;

    .line 43
    .line 44
    .line 45
    move-result-object v14

    .line 46
    new-instance v15, Lcom/android/server/appsearch/visibilitystore/FrameworkCallerAccess;

    .line 47
    .line 48
    invoke-virtual/range {p3 .. p3}, Landroid/app/appsearch/aidl/GetSchemaAidlRequest;->getCallerAttributionSource()Landroid/app/appsearch/aidl/AppSearchAttributionSource;

    .line 49
    .line 50
    .line 51
    move-result-object v9

    .line 52
    invoke-virtual/range {p3 .. p3}, Landroid/app/appsearch/aidl/GetSchemaAidlRequest;->isForEnterprise()Z

    .line 53
    .line 54
    .line 55
    move-result v10

    .line 56
    invoke-direct {v15, v9, v0, v10}, Lcom/android/server/appsearch/visibilitystore/FrameworkCallerAccess;-><init>(Landroid/app/appsearch/aidl/AppSearchAttributionSource;ZZ)V

    .line 57
    .line 58
    .line 59
    invoke-virtual {v12, v13, v14, v15, v2}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->getSchema(Ljava/lang/String;Ljava/lang/String;Lcom/android/server/appsearch/external/localstorage/visibilitystore/CallerAccess;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Landroid/app/appsearch/GetSchemaResponse;

    .line 60
    .line 61
    .line 62
    move-result-object v0
    :try_end_3e
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_11 .. :try_end_3e} :catch_9c
    .catch Ljava/lang/RuntimeException; {:try_start_11 .. :try_end_3e} :catch_9c
    .catch Ljava/lang/InterruptedException; {:try_start_11 .. :try_end_3e} :catch_9c
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_11 .. :try_end_3e} :catch_9c
    .catchall {:try_start_11 .. :try_end_3e} :catchall_97

    .line 63
    :try_start_3e
    invoke-static {v0}, Landroid/app/appsearch/aidl/AppSearchResultParcel;->fromGetSchemaResponse(Landroid/app/appsearch/GetSchemaResponse;)Landroid/app/appsearch/aidl/AppSearchResultParcel;

    .line 64
    .line 65
    .line 66
    move-result-object v0

    .line 67
    invoke-static {v3, v0}, Lcom/android/server/appsearch/util/ServiceImplHelper;->invokeCallbackOnResult(Landroid/app/appsearch/aidl/IAppSearchResultCallback;Landroid/app/appsearch/aidl/AppSearchResultParcel;)V
    :try_end_45
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_3e .. :try_end_45} :catch_93
    .catch Ljava/lang/RuntimeException; {:try_start_3e .. :try_end_45} :catch_93
    .catch Ljava/lang/InterruptedException; {:try_start_3e .. :try_end_45} :catch_93
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_3e .. :try_end_45} :catch_93
    .catchall {:try_start_3e .. :try_end_45} :catchall_8d

    .line 68
    .line 69
    .line 70
    invoke-virtual/range {p3 .. p3}, Landroid/app/appsearch/aidl/GetSchemaAidlRequest;->getBinderCallStartTimeMillis()J

    .line 71
    .line 72
    .line 73
    move-result-wide v9

    .line 74
    sub-long v9, p6, v9

    .line 75
    .line 76
    long-to-int v0, v9

    .line 77
    mul-int/lit8 v0, v0, 0x2

    .line 78
    .line 79
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 80
    .line 81
    .line 82
    move-result-wide v9

    .line 83
    sub-long v12, v9, v7

    .line 84
    .line 85
    long-to-int v3, v12

    .line 86
    sub-long v9, v9, p6

    .line 87
    .line 88
    long-to-int v9, v9

    .line 89
    iget-object v10, v11, Lcom/android/server/appsearch/AppSearchUserInstance;->mLogger:Lcom/android/server/appsearch/InternalAppSearchLogger;

    .line 90
    .line 91
    iput-object v1, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mPackageName:Ljava/lang/String;

    .line 92
    .line 93
    invoke-virtual/range {p3 .. p3}, Landroid/app/appsearch/aidl/GetSchemaAidlRequest;->getDatabaseName()Ljava/lang/String;

    .line 94
    .line 95
    .line 96
    move-result-object v1

    .line 97
    iput-object v1, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mDatabase:Ljava/lang/String;

    .line 98
    .line 99
    const/4 v12, 0x0

    .line 100
    iput v12, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mStatusCode:I

    .line 101
    .line 102
    iput v9, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mTotalLatencyMillis:I

    .line 103
    .line 104
    iput-wide v4, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallReceivedTimestampMillis:J

    .line 105
    .line 106
    iput v6, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallType:I

    .line 107
    .line 108
    sub-long v7, v7, p11

    .line 109
    .line 110
    long-to-int v1, v7

    .line 111
    iput v1, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mExecutorAcquisitionLatencyMillis:I

    .line 112
    .line 113
    iput v3, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mOnExecutorLatencyMillis:I

    .line 114
    .line 115
    iput v0, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mEstimatedBinderLatencyMillis:I

    .line 116
    .line 117
    const/4 v1, 0x1

    .line 118
    iput v1, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsSucceeded:I

    .line 119
    .line 120
    iput v12, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsFailed:I

    .line 121
    .line 122
    iget-object v0, v11, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 123
    .line 124
    iget-boolean v0, v0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIsVMEnabled:Z

    .line 125
    .line 126
    invoke-virtual {v2, v0}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLaunchVMEnabled(Z)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 127
    .line 128
    .line 129
    move-result-object v0

    .line 130
    check-cast v0, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 131
    .line 132
    invoke-static {v0, v0}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticOutline0;->m(Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Lcom/android/server/appsearch/external/localstorage/stats/CallStats;

    .line 133
    .line 134
    .line 135
    move-result-object v0

    .line 136
    check-cast v10, Lcom/android/server/appsearch/stats/PlatformLogger;

    .line 137
    .line 138
    invoke-virtual {v10, v0}, Lcom/android/server/appsearch/stats/PlatformLogger;->logStats(Lcom/android/server/appsearch/external/localstorage/stats/CallStats;)V

    .line 139
    .line 140
    .line 141
    return-void

    .line 142
    :catchall_8d
    move-exception v0

    .line 143
    const/4 v12, 0x0

    .line 144
    move v10, v12

    .line 145
    const/4 v9, 0x1

    .line 146
    goto/16 :goto_ff

    .line 147
    .line 148
    :catch_93
    move-exception v0

    .line 149
    const/4 v12, 0x0

    .line 150
    const/4 v9, 0x1

    .line 151
    goto :goto_9f

    .line 152
    :catchall_97
    move-exception v0

    .line 153
    const/4 v12, 0x0

    .line 154
    move v9, v12

    .line 155
    move v10, v9

    .line 156
    goto :goto_ff

    .line 157
    :catch_9c
    move-exception v0

    .line 158
    const/4 v12, 0x0

    .line 159
    move v9, v12

    .line 160
    :goto_9f
    :try_start_9f
    invoke-static {v0}, Landroid/app/appsearch/AppSearchResult;->throwableToFailedResult(Ljava/lang/Throwable;)Landroid/app/appsearch/AppSearchResult;

    .line 161
    .line 162
    .line 163
    move-result-object v0

    .line 164
    invoke-virtual {v0}, Landroid/app/appsearch/AppSearchResult;->getResultCode()I

    .line 165
    .line 166
    .line 167
    move-result v10
    :try_end_a7
    .catchall {:try_start_9f .. :try_end_a7} :catchall_fb

    .line 168
    :try_start_a7
    invoke-static {v0}, Landroid/app/appsearch/aidl/AppSearchResultParcel;->fromFailedResult(Landroid/app/appsearch/AppSearchResult;)Landroid/app/appsearch/aidl/AppSearchResultParcel;

    .line 169
    .line 170
    .line 171
    move-result-object v0

    .line 172
    invoke-static {v3, v0}, Lcom/android/server/appsearch/util/ServiceImplHelper;->invokeCallbackOnResult(Landroid/app/appsearch/aidl/IAppSearchResultCallback;Landroid/app/appsearch/aidl/AppSearchResultParcel;)V
    :try_end_ae
    .catchall {:try_start_a7 .. :try_end_ae} :catchall_f7

    .line 173
    .line 174
    .line 175
    if-eqz v11, :cond_f6

    .line 176
    .line 177
    invoke-virtual/range {p3 .. p3}, Landroid/app/appsearch/aidl/GetSchemaAidlRequest;->getBinderCallStartTimeMillis()J

    .line 178
    .line 179
    .line 180
    move-result-wide v12

    .line 181
    sub-long v12, p6, v12

    .line 182
    .line 183
    long-to-int v0, v12

    .line 184
    mul-int/lit8 v0, v0, 0x2

    .line 185
    .line 186
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 187
    .line 188
    .line 189
    move-result-wide v12

    .line 190
    sub-long v14, v12, v7

    .line 191
    .line 192
    long-to-int v3, v14

    .line 193
    sub-long v12, v12, p6

    .line 194
    .line 195
    long-to-int v12, v12

    .line 196
    iget-object v13, v11, Lcom/android/server/appsearch/AppSearchUserInstance;->mLogger:Lcom/android/server/appsearch/InternalAppSearchLogger;

    .line 197
    .line 198
    iput-object v1, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mPackageName:Ljava/lang/String;

    .line 199
    .line 200
    invoke-virtual/range {p3 .. p3}, Landroid/app/appsearch/aidl/GetSchemaAidlRequest;->getDatabaseName()Ljava/lang/String;

    .line 201
    .line 202
    .line 203
    move-result-object v1

    .line 204
    iput-object v1, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mDatabase:Ljava/lang/String;

    .line 205
    .line 206
    iput v10, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mStatusCode:I

    .line 207
    .line 208
    iput v12, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mTotalLatencyMillis:I

    .line 209
    .line 210
    iput-wide v4, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallReceivedTimestampMillis:J

    .line 211
    .line 212
    iput v6, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallType:I

    .line 213
    .line 214
    sub-long v7, v7, p11

    .line 215
    .line 216
    long-to-int v1, v7

    .line 217
    iput v1, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mExecutorAcquisitionLatencyMillis:I

    .line 218
    .line 219
    iput v3, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mOnExecutorLatencyMillis:I

    .line 220
    .line 221
    iput v0, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mEstimatedBinderLatencyMillis:I

    .line 222
    .line 223
    iput v9, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsSucceeded:I

    .line 224
    .line 225
    const/4 v3, 0x1

    .line 226
    iput v3, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsFailed:I

    .line 227
    .line 228
    iget-object v0, v11, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 229
    .line 230
    iget-boolean v0, v0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIsVMEnabled:Z

    .line 231
    .line 232
    invoke-virtual {v2, v0}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLaunchVMEnabled(Z)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 233
    .line 234
    .line 235
    move-result-object v0

    .line 236
    check-cast v0, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 237
    .line 238
    invoke-static {v0, v0}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticOutline0;->m(Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Lcom/android/server/appsearch/external/localstorage/stats/CallStats;

    .line 239
    .line 240
    .line 241
    move-result-object v0

    .line 242
    check-cast v13, Lcom/android/server/appsearch/stats/PlatformLogger;

    .line 243
    .line 244
    invoke-virtual {v13, v0}, Lcom/android/server/appsearch/stats/PlatformLogger;->logStats(Lcom/android/server/appsearch/external/localstorage/stats/CallStats;)V

    .line 245
    .line 246
    .line 247
    :cond_f6
    return-void

    .line 248
    :catchall_f7
    move-exception v0

    .line 249
    const/4 v3, 0x1

    .line 250
    :goto_f9
    move v12, v3

    .line 251
    goto :goto_ff

    .line 252
    :catchall_fb
    move-exception v0

    .line 253
    const/4 v3, 0x1

    .line 254
    move v10, v12

    .line 255
    goto :goto_f9

    .line 256
    :goto_ff
    if-eqz v11, :cond_147

    .line 257
    .line 258
    invoke-virtual/range {p3 .. p3}, Landroid/app/appsearch/aidl/GetSchemaAidlRequest;->getBinderCallStartTimeMillis()J

    .line 259
    .line 260
    .line 261
    move-result-wide v13

    .line 262
    sub-long v13, p6, v13

    .line 263
    .line 264
    long-to-int v3, v13

    .line 265
    mul-int/lit8 v3, v3, 0x2

    .line 266
    .line 267
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 268
    .line 269
    .line 270
    move-result-wide v13

    .line 271
    move-wide v15, v7

    .line 272
    sub-long v7, v13, v15

    .line 273
    .line 274
    long-to-int v7, v7

    .line 275
    sub-long v13, v13, p6

    .line 276
    .line 277
    long-to-int v8, v13

    .line 278
    iget-object v13, v11, Lcom/android/server/appsearch/AppSearchUserInstance;->mLogger:Lcom/android/server/appsearch/InternalAppSearchLogger;

    .line 279
    .line 280
    iput-object v1, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mPackageName:Ljava/lang/String;

    .line 281
    .line 282
    invoke-virtual/range {p3 .. p3}, Landroid/app/appsearch/aidl/GetSchemaAidlRequest;->getDatabaseName()Ljava/lang/String;

    .line 283
    .line 284
    .line 285
    move-result-object v1

    .line 286
    iput-object v1, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mDatabase:Ljava/lang/String;

    .line 287
    .line 288
    iput v10, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mStatusCode:I

    .line 289
    .line 290
    iput v8, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mTotalLatencyMillis:I

    .line 291
    .line 292
    iput-wide v4, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallReceivedTimestampMillis:J

    .line 293
    .line 294
    iput v6, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallType:I

    .line 295
    .line 296
    sub-long v4, v15, p11

    .line 297
    .line 298
    long-to-int v1, v4

    .line 299
    iput v1, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mExecutorAcquisitionLatencyMillis:I

    .line 300
    .line 301
    iput v7, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mOnExecutorLatencyMillis:I

    .line 302
    .line 303
    iput v3, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mEstimatedBinderLatencyMillis:I

    .line 304
    .line 305
    iput v9, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsSucceeded:I

    .line 306
    .line 307
    iput v12, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsFailed:I

    .line 308
    .line 309
    iget-object v1, v11, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 310
    .line 311
    iget-boolean v1, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIsVMEnabled:Z

    .line 312
    .line 313
    invoke-virtual {v2, v1}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLaunchVMEnabled(Z)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 314
    .line 315
    .line 316
    move-result-object v1

    .line 317
    check-cast v1, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 318
    .line 319
    invoke-static {v1, v1}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticOutline0;->m(Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Lcom/android/server/appsearch/external/localstorage/stats/CallStats;

    .line 320
    .line 321
    .line 322
    move-result-object v1

    .line 323
    check-cast v13, Lcom/android/server/appsearch/stats/PlatformLogger;

    .line 324
    .line 325
    invoke-virtual {v13, v1}, Lcom/android/server/appsearch/stats/PlatformLogger;->logStats(Lcom/android/server/appsearch/external/localstorage/stats/CallStats;)V

    .line 326
    .line 327
    .line 328
    :cond_147
    throw v0
.end method

.method public final lambda$getStorageInfo$20(Landroid/os/UserHandle;Ljava/lang/String;Landroid/app/appsearch/aidl/GetStorageInfoAidlRequest;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;Landroid/app/appsearch/aidl/IAppSearchResultCallback;JJJ)V
    .registers 28

    .line 1
    move-object/from16 v1, p2

    .line 2
    .line 3
    move-object/from16 v2, p4

    .line 4
    .line 5
    move-object/from16 v3, p5

    .line 6
    .line 7
    move-wide/from16 v4, p8

    .line 8
    .line 9
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 10
    .line 11
    .line 12
    move-result-wide v6

    .line 13
    const/4 v8, 0x1

    .line 14
    const/16 v9, 0x1b

    .line 15
    .line 16
    const/4 v10, 0x0

    .line 17
    const/4 v11, 0x0

    .line 18
    move-object/from16 v0, p0

    .line 19
    .line 20
    :try_start_13
    iget-object v0, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 21
    .line 22
    invoke-static {v0}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmAppSearchUserInstanceManager(Lcom/android/server/appsearch/AppSearchManagerService;)Lcom/android/server/appsearch/AppSearchUserInstanceManager;

    .line 23
    .line 24
    .line 25
    move-result-object v0

    .line 26
    move-object/from16 v12, p1

    .line 27
    .line 28
    invoke-virtual {v0, v12}, Lcom/android/server/appsearch/AppSearchUserInstanceManager;->getUserInstance(Landroid/os/UserHandle;)Lcom/android/server/appsearch/AppSearchUserInstance;

    .line 29
    .line 30
    .line 31
    move-result-object v11

    .line 32
    iget-object v0, v11, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 33
    .line 34
    invoke-virtual/range {p3 .. p3}, Landroid/app/appsearch/aidl/GetStorageInfoAidlRequest;->getDatabaseName()Ljava/lang/String;

    .line 35
    .line 36
    .line 37
    move-result-object v12

    .line 38
    invoke-virtual {v0, v1, v12, v2}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->getStorageInfoForDatabase(Ljava/lang/String;Ljava/lang/String;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Landroid/app/appsearch/StorageInfo;

    .line 39
    .line 40
    .line 41
    move-result-object v0
    :try_end_29
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_13 .. :try_end_29} :catch_81
    .catch Ljava/lang/RuntimeException; {:try_start_13 .. :try_end_29} :catch_81
    .catch Ljava/lang/InterruptedException; {:try_start_13 .. :try_end_29} :catch_81
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_13 .. :try_end_29} :catch_81
    .catchall {:try_start_13 .. :try_end_29} :catchall_7d

    .line 42
    :try_start_29
    invoke-static {v0}, Landroid/app/appsearch/aidl/AppSearchResultParcel;->fromStorageInfo(Landroid/app/appsearch/StorageInfo;)Landroid/app/appsearch/aidl/AppSearchResultParcel;

    .line 43
    .line 44
    .line 45
    move-result-object v0

    .line 46
    invoke-static {v3, v0}, Lcom/android/server/appsearch/util/ServiceImplHelper;->invokeCallbackOnResult(Landroid/app/appsearch/aidl/IAppSearchResultCallback;Landroid/app/appsearch/aidl/AppSearchResultParcel;)V
    :try_end_30
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_29 .. :try_end_30} :catch_7a
    .catch Ljava/lang/RuntimeException; {:try_start_29 .. :try_end_30} :catch_7a
    .catch Ljava/lang/InterruptedException; {:try_start_29 .. :try_end_30} :catch_7a
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_29 .. :try_end_30} :catch_7a
    .catchall {:try_start_29 .. :try_end_30} :catchall_76

    .line 47
    .line 48
    .line 49
    invoke-virtual/range {p3 .. p3}, Landroid/app/appsearch/aidl/GetStorageInfoAidlRequest;->getBinderCallStartTimeMillis()J

    .line 50
    .line 51
    .line 52
    move-result-wide v12

    .line 53
    sub-long v12, p6, v12

    .line 54
    .line 55
    long-to-int v0, v12

    .line 56
    mul-int/lit8 v0, v0, 0x2

    .line 57
    .line 58
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 59
    .line 60
    .line 61
    move-result-wide v12

    .line 62
    sub-long v14, v12, v6

    .line 63
    .line 64
    long-to-int v3, v14

    .line 65
    sub-long v12, v12, p6

    .line 66
    .line 67
    long-to-int v12, v12

    .line 68
    iget-object v13, v11, Lcom/android/server/appsearch/AppSearchUserInstance;->mLogger:Lcom/android/server/appsearch/InternalAppSearchLogger;

    .line 69
    .line 70
    iput-object v1, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mPackageName:Ljava/lang/String;

    .line 71
    .line 72
    invoke-virtual/range {p3 .. p3}, Landroid/app/appsearch/aidl/GetStorageInfoAidlRequest;->getDatabaseName()Ljava/lang/String;

    .line 73
    .line 74
    .line 75
    move-result-object v1

    .line 76
    iput-object v1, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mDatabase:Ljava/lang/String;

    .line 77
    .line 78
    iput v10, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mStatusCode:I

    .line 79
    .line 80
    iput v12, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mTotalLatencyMillis:I

    .line 81
    .line 82
    iput-wide v4, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallReceivedTimestampMillis:J

    .line 83
    .line 84
    iput v9, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallType:I

    .line 85
    .line 86
    sub-long v6, v6, p10

    .line 87
    .line 88
    long-to-int v1, v6

    .line 89
    iput v1, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mExecutorAcquisitionLatencyMillis:I

    .line 90
    .line 91
    iput v3, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mOnExecutorLatencyMillis:I

    .line 92
    .line 93
    iput v0, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mEstimatedBinderLatencyMillis:I

    .line 94
    .line 95
    iput v8, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsSucceeded:I

    .line 96
    .line 97
    iput v10, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsFailed:I

    .line 98
    .line 99
    iget-object v0, v11, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 100
    .line 101
    iget-boolean v0, v0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIsVMEnabled:Z

    .line 102
    .line 103
    invoke-virtual {v2, v0}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLaunchVMEnabled(Z)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 104
    .line 105
    .line 106
    move-result-object v0

    .line 107
    check-cast v0, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 108
    .line 109
    invoke-static {v0, v0}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticOutline0;->m(Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Lcom/android/server/appsearch/external/localstorage/stats/CallStats;

    .line 110
    .line 111
    .line 112
    move-result-object v0

    .line 113
    check-cast v13, Lcom/android/server/appsearch/stats/PlatformLogger;

    .line 114
    .line 115
    invoke-virtual {v13, v0}, Lcom/android/server/appsearch/stats/PlatformLogger;->logStats(Lcom/android/server/appsearch/external/localstorage/stats/CallStats;)V

    .line 116
    .line 117
    .line 118
    return-void

    .line 119
    :catchall_76
    move-exception v0

    .line 120
    move v9, v10

    .line 121
    goto/16 :goto_e2

    .line 122
    .line 123
    :catch_7a
    move-exception v0

    .line 124
    move v12, v8

    .line 125
    goto :goto_83

    .line 126
    :catchall_7d
    move-exception v0

    .line 127
    move v8, v10

    .line 128
    move v9, v8

    .line 129
    goto :goto_e2

    .line 130
    :catch_81
    move-exception v0

    .line 131
    move v12, v10

    .line 132
    :goto_83
    :try_start_83
    invoke-static {v0}, Landroid/app/appsearch/AppSearchResult;->throwableToFailedResult(Ljava/lang/Throwable;)Landroid/app/appsearch/AppSearchResult;

    .line 133
    .line 134
    .line 135
    move-result-object v0

    .line 136
    invoke-virtual {v0}, Landroid/app/appsearch/AppSearchResult;->getResultCode()I

    .line 137
    .line 138
    .line 139
    move-result v10

    .line 140
    invoke-static {v0}, Landroid/app/appsearch/aidl/AppSearchResultParcel;->fromFailedResult(Landroid/app/appsearch/AppSearchResult;)Landroid/app/appsearch/aidl/AppSearchResultParcel;

    .line 141
    .line 142
    .line 143
    move-result-object v0

    .line 144
    invoke-static {v3, v0}, Lcom/android/server/appsearch/util/ServiceImplHelper;->invokeCallbackOnResult(Landroid/app/appsearch/aidl/IAppSearchResultCallback;Landroid/app/appsearch/aidl/AppSearchResultParcel;)V
    :try_end_92
    .catchall {:try_start_83 .. :try_end_92} :catchall_dd

    .line 145
    .line 146
    .line 147
    if-eqz v11, :cond_dc

    .line 148
    .line 149
    invoke-virtual/range {p3 .. p3}, Landroid/app/appsearch/aidl/GetStorageInfoAidlRequest;->getBinderCallStartTimeMillis()J

    .line 150
    .line 151
    .line 152
    move-result-wide v13

    .line 153
    sub-long v13, p6, v13

    .line 154
    .line 155
    long-to-int v0, v13

    .line 156
    mul-int/lit8 v0, v0, 0x2

    .line 157
    .line 158
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 159
    .line 160
    .line 161
    move-result-wide v13

    .line 162
    sub-long v8, v13, v6

    .line 163
    .line 164
    long-to-int v8, v8

    .line 165
    sub-long v13, v13, p6

    .line 166
    .line 167
    long-to-int v9, v13

    .line 168
    iget-object v13, v11, Lcom/android/server/appsearch/AppSearchUserInstance;->mLogger:Lcom/android/server/appsearch/InternalAppSearchLogger;

    .line 169
    .line 170
    iput-object v1, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mPackageName:Ljava/lang/String;

    .line 171
    .line 172
    invoke-virtual/range {p3 .. p3}, Landroid/app/appsearch/aidl/GetStorageInfoAidlRequest;->getDatabaseName()Ljava/lang/String;

    .line 173
    .line 174
    .line 175
    move-result-object v1

    .line 176
    iput-object v1, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mDatabase:Ljava/lang/String;

    .line 177
    .line 178
    iput v10, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mStatusCode:I

    .line 179
    .line 180
    iput v9, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mTotalLatencyMillis:I

    .line 181
    .line 182
    iput-wide v4, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallReceivedTimestampMillis:J

    .line 183
    .line 184
    const/16 v3, 0x1b

    .line 185
    .line 186
    iput v3, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallType:I

    .line 187
    .line 188
    sub-long v6, v6, p10

    .line 189
    .line 190
    long-to-int v1, v6

    .line 191
    iput v1, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mExecutorAcquisitionLatencyMillis:I

    .line 192
    .line 193
    iput v8, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mOnExecutorLatencyMillis:I

    .line 194
    .line 195
    iput v0, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mEstimatedBinderLatencyMillis:I

    .line 196
    .line 197
    iput v12, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsSucceeded:I

    .line 198
    .line 199
    const/4 v15, 0x1

    .line 200
    iput v15, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsFailed:I

    .line 201
    .line 202
    iget-object v0, v11, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 203
    .line 204
    iget-boolean v0, v0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIsVMEnabled:Z

    .line 205
    .line 206
    invoke-virtual {v2, v0}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLaunchVMEnabled(Z)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 207
    .line 208
    .line 209
    move-result-object v0

    .line 210
    check-cast v0, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 211
    .line 212
    invoke-static {v0, v0}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticOutline0;->m(Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Lcom/android/server/appsearch/external/localstorage/stats/CallStats;

    .line 213
    .line 214
    .line 215
    move-result-object v0

    .line 216
    check-cast v13, Lcom/android/server/appsearch/stats/PlatformLogger;

    .line 217
    .line 218
    invoke-virtual {v13, v0}, Lcom/android/server/appsearch/stats/PlatformLogger;->logStats(Lcom/android/server/appsearch/external/localstorage/stats/CallStats;)V

    .line 219
    .line 220
    .line 221
    :cond_dc
    return-void

    .line 222
    :catchall_dd
    move-exception v0

    .line 223
    move v15, v8

    .line 224
    move v9, v10

    .line 225
    move v8, v12

    .line 226
    move v10, v15

    .line 227
    :goto_e2
    if-eqz v11, :cond_12d

    .line 228
    .line 229
    invoke-virtual/range {p3 .. p3}, Landroid/app/appsearch/aidl/GetStorageInfoAidlRequest;->getBinderCallStartTimeMillis()J

    .line 230
    .line 231
    .line 232
    move-result-wide v12

    .line 233
    sub-long v12, p6, v12

    .line 234
    .line 235
    long-to-int v12, v12

    .line 236
    mul-int/lit8 v12, v12, 0x2

    .line 237
    .line 238
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 239
    .line 240
    .line 241
    move-result-wide v13

    .line 242
    sub-long v3, v13, v6

    .line 243
    .line 244
    long-to-int v3, v3

    .line 245
    sub-long v13, v13, p6

    .line 246
    .line 247
    long-to-int v4, v13

    .line 248
    iget-object v5, v11, Lcom/android/server/appsearch/AppSearchUserInstance;->mLogger:Lcom/android/server/appsearch/InternalAppSearchLogger;

    .line 249
    .line 250
    iput-object v1, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mPackageName:Ljava/lang/String;

    .line 251
    .line 252
    invoke-virtual/range {p3 .. p3}, Landroid/app/appsearch/aidl/GetStorageInfoAidlRequest;->getDatabaseName()Ljava/lang/String;

    .line 253
    .line 254
    .line 255
    move-result-object v1

    .line 256
    iput-object v1, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mDatabase:Ljava/lang/String;

    .line 257
    .line 258
    iput v9, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mStatusCode:I

    .line 259
    .line 260
    iput v4, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mTotalLatencyMillis:I

    .line 261
    .line 262
    move-wide/from16 v13, p8

    .line 263
    .line 264
    iput-wide v13, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallReceivedTimestampMillis:J

    .line 265
    .line 266
    const/16 v1, 0x1b

    .line 267
    .line 268
    iput v1, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallType:I

    .line 269
    .line 270
    sub-long v6, v6, p10

    .line 271
    .line 272
    long-to-int v1, v6

    .line 273
    iput v1, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mExecutorAcquisitionLatencyMillis:I

    .line 274
    .line 275
    iput v3, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mOnExecutorLatencyMillis:I

    .line 276
    .line 277
    iput v12, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mEstimatedBinderLatencyMillis:I

    .line 278
    .line 279
    iput v8, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsSucceeded:I

    .line 280
    .line 281
    iput v10, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsFailed:I

    .line 282
    .line 283
    iget-object v1, v11, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 284
    .line 285
    iget-boolean v1, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIsVMEnabled:Z

    .line 286
    .line 287
    invoke-virtual {v2, v1}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLaunchVMEnabled(Z)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 288
    .line 289
    .line 290
    move-result-object v1

    .line 291
    check-cast v1, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 292
    .line 293
    invoke-static {v1, v1}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticOutline0;->m(Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Lcom/android/server/appsearch/external/localstorage/stats/CallStats;

    .line 294
    .line 295
    .line 296
    move-result-object v1

    .line 297
    check-cast v5, Lcom/android/server/appsearch/stats/PlatformLogger;

    .line 298
    .line 299
    invoke-virtual {v5, v1}, Lcom/android/server/appsearch/stats/PlatformLogger;->logStats(Lcom/android/server/appsearch/external/localstorage/stats/CallStats;)V

    .line 300
    .line 301
    .line 302
    :cond_12d
    throw v0
.end method

.method public final lambda$globalSearch$11(Landroid/os/UserHandle;Ljava/lang/String;Landroid/app/appsearch/aidl/GlobalSearchAidlRequest;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;Landroid/app/appsearch/aidl/IAppSearchResultCallback;JJJ)V
    .registers 30

    .line 1
    move-object/from16 v1, p2

    .line 2
    .line 3
    move-object/from16 v8, p5

    .line 4
    .line 5
    move-wide/from16 v9, p8

    .line 6
    .line 7
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 8
    .line 9
    .line 10
    move-result-wide v11

    .line 11
    const/16 v14, 0xc

    .line 12
    .line 13
    const/4 v15, 0x0

    .line 14
    const/4 v2, 0x0

    .line 15
    move-object/from16 v0, p0

    .line 16
    .line 17
    :try_start_10
    iget-object v0, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 18
    .line 19
    invoke-static {v0}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmAppSearchUserInstanceManager(Lcom/android/server/appsearch/AppSearchManagerService;)Lcom/android/server/appsearch/AppSearchUserInstanceManager;

    .line 20
    .line 21
    .line 22
    move-result-object v0

    .line 23
    move-object/from16 v3, p1

    .line 24
    .line 25
    invoke-virtual {v0, v3}, Lcom/android/server/appsearch/AppSearchUserInstanceManager;->getUserInstance(Landroid/os/UserHandle;)Lcom/android/server/appsearch/AppSearchUserInstance;

    .line 26
    .line 27
    .line 28
    move-result-object v2
    :try_end_1c
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_10 .. :try_end_1c} :catch_39
    .catch Ljava/lang/RuntimeException; {:try_start_10 .. :try_end_1c} :catch_39
    .catch Ljava/lang/InterruptedException; {:try_start_10 .. :try_end_1c} :catch_39
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_10 .. :try_end_1c} :catch_39
    .catchall {:try_start_10 .. :try_end_1c} :catchall_32

    .line 29
    :try_start_1c
    iget-object v0, v2, Lcom/android/server/appsearch/AppSearchUserInstance;->mVisibilityChecker:Lcom/android/server/appsearch/visibilitystore/VisibilityCheckerImpl;

    .line 30
    .line 31
    invoke-virtual {v0, v1}, Lcom/android/server/appsearch/visibilitystore/VisibilityCheckerImpl;->doesCallerHaveSystemAccess(Ljava/lang/String;)Z

    .line 32
    .line 33
    .line 34
    move-result v0

    .line 35
    invoke-virtual/range {p3 .. p3}, Landroid/app/appsearch/aidl/GlobalSearchAidlRequest;->isForEnterprise()Z

    .line 36
    .line 37
    .line 38
    move-result v3
    :try_end_26
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_1c .. :try_end_26} :catch_39
    .catch Ljava/lang/RuntimeException; {:try_start_1c .. :try_end_26} :catch_39
    .catch Ljava/lang/InterruptedException; {:try_start_1c .. :try_end_26} :catch_39
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_1c .. :try_end_26} :catch_39
    .catchall {:try_start_1c .. :try_end_26} :catchall_c5

    .line 39
    if-eqz v3, :cond_40

    .line 40
    .line 41
    :try_start_28
    invoke-virtual/range {p3 .. p3}, Landroid/app/appsearch/aidl/GlobalSearchAidlRequest;->getSearchSpec()Landroid/app/appsearch/SearchSpec;

    .line 42
    .line 43
    .line 44
    move-result-object v3

    .line 45
    invoke-static {v3}, Lcom/android/server/appsearch/transformer/EnterpriseSearchSpecTransformer;->transformSearchSpec(Landroid/app/appsearch/SearchSpec;)Landroid/app/appsearch/SearchSpec;

    .line 46
    .line 47
    .line 48
    move-result-object v3
    :try_end_30
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_28 .. :try_end_30} :catch_39
    .catch Ljava/lang/RuntimeException; {:try_start_28 .. :try_end_30} :catch_39
    .catch Ljava/lang/InterruptedException; {:try_start_28 .. :try_end_30} :catch_39
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_28 .. :try_end_30} :catch_39
    .catchall {:try_start_28 .. :try_end_30} :catchall_32

    .line 49
    :goto_30
    move-object v4, v3

    .line 50
    goto :goto_45

    .line 51
    :catchall_32
    move-exception v0

    .line 52
    move-object/from16 v7, p4

    .line 53
    .line 54
    :goto_35
    move v3, v15

    .line 55
    move v13, v3

    .line 56
    goto/16 :goto_129

    .line 57
    .line 58
    :catch_39
    move-exception v0

    .line 59
    move-object/from16 v7, p4

    .line 60
    .line 61
    move-object v13, v2

    .line 62
    :goto_3d
    move v2, v15

    .line 63
    goto/16 :goto_cb

    .line 64
    .line 65
    :cond_40
    :try_start_40
    invoke-virtual/range {p3 .. p3}, Landroid/app/appsearch/aidl/GlobalSearchAidlRequest;->getSearchSpec()Landroid/app/appsearch/SearchSpec;

    .line 66
    .line 67
    .line 68
    move-result-object v3

    .line 69
    goto :goto_30

    .line 70
    :goto_45
    iget-object v3, v2, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 71
    .line 72
    move-object v5, v3

    .line 73
    invoke-virtual/range {p3 .. p3}, Landroid/app/appsearch/aidl/GlobalSearchAidlRequest;->getSearchExpression()Ljava/lang/String;

    .line 74
    .line 75
    .line 76
    move-result-object v3

    .line 77
    move-object v6, v5

    .line 78
    new-instance v5, Lcom/android/server/appsearch/visibilitystore/FrameworkCallerAccess;

    .line 79
    .line 80
    invoke-virtual/range {p3 .. p3}, Landroid/app/appsearch/aidl/GlobalSearchAidlRequest;->getCallerAttributionSource()Landroid/app/appsearch/aidl/AppSearchAttributionSource;

    .line 81
    .line 82
    .line 83
    move-result-object v7

    .line 84
    invoke-virtual/range {p3 .. p3}, Landroid/app/appsearch/aidl/GlobalSearchAidlRequest;->isForEnterprise()Z

    .line 85
    .line 86
    .line 87
    move-result v13

    .line 88
    invoke-direct {v5, v7, v0, v13}, Lcom/android/server/appsearch/visibilitystore/FrameworkCallerAccess;-><init>(Landroid/app/appsearch/aidl/AppSearchAttributionSource;ZZ)V

    .line 89
    .line 90
    .line 91
    move-object v0, v6

    .line 92
    iget-object v6, v2, Lcom/android/server/appsearch/AppSearchUserInstance;->mLogger:Lcom/android/server/appsearch/InternalAppSearchLogger;
    :try_end_5d
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_40 .. :try_end_5d} :catch_39
    .catch Ljava/lang/RuntimeException; {:try_start_40 .. :try_end_5d} :catch_39
    .catch Ljava/lang/InterruptedException; {:try_start_40 .. :try_end_5d} :catch_39
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_40 .. :try_end_5d} :catch_39
    .catchall {:try_start_40 .. :try_end_5d} :catchall_c5

    .line 93
    .line 94
    move-object/from16 v7, p4

    .line 95
    .line 96
    move-object v13, v2

    .line 97
    move-object v2, v0

    .line 98
    :try_start_61
    invoke-virtual/range {v2 .. v7}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->globalQuery(Ljava/lang/String;Landroid/app/appsearch/SearchSpec;Lcom/android/server/appsearch/visibilitystore/FrameworkCallerAccess;Lcom/android/server/appsearch/InternalAppSearchLogger;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Landroid/app/appsearch/SearchResultPage;

    .line 99
    .line 100
    .line 101
    move-result-object v0

    .line 102
    invoke-virtual/range {p3 .. p3}, Landroid/app/appsearch/aidl/GlobalSearchAidlRequest;->isForEnterprise()Z

    .line 103
    .line 104
    .line 105
    move-result v2

    .line 106
    if-eqz v2, :cond_75

    .line 107
    .line 108
    invoke-static {v0}, Lcom/android/server/appsearch/transformer/EnterpriseSearchResultPageTransformer;->transformSearchResultPage(Landroid/app/appsearch/SearchResultPage;)Landroid/app/appsearch/SearchResultPage;

    .line 109
    .line 110
    .line 111
    move-result-object v0
    :try_end_6f
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_61 .. :try_end_6f} :catch_73
    .catch Ljava/lang/RuntimeException; {:try_start_61 .. :try_end_6f} :catch_73
    .catch Ljava/lang/InterruptedException; {:try_start_61 .. :try_end_6f} :catch_73
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_61 .. :try_end_6f} :catch_73
    .catchall {:try_start_61 .. :try_end_6f} :catchall_70

    .line 112
    goto :goto_75

    .line 113
    :catchall_70
    move-exception v0

    .line 114
    move-object v2, v13

    .line 115
    goto :goto_35

    .line 116
    :catch_73
    move-exception v0

    .line 117
    goto :goto_3d

    .line 118
    :cond_75
    :goto_75
    :try_start_75
    invoke-static {v0}, Landroid/app/appsearch/aidl/AppSearchResultParcel;->fromSearchResultPage(Landroid/app/appsearch/SearchResultPage;)Landroid/app/appsearch/aidl/AppSearchResultParcel;

    .line 119
    .line 120
    .line 121
    move-result-object v0

    .line 122
    invoke-static {v8, v0}, Lcom/android/server/appsearch/util/ServiceImplHelper;->invokeCallbackOnResult(Landroid/app/appsearch/aidl/IAppSearchResultCallback;Landroid/app/appsearch/aidl/AppSearchResultParcel;)V
    :try_end_7c
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_75 .. :try_end_7c} :catch_c2
    .catch Ljava/lang/RuntimeException; {:try_start_75 .. :try_end_7c} :catch_c2
    .catch Ljava/lang/InterruptedException; {:try_start_75 .. :try_end_7c} :catch_c2
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_75 .. :try_end_7c} :catch_c2
    .catchall {:try_start_75 .. :try_end_7c} :catchall_bd

    .line 123
    .line 124
    .line 125
    invoke-virtual/range {p3 .. p3}, Landroid/app/appsearch/aidl/GlobalSearchAidlRequest;->getBinderCallStartTimeMillis()J

    .line 126
    .line 127
    .line 128
    move-result-wide v2

    .line 129
    sub-long v2, p6, v2

    .line 130
    .line 131
    long-to-int v0, v2

    .line 132
    mul-int/lit8 v0, v0, 0x2

    .line 133
    .line 134
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 135
    .line 136
    .line 137
    move-result-wide v2

    .line 138
    sub-long v4, v2, v11

    .line 139
    .line 140
    long-to-int v4, v4

    .line 141
    sub-long v2, v2, p6

    .line 142
    .line 143
    long-to-int v2, v2

    .line 144
    iget-object v3, v13, Lcom/android/server/appsearch/AppSearchUserInstance;->mLogger:Lcom/android/server/appsearch/InternalAppSearchLogger;

    .line 145
    .line 146
    iput-object v1, v7, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mPackageName:Ljava/lang/String;

    .line 147
    .line 148
    iput v15, v7, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mStatusCode:I

    .line 149
    .line 150
    iput v2, v7, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mTotalLatencyMillis:I

    .line 151
    .line 152
    iput-wide v9, v7, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallReceivedTimestampMillis:J

    .line 153
    .line 154
    iput v14, v7, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallType:I

    .line 155
    .line 156
    sub-long v11, v11, p10

    .line 157
    .line 158
    long-to-int v1, v11

    .line 159
    iput v1, v7, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mExecutorAcquisitionLatencyMillis:I

    .line 160
    .line 161
    iput v4, v7, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mOnExecutorLatencyMillis:I

    .line 162
    .line 163
    iput v0, v7, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mEstimatedBinderLatencyMillis:I

    .line 164
    .line 165
    const/4 v1, 0x1

    .line 166
    iput v1, v7, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsSucceeded:I

    .line 167
    .line 168
    iput v15, v7, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsFailed:I

    .line 169
    .line 170
    iget-object v0, v13, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 171
    .line 172
    iget-boolean v0, v0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIsVMEnabled:Z

    .line 173
    .line 174
    invoke-virtual {v7, v0}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLaunchVMEnabled(Z)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 175
    .line 176
    .line 177
    move-result-object v0

    .line 178
    check-cast v0, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 179
    .line 180
    invoke-static {v0, v0}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticOutline0;->m(Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Lcom/android/server/appsearch/external/localstorage/stats/CallStats;

    .line 181
    .line 182
    .line 183
    move-result-object v0

    .line 184
    check-cast v3, Lcom/android/server/appsearch/stats/PlatformLogger;

    .line 185
    .line 186
    invoke-virtual {v3, v0}, Lcom/android/server/appsearch/stats/PlatformLogger;->logStats(Lcom/android/server/appsearch/external/localstorage/stats/CallStats;)V

    .line 187
    .line 188
    .line 189
    return-void

    .line 190
    :catchall_bd
    move-exception v0

    .line 191
    move-object v2, v13

    .line 192
    move v3, v15

    .line 193
    const/4 v13, 0x1

    .line 194
    goto :goto_129

    .line 195
    :catch_c2
    move-exception v0

    .line 196
    const/4 v2, 0x1

    .line 197
    goto :goto_cb

    .line 198
    :catchall_c5
    move-exception v0

    .line 199
    move-object/from16 v7, p4

    .line 200
    .line 201
    move-object v13, v2

    .line 202
    goto/16 :goto_35

    .line 203
    .line 204
    :goto_cb
    :try_start_cb
    invoke-static {v0}, Landroid/app/appsearch/AppSearchResult;->throwableToFailedResult(Ljava/lang/Throwable;)Landroid/app/appsearch/AppSearchResult;

    .line 205
    .line 206
    .line 207
    move-result-object v0

    .line 208
    invoke-virtual {v0}, Landroid/app/appsearch/AppSearchResult;->getResultCode()I

    .line 209
    .line 210
    .line 211
    move-result v15

    .line 212
    invoke-static {v0}, Landroid/app/appsearch/aidl/AppSearchResultParcel;->fromFailedResult(Landroid/app/appsearch/AppSearchResult;)Landroid/app/appsearch/aidl/AppSearchResultParcel;

    .line 213
    .line 214
    .line 215
    move-result-object v0

    .line 216
    invoke-static {v8, v0}, Lcom/android/server/appsearch/util/ServiceImplHelper;->invokeCallbackOnResult(Landroid/app/appsearch/aidl/IAppSearchResultCallback;Landroid/app/appsearch/aidl/AppSearchResultParcel;)V
    :try_end_da
    .catchall {:try_start_cb .. :try_end_da} :catchall_11d

    .line 217
    .line 218
    .line 219
    if-eqz v13, :cond_11c

    .line 220
    .line 221
    invoke-virtual/range {p3 .. p3}, Landroid/app/appsearch/aidl/GlobalSearchAidlRequest;->getBinderCallStartTimeMillis()J

    .line 222
    .line 223
    .line 224
    move-result-wide v3

    .line 225
    sub-long v3, p6, v3

    .line 226
    .line 227
    long-to-int v0, v3

    .line 228
    mul-int/lit8 v0, v0, 0x2

    .line 229
    .line 230
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 231
    .line 232
    .line 233
    move-result-wide v3

    .line 234
    sub-long v5, v3, v11

    .line 235
    .line 236
    long-to-int v5, v5

    .line 237
    sub-long v3, v3, p6

    .line 238
    .line 239
    long-to-int v3, v3

    .line 240
    iget-object v4, v13, Lcom/android/server/appsearch/AppSearchUserInstance;->mLogger:Lcom/android/server/appsearch/InternalAppSearchLogger;

    .line 241
    .line 242
    iput-object v1, v7, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mPackageName:Ljava/lang/String;

    .line 243
    .line 244
    iput v15, v7, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mStatusCode:I

    .line 245
    .line 246
    iput v3, v7, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mTotalLatencyMillis:I

    .line 247
    .line 248
    iput-wide v9, v7, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallReceivedTimestampMillis:J

    .line 249
    .line 250
    iput v14, v7, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallType:I

    .line 251
    .line 252
    sub-long v11, v11, p10

    .line 253
    .line 254
    long-to-int v1, v11

    .line 255
    iput v1, v7, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mExecutorAcquisitionLatencyMillis:I

    .line 256
    .line 257
    iput v5, v7, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mOnExecutorLatencyMillis:I

    .line 258
    .line 259
    iput v0, v7, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mEstimatedBinderLatencyMillis:I

    .line 260
    .line 261
    iput v2, v7, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsSucceeded:I

    .line 262
    .line 263
    const/4 v3, 0x1

    .line 264
    iput v3, v7, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsFailed:I

    .line 265
    .line 266
    iget-object v0, v13, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 267
    .line 268
    iget-boolean v0, v0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIsVMEnabled:Z

    .line 269
    .line 270
    invoke-virtual {v7, v0}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLaunchVMEnabled(Z)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 271
    .line 272
    .line 273
    move-result-object v0

    .line 274
    check-cast v0, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 275
    .line 276
    invoke-static {v0, v0}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticOutline0;->m(Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Lcom/android/server/appsearch/external/localstorage/stats/CallStats;

    .line 277
    .line 278
    .line 279
    move-result-object v0

    .line 280
    check-cast v4, Lcom/android/server/appsearch/stats/PlatformLogger;

    .line 281
    .line 282
    invoke-virtual {v4, v0}, Lcom/android/server/appsearch/stats/PlatformLogger;->logStats(Lcom/android/server/appsearch/external/localstorage/stats/CallStats;)V

    .line 283
    .line 284
    .line 285
    :cond_11c
    return-void

    .line 286
    :catchall_11d
    move-exception v0

    .line 287
    const/4 v3, 0x1

    .line 288
    move-object/from16 v17, v13

    .line 289
    .line 290
    move v13, v2

    .line 291
    move-object/from16 v2, v17

    .line 292
    .line 293
    move/from16 v17, v15

    .line 294
    .line 295
    move v15, v3

    .line 296
    move/from16 v3, v17

    .line 297
    .line 298
    :goto_129
    if-eqz v2, :cond_170

    .line 299
    .line 300
    invoke-virtual/range {p3 .. p3}, Landroid/app/appsearch/aidl/GlobalSearchAidlRequest;->getBinderCallStartTimeMillis()J

    .line 301
    .line 302
    .line 303
    move-result-wide v4

    .line 304
    sub-long v4, p6, v4

    .line 305
    .line 306
    long-to-int v4, v4

    .line 307
    mul-int/lit8 v4, v4, 0x2

    .line 308
    .line 309
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 310
    .line 311
    .line 312
    move-result-wide v5

    .line 313
    move/from16 v16, v15

    .line 314
    .line 315
    sub-long v14, v5, v11

    .line 316
    .line 317
    long-to-int v14, v14

    .line 318
    sub-long v5, v5, p6

    .line 319
    .line 320
    long-to-int v5, v5

    .line 321
    iget-object v6, v2, Lcom/android/server/appsearch/AppSearchUserInstance;->mLogger:Lcom/android/server/appsearch/InternalAppSearchLogger;

    .line 322
    .line 323
    iput-object v1, v7, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mPackageName:Ljava/lang/String;

    .line 324
    .line 325
    iput v3, v7, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mStatusCode:I

    .line 326
    .line 327
    iput v5, v7, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mTotalLatencyMillis:I

    .line 328
    .line 329
    iput-wide v9, v7, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallReceivedTimestampMillis:J

    .line 330
    .line 331
    const/16 v8, 0xc

    .line 332
    .line 333
    iput v8, v7, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallType:I

    .line 334
    .line 335
    sub-long v11, v11, p10

    .line 336
    .line 337
    long-to-int v1, v11

    .line 338
    iput v1, v7, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mExecutorAcquisitionLatencyMillis:I

    .line 339
    .line 340
    iput v14, v7, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mOnExecutorLatencyMillis:I

    .line 341
    .line 342
    iput v4, v7, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mEstimatedBinderLatencyMillis:I

    .line 343
    .line 344
    iput v13, v7, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsSucceeded:I

    .line 345
    .line 346
    move/from16 v15, v16

    .line 347
    .line 348
    iput v15, v7, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsFailed:I

    .line 349
    .line 350
    iget-object v1, v2, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 351
    .line 352
    iget-boolean v1, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIsVMEnabled:Z

    .line 353
    .line 354
    invoke-virtual {v7, v1}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLaunchVMEnabled(Z)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 355
    .line 356
    .line 357
    move-result-object v1

    .line 358
    check-cast v1, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 359
    .line 360
    invoke-static {v1, v1}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticOutline0;->m(Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Lcom/android/server/appsearch/external/localstorage/stats/CallStats;

    .line 361
    .line 362
    .line 363
    move-result-object v1

    .line 364
    check-cast v6, Lcom/android/server/appsearch/stats/PlatformLogger;

    .line 365
    .line 366
    invoke-virtual {v6, v1}, Lcom/android/server/appsearch/stats/PlatformLogger;->logStats(Lcom/android/server/appsearch/external/localstorage/stats/CallStats;)V

    .line 367
    .line 368
    .line 369
    :cond_170
    throw v0
.end method

.method public final lambda$initialize$23(Landroid/app/appsearch/aidl/InitializeAidlRequest;Landroid/os/UserHandle;Ljava/lang/String;Landroid/app/appsearch/aidl/IAppSearchResultCallback;JLcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;JJ)V
    .registers 36

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v8, p4

    .line 4
    .line 5
    move-object/from16 v9, p7

    .line 6
    .line 7
    move-wide/from16 v10, p8

    .line 8
    .line 9
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 10
    .line 11
    .line 12
    move-result-wide v12

    .line 13
    const/4 v15, 0x0

    .line 14
    const/4 v1, 0x0

    .line 15
    :try_start_e
    iget-object v2, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 16
    .line 17
    invoke-static {v2}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmAppSearchEnvironment(Lcom/android/server/appsearch/AppSearchManagerService;)Landroid/app/appsearch/AppSearchEnvironment;

    .line 18
    .line 19
    .line 20
    move-result-object v2

    .line 21
    iget-object v3, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 22
    .line 23
    invoke-static {v3}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmContext(Lcom/android/server/appsearch/AppSearchManagerService;)Landroid/content/Context;

    .line 24
    .line 25
    .line 26
    move-result-object v3

    .line 27
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/InitializeAidlRequest;->getUserHandle()Landroid/os/UserHandle;

    .line 28
    .line 29
    .line 30
    move-result-object v4

    .line 31
    invoke-interface {v2, v3, v4}, Landroid/app/appsearch/AppSearchEnvironment;->createContextAsUser(Landroid/content/Context;Landroid/os/UserHandle;)Landroid/content/Context;

    .line 32
    .line 33
    .line 34
    move-result-object v17

    .line 35
    iget-object v2, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 36
    .line 37
    invoke-static {v2}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmAppSearchUserInstanceManager(Lcom/android/server/appsearch/AppSearchManagerService;)Lcom/android/server/appsearch/AppSearchUserInstanceManager;

    .line 38
    .line 39
    .line 40
    move-result-object v16

    .line 41
    iget-object v2, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 42
    .line 43
    invoke-static {v2}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmAppSearchConfig(Lcom/android/server/appsearch/AppSearchManagerService;)Lcom/android/server/appsearch/ServiceAppSearchConfig;

    .line 44
    .line 45
    .line 46
    move-result-object v19

    .line 47
    iget-object v2, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 48
    .line 49
    invoke-static {v2}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmExecutorManager(Lcom/android/server/appsearch/AppSearchManagerService;)Lcom/android/server/appsearch/util/ExecutorManager;

    .line 50
    .line 51
    .line 52
    move-result-object v20

    .line 53
    iget-object v2, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 54
    .line 55
    invoke-static {v2}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmIsolatedStorageServiceManager(Lcom/android/server/appsearch/AppSearchManagerService;)Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;

    .line 56
    .line 57
    .line 58
    move-result-object v21

    .line 59
    iget-object v2, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 60
    .line 61
    invoke-static {v2}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmEnableIsolatedStorageReverseMigration(Lcom/android/server/appsearch/AppSearchManagerService;)Z

    .line 62
    .line 63
    .line 64
    move-result v22

    .line 65
    iget-object v2, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 66
    .line 67
    invoke-static {v2}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmIsIsolatedStorageAvailable(Lcom/android/server/appsearch/AppSearchManagerService;)Z

    .line 68
    .line 69
    .line 70
    move-result v23

    .line 71
    move-object/from16 v18, p2

    .line 72
    .line 73
    invoke-virtual/range {v16 .. v23}, Lcom/android/server/appsearch/AppSearchUserInstanceManager;->getOrCreateUserInstance(Landroid/content/Context;Landroid/os/UserHandle;Lcom/android/server/appsearch/ServiceAppSearchConfig;Lcom/android/server/appsearch/util/ExecutorManager;Lcom/android/server/appsearch/isolated_storage_service/IsolatedStorageServiceManager;ZZ)Lcom/android/server/appsearch/AppSearchUserInstance;

    .line 74
    .line 75
    .line 76
    move-result-object v1
    :try_end_4c
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_e .. :try_end_4c} :catch_e8
    .catch Ljava/lang/RuntimeException; {:try_start_e .. :try_end_4c} :catch_e8
    .catchall {:try_start_e .. :try_end_4c} :catchall_e4

    .line 77
    :try_start_4c
    iget-object v2, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 78
    .line 79
    invoke-static {v2}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmAppSearchConfig(Lcom/android/server/appsearch/AppSearchManagerService;)Lcom/android/server/appsearch/ServiceAppSearchConfig;

    .line 80
    .line 81
    .line 82
    move-result-object v3
    :try_end_52
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_4c .. :try_end_52} :catch_df
    .catch Ljava/lang/RuntimeException; {:try_start_4c .. :try_end_52} :catch_df
    .catchall {:try_start_4c .. :try_end_52} :catchall_da

    .line 83
    :try_start_52
    check-cast v3, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;

    .line 84
    .line 85
    invoke-virtual {v3}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->getLightweightPersistType()Lcom/android/server/appsearch/icing/proto/PersistType$Code;

    .line 86
    .line 87
    .line 88
    move-result-object v4
    :try_end_58
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_52 .. :try_end_58} :catch_d5
    .catch Ljava/lang/RuntimeException; {:try_start_52 .. :try_end_58} :catch_d5
    .catchall {:try_start_52 .. :try_end_58} :catchall_d0

    .line 89
    :try_start_58
    iget-object v0, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 90
    .line 91
    invoke-static {v0}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmAppSearchConfig(Lcom/android/server/appsearch/AppSearchManagerService;)Lcom/android/server/appsearch/ServiceAppSearchConfig;

    .line 92
    .line 93
    .line 94
    move-result-object v0
    :try_end_5e
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_58 .. :try_end_5e} :catch_df
    .catch Ljava/lang/RuntimeException; {:try_start_58 .. :try_end_5e} :catch_df
    .catchall {:try_start_58 .. :try_end_5e} :catchall_da

    .line 95
    :try_start_5e
    check-cast v0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;

    .line 96
    .line 97
    invoke-virtual {v0}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->getCachedPersistDelayMillis()J

    .line 98
    .line 99
    .line 100
    move-result-wide v5
    :try_end_64
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_5e .. :try_end_64} :catch_d5
    .catch Ljava/lang/RuntimeException; {:try_start_5e .. :try_end_64} :catch_d5
    .catchall {:try_start_5e .. :try_end_64} :catchall_d0

    .line 101
    const/4 v7, 0x0

    .line 102
    move-object v0, v2

    .line 103
    const/4 v2, 0x1

    .line 104
    move-object/from16 v3, p2

    .line 105
    .line 106
    move-object v14, v1

    .line 107
    move-object/from16 v1, p3

    .line 108
    .line 109
    :try_start_6c
    invoke-static/range {v0 .. v7}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$mmaybeSchedulePersistToDisk(Lcom/android/server/appsearch/AppSearchManagerService;Ljava/lang/String;ILandroid/os/UserHandle;Lcom/android/server/appsearch/icing/proto/PersistType$Code;JZ)V
    :try_end_6f
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_6c .. :try_end_6f} :catch_cb
    .catch Ljava/lang/RuntimeException; {:try_start_6c .. :try_end_6f} :catch_cb
    .catchall {:try_start_6c .. :try_end_6f} :catchall_c4

    .line 110
    .line 111
    .line 112
    move-object v2, v1

    .line 113
    :try_start_70
    invoke-static {}, Landroid/app/appsearch/aidl/AppSearchResultParcel;->fromVoid()Landroid/app/appsearch/aidl/AppSearchResultParcel;

    .line 114
    .line 115
    .line 116
    move-result-object v0

    .line 117
    invoke-static {v8, v0}, Lcom/android/server/appsearch/util/ServiceImplHelper;->invokeCallbackOnResult(Landroid/app/appsearch/aidl/IAppSearchResultCallback;Landroid/app/appsearch/aidl/AppSearchResultParcel;)V
    :try_end_77
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_70 .. :try_end_77} :catch_c0
    .catch Ljava/lang/RuntimeException; {:try_start_70 .. :try_end_77} :catch_c0
    .catchall {:try_start_70 .. :try_end_77} :catchall_ba

    .line 118
    .line 119
    .line 120
    if-eqz v14, :cond_13d

    .line 121
    .line 122
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/InitializeAidlRequest;->getBinderCallStartTimeMillis()J

    .line 123
    .line 124
    .line 125
    move-result-wide v0

    .line 126
    sub-long v0, p5, v0

    .line 127
    .line 128
    long-to-int v0, v0

    .line 129
    mul-int/lit8 v0, v0, 0x2

    .line 130
    .line 131
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 132
    .line 133
    .line 134
    move-result-wide v3

    .line 135
    sub-long v5, v3, v12

    .line 136
    .line 137
    long-to-int v1, v5

    .line 138
    sub-long v3, v3, p5

    .line 139
    .line 140
    long-to-int v3, v3

    .line 141
    iget-object v4, v14, Lcom/android/server/appsearch/AppSearchUserInstance;->mLogger:Lcom/android/server/appsearch/InternalAppSearchLogger;

    .line 142
    .line 143
    iput-object v2, v9, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mPackageName:Ljava/lang/String;

    .line 144
    .line 145
    iput v15, v9, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mStatusCode:I

    .line 146
    .line 147
    iput v3, v9, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mTotalLatencyMillis:I

    .line 148
    .line 149
    iput-wide v10, v9, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallReceivedTimestampMillis:J

    .line 150
    .line 151
    const/4 v2, 0x1

    .line 152
    iput v2, v9, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallType:I

    .line 153
    .line 154
    sub-long v12, v12, p10

    .line 155
    .line 156
    long-to-int v3, v12

    .line 157
    iput v3, v9, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mExecutorAcquisitionLatencyMillis:I

    .line 158
    .line 159
    iput v1, v9, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mOnExecutorLatencyMillis:I

    .line 160
    .line 161
    iput v0, v9, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mEstimatedBinderLatencyMillis:I

    .line 162
    .line 163
    iput v2, v9, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsSucceeded:I

    .line 164
    .line 165
    iput v15, v9, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsFailed:I

    .line 166
    .line 167
    iget-object v0, v14, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 168
    .line 169
    iget-boolean v0, v0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIsVMEnabled:Z

    .line 170
    .line 171
    invoke-virtual {v9, v0}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLaunchVMEnabled(Z)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 172
    .line 173
    .line 174
    move-result-object v0

    .line 175
    check-cast v0, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 176
    .line 177
    invoke-static {v0, v0}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticOutline0;->m(Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Lcom/android/server/appsearch/external/localstorage/stats/CallStats;

    .line 178
    .line 179
    .line 180
    move-result-object v0

    .line 181
    check-cast v4, Lcom/android/server/appsearch/stats/PlatformLogger;

    .line 182
    .line 183
    invoke-virtual {v4, v0}, Lcom/android/server/appsearch/stats/PlatformLogger;->logStats(Lcom/android/server/appsearch/external/localstorage/stats/CallStats;)V

    .line 184
    .line 185
    .line 186
    return-void

    .line 187
    :catchall_ba
    move-exception v0

    .line 188
    move-object v1, v14

    .line 189
    move v4, v15

    .line 190
    const/4 v3, 0x1

    .line 191
    goto/16 :goto_140

    .line 192
    .line 193
    :catch_c0
    move-exception v0

    .line 194
    move-object v1, v14

    .line 195
    const/4 v3, 0x1

    .line 196
    goto :goto_ec

    .line 197
    :catchall_c4
    move-exception v0

    .line 198
    move-object v2, v1

    .line 199
    :goto_c6
    move-object v1, v14

    .line 200
    :goto_c7
    move v3, v15

    .line 201
    move v4, v3

    .line 202
    goto/16 :goto_140

    .line 203
    .line 204
    :catch_cb
    move-exception v0

    .line 205
    move-object v2, v1

    .line 206
    :goto_cd
    move-object v1, v14

    .line 207
    :goto_ce
    move v3, v15

    .line 208
    goto :goto_ec

    .line 209
    :catchall_d0
    move-exception v0

    .line 210
    move-object/from16 v2, p3

    .line 211
    .line 212
    move-object v14, v1

    .line 213
    goto :goto_c6

    .line 214
    :catch_d5
    move-exception v0

    .line 215
    move-object/from16 v2, p3

    .line 216
    .line 217
    move-object v14, v1

    .line 218
    goto :goto_cd

    .line 219
    :catchall_da
    move-exception v0

    .line 220
    move-object/from16 v2, p3

    .line 221
    .line 222
    move-object v14, v1

    .line 223
    goto :goto_c7

    .line 224
    :catch_df
    move-exception v0

    .line 225
    move-object/from16 v2, p3

    .line 226
    .line 227
    move-object v14, v1

    .line 228
    goto :goto_ce

    .line 229
    :catchall_e4
    move-exception v0

    .line 230
    move-object/from16 v2, p3

    .line 231
    .line 232
    goto :goto_c7

    .line 233
    :catch_e8
    move-exception v0

    .line 234
    move-object/from16 v2, p3

    .line 235
    .line 236
    goto :goto_ce

    .line 237
    :goto_ec
    :try_start_ec
    invoke-static {v0}, Landroid/app/appsearch/AppSearchResult;->throwableToFailedResult(Ljava/lang/Throwable;)Landroid/app/appsearch/AppSearchResult;

    .line 238
    .line 239
    .line 240
    move-result-object v0

    .line 241
    invoke-virtual {v0}, Landroid/app/appsearch/AppSearchResult;->getResultCode()I

    .line 242
    .line 243
    .line 244
    move-result v15

    .line 245
    invoke-static {v0}, Landroid/app/appsearch/aidl/AppSearchResultParcel;->fromFailedResult(Landroid/app/appsearch/AppSearchResult;)Landroid/app/appsearch/aidl/AppSearchResultParcel;

    .line 246
    .line 247
    .line 248
    move-result-object v0

    .line 249
    invoke-static {v8, v0}, Lcom/android/server/appsearch/util/ServiceImplHelper;->invokeCallbackOnResult(Landroid/app/appsearch/aidl/IAppSearchResultCallback;Landroid/app/appsearch/aidl/AppSearchResultParcel;)V
    :try_end_fb
    .catchall {:try_start_ec .. :try_end_fb} :catchall_13e

    .line 250
    .line 251
    .line 252
    if-eqz v1, :cond_13d

    .line 253
    .line 254
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/InitializeAidlRequest;->getBinderCallStartTimeMillis()J

    .line 255
    .line 256
    .line 257
    move-result-wide v4

    .line 258
    sub-long v4, p5, v4

    .line 259
    .line 260
    long-to-int v0, v4

    .line 261
    mul-int/lit8 v0, v0, 0x2

    .line 262
    .line 263
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 264
    .line 265
    .line 266
    move-result-wide v4

    .line 267
    sub-long v6, v4, v12

    .line 268
    .line 269
    long-to-int v6, v6

    .line 270
    sub-long v4, v4, p5

    .line 271
    .line 272
    long-to-int v4, v4

    .line 273
    iget-object v5, v1, Lcom/android/server/appsearch/AppSearchUserInstance;->mLogger:Lcom/android/server/appsearch/InternalAppSearchLogger;

    .line 274
    .line 275
    iput-object v2, v9, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mPackageName:Ljava/lang/String;

    .line 276
    .line 277
    iput v15, v9, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mStatusCode:I

    .line 278
    .line 279
    iput v4, v9, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mTotalLatencyMillis:I

    .line 280
    .line 281
    iput-wide v10, v9, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallReceivedTimestampMillis:J

    .line 282
    .line 283
    const/4 v2, 0x1

    .line 284
    iput v2, v9, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallType:I

    .line 285
    .line 286
    sub-long v12, v12, p10

    .line 287
    .line 288
    long-to-int v4, v12

    .line 289
    iput v4, v9, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mExecutorAcquisitionLatencyMillis:I

    .line 290
    .line 291
    iput v6, v9, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mOnExecutorLatencyMillis:I

    .line 292
    .line 293
    iput v0, v9, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mEstimatedBinderLatencyMillis:I

    .line 294
    .line 295
    iput v3, v9, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsSucceeded:I

    .line 296
    .line 297
    iput v2, v9, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsFailed:I

    .line 298
    .line 299
    iget-object v0, v1, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 300
    .line 301
    iget-boolean v0, v0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIsVMEnabled:Z

    .line 302
    .line 303
    invoke-virtual {v9, v0}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLaunchVMEnabled(Z)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 304
    .line 305
    .line 306
    move-result-object v0

    .line 307
    check-cast v0, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 308
    .line 309
    invoke-static {v0, v0}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticOutline0;->m(Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Lcom/android/server/appsearch/external/localstorage/stats/CallStats;

    .line 310
    .line 311
    .line 312
    move-result-object v0

    .line 313
    check-cast v5, Lcom/android/server/appsearch/stats/PlatformLogger;

    .line 314
    .line 315
    invoke-virtual {v5, v0}, Lcom/android/server/appsearch/stats/PlatformLogger;->logStats(Lcom/android/server/appsearch/external/localstorage/stats/CallStats;)V

    .line 316
    .line 317
    .line 318
    :cond_13d
    return-void

    .line 319
    :catchall_13e
    move-exception v0

    .line 320
    const/4 v4, 0x1

    .line 321
    :goto_140
    if-eqz v1, :cond_184

    .line 322
    .line 323
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/InitializeAidlRequest;->getBinderCallStartTimeMillis()J

    .line 324
    .line 325
    .line 326
    move-result-wide v5

    .line 327
    sub-long v5, p5, v5

    .line 328
    .line 329
    long-to-int v5, v5

    .line 330
    mul-int/lit8 v5, v5, 0x2

    .line 331
    .line 332
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 333
    .line 334
    .line 335
    move-result-wide v6

    .line 336
    move-wide/from16 p0, v6

    .line 337
    .line 338
    sub-long v6, p0, v12

    .line 339
    .line 340
    long-to-int v6, v6

    .line 341
    sub-long v7, p0, p5

    .line 342
    .line 343
    long-to-int v7, v7

    .line 344
    iget-object v8, v1, Lcom/android/server/appsearch/AppSearchUserInstance;->mLogger:Lcom/android/server/appsearch/InternalAppSearchLogger;

    .line 345
    .line 346
    iput-object v2, v9, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mPackageName:Ljava/lang/String;

    .line 347
    .line 348
    iput v15, v9, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mStatusCode:I

    .line 349
    .line 350
    iput v7, v9, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mTotalLatencyMillis:I

    .line 351
    .line 352
    iput-wide v10, v9, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallReceivedTimestampMillis:J

    .line 353
    .line 354
    const/4 v2, 0x1

    .line 355
    iput v2, v9, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallType:I

    .line 356
    .line 357
    sub-long v12, v12, p10

    .line 358
    .line 359
    long-to-int v2, v12

    .line 360
    iput v2, v9, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mExecutorAcquisitionLatencyMillis:I

    .line 361
    .line 362
    iput v6, v9, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mOnExecutorLatencyMillis:I

    .line 363
    .line 364
    iput v5, v9, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mEstimatedBinderLatencyMillis:I

    .line 365
    .line 366
    iput v3, v9, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsSucceeded:I

    .line 367
    .line 368
    iput v4, v9, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsFailed:I

    .line 369
    .line 370
    iget-object v1, v1, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 371
    .line 372
    iget-boolean v1, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIsVMEnabled:Z

    .line 373
    .line 374
    invoke-virtual {v9, v1}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLaunchVMEnabled(Z)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 375
    .line 376
    .line 377
    move-result-object v1

    .line 378
    check-cast v1, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 379
    .line 380
    invoke-static {v1, v1}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticOutline0;->m(Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Lcom/android/server/appsearch/external/localstorage/stats/CallStats;

    .line 381
    .line 382
    .line 383
    move-result-object v1

    .line 384
    check-cast v8, Lcom/android/server/appsearch/stats/PlatformLogger;

    .line 385
    .line 386
    invoke-virtual {v8, v1}, Lcom/android/server/appsearch/stats/PlatformLogger;->logStats(Lcom/android/server/appsearch/external/localstorage/stats/CallStats;)V

    .line 387
    .line 388
    .line 389
    :cond_184
    throw v0
.end method

.method public final lambda$invalidateNextPageToken$13(Landroid/os/UserHandle;Ljava/lang/String;Landroid/app/appsearch/aidl/InvalidateNextPageTokenAidlRequest;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;JJJ)V
    .registers 27

    .line 1
    move-object/from16 v1, p2

    .line 2
    .line 3
    move-object/from16 v2, p4

    .line 4
    .line 5
    move-wide/from16 v3, p7

    .line 6
    .line 7
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 8
    .line 9
    .line 10
    move-result-wide v5

    .line 11
    const/4 v7, 0x1

    .line 12
    const/16 v8, 0x15

    .line 13
    .line 14
    const/4 v9, 0x0

    .line 15
    const/4 v10, 0x0

    .line 16
    move-object/from16 v0, p0

    .line 17
    .line 18
    :try_start_11
    iget-object v0, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 19
    .line 20
    invoke-static {v0}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmAppSearchUserInstanceManager(Lcom/android/server/appsearch/AppSearchManagerService;)Lcom/android/server/appsearch/AppSearchUserInstanceManager;

    .line 21
    .line 22
    .line 23
    move-result-object v0

    .line 24
    move-object/from16 v11, p1

    .line 25
    .line 26
    invoke-virtual {v0, v11}, Lcom/android/server/appsearch/AppSearchUserInstanceManager;->getUserInstance(Landroid/os/UserHandle;)Lcom/android/server/appsearch/AppSearchUserInstance;

    .line 27
    .line 28
    .line 29
    move-result-object v10

    .line 30
    iget-object v0, v10, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 31
    .line 32
    invoke-virtual/range {p3 .. p3}, Landroid/app/appsearch/aidl/InvalidateNextPageTokenAidlRequest;->getNextPageToken()J

    .line 33
    .line 34
    .line 35
    move-result-wide v11

    .line 36
    invoke-virtual {v0, v1, v11, v12, v2}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->invalidateNextPageToken(Ljava/lang/String;JLcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V
    :try_end_26
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_11 .. :try_end_26} :catch_6a
    .catch Ljava/lang/RuntimeException; {:try_start_11 .. :try_end_26} :catch_6a
    .catch Ljava/lang/InterruptedException; {:try_start_11 .. :try_end_26} :catch_6a
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_11 .. :try_end_26} :catch_6a
    .catchall {:try_start_11 .. :try_end_26} :catchall_66

    .line 37
    .line 38
    .line 39
    invoke-virtual/range {p3 .. p3}, Landroid/app/appsearch/aidl/InvalidateNextPageTokenAidlRequest;->getBinderCallStartTimeMillis()J

    .line 40
    .line 41
    .line 42
    move-result-wide v11

    .line 43
    sub-long v11, p5, v11

    .line 44
    .line 45
    long-to-int v0, v11

    .line 46
    mul-int/lit8 v0, v0, 0x2

    .line 47
    .line 48
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 49
    .line 50
    .line 51
    move-result-wide v11

    .line 52
    sub-long v13, v11, v5

    .line 53
    .line 54
    long-to-int v13, v13

    .line 55
    sub-long v11, v11, p5

    .line 56
    .line 57
    long-to-int v11, v11

    .line 58
    iget-object v12, v10, Lcom/android/server/appsearch/AppSearchUserInstance;->mLogger:Lcom/android/server/appsearch/InternalAppSearchLogger;

    .line 59
    .line 60
    iput-object v1, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mPackageName:Ljava/lang/String;

    .line 61
    .line 62
    iput v9, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mStatusCode:I

    .line 63
    .line 64
    iput v11, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mTotalLatencyMillis:I

    .line 65
    .line 66
    iput-wide v3, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallReceivedTimestampMillis:J

    .line 67
    .line 68
    iput v8, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallType:I

    .line 69
    .line 70
    sub-long v5, v5, p9

    .line 71
    .line 72
    long-to-int v1, v5

    .line 73
    iput v1, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mExecutorAcquisitionLatencyMillis:I

    .line 74
    .line 75
    iput v13, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mOnExecutorLatencyMillis:I

    .line 76
    .line 77
    iput v0, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mEstimatedBinderLatencyMillis:I

    .line 78
    .line 79
    iput v7, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsSucceeded:I

    .line 80
    .line 81
    iput v9, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsFailed:I

    .line 82
    .line 83
    iget-object v0, v10, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 84
    .line 85
    iget-boolean v0, v0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIsVMEnabled:Z

    .line 86
    .line 87
    invoke-virtual {v2, v0}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLaunchVMEnabled(Z)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 88
    .line 89
    .line 90
    move-result-object v0

    .line 91
    check-cast v0, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 92
    .line 93
    invoke-static {v0, v0}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticOutline0;->m(Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Lcom/android/server/appsearch/external/localstorage/stats/CallStats;

    .line 94
    .line 95
    .line 96
    move-result-object v0

    .line 97
    check-cast v12, Lcom/android/server/appsearch/stats/PlatformLogger;

    .line 98
    .line 99
    invoke-virtual {v12, v0}, Lcom/android/server/appsearch/stats/PlatformLogger;->logStats(Lcom/android/server/appsearch/external/localstorage/stats/CallStats;)V

    .line 100
    .line 101
    .line 102
    return-void

    .line 103
    :catchall_66
    move-exception v0

    .line 104
    move v7, v9

    .line 105
    move v11, v7

    .line 106
    goto :goto_c3

    .line 107
    :catch_6a
    move-exception v0

    .line 108
    :try_start_6b
    invoke-static {v0}, Landroid/app/appsearch/AppSearchResult;->throwableToFailedResult(Ljava/lang/Throwable;)Landroid/app/appsearch/AppSearchResult;

    .line 109
    .line 110
    .line 111
    move-result-object v11

    .line 112
    invoke-virtual {v11}, Landroid/app/appsearch/AppSearchResult;->getResultCode()I

    .line 113
    .line 114
    .line 115
    move-result v11
    :try_end_73
    .catchall {:try_start_6b .. :try_end_73} :catchall_c1

    .line 116
    :try_start_73
    const-string v12, "AppSearchManagerService"

    .line 117
    .line 118
    const-string v13, "Unable to invalidate the query page token"

    .line 119
    .line 120
    invoke-static {v12, v13, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 121
    .line 122
    .line 123
    invoke-static {v0}, Landroid/app/appsearch/util/ExceptionUtil;->handleException(Ljava/lang/Exception;)V
    :try_end_7d
    .catchall {:try_start_73 .. :try_end_7d} :catchall_bf

    .line 124
    .line 125
    .line 126
    if-eqz v10, :cond_be

    .line 127
    .line 128
    invoke-virtual/range {p3 .. p3}, Landroid/app/appsearch/aidl/InvalidateNextPageTokenAidlRequest;->getBinderCallStartTimeMillis()J

    .line 129
    .line 130
    .line 131
    move-result-wide v12

    .line 132
    sub-long v12, p5, v12

    .line 133
    .line 134
    long-to-int v0, v12

    .line 135
    mul-int/lit8 v0, v0, 0x2

    .line 136
    .line 137
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 138
    .line 139
    .line 140
    move-result-wide v12

    .line 141
    sub-long v14, v12, v5

    .line 142
    .line 143
    long-to-int v14, v14

    .line 144
    sub-long v12, v12, p5

    .line 145
    .line 146
    long-to-int v12, v12

    .line 147
    iget-object v13, v10, Lcom/android/server/appsearch/AppSearchUserInstance;->mLogger:Lcom/android/server/appsearch/InternalAppSearchLogger;

    .line 148
    .line 149
    iput-object v1, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mPackageName:Ljava/lang/String;

    .line 150
    .line 151
    iput v11, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mStatusCode:I

    .line 152
    .line 153
    iput v12, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mTotalLatencyMillis:I

    .line 154
    .line 155
    iput-wide v3, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallReceivedTimestampMillis:J

    .line 156
    .line 157
    iput v8, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallType:I

    .line 158
    .line 159
    sub-long v5, v5, p9

    .line 160
    .line 161
    long-to-int v1, v5

    .line 162
    iput v1, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mExecutorAcquisitionLatencyMillis:I

    .line 163
    .line 164
    iput v14, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mOnExecutorLatencyMillis:I

    .line 165
    .line 166
    iput v0, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mEstimatedBinderLatencyMillis:I

    .line 167
    .line 168
    iput v9, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsSucceeded:I

    .line 169
    .line 170
    iput v7, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsFailed:I

    .line 171
    .line 172
    iget-object v0, v10, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 173
    .line 174
    iget-boolean v0, v0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIsVMEnabled:Z

    .line 175
    .line 176
    invoke-virtual {v2, v0}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLaunchVMEnabled(Z)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 177
    .line 178
    .line 179
    move-result-object v0

    .line 180
    check-cast v0, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 181
    .line 182
    invoke-static {v0, v0}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticOutline0;->m(Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Lcom/android/server/appsearch/external/localstorage/stats/CallStats;

    .line 183
    .line 184
    .line 185
    move-result-object v0

    .line 186
    check-cast v13, Lcom/android/server/appsearch/stats/PlatformLogger;

    .line 187
    .line 188
    invoke-virtual {v13, v0}, Lcom/android/server/appsearch/stats/PlatformLogger;->logStats(Lcom/android/server/appsearch/external/localstorage/stats/CallStats;)V

    .line 189
    .line 190
    .line 191
    :cond_be
    return-void

    .line 192
    :catchall_bf
    move-exception v0

    .line 193
    goto :goto_c3

    .line 194
    :catchall_c1
    move-exception v0

    .line 195
    move v11, v9

    .line 196
    :goto_c3
    if-eqz v10, :cond_107

    .line 197
    .line 198
    invoke-virtual/range {p3 .. p3}, Landroid/app/appsearch/aidl/InvalidateNextPageTokenAidlRequest;->getBinderCallStartTimeMillis()J

    .line 199
    .line 200
    .line 201
    move-result-wide v12

    .line 202
    sub-long v12, p5, v12

    .line 203
    .line 204
    long-to-int v12, v12

    .line 205
    mul-int/lit8 v12, v12, 0x2

    .line 206
    .line 207
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 208
    .line 209
    .line 210
    move-result-wide v13

    .line 211
    sub-long v8, v13, v5

    .line 212
    .line 213
    long-to-int v8, v8

    .line 214
    sub-long v13, v13, p5

    .line 215
    .line 216
    long-to-int v9, v13

    .line 217
    iget-object v13, v10, Lcom/android/server/appsearch/AppSearchUserInstance;->mLogger:Lcom/android/server/appsearch/InternalAppSearchLogger;

    .line 218
    .line 219
    iput-object v1, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mPackageName:Ljava/lang/String;

    .line 220
    .line 221
    iput v11, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mStatusCode:I

    .line 222
    .line 223
    iput v9, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mTotalLatencyMillis:I

    .line 224
    .line 225
    iput-wide v3, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallReceivedTimestampMillis:J

    .line 226
    .line 227
    const/16 v15, 0x15

    .line 228
    .line 229
    iput v15, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallType:I

    .line 230
    .line 231
    sub-long v5, v5, p9

    .line 232
    .line 233
    long-to-int v1, v5

    .line 234
    iput v1, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mExecutorAcquisitionLatencyMillis:I

    .line 235
    .line 236
    iput v8, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mOnExecutorLatencyMillis:I

    .line 237
    .line 238
    iput v12, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mEstimatedBinderLatencyMillis:I

    .line 239
    .line 240
    const/4 v1, 0x0

    .line 241
    iput v1, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsSucceeded:I

    .line 242
    .line 243
    iput v7, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsFailed:I

    .line 244
    .line 245
    iget-object v1, v10, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 246
    .line 247
    iget-boolean v1, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIsVMEnabled:Z

    .line 248
    .line 249
    invoke-virtual {v2, v1}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLaunchVMEnabled(Z)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 250
    .line 251
    .line 252
    move-result-object v1

    .line 253
    check-cast v1, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 254
    .line 255
    invoke-static {v1, v1}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticOutline0;->m(Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Lcom/android/server/appsearch/external/localstorage/stats/CallStats;

    .line 256
    .line 257
    .line 258
    move-result-object v1

    .line 259
    check-cast v13, Lcom/android/server/appsearch/stats/PlatformLogger;

    .line 260
    .line 261
    invoke-virtual {v13, v1}, Lcom/android/server/appsearch/stats/PlatformLogger;->logStats(Lcom/android/server/appsearch/external/localstorage/stats/CallStats;)V

    .line 262
    .line 263
    .line 264
    :cond_107
    throw v0
.end method

.method public final lambda$openBlobForRead$8(Landroid/os/UserHandle;Landroid/app/appsearch/aidl/OpenBlobForReadAidlRequest;ZLjava/lang/String;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;Ljava/lang/String;Landroid/app/appsearch/aidl/IAppSearchResultCallback;JIJJ)V
    .registers 33

    move-object/from16 v1, p4

    move-object/from16 v2, p5

    move-object/from16 v3, p7

    move/from16 v4, p10

    move-wide/from16 v5, p11

    .line 1
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v7

    const/4 v10, 0x0

    .line 2
    :try_start_f
    new-instance v11, Landroid/app/appsearch/AppSearchBatchResult$Builder;

    invoke-direct {v11}, Landroid/app/appsearch/AppSearchBatchResult$Builder;-><init>()V

    move-object/from16 v0, p0

    .line 3
    iget-object v0, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    invoke-static {v0}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmAppSearchUserInstanceManager(Lcom/android/server/appsearch/AppSearchManagerService;)Lcom/android/server/appsearch/AppSearchUserInstanceManager;

    move-result-object v0

    move-object/from16 v12, p1

    invoke-virtual {v0, v12}, Lcom/android/server/appsearch/AppSearchUserInstanceManager;->getUserInstance(Landroid/os/UserHandle;)Lcom/android/server/appsearch/AppSearchUserInstance;

    move-result-object v10

    .line 4
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/OpenBlobForReadAidlRequest;->getBlobHandles()Ljava/util/List;

    move-result-object v12
    :try_end_26
    .catch Ljava/lang/RuntimeException; {:try_start_f .. :try_end_26} :catch_f7
    .catch Ljava/lang/InterruptedException; {:try_start_f .. :try_end_26} :catch_f7
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_f .. :try_end_26} :catch_f7
    .catchall {:try_start_f .. :try_end_26} :catchall_f1

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    .line 5
    :goto_29
    :try_start_29
    invoke-interface {v12}, Ljava/util/List;->size()I

    move-result v0

    if-ge v13, v0, :cond_96

    .line 6
    invoke-interface {v12, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v9, v0

    check-cast v9, Landroid/app/appsearch/AppSearchBlobHandle;
    :try_end_36
    .catch Ljava/lang/RuntimeException; {:try_start_29 .. :try_end_36} :catch_68
    .catch Ljava/lang/InterruptedException; {:try_start_29 .. :try_end_36} :catch_68
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_29 .. :try_end_36} :catch_68
    .catchall {:try_start_29 .. :try_end_36} :catchall_63

    if-eqz p3, :cond_71

    .line 7
    :try_start_38
    iget-object v0, v10, Lcom/android/server/appsearch/AppSearchUserInstance;->mVisibilityChecker:Lcom/android/server/appsearch/visibilitystore/VisibilityCheckerImpl;

    .line 8
    invoke-virtual {v0, v1}, Lcom/android/server/appsearch/visibilitystore/VisibilityCheckerImpl;->doesCallerHaveSystemAccess(Ljava/lang/String;)Z

    move-result v0
    :try_end_3e
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_38 .. :try_end_3e} :catch_6d
    .catch Ljava/io/IOException; {:try_start_38 .. :try_end_3e} :catch_6d
    .catch Ljava/lang/RuntimeException; {:try_start_38 .. :try_end_3e} :catch_68
    .catch Ljava/lang/InterruptedException; {:try_start_38 .. :try_end_3e} :catch_68
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_38 .. :try_end_3e} :catch_68
    .catchall {:try_start_38 .. :try_end_3e} :catchall_63

    move-wide/from16 v16, v7

    .line 9
    :try_start_40
    new-instance v7, Lcom/android/server/appsearch/visibilitystore/FrameworkCallerAccess;

    .line 10
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/OpenBlobForReadAidlRequest;->getCallerAttributionSource()Landroid/app/appsearch/aidl/AppSearchAttributionSource;

    move-result-object v8
    :try_end_46
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_40 .. :try_end_46} :catch_5f
    .catch Ljava/io/IOException; {:try_start_40 .. :try_end_46} :catch_5f
    .catch Ljava/lang/RuntimeException; {:try_start_40 .. :try_end_46} :catch_58
    .catch Ljava/lang/InterruptedException; {:try_start_40 .. :try_end_46} :catch_58
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_40 .. :try_end_46} :catch_58
    .catchall {:try_start_40 .. :try_end_46} :catchall_55

    move-object/from16 p0, v12

    const/4 v12, 0x0

    :try_start_49
    invoke-direct {v7, v8, v0, v12}, Lcom/android/server/appsearch/visibilitystore/FrameworkCallerAccess;-><init>(Landroid/app/appsearch/aidl/AppSearchAttributionSource;ZZ)V

    .line 11
    iget-object v0, v10, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 12
    invoke-virtual {v0, v9, v7, v2}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->globalOpenReadBlob(Landroid/app/appsearch/AppSearchBlobHandle;Lcom/android/server/appsearch/visibilitystore/FrameworkCallerAccess;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Landroid/os/ParcelFileDescriptor;

    move-result-object v0

    move-object/from16 v7, p6

    goto :goto_7d

    :catchall_55
    move-exception v0

    goto/16 :goto_111

    :catch_58
    move-exception v0

    goto/16 :goto_fc

    :catch_5b
    move-exception v0

    :goto_5c
    move-object/from16 v7, p6

    goto :goto_82

    :catch_5f
    move-exception v0

    :goto_60
    move-object/from16 p0, v12

    goto :goto_5c

    :catchall_63
    move-exception v0

    move-wide/from16 v16, v7

    goto/16 :goto_111

    :catch_68
    move-exception v0

    move-wide/from16 v16, v7

    goto/16 :goto_fc

    :catch_6d
    move-exception v0

    move-wide/from16 v16, v7

    goto :goto_60

    :cond_71
    move-wide/from16 v16, v7

    move-object/from16 p0, v12

    .line 13
    iget-object v0, v10, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;
    :try_end_77
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_49 .. :try_end_77} :catch_5b
    .catch Ljava/io/IOException; {:try_start_49 .. :try_end_77} :catch_5b
    .catch Ljava/lang/RuntimeException; {:try_start_49 .. :try_end_77} :catch_58
    .catch Ljava/lang/InterruptedException; {:try_start_49 .. :try_end_77} :catch_58
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_49 .. :try_end_77} :catch_58
    .catchall {:try_start_49 .. :try_end_77} :catchall_55

    move-object/from16 v7, p6

    .line 14
    :try_start_79
    invoke-virtual {v0, v1, v7, v9, v2}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->openReadBlob(Ljava/lang/String;Ljava/lang/String;Landroid/app/appsearch/AppSearchBlobHandle;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Landroid/os/ParcelFileDescriptor;

    move-result-object v0

    .line 15
    :goto_7d
    invoke-virtual {v11, v9, v0}, Landroid/app/appsearch/AppSearchBatchResult$Builder;->setSuccess(Ljava/lang/Object;Ljava/lang/Object;)Landroid/app/appsearch/AppSearchBatchResult$Builder;
    :try_end_80
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_79 .. :try_end_80} :catch_81
    .catch Ljava/io/IOException; {:try_start_79 .. :try_end_80} :catch_81
    .catch Ljava/lang/RuntimeException; {:try_start_79 .. :try_end_80} :catch_58
    .catch Ljava/lang/InterruptedException; {:try_start_79 .. :try_end_80} :catch_58
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_79 .. :try_end_80} :catch_58
    .catchall {:try_start_79 .. :try_end_80} :catchall_55

    goto :goto_8f

    :catch_81
    move-exception v0

    .line 16
    :goto_82
    :try_start_82
    invoke-static {v0}, Landroid/app/appsearch/AppSearchResult;->throwableToFailedResult(Ljava/lang/Throwable;)Landroid/app/appsearch/AppSearchResult;

    move-result-object v0

    .line 17
    invoke-virtual {v11, v9, v0}, Landroid/app/appsearch/AppSearchBatchResult$Builder;->setResult(Ljava/lang/Object;Landroid/app/appsearch/AppSearchResult;)Landroid/app/appsearch/AppSearchBatchResult$Builder;

    .line 18
    invoke-virtual {v0}, Landroid/app/appsearch/AppSearchResult;->getResultCode()I

    move-result v14

    add-int/lit8 v15, v15, 0x1

    :goto_8f
    add-int/lit8 v13, v13, 0x1

    move-object/from16 v12, p0

    move-wide/from16 v7, v16

    goto :goto_29

    :cond_96
    move-wide/from16 v16, v7

    .line 19
    new-instance v0, Landroid/app/appsearch/OpenBlobForReadResponse;

    .line 20
    invoke-virtual {v11}, Landroid/app/appsearch/AppSearchBatchResult$Builder;->build()Landroid/app/appsearch/AppSearchBatchResult;

    move-result-object v7

    invoke-direct {v0, v7}, Landroid/app/appsearch/OpenBlobForReadResponse;-><init>(Landroid/app/appsearch/AppSearchBatchResult;)V

    .line 21
    invoke-static {v0}, Landroid/app/appsearch/aidl/AppSearchResultParcelV2;->fromOpenBlobForReadResponse(Landroid/app/appsearch/OpenBlobForReadResponse;)Landroid/app/appsearch/aidl/AppSearchResultParcelV2;

    move-result-object v0

    .line 22
    invoke-static {v3, v0}, Lcom/android/server/appsearch/util/ServiceImplHelper;->invokeCallbackOnResult(Landroid/app/appsearch/aidl/IAppSearchResultCallback;Landroid/app/appsearch/aidl/AppSearchResultParcelV2;)V
    :try_end_a8
    .catch Ljava/lang/RuntimeException; {:try_start_82 .. :try_end_a8} :catch_58
    .catch Ljava/lang/InterruptedException; {:try_start_82 .. :try_end_a8} :catch_58
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_82 .. :try_end_a8} :catch_58
    .catchall {:try_start_82 .. :try_end_a8} :catchall_55

    if-eqz v10, :cond_110

    .line 23
    :goto_aa
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/OpenBlobForReadAidlRequest;->getBinderCallStartTimeMillis()J

    move-result-wide v7

    sub-long v7, p8, v7

    long-to-int v0, v7

    mul-int/lit8 v0, v0, 0x2

    .line 24
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v7

    sub-long v11, v7, v16

    long-to-int v3, v11

    sub-long v7, v7, p8

    long-to-int v7, v7

    .line 25
    iget-object v8, v10, Lcom/android/server/appsearch/AppSearchUserInstance;->mLogger:Lcom/android/server/appsearch/InternalAppSearchLogger;

    .line 26
    iput-object v1, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mPackageName:Ljava/lang/String;

    .line 27
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/OpenBlobForReadAidlRequest;->getCallingDatabaseName()Ljava/lang/String;

    move-result-object v1

    .line 28
    iput-object v1, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mDatabase:Ljava/lang/String;

    .line 29
    iput v14, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mStatusCode:I

    .line 30
    iput v4, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallType:I

    .line 31
    iput-wide v5, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallReceivedTimestampMillis:J

    .line 32
    iput v7, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mTotalLatencyMillis:I

    sub-long v4, v16, p13

    long-to-int v1, v4

    .line 33
    iput v1, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mExecutorAcquisitionLatencyMillis:I

    .line 34
    iput v3, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mOnExecutorLatencyMillis:I

    .line 35
    iput v0, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mEstimatedBinderLatencyMillis:I

    const/4 v12, 0x0

    .line 36
    iput v12, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsSucceeded:I

    .line 37
    iput v15, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsFailed:I

    .line 38
    iget-object v0, v10, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 39
    iget-boolean v0, v0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIsVMEnabled:Z

    .line 40
    invoke-virtual {v2, v0}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLaunchVMEnabled(Z)Landroid/app/appsearch/stats/BaseStats$Builder;

    move-result-object v0

    check-cast v0, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 41
    invoke-static {v0, v0}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticOutline0;->m(Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Lcom/android/server/appsearch/external/localstorage/stats/CallStats;

    move-result-object v0

    .line 42
    check-cast v8, Lcom/android/server/appsearch/stats/PlatformLogger;

    invoke-virtual {v8, v0}, Lcom/android/server/appsearch/stats/PlatformLogger;->logStats(Lcom/android/server/appsearch/external/localstorage/stats/CallStats;)V

    goto :goto_110

    :catchall_f1
    move-exception v0

    move-wide/from16 v16, v7

    const/4 v14, 0x0

    const/4 v15, 0x0

    goto :goto_111

    :catch_f7
    move-exception v0

    move-wide/from16 v16, v7

    const/4 v14, 0x0

    const/4 v15, 0x0

    :goto_fc
    add-int/lit8 v15, v15, 0x1

    .line 43
    :try_start_fe
    invoke-static {v0}, Landroid/app/appsearch/AppSearchResult;->throwableToFailedResult(Ljava/lang/Throwable;)Landroid/app/appsearch/AppSearchResult;

    move-result-object v0

    .line 44
    invoke-virtual {v0}, Landroid/app/appsearch/AppSearchResult;->getResultCode()I

    move-result v14

    .line 45
    invoke-static {v0}, Landroid/app/appsearch/aidl/AppSearchResultParcelV2;->fromFailedResult(Landroid/app/appsearch/AppSearchResult;)Landroid/app/appsearch/aidl/AppSearchResultParcelV2;

    move-result-object v0

    .line 46
    invoke-static {v3, v0}, Lcom/android/server/appsearch/util/ServiceImplHelper;->invokeCallbackOnResult(Landroid/app/appsearch/aidl/IAppSearchResultCallback;Landroid/app/appsearch/aidl/AppSearchResultParcelV2;)V
    :try_end_10d
    .catchall {:try_start_fe .. :try_end_10d} :catchall_55

    if-eqz v10, :cond_110

    goto :goto_aa

    :cond_110
    :goto_110
    return-void

    :goto_111
    if-eqz v10, :cond_159

    .line 47
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/OpenBlobForReadAidlRequest;->getBinderCallStartTimeMillis()J

    move-result-wide v7

    sub-long v7, p8, v7

    long-to-int v3, v7

    mul-int/lit8 v3, v3, 0x2

    .line 48
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v7

    sub-long v11, v7, v16

    long-to-int v9, v11

    sub-long v7, v7, p8

    long-to-int v7, v7

    .line 49
    iget-object v8, v10, Lcom/android/server/appsearch/AppSearchUserInstance;->mLogger:Lcom/android/server/appsearch/InternalAppSearchLogger;

    .line 50
    iput-object v1, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mPackageName:Ljava/lang/String;

    .line 51
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/OpenBlobForReadAidlRequest;->getCallingDatabaseName()Ljava/lang/String;

    move-result-object v1

    .line 52
    iput-object v1, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mDatabase:Ljava/lang/String;

    .line 53
    iput v14, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mStatusCode:I

    .line 54
    iput v4, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallType:I

    .line 55
    iput-wide v5, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallReceivedTimestampMillis:J

    .line 56
    iput v7, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mTotalLatencyMillis:I

    sub-long v4, v16, p13

    long-to-int v1, v4

    .line 57
    iput v1, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mExecutorAcquisitionLatencyMillis:I

    .line 58
    iput v9, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mOnExecutorLatencyMillis:I

    .line 59
    iput v3, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mEstimatedBinderLatencyMillis:I

    const/4 v12, 0x0

    .line 60
    iput v12, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsSucceeded:I

    .line 61
    iput v15, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsFailed:I

    .line 62
    iget-object v1, v10, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 63
    iget-boolean v1, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIsVMEnabled:Z

    .line 64
    invoke-virtual {v2, v1}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLaunchVMEnabled(Z)Landroid/app/appsearch/stats/BaseStats$Builder;

    move-result-object v1

    check-cast v1, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 65
    invoke-static {v1, v1}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticOutline0;->m(Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Lcom/android/server/appsearch/external/localstorage/stats/CallStats;

    move-result-object v1

    .line 66
    check-cast v8, Lcom/android/server/appsearch/stats/PlatformLogger;

    invoke-virtual {v8, v1}, Lcom/android/server/appsearch/stats/PlatformLogger;->logStats(Lcom/android/server/appsearch/external/localstorage/stats/CallStats;)V

    .line 67
    :cond_159
    throw v0
.end method

.method public final lambda$openBlobForWrite$5(Landroid/os/UserHandle;Landroid/app/appsearch/aidl/OpenBlobForWriteAidlRequest;Ljava/lang/String;Ljava/lang/String;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;Landroid/app/appsearch/aidl/IAppSearchResultCallback;JJJ)V
    .registers 31

    .line 1
    move-object/from16 v1, p0

    .line 2
    .line 3
    move-object/from16 v2, p1

    .line 4
    .line 5
    move-object/from16 v3, p3

    .line 6
    .line 7
    move-object/from16 v4, p5

    .line 8
    .line 9
    move-object/from16 v5, p6

    .line 10
    .line 11
    move-wide/from16 v6, p9

    .line 12
    .line 13
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 14
    .line 15
    .line 16
    move-result-wide v8

    .line 17
    const/4 v12, 0x0

    .line 18
    :try_start_11
    new-instance v13, Landroid/app/appsearch/AppSearchBatchResult$Builder;

    .line 19
    .line 20
    invoke-direct {v13}, Landroid/app/appsearch/AppSearchBatchResult$Builder;-><init>()V

    .line 21
    .line 22
    .line 23
    iget-object v0, v1, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 24
    .line 25
    invoke-static {v0}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmAppSearchUserInstanceManager(Lcom/android/server/appsearch/AppSearchManagerService;)Lcom/android/server/appsearch/AppSearchUserInstanceManager;

    .line 26
    .line 27
    .line 28
    move-result-object v0

    .line 29
    invoke-virtual {v0, v2}, Lcom/android/server/appsearch/AppSearchUserInstanceManager;->getUserInstance(Landroid/os/UserHandle;)Lcom/android/server/appsearch/AppSearchUserInstance;

    .line 30
    .line 31
    .line 32
    move-result-object v12

    .line 33
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/OpenBlobForWriteAidlRequest;->getBlobHandles()Ljava/util/List;

    .line 34
    .line 35
    .line 36
    move-result-object v14
    :try_end_24
    .catch Ljava/lang/RuntimeException; {:try_start_11 .. :try_end_24} :catch_d1
    .catch Ljava/lang/InterruptedException; {:try_start_11 .. :try_end_24} :catch_d1
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_11 .. :try_end_24} :catch_d1
    .catchall {:try_start_11 .. :try_end_24} :catchall_cb

    .line 37
    const/4 v10, 0x0

    .line 38
    const/4 v11, 0x0

    .line 39
    const/4 v15, 0x0

    .line 40
    :goto_27
    :try_start_27
    invoke-interface {v14}, Ljava/util/List;->size()I

    .line 41
    .line 42
    .line 43
    move-result v0

    .line 44
    if-ge v15, v0, :cond_69

    .line 45
    .line 46
    invoke-interface {v14, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 47
    .line 48
    .line 49
    move-result-object v0
    :try_end_31
    .catch Ljava/lang/RuntimeException; {:try_start_27 .. :try_end_31} :catch_65
    .catch Ljava/lang/InterruptedException; {:try_start_27 .. :try_end_31} :catch_65
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_27 .. :try_end_31} :catch_65
    .catchall {:try_start_27 .. :try_end_31} :catchall_60

    .line 50
    move-wide/from16 v16, v8

    .line 51
    .line 52
    :try_start_33
    move-object v8, v0

    .line 53
    check-cast v8, Landroid/app/appsearch/AppSearchBlobHandle;
    :try_end_36
    .catch Ljava/lang/RuntimeException; {:try_start_33 .. :try_end_36} :catch_45
    .catch Ljava/lang/InterruptedException; {:try_start_33 .. :try_end_36} :catch_45
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_33 .. :try_end_36} :catch_45
    .catchall {:try_start_33 .. :try_end_36} :catchall_42

    .line 54
    .line 55
    :try_start_36
    iget-object v0, v12, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;
    :try_end_38
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_36 .. :try_end_38} :catch_4a
    .catch Ljava/io/IOException; {:try_start_36 .. :try_end_38} :catch_4a
    .catch Ljava/lang/RuntimeException; {:try_start_36 .. :try_end_38} :catch_45
    .catch Ljava/lang/InterruptedException; {:try_start_36 .. :try_end_38} :catch_45
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_36 .. :try_end_38} :catch_45
    .catchall {:try_start_36 .. :try_end_38} :catchall_42

    .line 56
    .line 57
    move-object/from16 v9, p4

    .line 58
    .line 59
    :try_start_3a
    invoke-virtual {v0, v3, v9, v8, v4}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->openWriteBlob(Ljava/lang/String;Ljava/lang/String;Landroid/app/appsearch/AppSearchBlobHandle;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Landroid/os/ParcelFileDescriptor;

    .line 60
    .line 61
    .line 62
    move-result-object v0

    .line 63
    invoke-virtual {v13, v8, v0}, Landroid/app/appsearch/AppSearchBatchResult$Builder;->setSuccess(Ljava/lang/Object;Ljava/lang/Object;)Landroid/app/appsearch/AppSearchBatchResult$Builder;
    :try_end_41
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_3a .. :try_end_41} :catch_48
    .catch Ljava/io/IOException; {:try_start_3a .. :try_end_41} :catch_48
    .catch Ljava/lang/RuntimeException; {:try_start_3a .. :try_end_41} :catch_45
    .catch Ljava/lang/InterruptedException; {:try_start_3a .. :try_end_41} :catch_45
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_3a .. :try_end_41} :catch_45
    .catchall {:try_start_3a .. :try_end_41} :catchall_42

    .line 64
    .line 65
    .line 66
    goto :goto_5b

    .line 67
    :catchall_42
    move-exception v0

    .line 68
    goto/16 :goto_eb

    .line 69
    .line 70
    :catch_45
    move-exception v0

    .line 71
    goto/16 :goto_d6

    .line 72
    .line 73
    :catch_48
    move-exception v0

    .line 74
    goto :goto_4d

    .line 75
    :catch_4a
    move-exception v0

    .line 76
    move-object/from16 v9, p4

    .line 77
    .line 78
    :goto_4d
    :try_start_4d
    invoke-static {v0}, Landroid/app/appsearch/AppSearchResult;->throwableToFailedResult(Ljava/lang/Throwable;)Landroid/app/appsearch/AppSearchResult;

    .line 79
    .line 80
    .line 81
    move-result-object v0

    .line 82
    invoke-virtual {v13, v8, v0}, Landroid/app/appsearch/AppSearchBatchResult$Builder;->setResult(Ljava/lang/Object;Landroid/app/appsearch/AppSearchResult;)Landroid/app/appsearch/AppSearchBatchResult$Builder;

    .line 83
    .line 84
    .line 85
    invoke-virtual {v0}, Landroid/app/appsearch/AppSearchResult;->getResultCode()I

    .line 86
    .line 87
    .line 88
    move-result v0

    .line 89
    add-int/lit8 v10, v10, 0x1

    .line 90
    .line 91
    move v11, v0

    .line 92
    :goto_5b
    add-int/lit8 v15, v15, 0x1

    .line 93
    .line 94
    move-wide/from16 v8, v16

    .line 95
    .line 96
    goto :goto_27

    .line 97
    :catchall_60
    move-exception v0

    .line 98
    move-wide/from16 v16, v8

    .line 99
    .line 100
    goto/16 :goto_eb

    .line 101
    .line 102
    :catch_65
    move-exception v0

    .line 103
    move-wide/from16 v16, v8

    .line 104
    .line 105
    goto :goto_d6

    .line 106
    :cond_69
    move-wide/from16 v16, v8

    .line 107
    .line 108
    new-instance v0, Landroid/app/appsearch/OpenBlobForWriteResponse;

    .line 109
    .line 110
    invoke-virtual {v13}, Landroid/app/appsearch/AppSearchBatchResult$Builder;->build()Landroid/app/appsearch/AppSearchBatchResult;

    .line 111
    .line 112
    .line 113
    move-result-object v8

    .line 114
    invoke-direct {v0, v8}, Landroid/app/appsearch/OpenBlobForWriteResponse;-><init>(Landroid/app/appsearch/AppSearchBatchResult;)V

    .line 115
    .line 116
    .line 117
    invoke-static {v0}, Landroid/app/appsearch/aidl/AppSearchResultParcelV2;->fromOpenBlobForWriteResponse(Landroid/app/appsearch/OpenBlobForWriteResponse;)Landroid/app/appsearch/aidl/AppSearchResultParcelV2;

    .line 118
    .line 119
    .line 120
    move-result-object v0

    .line 121
    invoke-static {v5, v0}, Lcom/android/server/appsearch/util/ServiceImplHelper;->invokeCallbackOnResult(Landroid/app/appsearch/aidl/IAppSearchResultCallback;Landroid/app/appsearch/aidl/AppSearchResultParcelV2;)V
    :try_end_7b
    .catch Ljava/lang/RuntimeException; {:try_start_4d .. :try_end_7b} :catch_45
    .catch Ljava/lang/InterruptedException; {:try_start_4d .. :try_end_7b} :catch_45
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_4d .. :try_end_7b} :catch_45
    .catchall {:try_start_4d .. :try_end_7b} :catchall_42

    .line 122
    .line 123
    .line 124
    if-eqz v12, :cond_ea

    .line 125
    .line 126
    :goto_7d
    iget-object v0, v1, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 127
    .line 128
    invoke-static {v0, v2}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$mdropStorageInfoCacheForUser(Lcom/android/server/appsearch/AppSearchManagerService;Landroid/os/UserHandle;)V

    .line 129
    .line 130
    .line 131
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/OpenBlobForWriteAidlRequest;->getBinderCallStartTimeMillis()J

    .line 132
    .line 133
    .line 134
    move-result-wide v0

    .line 135
    sub-long v0, p7, v0

    .line 136
    .line 137
    long-to-int v0, v0

    .line 138
    mul-int/lit8 v0, v0, 0x2

    .line 139
    .line 140
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 141
    .line 142
    .line 143
    move-result-wide v1

    .line 144
    sub-long v8, v1, v16

    .line 145
    .line 146
    long-to-int v5, v8

    .line 147
    sub-long v1, v1, p7

    .line 148
    .line 149
    long-to-int v1, v1

    .line 150
    iget-object v2, v12, Lcom/android/server/appsearch/AppSearchUserInstance;->mLogger:Lcom/android/server/appsearch/InternalAppSearchLogger;

    .line 151
    .line 152
    iput-object v3, v4, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mPackageName:Ljava/lang/String;

    .line 153
    .line 154
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/OpenBlobForWriteAidlRequest;->getCallingDatabaseName()Ljava/lang/String;

    .line 155
    .line 156
    .line 157
    move-result-object v3

    .line 158
    iput-object v3, v4, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mDatabase:Ljava/lang/String;

    .line 159
    .line 160
    const/16 v3, 0x20

    .line 161
    .line 162
    iput v3, v4, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallType:I

    .line 163
    .line 164
    iput v11, v4, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mStatusCode:I

    .line 165
    .line 166
    iput-wide v6, v4, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallReceivedTimestampMillis:J

    .line 167
    .line 168
    iput v1, v4, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mTotalLatencyMillis:I

    .line 169
    .line 170
    sub-long v8, v16, p11

    .line 171
    .line 172
    long-to-int v1, v8

    .line 173
    iput v1, v4, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mExecutorAcquisitionLatencyMillis:I

    .line 174
    .line 175
    iput v5, v4, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mOnExecutorLatencyMillis:I

    .line 176
    .line 177
    iput v0, v4, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mEstimatedBinderLatencyMillis:I

    .line 178
    .line 179
    const/4 v1, 0x0

    .line 180
    iput v1, v4, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsSucceeded:I

    .line 181
    .line 182
    iput v10, v4, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsFailed:I

    .line 183
    .line 184
    iget-object v0, v12, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 185
    .line 186
    iget-boolean v0, v0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIsVMEnabled:Z

    .line 187
    .line 188
    invoke-virtual {v4, v0}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLaunchVMEnabled(Z)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 189
    .line 190
    .line 191
    move-result-object v0

    .line 192
    check-cast v0, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 193
    .line 194
    invoke-static {v0, v0}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticOutline0;->m(Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Lcom/android/server/appsearch/external/localstorage/stats/CallStats;

    .line 195
    .line 196
    .line 197
    move-result-object v0

    .line 198
    check-cast v2, Lcom/android/server/appsearch/stats/PlatformLogger;

    .line 199
    .line 200
    invoke-virtual {v2, v0}, Lcom/android/server/appsearch/stats/PlatformLogger;->logStats(Lcom/android/server/appsearch/external/localstorage/stats/CallStats;)V

    .line 201
    .line 202
    .line 203
    goto :goto_ea

    .line 204
    :catchall_cb
    move-exception v0

    .line 205
    move-wide/from16 v16, v8

    .line 206
    .line 207
    const/4 v10, 0x0

    .line 208
    const/4 v11, 0x0

    .line 209
    goto :goto_eb

    .line 210
    :catch_d1
    move-exception v0

    .line 211
    move-wide/from16 v16, v8

    .line 212
    .line 213
    const/4 v10, 0x0

    .line 214
    const/4 v11, 0x0

    .line 215
    :goto_d6
    add-int/lit8 v10, v10, 0x1

    .line 216
    .line 217
    :try_start_d8
    invoke-static {v0}, Landroid/app/appsearch/AppSearchResult;->throwableToFailedResult(Ljava/lang/Throwable;)Landroid/app/appsearch/AppSearchResult;

    .line 218
    .line 219
    .line 220
    move-result-object v0

    .line 221
    invoke-virtual {v0}, Landroid/app/appsearch/AppSearchResult;->getResultCode()I

    .line 222
    .line 223
    .line 224
    move-result v11

    .line 225
    invoke-static {v0}, Landroid/app/appsearch/aidl/AppSearchResultParcelV2;->fromFailedResult(Landroid/app/appsearch/AppSearchResult;)Landroid/app/appsearch/aidl/AppSearchResultParcelV2;

    .line 226
    .line 227
    .line 228
    move-result-object v0

    .line 229
    invoke-static {v5, v0}, Lcom/android/server/appsearch/util/ServiceImplHelper;->invokeCallbackOnResult(Landroid/app/appsearch/aidl/IAppSearchResultCallback;Landroid/app/appsearch/aidl/AppSearchResultParcelV2;)V
    :try_end_e7
    .catchall {:try_start_d8 .. :try_end_e7} :catchall_42

    .line 230
    .line 231
    .line 232
    if-eqz v12, :cond_ea

    .line 233
    .line 234
    goto :goto_7d

    .line 235
    :cond_ea
    :goto_ea
    return-void

    .line 236
    :goto_eb
    if-eqz v12, :cond_13a

    .line 237
    .line 238
    iget-object v1, v1, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 239
    .line 240
    invoke-static {v1, v2}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$mdropStorageInfoCacheForUser(Lcom/android/server/appsearch/AppSearchManagerService;Landroid/os/UserHandle;)V

    .line 241
    .line 242
    .line 243
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/OpenBlobForWriteAidlRequest;->getBinderCallStartTimeMillis()J

    .line 244
    .line 245
    .line 246
    move-result-wide v1

    .line 247
    sub-long v1, p7, v1

    .line 248
    .line 249
    long-to-int v1, v1

    .line 250
    mul-int/lit8 v1, v1, 0x2

    .line 251
    .line 252
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 253
    .line 254
    .line 255
    move-result-wide v8

    .line 256
    sub-long v13, v8, v16

    .line 257
    .line 258
    long-to-int v2, v13

    .line 259
    sub-long v8, v8, p7

    .line 260
    .line 261
    long-to-int v5, v8

    .line 262
    iget-object v8, v12, Lcom/android/server/appsearch/AppSearchUserInstance;->mLogger:Lcom/android/server/appsearch/InternalAppSearchLogger;

    .line 263
    .line 264
    iput-object v3, v4, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mPackageName:Ljava/lang/String;

    .line 265
    .line 266
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/OpenBlobForWriteAidlRequest;->getCallingDatabaseName()Ljava/lang/String;

    .line 267
    .line 268
    .line 269
    move-result-object v3

    .line 270
    iput-object v3, v4, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mDatabase:Ljava/lang/String;

    .line 271
    .line 272
    const/16 v3, 0x20

    .line 273
    .line 274
    iput v3, v4, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallType:I

    .line 275
    .line 276
    iput v11, v4, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mStatusCode:I

    .line 277
    .line 278
    iput-wide v6, v4, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallReceivedTimestampMillis:J

    .line 279
    .line 280
    iput v5, v4, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mTotalLatencyMillis:I

    .line 281
    .line 282
    sub-long v5, v16, p11

    .line 283
    .line 284
    long-to-int v3, v5

    .line 285
    iput v3, v4, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mExecutorAcquisitionLatencyMillis:I

    .line 286
    .line 287
    iput v2, v4, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mOnExecutorLatencyMillis:I

    .line 288
    .line 289
    iput v1, v4, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mEstimatedBinderLatencyMillis:I

    .line 290
    .line 291
    const/4 v1, 0x0

    .line 292
    iput v1, v4, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsSucceeded:I

    .line 293
    .line 294
    iput v10, v4, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsFailed:I

    .line 295
    .line 296
    iget-object v1, v12, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 297
    .line 298
    iget-boolean v1, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIsVMEnabled:Z

    .line 299
    .line 300
    invoke-virtual {v4, v1}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLaunchVMEnabled(Z)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 301
    .line 302
    .line 303
    move-result-object v1

    .line 304
    check-cast v1, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 305
    .line 306
    invoke-static {v1, v1}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticOutline0;->m(Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Lcom/android/server/appsearch/external/localstorage/stats/CallStats;

    .line 307
    .line 308
    .line 309
    move-result-object v1

    .line 310
    check-cast v8, Lcom/android/server/appsearch/stats/PlatformLogger;

    .line 311
    .line 312
    invoke-virtual {v8, v1}, Lcom/android/server/appsearch/stats/PlatformLogger;->logStats(Lcom/android/server/appsearch/external/localstorage/stats/CallStats;)V

    .line 313
    .line 314
    .line 315
    :cond_13a
    throw v0
.end method

.method public final lambda$putDocuments$3(Landroid/os/UserHandle;Landroid/app/appsearch/aidl/PutDocumentsAidlRequest;Ljava/lang/String;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;Landroid/app/appsearch/aidl/IAppSearchBatchResultCallback;JJJ)V
    .registers 32

    .line 1
    move-object/from16 v1, p0

    .line 2
    .line 3
    move-object/from16 v5, p1

    .line 4
    .line 5
    move-object/from16 v15, p5

    .line 6
    .line 7
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 8
    .line 9
    .line 10
    move-result-wide v16

    .line 11
    const/4 v2, 0x3

    .line 12
    const/16 v18, 0x0

    .line 13
    .line 14
    const/4 v3, 0x0

    .line 15
    :try_start_e
    new-instance v10, Landroid/app/appsearch/AppSearchBatchResult$Builder;

    .line 16
    .line 17
    invoke-direct {v10}, Landroid/app/appsearch/AppSearchBatchResult$Builder;-><init>()V

    .line 18
    .line 19
    .line 20
    iget-object v0, v1, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 21
    .line 22
    invoke-static {v0}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmAppSearchUserInstanceManager(Lcom/android/server/appsearch/AppSearchManagerService;)Lcom/android/server/appsearch/AppSearchUserInstanceManager;

    .line 23
    .line 24
    .line 25
    move-result-object v0

    .line 26
    invoke-virtual {v0, v5}, Lcom/android/server/appsearch/AppSearchUserInstanceManager;->getUserInstance(Landroid/os/UserHandle;)Lcom/android/server/appsearch/AppSearchUserInstance;

    .line 27
    .line 28
    .line 29
    move-result-object v4
    :try_end_1d
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_e .. :try_end_1d} :catch_281
    .catch Ljava/lang/RuntimeException; {:try_start_e .. :try_end_1d} :catch_281
    .catch Ljava/lang/InterruptedException; {:try_start_e .. :try_end_1d} :catch_281
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_e .. :try_end_1d} :catch_281
    .catchall {:try_start_e .. :try_end_1d} :catchall_275

    .line 30
    :try_start_1d
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/PutDocumentsAidlRequest;->getDocumentsParcel()Landroid/app/appsearch/aidl/DocumentsParcel;

    .line 31
    .line 32
    .line 33
    move-result-object v0

    .line 34
    invoke-virtual {v0}, Landroid/app/appsearch/aidl/DocumentsParcel;->getDocumentParcels()Ljava/util/List;

    .line 35
    .line 36
    .line 37
    move-result-object v0

    .line 38
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/PutDocumentsAidlRequest;->getDocumentsParcel()Landroid/app/appsearch/aidl/DocumentsParcel;

    .line 39
    .line 40
    .line 41
    move-result-object v6

    .line 42
    invoke-virtual {v6}, Landroid/app/appsearch/aidl/DocumentsParcel;->getTakenActionGenericDocumentParcels()Ljava/util/List;

    .line 43
    .line 44
    .line 45
    move-result-object v6

    .line 46
    invoke-interface {v6}, Ljava/util/List;->isEmpty()Z

    .line 47
    .line 48
    .line 49
    move-result v7
    :try_end_31
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_1d .. :try_end_31} :catch_26b
    .catch Ljava/lang/RuntimeException; {:try_start_1d .. :try_end_31} :catch_26b
    .catch Ljava/lang/InterruptedException; {:try_start_1d .. :try_end_31} :catch_26b
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_1d .. :try_end_31} :catch_26b
    .catchall {:try_start_1d .. :try_end_31} :catchall_261

    .line 50
    if-nez v7, :cond_5c

    .line 51
    .line 52
    :try_start_33
    new-instance v7, Ljava/util/ArrayList;

    .line 53
    .line 54
    invoke-interface {v6}, Ljava/util/List;->size()I

    .line 55
    .line 56
    .line 57
    move-result v8

    .line 58
    invoke-direct {v7, v8}, Ljava/util/ArrayList;-><init>(I)V
    :try_end_3c
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_33 .. :try_end_3c} :catch_4d
    .catch Ljava/lang/RuntimeException; {:try_start_33 .. :try_end_3c} :catch_4d
    .catch Ljava/lang/InterruptedException; {:try_start_33 .. :try_end_3c} :catch_4d
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_33 .. :try_end_3c} :catch_4d
    .catchall {:try_start_33 .. :try_end_3c} :catchall_3e

    .line 59
    .line 60
    .line 61
    move-object v3, v7

    .line 62
    goto :goto_5c

    .line 63
    :catchall_3e
    move-exception v0

    .line 64
    move-object/from16 v7, p3

    .line 65
    .line 66
    move-object/from16 v14, p4

    .line 67
    .line 68
    move-wide/from16 v12, p8

    .line 69
    .line 70
    move-object v6, v3

    .line 71
    move-object v3, v4

    .line 72
    :goto_47
    move/from16 v2, v18

    .line 73
    .line 74
    move v4, v2

    .line 75
    move v8, v4

    .line 76
    goto/16 :goto_310

    .line 77
    .line 78
    :catch_4d
    move-exception v0

    .line 79
    move-object/from16 v7, p3

    .line 80
    .line 81
    move-object/from16 v14, p4

    .line 82
    .line 83
    move-wide/from16 v11, p8

    .line 84
    .line 85
    move v10, v2

    .line 86
    move-object v6, v3

    .line 87
    move-object v3, v4

    .line 88
    :goto_57
    move/from16 v2, v18

    .line 89
    .line 90
    move v4, v2

    .line 91
    goto/16 :goto_28c

    .line 92
    .line 93
    :cond_5c
    :goto_5c
    :try_start_5c
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    .line 94
    .line 95
    .line 96
    move-result v7
    :try_end_60
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_5c .. :try_end_60} :catch_25b
    .catch Ljava/lang/RuntimeException; {:try_start_5c .. :try_end_60} :catch_25b
    .catch Ljava/lang/InterruptedException; {:try_start_5c .. :try_end_60} :catch_25b
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_5c .. :try_end_60} :catch_25b
    .catchall {:try_start_5c .. :try_end_60} :catchall_255

    .line 97
    if-eqz v7, :cond_76

    .line 98
    .line 99
    :try_start_62
    invoke-interface {v6}, Ljava/util/List;->isEmpty()Z

    .line 100
    .line 101
    .line 102
    move-result v7
    :try_end_66
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_62 .. :try_end_66} :catch_4d
    .catch Ljava/lang/RuntimeException; {:try_start_62 .. :try_end_66} :catch_4d
    .catch Ljava/lang/InterruptedException; {:try_start_62 .. :try_end_66} :catch_4d
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_62 .. :try_end_66} :catch_4d
    .catchall {:try_start_62 .. :try_end_66} :catchall_3e

    .line 103
    if-nez v7, :cond_69

    .line 104
    .line 105
    goto :goto_76

    .line 106
    :cond_69
    move-object/from16 v7, p3

    .line 107
    .line 108
    move-object/from16 v14, p4

    .line 109
    .line 110
    move-wide/from16 v11, p8

    .line 111
    .line 112
    move-object/from16 v19, v3

    .line 113
    .line 114
    move-object v13, v4

    .line 115
    move-object v0, v10

    .line 116
    move v10, v2

    .line 117
    goto/16 :goto_ed

    .line 118
    .line 119
    :cond_76
    :goto_76
    :try_start_76
    new-instance v9, Ljava/util/ArrayList;

    .line 120
    .line 121
    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    .line 122
    .line 123
    .line 124
    move/from16 v7, v18

    .line 125
    .line 126
    :goto_7d
    invoke-interface {v0}, Ljava/util/List;->size()I

    .line 127
    .line 128
    .line 129
    move-result v8
    :try_end_81
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_76 .. :try_end_81} :catch_25b
    .catch Ljava/lang/RuntimeException; {:try_start_76 .. :try_end_81} :catch_25b
    .catch Ljava/lang/InterruptedException; {:try_start_76 .. :try_end_81} :catch_25b
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_76 .. :try_end_81} :catch_25b
    .catchall {:try_start_76 .. :try_end_81} :catchall_255

    .line 130
    if-ge v7, v8, :cond_94

    .line 131
    .line 132
    :try_start_83
    new-instance v8, Landroid/app/appsearch/GenericDocument;

    .line 133
    .line 134
    invoke-interface {v0, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 135
    .line 136
    .line 137
    move-result-object v11

    .line 138
    check-cast v11, Landroid/app/appsearch/safeparcel/GenericDocumentParcel;

    .line 139
    .line 140
    invoke-direct {v8, v11}, Landroid/app/appsearch/GenericDocument;-><init>(Landroid/app/appsearch/safeparcel/GenericDocumentParcel;)V

    .line 141
    .line 142
    .line 143
    invoke-interface {v9, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_91
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_83 .. :try_end_91} :catch_4d
    .catch Ljava/lang/RuntimeException; {:try_start_83 .. :try_end_91} :catch_4d
    .catch Ljava/lang/InterruptedException; {:try_start_83 .. :try_end_91} :catch_4d
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_83 .. :try_end_91} :catch_4d
    .catchall {:try_start_83 .. :try_end_91} :catchall_3e

    .line 144
    .line 145
    .line 146
    add-int/lit8 v7, v7, 0x1

    .line 147
    .line 148
    goto :goto_7d

    .line 149
    :cond_94
    move/from16 v0, v18

    .line 150
    .line 151
    :goto_96
    :try_start_96
    invoke-interface {v6}, Ljava/util/List;->size()I

    .line 152
    .line 153
    .line 154
    move-result v7
    :try_end_9a
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_96 .. :try_end_9a} :catch_25b
    .catch Ljava/lang/RuntimeException; {:try_start_96 .. :try_end_9a} :catch_25b
    .catch Ljava/lang/InterruptedException; {:try_start_96 .. :try_end_9a} :catch_25b
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_96 .. :try_end_9a} :catch_25b
    .catchall {:try_start_96 .. :try_end_9a} :catchall_255

    .line 155
    if-ge v0, v7, :cond_b0

    .line 156
    .line 157
    :try_start_9c
    new-instance v7, Landroid/app/appsearch/GenericDocument;

    .line 158
    .line 159
    invoke-interface {v6, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 160
    .line 161
    .line 162
    move-result-object v8

    .line 163
    check-cast v8, Landroid/app/appsearch/safeparcel/GenericDocumentParcel;

    .line 164
    .line 165
    invoke-direct {v7, v8}, Landroid/app/appsearch/GenericDocument;-><init>(Landroid/app/appsearch/safeparcel/GenericDocumentParcel;)V

    .line 166
    .line 167
    .line 168
    invoke-interface {v9, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 169
    .line 170
    .line 171
    invoke-interface {v3, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_ad
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_9c .. :try_end_ad} :catch_4d
    .catch Ljava/lang/RuntimeException; {:try_start_9c .. :try_end_ad} :catch_4d
    .catch Ljava/lang/InterruptedException; {:try_start_9c .. :try_end_ad} :catch_4d
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_9c .. :try_end_ad} :catch_4d
    .catchall {:try_start_9c .. :try_end_ad} :catchall_3e

    .line 172
    .line 173
    .line 174
    add-int/lit8 v0, v0, 0x1

    .line 175
    .line 176
    goto :goto_96

    .line 177
    :cond_b0
    :try_start_b0
    iget-object v6, v4, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 178
    .line 179
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/PutDocumentsAidlRequest;->getDatabaseName()Ljava/lang/String;

    .line 180
    .line 181
    .line 182
    move-result-object v8

    .line 183
    iget-object v12, v4, Lcom/android/server/appsearch/AppSearchUserInstance;->mLogger:Lcom/android/server/appsearch/InternalAppSearchLogger;

    .line 184
    .line 185
    sget-object v13, Lcom/android/server/appsearch/icing/proto/PersistType$Code;->UNKNOWN:Lcom/android/server/appsearch/icing/proto/PersistType$Code;
    :try_end_ba
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_b0 .. :try_end_ba} :catch_25b
    .catch Ljava/lang/RuntimeException; {:try_start_b0 .. :try_end_ba} :catch_25b
    .catch Ljava/lang/InterruptedException; {:try_start_b0 .. :try_end_ba} :catch_25b
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_b0 .. :try_end_ba} :catch_25b
    .catchall {:try_start_b0 .. :try_end_ba} :catchall_255

    .line 186
    .line 187
    const/4 v11, 0x1

    .line 188
    move-object/from16 v7, p3

    .line 189
    .line 190
    move-object/from16 v14, p4

    .line 191
    .line 192
    :try_start_bf
    invoke-virtual/range {v6 .. v14}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->batchPutDocuments(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Landroid/app/appsearch/AppSearchBatchResult$Builder;ZLcom/android/server/appsearch/InternalAppSearchLogger;Lcom/android/server/appsearch/icing/proto/PersistType$Code;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V
    :try_end_c2
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_bf .. :try_end_c2} :catch_24e
    .catch Ljava/lang/RuntimeException; {:try_start_bf .. :try_end_c2} :catch_24e
    .catch Ljava/lang/InterruptedException; {:try_start_bf .. :try_end_c2} :catch_24e
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_bf .. :try_end_c2} :catch_24e
    .catchall {:try_start_bf .. :try_end_c2} :catchall_247

    .line 193
    .line 194
    .line 195
    move v6, v2

    .line 196
    :try_start_c3
    iget-object v2, v1, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 197
    .line 198
    invoke-static {v2}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmAppSearchConfig(Lcom/android/server/appsearch/AppSearchManagerService;)Lcom/android/server/appsearch/ServiceAppSearchConfig;

    .line 199
    .line 200
    .line 201
    move-result-object v0
    :try_end_c9
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_c3 .. :try_end_c9} :catch_23e
    .catch Ljava/lang/RuntimeException; {:try_start_c3 .. :try_end_c9} :catch_23e
    .catch Ljava/lang/InterruptedException; {:try_start_c3 .. :try_end_c9} :catch_23e
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_c3 .. :try_end_c9} :catch_23e
    .catchall {:try_start_c3 .. :try_end_c9} :catchall_235

    .line 202
    :try_start_c9
    check-cast v0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;

    .line 203
    .line 204
    invoke-virtual {v0}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->getLightweightPersistType()Lcom/android/server/appsearch/icing/proto/PersistType$Code;

    .line 205
    .line 206
    .line 207
    move-result-object v0
    :try_end_cf
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_c9 .. :try_end_cf} :catch_22d
    .catch Ljava/lang/RuntimeException; {:try_start_c9 .. :try_end_cf} :catch_22d
    .catch Ljava/lang/InterruptedException; {:try_start_c9 .. :try_end_cf} :catch_22d
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_c9 .. :try_end_cf} :catch_22d
    .catchall {:try_start_c9 .. :try_end_cf} :catchall_225

    .line 208
    :try_start_cf
    iget-object v7, v1, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 209
    .line 210
    invoke-static {v7}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmAppSearchConfig(Lcom/android/server/appsearch/AppSearchManagerService;)Lcom/android/server/appsearch/ServiceAppSearchConfig;

    .line 211
    .line 212
    .line 213
    move-result-object v7
    :try_end_d5
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_cf .. :try_end_d5} :catch_23e
    .catch Ljava/lang/RuntimeException; {:try_start_cf .. :try_end_d5} :catch_23e
    .catch Ljava/lang/InterruptedException; {:try_start_cf .. :try_end_d5} :catch_23e
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_cf .. :try_end_d5} :catch_23e
    .catchall {:try_start_cf .. :try_end_d5} :catchall_235

    .line 214
    :try_start_d5
    check-cast v7, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;

    .line 215
    .line 216
    invoke-virtual {v7}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->getCachedPersistDelayMillis()J

    .line 217
    .line 218
    .line 219
    move-result-wide v7
    :try_end_db
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_d5 .. :try_end_db} :catch_22d
    .catch Ljava/lang/RuntimeException; {:try_start_d5 .. :try_end_db} :catch_22d
    .catch Ljava/lang/InterruptedException; {:try_start_d5 .. :try_end_db} :catch_22d
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_d5 .. :try_end_db} :catch_22d
    .catchall {:try_start_d5 .. :try_end_db} :catchall_225

    .line 220
    const/4 v9, 0x0

    .line 221
    move-object v11, v4

    .line 222
    const/4 v4, 0x3

    .line 223
    move v12, v6

    .line 224
    move-object v6, v0

    .line 225
    move-object v0, v10

    .line 226
    move v10, v12

    .line 227
    move-object/from16 v19, v3

    .line 228
    .line 229
    move-object v13, v11

    .line 230
    move-object/from16 v3, p3

    .line 231
    .line 232
    move-wide/from16 v11, p8

    .line 233
    .line 234
    :try_start_e9
    invoke-static/range {v2 .. v9}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$mmaybeSchedulePersistToDisk(Lcom/android/server/appsearch/AppSearchManagerService;Ljava/lang/String;ILandroid/os/UserHandle;Lcom/android/server/appsearch/icing/proto/PersistType$Code;JZ)V
    :try_end_ec
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_e9 .. :try_end_ec} :catch_222
    .catch Ljava/lang/RuntimeException; {:try_start_e9 .. :try_end_ec} :catch_222
    .catch Ljava/lang/InterruptedException; {:try_start_e9 .. :try_end_ec} :catch_222
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_e9 .. :try_end_ec} :catch_222
    .catchall {:try_start_e9 .. :try_end_ec} :catchall_21f

    .line 235
    .line 236
    .line 237
    move-object v7, v3

    .line 238
    :goto_ed
    :try_start_ed
    invoke-virtual {v0}, Landroid/app/appsearch/AppSearchBatchResult$Builder;->build()Landroid/app/appsearch/AppSearchBatchResult;

    .line 239
    .line 240
    .line 241
    move-result-object v0

    .line 242
    invoke-virtual {v0}, Landroid/app/appsearch/AppSearchBatchResult;->getSuccesses()Ljava/util/Map;

    .line 243
    .line 244
    .line 245
    move-result-object v2

    .line 246
    invoke-interface {v2}, Ljava/util/Map;->size()I

    .line 247
    .line 248
    .line 249
    move-result v2
    :try_end_f9
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_ed .. :try_end_f9} :catch_219
    .catch Ljava/lang/RuntimeException; {:try_start_ed .. :try_end_f9} :catch_219
    .catch Ljava/lang/InterruptedException; {:try_start_ed .. :try_end_f9} :catch_219
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_ed .. :try_end_f9} :catch_219
    .catchall {:try_start_ed .. :try_end_f9} :catchall_211

    .line 250
    :try_start_f9
    invoke-virtual {v0}, Landroid/app/appsearch/AppSearchBatchResult;->getFailures()Ljava/util/Map;

    .line 251
    .line 252
    .line 253
    move-result-object v3

    .line 254
    invoke-interface {v3}, Ljava/util/Map;->size()I

    .line 255
    .line 256
    .line 257
    move-result v4
    :try_end_101
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_f9 .. :try_end_101} :catch_209
    .catch Ljava/lang/RuntimeException; {:try_start_f9 .. :try_end_101} :catch_209
    .catch Ljava/lang/InterruptedException; {:try_start_f9 .. :try_end_101} :catch_209
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_f9 .. :try_end_101} :catch_209
    .catchall {:try_start_f9 .. :try_end_101} :catchall_200

    .line 258
    :try_start_101
    invoke-interface {v3}, Ljava/util/Map;->keySet()Ljava/util/Set;

    .line 259
    .line 260
    .line 261
    move-result-object v6

    .line 262
    invoke-interface {v6}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 263
    .line 264
    .line 265
    move-result-object v6

    .line 266
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    .line 267
    .line 268
    .line 269
    move-result v8
    :try_end_10d
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_101 .. :try_end_10d} :catch_1fa
    .catch Ljava/lang/RuntimeException; {:try_start_101 .. :try_end_10d} :catch_1fa
    .catch Ljava/lang/InterruptedException; {:try_start_101 .. :try_end_10d} :catch_1fa
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_101 .. :try_end_10d} :catch_1fa
    .catchall {:try_start_101 .. :try_end_10d} :catchall_1f1

    .line 270
    if-eqz v8, :cond_11f

    .line 271
    .line 272
    :try_start_10f
    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 273
    .line 274
    .line 275
    move-result-object v6

    .line 276
    check-cast v6, Ljava/lang/String;

    .line 277
    .line 278
    invoke-interface {v3, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 279
    .line 280
    .line 281
    move-result-object v3

    .line 282
    check-cast v3, Landroid/app/appsearch/AppSearchResult;

    .line 283
    .line 284
    invoke-virtual {v3}, Landroid/app/appsearch/AppSearchResult;->getResultCode()I

    .line 285
    .line 286
    .line 287
    move-result v18
    :try_end_11f
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_10f .. :try_end_11f} :catch_12c
    .catch Ljava/lang/RuntimeException; {:try_start_10f .. :try_end_11f} :catch_12c
    .catch Ljava/lang/InterruptedException; {:try_start_10f .. :try_end_11f} :catch_12c
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_10f .. :try_end_11f} :catch_12c
    .catchall {:try_start_10f .. :try_end_11f} :catchall_122

    .line 288
    :cond_11f
    move/from16 v3, v18

    .line 289
    .line 290
    goto :goto_137

    .line 291
    :catchall_122
    move-exception v0

    .line 292
    move v8, v4

    .line 293
    move-object v3, v13

    .line 294
    move/from16 v4, v18

    .line 295
    .line 296
    move-object/from16 v6, v19

    .line 297
    .line 298
    :goto_129
    move-wide v12, v11

    .line 299
    goto/16 :goto_310

    .line 300
    .line 301
    :catch_12c
    move-exception v0

    .line 302
    move/from16 v3, v18

    .line 303
    .line 304
    move/from16 v18, v4

    .line 305
    .line 306
    move v4, v3

    .line 307
    move-object v3, v13

    .line 308
    move-object/from16 v6, v19

    .line 309
    .line 310
    goto/16 :goto_28c

    .line 311
    .line 312
    :goto_137
    :try_start_137
    invoke-static {v0}, Landroid/app/appsearch/aidl/AppSearchBatchResultParcel;->fromStringToVoid(Landroid/app/appsearch/AppSearchBatchResult;)Landroid/app/appsearch/aidl/AppSearchBatchResultParcel;

    .line 313
    .line 314
    .line 315
    move-result-object v0

    .line 316
    invoke-static {v15, v0}, Lcom/android/server/appsearch/util/ServiceImplHelper;->invokeCallbackOnResult(Landroid/app/appsearch/aidl/IAppSearchBatchResultCallback;Landroid/app/appsearch/aidl/AppSearchBatchResultParcel;)V

    .line 317
    .line 318
    .line 319
    iget-object v0, v1, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 320
    .line 321
    invoke-static {v0, v13}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$mdispatchChangeNotifications(Lcom/android/server/appsearch/AppSearchManagerService;Lcom/android/server/appsearch/AppSearchUserInstance;)V

    .line 322
    .line 323
    .line 324
    iget-object v0, v1, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 325
    .line 326
    invoke-static {v0, v5}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$misVmEnabledForUser(Lcom/android/server/appsearch/AppSearchManagerService;Landroid/os/UserHandle;)Z

    .line 327
    .line 328
    .line 329
    move-result v0
    :try_end_149
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_137 .. :try_end_149} :catch_1ea
    .catch Ljava/lang/RuntimeException; {:try_start_137 .. :try_end_149} :catch_1ea
    .catch Ljava/lang/InterruptedException; {:try_start_137 .. :try_end_149} :catch_1ea
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_137 .. :try_end_149} :catch_1ea
    .catchall {:try_start_137 .. :try_end_149} :catchall_1e4

    .line 330
    if-eqz v0, :cond_164

    .line 331
    .line 332
    const/4 v0, 0x5

    .line 333
    if-ne v3, v0, :cond_164

    .line 334
    .line 335
    :try_start_14e
    iget-object v0, v1, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 336
    .line 337
    invoke-static {v0, v5, v13}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$mcheckForOptimize$1(Lcom/android/server/appsearch/AppSearchManagerService;Landroid/os/UserHandle;Lcom/android/server/appsearch/AppSearchUserInstance;)V
    :try_end_153
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_14e .. :try_end_153} :catch_15b
    .catch Ljava/lang/RuntimeException; {:try_start_14e .. :try_end_153} :catch_15b
    .catch Ljava/lang/InterruptedException; {:try_start_14e .. :try_end_153} :catch_15b
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_14e .. :try_end_153} :catch_15b
    .catchall {:try_start_14e .. :try_end_153} :catchall_154

    .line 338
    .line 339
    .line 340
    goto :goto_171

    .line 341
    :catchall_154
    move-exception v0

    .line 342
    move v8, v4

    .line 343
    move-object/from16 v6, v19

    .line 344
    .line 345
    :goto_158
    move v4, v3

    .line 346
    move-object v3, v13

    .line 347
    goto :goto_129

    .line 348
    :catch_15b
    move-exception v0

    .line 349
    move/from16 v18, v4

    .line 350
    .line 351
    move-object/from16 v6, v19

    .line 352
    .line 353
    :goto_160
    move v4, v3

    .line 354
    move-object v3, v13

    .line 355
    goto/16 :goto_28c

    .line 356
    .line 357
    :cond_164
    :try_start_164
    iget-object v0, v1, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 358
    .line 359
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/PutDocumentsAidlRequest;->getDocumentsParcel()Landroid/app/appsearch/aidl/DocumentsParcel;

    .line 360
    .line 361
    .line 362
    move-result-object v6

    .line 363
    invoke-virtual {v6}, Landroid/app/appsearch/aidl/DocumentsParcel;->getTotalDocumentCount()I

    .line 364
    .line 365
    .line 366
    move-result v6

    .line 367
    invoke-static {v0, v5, v13, v6}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$mcheckForOptimize(Lcom/android/server/appsearch/AppSearchManagerService;Landroid/os/UserHandle;Lcom/android/server/appsearch/AppSearchUserInstance;I)V
    :try_end_171
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_164 .. :try_end_171} :catch_1ea
    .catch Ljava/lang/RuntimeException; {:try_start_164 .. :try_end_171} :catch_1ea
    .catch Ljava/lang/InterruptedException; {:try_start_164 .. :try_end_171} :catch_1ea
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_164 .. :try_end_171} :catch_1ea
    .catchall {:try_start_164 .. :try_end_171} :catchall_1e4

    .line 368
    .line 369
    .line 370
    :goto_171
    if-eqz v13, :cond_30c

    .line 371
    .line 372
    iget-object v0, v1, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 373
    .line 374
    invoke-static {v0, v5}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$mdropStorageInfoCacheForUser(Lcom/android/server/appsearch/AppSearchManagerService;Landroid/os/UserHandle;)V

    .line 375
    .line 376
    .line 377
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/PutDocumentsAidlRequest;->getBinderCallStartTimeMillis()J

    .line 378
    .line 379
    .line 380
    move-result-wide v5

    .line 381
    sub-long v5, p6, v5

    .line 382
    .line 383
    long-to-int v0, v5

    .line 384
    mul-int/lit8 v0, v0, 0x2

    .line 385
    .line 386
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 387
    .line 388
    .line 389
    move-result-wide v5

    .line 390
    sub-long v8, v5, v16

    .line 391
    .line 392
    long-to-int v8, v8

    .line 393
    sub-long v5, v5, p6

    .line 394
    .line 395
    long-to-int v5, v5

    .line 396
    iget-object v6, v13, Lcom/android/server/appsearch/AppSearchUserInstance;->mLogger:Lcom/android/server/appsearch/InternalAppSearchLogger;

    .line 397
    .line 398
    iput-object v7, v14, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mPackageName:Ljava/lang/String;

    .line 399
    .line 400
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/PutDocumentsAidlRequest;->getDatabaseName()Ljava/lang/String;

    .line 401
    .line 402
    .line 403
    move-result-object v9

    .line 404
    iput-object v9, v14, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mDatabase:Ljava/lang/String;

    .line 405
    .line 406
    iput v3, v14, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mStatusCode:I

    .line 407
    .line 408
    iput v5, v14, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mTotalLatencyMillis:I

    .line 409
    .line 410
    iput-wide v11, v14, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallReceivedTimestampMillis:J

    .line 411
    .line 412
    iput v10, v14, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallType:I

    .line 413
    .line 414
    sub-long v9, v16, p10

    .line 415
    .line 416
    long-to-int v3, v9

    .line 417
    iput v3, v14, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mExecutorAcquisitionLatencyMillis:I

    .line 418
    .line 419
    iput v8, v14, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mOnExecutorLatencyMillis:I

    .line 420
    .line 421
    iput v0, v14, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mEstimatedBinderLatencyMillis:I

    .line 422
    .line 423
    iput v2, v14, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsSucceeded:I

    .line 424
    .line 425
    iput v4, v14, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsFailed:I

    .line 426
    .line 427
    iget-object v0, v13, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 428
    .line 429
    iget-boolean v0, v0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIsVMEnabled:Z

    .line 430
    .line 431
    invoke-virtual {v14, v0}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLaunchVMEnabled(Z)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 432
    .line 433
    .line 434
    move-result-object v0

    .line 435
    check-cast v0, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 436
    .line 437
    invoke-static {v0, v0}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticOutline0;->m(Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Lcom/android/server/appsearch/external/localstorage/stats/CallStats;

    .line 438
    .line 439
    .line 440
    move-result-object v0

    .line 441
    check-cast v6, Lcom/android/server/appsearch/stats/PlatformLogger;

    .line 442
    .line 443
    invoke-virtual {v6, v0}, Lcom/android/server/appsearch/stats/PlatformLogger;->logStats(Lcom/android/server/appsearch/external/localstorage/stats/CallStats;)V

    .line 444
    .line 445
    .line 446
    if-eqz v19, :cond_30c

    .line 447
    .line 448
    invoke-interface/range {v19 .. v19}, Ljava/util/List;->isEmpty()Z

    .line 449
    .line 450
    .line 451
    move-result v0

    .line 452
    if-nez v0, :cond_30c

    .line 453
    .line 454
    iget-object v0, v13, Lcom/android/server/appsearch/AppSearchUserInstance;->mLogger:Lcom/android/server/appsearch/InternalAppSearchLogger;

    .line 455
    .line 456
    iget-object v1, v1, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 457
    .line 458
    invoke-static {v1}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmSearchSessionStatsExtractor(Lcom/android/server/appsearch/AppSearchManagerService;)Lcom/android/server/appsearch/external/localstorage/usagereporting/SearchSessionStatsExtractor;

    .line 459
    .line 460
    .line 461
    move-result-object v1

    .line 462
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/PutDocumentsAidlRequest;->getDatabaseName()Ljava/lang/String;

    .line 463
    .line 464
    .line 465
    move-result-object v2

    .line 466
    iget-object v3, v13, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 467
    .line 468
    iget-boolean v3, v3, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIsVMEnabled:Z

    .line 469
    .line 470
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 471
    .line 472
    .line 473
    move-object/from16 v6, v19

    .line 474
    .line 475
    invoke-static {v7, v2, v6, v3}, Lcom/android/server/appsearch/external/localstorage/usagereporting/SearchSessionStatsExtractor;->extract(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Z)Ljava/util/List;

    .line 476
    .line 477
    .line 478
    move-result-object v1

    .line 479
    check-cast v0, Lcom/android/server/appsearch/stats/PlatformLogger;

    .line 480
    .line 481
    invoke-virtual {v0, v1}, Lcom/android/server/appsearch/stats/PlatformLogger;->logStats(Ljava/util/List;)V

    .line 482
    .line 483
    .line 484
    return-void

    .line 485
    :catchall_1e4
    move-exception v0

    .line 486
    move-object/from16 v6, v19

    .line 487
    .line 488
    move v8, v4

    .line 489
    goto/16 :goto_158

    .line 490
    .line 491
    :catch_1ea
    move-exception v0

    .line 492
    move-object/from16 v6, v19

    .line 493
    .line 494
    :goto_1ed
    move/from16 v18, v4

    .line 495
    .line 496
    goto/16 :goto_160

    .line 497
    .line 498
    :catchall_1f1
    move-exception v0

    .line 499
    move-object/from16 v6, v19

    .line 500
    .line 501
    move v8, v4

    .line 502
    move-object v3, v13

    .line 503
    move/from16 v4, v18

    .line 504
    .line 505
    goto/16 :goto_129

    .line 506
    .line 507
    :catch_1fa
    move-exception v0

    .line 508
    move-object/from16 v6, v19

    .line 509
    .line 510
    move/from16 v3, v18

    .line 511
    .line 512
    goto :goto_1ed

    .line 513
    :catchall_200
    move-exception v0

    .line 514
    move-object/from16 v6, v19

    .line 515
    .line 516
    move-object v3, v13

    .line 517
    move/from16 v4, v18

    .line 518
    .line 519
    :goto_206
    move v8, v4

    .line 520
    goto/16 :goto_129

    .line 521
    .line 522
    :catch_209
    move-exception v0

    .line 523
    move-object/from16 v6, v19

    .line 524
    .line 525
    move-object v3, v13

    .line 526
    move/from16 v4, v18

    .line 527
    .line 528
    goto/16 :goto_28c

    .line 529
    .line 530
    :catchall_211
    move-exception v0

    .line 531
    :goto_212
    move-object/from16 v6, v19

    .line 532
    .line 533
    :goto_214
    move-object v3, v13

    .line 534
    move/from16 v2, v18

    .line 535
    .line 536
    move v4, v2

    .line 537
    goto :goto_206

    .line 538
    :catch_219
    move-exception v0

    .line 539
    :goto_21a
    move-object/from16 v6, v19

    .line 540
    .line 541
    :goto_21c
    move-object v3, v13

    .line 542
    goto/16 :goto_57

    .line 543
    .line 544
    :catchall_21f
    move-exception v0

    .line 545
    move-object v7, v3

    .line 546
    goto :goto_212

    .line 547
    :catch_222
    move-exception v0

    .line 548
    move-object v7, v3

    .line 549
    goto :goto_21a

    .line 550
    :catchall_225
    move-exception v0

    .line 551
    move-object/from16 v7, p3

    .line 552
    .line 553
    move-wide/from16 v11, p8

    .line 554
    .line 555
    move-object v13, v4

    .line 556
    move v10, v6

    .line 557
    goto :goto_23c

    .line 558
    :catch_22d
    move-exception v0

    .line 559
    move-object/from16 v7, p3

    .line 560
    .line 561
    move-wide/from16 v11, p8

    .line 562
    .line 563
    move-object v13, v4

    .line 564
    move v10, v6

    .line 565
    goto :goto_245

    .line 566
    :catchall_235
    move-exception v0

    .line 567
    move-object/from16 v7, p3

    .line 568
    .line 569
    move-wide/from16 v11, p8

    .line 570
    .line 571
    move-object v13, v4

    .line 572
    move v10, v6

    .line 573
    :goto_23c
    move-object v6, v3

    .line 574
    goto :goto_214

    .line 575
    :catch_23e
    move-exception v0

    .line 576
    move-object/from16 v7, p3

    .line 577
    .line 578
    move-wide/from16 v11, p8

    .line 579
    .line 580
    move-object v13, v4

    .line 581
    move v10, v6

    .line 582
    :goto_245
    move-object v6, v3

    .line 583
    goto :goto_21c

    .line 584
    :catchall_247
    move-exception v0

    .line 585
    :goto_248
    move-wide/from16 v11, p8

    .line 586
    .line 587
    move v10, v2

    .line 588
    move-object v6, v3

    .line 589
    move-object v13, v4

    .line 590
    goto :goto_214

    .line 591
    :catch_24e
    move-exception v0

    .line 592
    :goto_24f
    move-wide/from16 v11, p8

    .line 593
    .line 594
    move v10, v2

    .line 595
    move-object v6, v3

    .line 596
    move-object v13, v4

    .line 597
    goto :goto_21c

    .line 598
    :catchall_255
    move-exception v0

    .line 599
    move-object/from16 v7, p3

    .line 600
    .line 601
    move-object/from16 v14, p4

    .line 602
    .line 603
    goto :goto_248

    .line 604
    :catch_25b
    move-exception v0

    .line 605
    move-object/from16 v7, p3

    .line 606
    .line 607
    move-object/from16 v14, p4

    .line 608
    .line 609
    goto :goto_24f

    .line 610
    :catchall_261
    move-exception v0

    .line 611
    move-object/from16 v7, p3

    .line 612
    .line 613
    move-object/from16 v14, p4

    .line 614
    .line 615
    move-wide/from16 v11, p8

    .line 616
    .line 617
    move v10, v2

    .line 618
    move-object v13, v4

    .line 619
    goto :goto_23c

    .line 620
    :catch_26b
    move-exception v0

    .line 621
    move-object/from16 v7, p3

    .line 622
    .line 623
    move-object/from16 v14, p4

    .line 624
    .line 625
    move-wide/from16 v11, p8

    .line 626
    .line 627
    move v10, v2

    .line 628
    move-object v13, v4

    .line 629
    goto :goto_245

    .line 630
    :catchall_275
    move-exception v0

    .line 631
    move-object/from16 v7, p3

    .line 632
    .line 633
    move-object/from16 v14, p4

    .line 634
    .line 635
    move-wide/from16 v11, p8

    .line 636
    .line 637
    move v10, v2

    .line 638
    move-object v6, v3

    .line 639
    move-wide v12, v11

    .line 640
    goto/16 :goto_47

    .line 641
    .line 642
    :catch_281
    move-exception v0

    .line 643
    move-object/from16 v7, p3

    .line 644
    .line 645
    move-object/from16 v14, p4

    .line 646
    .line 647
    move-wide/from16 v11, p8

    .line 648
    .line 649
    move v10, v2

    .line 650
    move-object v6, v3

    .line 651
    goto/16 :goto_57

    .line 652
    .line 653
    :goto_28c
    add-int/lit8 v8, v18, 0x1

    .line 654
    .line 655
    :try_start_28e
    invoke-static {v0}, Landroid/app/appsearch/AppSearchResult;->throwableToFailedResult(Ljava/lang/Throwable;)Landroid/app/appsearch/AppSearchResult;

    .line 656
    .line 657
    .line 658
    move-result-object v0

    .line 659
    invoke-virtual {v0}, Landroid/app/appsearch/AppSearchResult;->getResultCode()I

    .line 660
    .line 661
    .line 662
    move-result v4

    .line 663
    invoke-static {v15, v0}, Lcom/android/server/appsearch/util/ServiceImplHelper;->invokeCallbackOnError(Landroid/app/appsearch/aidl/IAppSearchBatchResultCallback;Landroid/app/appsearch/AppSearchResult;)V
    :try_end_299
    .catchall {:try_start_28e .. :try_end_299} :catchall_30d

    .line 664
    .line 665
    .line 666
    if-eqz v3, :cond_30c

    .line 667
    .line 668
    iget-object v0, v1, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 669
    .line 670
    invoke-static {v0, v5}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$mdropStorageInfoCacheForUser(Lcom/android/server/appsearch/AppSearchManagerService;Landroid/os/UserHandle;)V

    .line 671
    .line 672
    .line 673
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/PutDocumentsAidlRequest;->getBinderCallStartTimeMillis()J

    .line 674
    .line 675
    .line 676
    move-result-wide v18

    .line 677
    sub-long v10, p6, v18

    .line 678
    .line 679
    long-to-int v0, v10

    .line 680
    mul-int/lit8 v0, v0, 0x2

    .line 681
    .line 682
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 683
    .line 684
    .line 685
    move-result-wide v10

    .line 686
    sub-long v12, v10, v16

    .line 687
    .line 688
    long-to-int v5, v12

    .line 689
    sub-long v10, v10, p6

    .line 690
    .line 691
    long-to-int v10, v10

    .line 692
    iget-object v11, v3, Lcom/android/server/appsearch/AppSearchUserInstance;->mLogger:Lcom/android/server/appsearch/InternalAppSearchLogger;

    .line 693
    .line 694
    iput-object v7, v14, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mPackageName:Ljava/lang/String;

    .line 695
    .line 696
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/PutDocumentsAidlRequest;->getDatabaseName()Ljava/lang/String;

    .line 697
    .line 698
    .line 699
    move-result-object v12

    .line 700
    iput-object v12, v14, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mDatabase:Ljava/lang/String;

    .line 701
    .line 702
    iput v4, v14, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mStatusCode:I

    .line 703
    .line 704
    iput v10, v14, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mTotalLatencyMillis:I

    .line 705
    .line 706
    move-wide/from16 v12, p8

    .line 707
    .line 708
    iput-wide v12, v14, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallReceivedTimestampMillis:J

    .line 709
    .line 710
    const/4 v9, 0x3

    .line 711
    iput v9, v14, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallType:I

    .line 712
    .line 713
    sub-long v9, v16, p10

    .line 714
    .line 715
    long-to-int v4, v9

    .line 716
    iput v4, v14, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mExecutorAcquisitionLatencyMillis:I

    .line 717
    .line 718
    iput v5, v14, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mOnExecutorLatencyMillis:I

    .line 719
    .line 720
    iput v0, v14, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mEstimatedBinderLatencyMillis:I

    .line 721
    .line 722
    iput v2, v14, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsSucceeded:I

    .line 723
    .line 724
    iput v8, v14, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsFailed:I

    .line 725
    .line 726
    iget-object v0, v3, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 727
    .line 728
    iget-boolean v0, v0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIsVMEnabled:Z

    .line 729
    .line 730
    invoke-virtual {v14, v0}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLaunchVMEnabled(Z)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 731
    .line 732
    .line 733
    move-result-object v0

    .line 734
    check-cast v0, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 735
    .line 736
    invoke-static {v0, v0}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticOutline0;->m(Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Lcom/android/server/appsearch/external/localstorage/stats/CallStats;

    .line 737
    .line 738
    .line 739
    move-result-object v0

    .line 740
    check-cast v11, Lcom/android/server/appsearch/stats/PlatformLogger;

    .line 741
    .line 742
    invoke-virtual {v11, v0}, Lcom/android/server/appsearch/stats/PlatformLogger;->logStats(Lcom/android/server/appsearch/external/localstorage/stats/CallStats;)V

    .line 743
    .line 744
    .line 745
    if-eqz v6, :cond_30c

    .line 746
    .line 747
    invoke-interface {v6}, Ljava/util/List;->isEmpty()Z

    .line 748
    .line 749
    .line 750
    move-result v0

    .line 751
    if-nez v0, :cond_30c

    .line 752
    .line 753
    iget-object v0, v3, Lcom/android/server/appsearch/AppSearchUserInstance;->mLogger:Lcom/android/server/appsearch/InternalAppSearchLogger;

    .line 754
    .line 755
    iget-object v1, v1, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 756
    .line 757
    invoke-static {v1}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmSearchSessionStatsExtractor(Lcom/android/server/appsearch/AppSearchManagerService;)Lcom/android/server/appsearch/external/localstorage/usagereporting/SearchSessionStatsExtractor;

    .line 758
    .line 759
    .line 760
    move-result-object v1

    .line 761
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/PutDocumentsAidlRequest;->getDatabaseName()Ljava/lang/String;

    .line 762
    .line 763
    .line 764
    move-result-object v2

    .line 765
    iget-object v3, v3, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 766
    .line 767
    iget-boolean v3, v3, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIsVMEnabled:Z

    .line 768
    .line 769
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 770
    .line 771
    .line 772
    invoke-static {v7, v2, v6, v3}, Lcom/android/server/appsearch/external/localstorage/usagereporting/SearchSessionStatsExtractor;->extract(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Z)Ljava/util/List;

    .line 773
    .line 774
    .line 775
    move-result-object v1

    .line 776
    check-cast v0, Lcom/android/server/appsearch/stats/PlatformLogger;

    .line 777
    .line 778
    invoke-virtual {v0, v1}, Lcom/android/server/appsearch/stats/PlatformLogger;->logStats(Ljava/util/List;)V

    .line 779
    .line 780
    .line 781
    :cond_30c
    return-void

    .line 782
    :catchall_30d
    move-exception v0

    .line 783
    goto/16 :goto_129

    .line 784
    .line 785
    :goto_310
    if-eqz v3, :cond_383

    .line 786
    .line 787
    iget-object v10, v1, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 788
    .line 789
    invoke-static {v10, v5}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$mdropStorageInfoCacheForUser(Lcom/android/server/appsearch/AppSearchManagerService;Landroid/os/UserHandle;)V

    .line 790
    .line 791
    .line 792
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/PutDocumentsAidlRequest;->getBinderCallStartTimeMillis()J

    .line 793
    .line 794
    .line 795
    move-result-wide v10

    .line 796
    sub-long v10, p6, v10

    .line 797
    .line 798
    long-to-int v5, v10

    .line 799
    mul-int/lit8 v5, v5, 0x2

    .line 800
    .line 801
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 802
    .line 803
    .line 804
    move-result-wide v10

    .line 805
    move-wide/from16 v18, v10

    .line 806
    .line 807
    sub-long v9, v18, v16

    .line 808
    .line 809
    long-to-int v9, v9

    .line 810
    sub-long v10, v18, p6

    .line 811
    .line 812
    long-to-int v10, v10

    .line 813
    iget-object v11, v3, Lcom/android/server/appsearch/AppSearchUserInstance;->mLogger:Lcom/android/server/appsearch/InternalAppSearchLogger;

    .line 814
    .line 815
    iput-object v7, v14, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mPackageName:Ljava/lang/String;

    .line 816
    .line 817
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/PutDocumentsAidlRequest;->getDatabaseName()Ljava/lang/String;

    .line 818
    .line 819
    .line 820
    move-result-object v15

    .line 821
    iput-object v15, v14, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mDatabase:Ljava/lang/String;

    .line 822
    .line 823
    iput v4, v14, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mStatusCode:I

    .line 824
    .line 825
    iput v10, v14, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mTotalLatencyMillis:I

    .line 826
    .line 827
    iput-wide v12, v14, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallReceivedTimestampMillis:J

    .line 828
    .line 829
    const/4 v10, 0x3

    .line 830
    iput v10, v14, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallType:I

    .line 831
    .line 832
    sub-long v12, v16, p10

    .line 833
    .line 834
    long-to-int v4, v12

    .line 835
    iput v4, v14, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mExecutorAcquisitionLatencyMillis:I

    .line 836
    .line 837
    iput v9, v14, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mOnExecutorLatencyMillis:I

    .line 838
    .line 839
    iput v5, v14, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mEstimatedBinderLatencyMillis:I

    .line 840
    .line 841
    iput v2, v14, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsSucceeded:I

    .line 842
    .line 843
    iput v8, v14, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsFailed:I

    .line 844
    .line 845
    iget-object v2, v3, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 846
    .line 847
    iget-boolean v2, v2, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIsVMEnabled:Z

    .line 848
    .line 849
    invoke-virtual {v14, v2}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLaunchVMEnabled(Z)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 850
    .line 851
    .line 852
    move-result-object v2

    .line 853
    check-cast v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 854
    .line 855
    invoke-static {v2, v2}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticOutline0;->m(Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Lcom/android/server/appsearch/external/localstorage/stats/CallStats;

    .line 856
    .line 857
    .line 858
    move-result-object v2

    .line 859
    check-cast v11, Lcom/android/server/appsearch/stats/PlatformLogger;

    .line 860
    .line 861
    invoke-virtual {v11, v2}, Lcom/android/server/appsearch/stats/PlatformLogger;->logStats(Lcom/android/server/appsearch/external/localstorage/stats/CallStats;)V

    .line 862
    .line 863
    .line 864
    if-eqz v6, :cond_383

    .line 865
    .line 866
    invoke-interface {v6}, Ljava/util/List;->isEmpty()Z

    .line 867
    .line 868
    .line 869
    move-result v2

    .line 870
    if-nez v2, :cond_383

    .line 871
    .line 872
    iget-object v2, v3, Lcom/android/server/appsearch/AppSearchUserInstance;->mLogger:Lcom/android/server/appsearch/InternalAppSearchLogger;

    .line 873
    .line 874
    iget-object v1, v1, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 875
    .line 876
    invoke-static {v1}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmSearchSessionStatsExtractor(Lcom/android/server/appsearch/AppSearchManagerService;)Lcom/android/server/appsearch/external/localstorage/usagereporting/SearchSessionStatsExtractor;

    .line 877
    .line 878
    .line 879
    move-result-object v1

    .line 880
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/PutDocumentsAidlRequest;->getDatabaseName()Ljava/lang/String;

    .line 881
    .line 882
    .line 883
    move-result-object v4

    .line 884
    iget-object v3, v3, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 885
    .line 886
    iget-boolean v3, v3, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIsVMEnabled:Z

    .line 887
    .line 888
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 889
    .line 890
    .line 891
    invoke-static {v7, v4, v6, v3}, Lcom/android/server/appsearch/external/localstorage/usagereporting/SearchSessionStatsExtractor;->extract(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Z)Ljava/util/List;

    .line 892
    .line 893
    .line 894
    move-result-object v1

    .line 895
    check-cast v2, Lcom/android/server/appsearch/stats/PlatformLogger;

    .line 896
    .line 897
    invoke-virtual {v2, v1}, Lcom/android/server/appsearch/stats/PlatformLogger;->logStats(Ljava/util/List;)V

    .line 898
    .line 899
    .line 900
    :cond_383
    throw v0
.end method

.method public final lambda$putDocumentsFromFile$15(Landroid/app/appsearch/aidl/PutDocumentsFromFileAidlRequest;Landroid/os/UserHandle;Ljava/lang/String;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;Landroid/app/appsearch/aidl/IAppSearchResultCallback;JJJ)V
    .registers 39

    .line 1
    move-object/from16 v1, p0

    .line 2
    .line 3
    move-object/from16 v5, p2

    .line 4
    .line 5
    move-object/from16 v3, p3

    .line 6
    .line 7
    move-object/from16 v10, p4

    .line 8
    .line 9
    move-object/from16 v11, p5

    .line 10
    .line 11
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 12
    .line 13
    .line 14
    move-result-wide v14

    .line 15
    new-instance v2, Landroid/app/appsearch/stats/SchemaMigrationStats$Builder;

    .line 16
    .line 17
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/PutDocumentsFromFileAidlRequest;->getSchemaMigrationStats()Landroid/app/appsearch/stats/SchemaMigrationStats;

    .line 18
    .line 19
    .line 20
    move-result-object v0

    .line 21
    invoke-direct {v2, v0}, Landroid/app/appsearch/stats/SchemaMigrationStats$Builder;-><init>(Landroid/app/appsearch/stats/SchemaMigrationStats;)V

    .line 22
    .line 23
    .line 24
    const/4 v7, 0x0

    .line 25
    const/4 v8, 0x0

    .line 26
    :try_start_19
    iget-object v0, v1, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 27
    .line 28
    invoke-static {v0}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmAppSearchUserInstanceManager(Lcom/android/server/appsearch/AppSearchManagerService;)Lcom/android/server/appsearch/AppSearchUserInstanceManager;

    .line 29
    .line 30
    .line 31
    move-result-object v0

    .line 32
    invoke-virtual {v0, v5}, Lcom/android/server/appsearch/AppSearchUserInstanceManager;->getUserInstance(Landroid/os/UserHandle;)Lcom/android/server/appsearch/AppSearchUserInstance;

    .line 33
    .line 34
    .line 35
    move-result-object v8
    :try_end_23
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_19 .. :try_end_23} :catch_21b
    .catch Ljava/io/IOException; {:try_start_19 .. :try_end_23} :catch_21b
    .catch Ljava/lang/RuntimeException; {:try_start_19 .. :try_end_23} :catch_21b
    .catch Ljava/lang/InterruptedException; {:try_start_19 .. :try_end_23} :catch_21b
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_19 .. :try_end_23} :catch_21b
    .catchall {:try_start_19 .. :try_end_23} :catchall_20f

    .line 36
    :try_start_23
    new-instance v9, Ljava/util/ArrayList;

    .line 37
    .line 38
    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    .line 39
    .line 40
    .line 41
    new-instance v4, Ljava/io/DataInputStream;

    .line 42
    .line 43
    new-instance v0, Ljava/io/FileInputStream;

    .line 44
    .line 45
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/PutDocumentsFromFileAidlRequest;->getParcelFileDescriptor()Landroid/os/ParcelFileDescriptor;

    .line 46
    .line 47
    .line 48
    move-result-object v17

    .line 49
    invoke-virtual/range {v17 .. v17}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    .line 50
    .line 51
    .line 52
    move-result-object v6

    .line 53
    invoke-direct {v0, v6}, Ljava/io/FileInputStream;-><init>(Ljava/io/FileDescriptor;)V

    .line 54
    .line 55
    .line 56
    invoke-direct {v4, v0}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_3a
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_23 .. :try_end_3a} :catch_201
    .catch Ljava/io/IOException; {:try_start_23 .. :try_end_3a} :catch_201
    .catch Ljava/lang/RuntimeException; {:try_start_23 .. :try_end_3a} :catch_201
    .catch Ljava/lang/InterruptedException; {:try_start_23 .. :try_end_3a} :catch_201
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_23 .. :try_end_3a} :catch_201
    .catchall {:try_start_23 .. :try_end_3a} :catchall_1f0

    .line 57
    .line 58
    .line 59
    move-object/from16 v18, v2

    .line 60
    .line 61
    move-object/from16 v17, v4

    .line 62
    .line 63
    move v4, v7

    .line 64
    move v6, v4

    .line 65
    :goto_40
    :try_start_40
    invoke-static/range {v17 .. v17}, Landroid/app/appsearch/AppSearchMigrationHelper;->readDocumentFromInputStream(Ljava/io/DataInputStream;)Landroid/app/appsearch/GenericDocument;

    .line 66
    .line 67
    .line 68
    move-result-object v2
    :try_end_44
    .catch Ljava/io/EOFException; {:try_start_40 .. :try_end_44} :catch_ba
    .catchall {:try_start_40 .. :try_end_44} :catchall_57

    .line 69
    :try_start_44
    iget-object v0, v8, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;
    :try_end_46
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_44 .. :try_end_46} :catch_5b
    .catch Ljava/lang/RuntimeException; {:try_start_44 .. :try_end_46} :catch_5b
    .catchall {:try_start_44 .. :try_end_46} :catchall_57

    .line 70
    .line 71
    move/from16 v19, v6

    .line 72
    .line 73
    :try_start_48
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/PutDocumentsFromFileAidlRequest;->getDatabaseName()Ljava/lang/String;

    .line 74
    .line 75
    .line 76
    move-result-object v6

    .line 77
    invoke-virtual {v0, v3, v6, v2, v10}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->putDocument(Ljava/lang/String;Ljava/lang/String;Landroid/app/appsearch/GenericDocument;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V
    :try_end_4f
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_48 .. :try_end_4f} :catch_55
    .catch Ljava/lang/RuntimeException; {:try_start_48 .. :try_end_4f} :catch_55
    .catchall {:try_start_48 .. :try_end_4f} :catchall_52

    .line 78
    .line 79
    .line 80
    add-int/lit8 v6, v19, 0x1

    .line 81
    .line 82
    goto :goto_40

    .line 83
    :catchall_52
    move-exception v0

    .line 84
    :goto_53
    move-object v2, v0

    .line 85
    goto :goto_90

    .line 86
    :catch_55
    move-exception v0

    .line 87
    goto :goto_5e

    .line 88
    :catchall_57
    move-exception v0

    .line 89
    move/from16 v19, v6

    .line 90
    .line 91
    goto :goto_53

    .line 92
    :catch_5b
    move-exception v0

    .line 93
    move/from16 v19, v6

    .line 94
    .line 95
    :goto_5e
    add-int/lit8 v7, v7, 0x1

    .line 96
    .line 97
    :try_start_60
    invoke-static {v0}, Landroid/app/appsearch/AppSearchResult;->throwableToFailedResult(Ljava/lang/Throwable;)Landroid/app/appsearch/AppSearchResult;

    .line 98
    .line 99
    .line 100
    move-result-object v0

    .line 101
    invoke-virtual {v0}, Landroid/app/appsearch/AppSearchResult;->getResultCode()I

    .line 102
    .line 103
    .line 104
    move-result v4
    :try_end_68
    .catchall {:try_start_60 .. :try_end_68} :catchall_52

    .line 105
    :try_start_68
    new-instance v6, Landroid/app/appsearch/SetSchemaResponse$MigrationFailure;

    .line 106
    .line 107
    move-object/from16 v20, v2

    .line 108
    .line 109
    invoke-virtual/range {v20 .. v20}, Landroid/app/appsearch/GenericDocument;->getNamespace()Ljava/lang/String;

    .line 110
    .line 111
    .line 112
    move-result-object v2

    .line 113
    invoke-virtual/range {v20 .. v20}, Landroid/app/appsearch/GenericDocument;->getId()Ljava/lang/String;

    .line 114
    .line 115
    .line 116
    move-result-object v3
    :try_end_74
    .catchall {:try_start_68 .. :try_end_74} :catchall_8c

    .line 117
    move/from16 v21, v4

    .line 118
    .line 119
    :try_start_76
    invoke-virtual/range {v20 .. v20}, Landroid/app/appsearch/GenericDocument;->getSchemaType()Ljava/lang/String;

    .line 120
    .line 121
    .line 122
    move-result-object v4

    .line 123
    invoke-direct {v6, v2, v3, v4, v0}, Landroid/app/appsearch/SetSchemaResponse$MigrationFailure;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/app/appsearch/AppSearchResult;)V

    .line 124
    .line 125
    .line 126
    invoke-virtual {v9, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_80
    .catchall {:try_start_76 .. :try_end_80} :catchall_87

    .line 127
    .line 128
    .line 129
    move-object/from16 v3, p3

    .line 130
    .line 131
    move/from16 v6, v19

    .line 132
    .line 133
    move/from16 v4, v21

    .line 134
    .line 135
    goto :goto_40

    .line 136
    :catchall_87
    move-exception v0

    .line 137
    move-object v2, v0

    .line 138
    move/from16 v4, v21

    .line 139
    .line 140
    goto :goto_90

    .line 141
    :catchall_8c
    move-exception v0

    .line 142
    move/from16 v21, v4

    .line 143
    .line 144
    goto :goto_53

    .line 145
    :goto_90
    :try_start_90
    invoke-virtual/range {v17 .. v17}, Ljava/io/DataInputStream;->close()V
    :try_end_93
    .catchall {:try_start_90 .. :try_end_93} :catchall_94

    .line 146
    .line 147
    .line 148
    goto :goto_98

    .line 149
    :catchall_94
    move-exception v0

    .line 150
    :try_start_95
    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 151
    .line 152
    .line 153
    :goto_98
    throw v2
    :try_end_99
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_95 .. :try_end_99} :catch_a8
    .catch Ljava/io/IOException; {:try_start_95 .. :try_end_99} :catch_a8
    .catch Ljava/lang/RuntimeException; {:try_start_95 .. :try_end_99} :catch_a8
    .catch Ljava/lang/InterruptedException; {:try_start_95 .. :try_end_99} :catch_a8
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_95 .. :try_end_99} :catch_a8
    .catchall {:try_start_95 .. :try_end_99} :catchall_99

    .line 154
    :catchall_99
    move-exception v0

    .line 155
    move-object/from16 v9, p3

    .line 156
    .line 157
    move-wide/from16 v12, p8

    .line 158
    .line 159
    move v2, v7

    .line 160
    move-wide/from16 v22, v14

    .line 161
    .line 162
    move-object/from16 v14, v18

    .line 163
    .line 164
    move/from16 v3, v19

    .line 165
    .line 166
    move v7, v4

    .line 167
    goto/16 :goto_2d2

    .line 168
    .line 169
    :catch_a8
    move-exception v0

    .line 170
    move-object/from16 v3, p3

    .line 171
    .line 172
    move-wide/from16 v12, p8

    .line 173
    .line 174
    move-wide/from16 v22, v14

    .line 175
    .line 176
    move-object/from16 v14, v18

    .line 177
    .line 178
    move/from16 v6, v19

    .line 179
    .line 180
    const/16 v2, 0x17

    .line 181
    .line 182
    move-object v15, v8

    .line 183
    move v8, v4

    .line 184
    const/4 v4, 0x1

    .line 185
    goto/16 :goto_227

    .line 186
    .line 187
    :catch_ba
    move/from16 v19, v6

    .line 188
    .line 189
    :try_start_bc
    invoke-virtual/range {v17 .. v17}, Ljava/io/DataInputStream;->close()V

    .line 190
    .line 191
    .line 192
    iget-object v0, v1, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 193
    .line 194
    invoke-static {v0, v5}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$misVmEnabledForUser(Lcom/android/server/appsearch/AppSearchManagerService;Landroid/os/UserHandle;)Z

    .line 195
    .line 196
    .line 197
    move-result v0
    :try_end_c5
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_bc .. :try_end_c5} :catch_1de
    .catch Ljava/io/IOException; {:try_start_bc .. :try_end_c5} :catch_1de
    .catch Ljava/lang/RuntimeException; {:try_start_bc .. :try_end_c5} :catch_1de
    .catch Ljava/lang/InterruptedException; {:try_start_bc .. :try_end_c5} :catch_1de
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_bc .. :try_end_c5} :catch_1de
    .catchall {:try_start_bc .. :try_end_c5} :catchall_1cc

    .line 198
    if-eqz v0, :cond_cf

    .line 199
    .line 200
    const/4 v0, 0x5

    .line 201
    if-ne v4, v0, :cond_cf

    .line 202
    .line 203
    :try_start_ca
    iget-object v0, v1, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 204
    .line 205
    invoke-static {v0, v5, v8}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$mcheckForOptimize$1(Lcom/android/server/appsearch/AppSearchManagerService;Landroid/os/UserHandle;Lcom/android/server/appsearch/AppSearchUserInstance;)V
    :try_end_cf
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_ca .. :try_end_cf} :catch_a8
    .catch Ljava/io/IOException; {:try_start_ca .. :try_end_cf} :catch_a8
    .catch Ljava/lang/RuntimeException; {:try_start_ca .. :try_end_cf} :catch_a8
    .catch Ljava/lang/InterruptedException; {:try_start_ca .. :try_end_cf} :catch_a8
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_ca .. :try_end_cf} :catch_a8
    .catchall {:try_start_ca .. :try_end_cf} :catchall_99

    .line 206
    .line 207
    .line 208
    :cond_cf
    :try_start_cf
    iget-object v2, v1, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 209
    .line 210
    invoke-static {v2}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmAppSearchConfig(Lcom/android/server/appsearch/AppSearchManagerService;)Lcom/android/server/appsearch/ServiceAppSearchConfig;

    .line 211
    .line 212
    .line 213
    move-result-object v0

    .line 214
    check-cast v0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;

    .line 215
    .line 216
    invoke-virtual {v0}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->getLightweightPersistType()Lcom/android/server/appsearch/icing/proto/PersistType$Code;

    .line 217
    .line 218
    .line 219
    move-result-object v6

    .line 220
    iget-object v0, v1, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 221
    .line 222
    invoke-static {v0}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmAppSearchConfig(Lcom/android/server/appsearch/AppSearchManagerService;)Lcom/android/server/appsearch/ServiceAppSearchConfig;

    .line 223
    .line 224
    .line 225
    move-result-object v0

    .line 226
    check-cast v0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;

    .line 227
    .line 228
    invoke-virtual {v0}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->getCachedPersistDelayMillis()J

    .line 229
    .line 230
    .line 231
    move-result-wide v20
    :try_end_e7
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_cf .. :try_end_e7} :catch_1de
    .catch Ljava/io/IOException; {:try_start_cf .. :try_end_e7} :catch_1de
    .catch Ljava/lang/RuntimeException; {:try_start_cf .. :try_end_e7} :catch_1de
    .catch Ljava/lang/InterruptedException; {:try_start_cf .. :try_end_e7} :catch_1de
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_cf .. :try_end_e7} :catch_1de
    .catchall {:try_start_cf .. :try_end_e7} :catchall_1cc

    .line 232
    move-object v3, v9

    .line 233
    const/4 v9, 0x0

    .line 234
    move/from16 v17, v4

    .line 235
    .line 236
    const/16 v4, 0x17

    .line 237
    .line 238
    move-object/from16 v16, v3

    .line 239
    .line 240
    move/from16 v24, v7

    .line 241
    .line 242
    move-wide/from16 v22, v14

    .line 243
    .line 244
    move/from16 v13, v17

    .line 245
    .line 246
    move-object/from16 v14, v18

    .line 247
    .line 248
    move/from16 v12, v19

    .line 249
    .line 250
    move-object/from16 v3, p3

    .line 251
    .line 252
    move-object v15, v8

    .line 253
    move-wide/from16 v7, v20

    .line 254
    .line 255
    :try_start_fe
    invoke-static/range {v2 .. v9}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$mmaybeSchedulePersistToDisk(Lcom/android/server/appsearch/AppSearchManagerService;Ljava/lang/String;ILandroid/os/UserHandle;Lcom/android/server/appsearch/icing/proto/PersistType$Code;JZ)V

    .line 256
    .line 257
    .line 258
    invoke-virtual {v14, v12}, Landroid/app/appsearch/stats/SchemaMigrationStats$Builder;->setTotalSuccessMigratedDocumentCount(I)Landroid/app/appsearch/stats/SchemaMigrationStats$Builder;

    .line 259
    .line 260
    .line 261
    move-result-object v0

    .line 262
    invoke-virtual/range {v16 .. v16}, Ljava/util/ArrayList;->size()I

    .line 263
    .line 264
    .line 265
    move-result v2

    .line 266
    invoke-virtual {v0, v2}, Landroid/app/appsearch/stats/SchemaMigrationStats$Builder;->setMigrationFailureCount(I)Landroid/app/appsearch/stats/SchemaMigrationStats$Builder;

    .line 267
    .line 268
    .line 269
    invoke-static/range {v16 .. v16}, Landroid/app/appsearch/aidl/AppSearchResultParcel;->fromMigrationFailuresList(Ljava/util/List;)Landroid/app/appsearch/aidl/AppSearchResultParcel;

    .line 270
    .line 271
    .line 272
    move-result-object v0

    .line 273
    invoke-static {v11, v0}, Lcom/android/server/appsearch/util/ServiceImplHelper;->invokeCallbackOnResult(Landroid/app/appsearch/aidl/IAppSearchResultCallback;Landroid/app/appsearch/aidl/AppSearchResultParcel;)V
    :try_end_113
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_fe .. :try_end_113} :catch_1b9
    .catch Ljava/io/IOException; {:try_start_fe .. :try_end_113} :catch_1b9
    .catch Ljava/lang/RuntimeException; {:try_start_fe .. :try_end_113} :catch_1b9
    .catch Ljava/lang/InterruptedException; {:try_start_fe .. :try_end_113} :catch_1b9
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_fe .. :try_end_113} :catch_1b9
    .catchall {:try_start_fe .. :try_end_113} :catchall_1a7

    .line 274
    .line 275
    .line 276
    if-eqz v15, :cond_2cb

    .line 277
    .line 278
    iget-object v0, v1, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 279
    .line 280
    invoke-static {v0, v5}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$mdropStorageInfoCacheForUser(Lcom/android/server/appsearch/AppSearchManagerService;Landroid/os/UserHandle;)V

    .line 281
    .line 282
    .line 283
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 284
    .line 285
    .line 286
    move-result-wide v0

    .line 287
    sub-long v4, v0, v22

    .line 288
    .line 289
    long-to-int v2, v4

    .line 290
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/PutDocumentsFromFileAidlRequest;->getBinderCallStartTimeMillis()J

    .line 291
    .line 292
    .line 293
    move-result-wide v4

    .line 294
    sub-long v4, p6, v4

    .line 295
    .line 296
    long-to-int v4, v4

    .line 297
    mul-int/lit8 v4, v4, 0x2

    .line 298
    .line 299
    sub-long v5, v0, p6

    .line 300
    .line 301
    long-to-int v5, v5

    .line 302
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/PutDocumentsFromFileAidlRequest;->getTotalLatencyStartTimeMillis()J

    .line 303
    .line 304
    .line 305
    move-result-wide v6

    .line 306
    sub-long v6, v0, v6

    .line 307
    .line 308
    long-to-int v6, v6

    .line 309
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/PutDocumentsFromFileAidlRequest;->getBinderCallStartTimeMillis()J

    .line 310
    .line 311
    .line 312
    move-result-wide v7

    .line 313
    sub-long/2addr v0, v7

    .line 314
    long-to-int v0, v0

    .line 315
    iget-object v1, v15, Lcom/android/server/appsearch/AppSearchUserInstance;->mLogger:Lcom/android/server/appsearch/InternalAppSearchLogger;

    .line 316
    .line 317
    iput-object v3, v10, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mPackageName:Ljava/lang/String;

    .line 318
    .line 319
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/PutDocumentsFromFileAidlRequest;->getDatabaseName()Ljava/lang/String;

    .line 320
    .line 321
    .line 322
    move-result-object v3

    .line 323
    iput-object v3, v10, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mDatabase:Ljava/lang/String;

    .line 324
    .line 325
    iput v13, v10, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mStatusCode:I

    .line 326
    .line 327
    iput v5, v10, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mTotalLatencyMillis:I

    .line 328
    .line 329
    move-wide/from16 v8, p8

    .line 330
    .line 331
    iput-wide v8, v10, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallReceivedTimestampMillis:J

    .line 332
    .line 333
    const/16 v7, 0x17

    .line 334
    .line 335
    iput v7, v10, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallType:I

    .line 336
    .line 337
    sub-long v7, v22, p10

    .line 338
    .line 339
    long-to-int v3, v7

    .line 340
    iput v3, v10, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mExecutorAcquisitionLatencyMillis:I

    .line 341
    .line 342
    iput v2, v10, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mOnExecutorLatencyMillis:I

    .line 343
    .line 344
    iput v4, v10, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mEstimatedBinderLatencyMillis:I

    .line 345
    .line 346
    iput v12, v10, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsSucceeded:I

    .line 347
    .line 348
    move/from16 v2, v24

    .line 349
    .line 350
    iput v2, v10, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsFailed:I

    .line 351
    .line 352
    iget-object v2, v15, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 353
    .line 354
    iget-boolean v2, v2, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIsVMEnabled:Z

    .line 355
    .line 356
    invoke-virtual {v10, v2}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLaunchVMEnabled(Z)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 357
    .line 358
    .line 359
    move-result-object v2

    .line 360
    check-cast v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 361
    .line 362
    invoke-static {v2, v2}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticOutline0;->m(Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Lcom/android/server/appsearch/external/localstorage/stats/CallStats;

    .line 363
    .line 364
    .line 365
    move-result-object v2

    .line 366
    check-cast v1, Lcom/android/server/appsearch/stats/PlatformLogger;

    .line 367
    .line 368
    invoke-virtual {v1, v2}, Lcom/android/server/appsearch/stats/PlatformLogger;->logStats(Lcom/android/server/appsearch/external/localstorage/stats/CallStats;)V

    .line 369
    .line 370
    .line 371
    new-instance v1, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 372
    .line 373
    invoke-direct {v1}, Landroid/app/appsearch/stats/BaseStats$Builder;-><init>()V

    .line 374
    .line 375
    .line 376
    const/4 v4, 0x1

    .line 377
    invoke-virtual {v1, v4}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLaunchVMEnabled(Z)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 378
    .line 379
    .line 380
    move-result-object v1

    .line 381
    check-cast v1, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 382
    .line 383
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 384
    .line 385
    .line 386
    new-instance v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats;

    .line 387
    .line 388
    invoke-direct {v2, v1}, Lcom/android/server/appsearch/external/localstorage/stats/CallStats;-><init>(Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V

    .line 389
    .line 390
    .line 391
    invoke-virtual {v2}, Landroid/app/appsearch/stats/BaseStats;->getEnabledFeatures()J

    .line 392
    .line 393
    .line 394
    move-result-wide v1

    .line 395
    iget-object v3, v15, Lcom/android/server/appsearch/AppSearchUserInstance;->mLogger:Lcom/android/server/appsearch/InternalAppSearchLogger;

    .line 396
    .line 397
    invoke-virtual {v14, v13}, Landroid/app/appsearch/stats/SchemaMigrationStats$Builder;->setStatusCode(I)Landroid/app/appsearch/stats/SchemaMigrationStats$Builder;

    .line 398
    .line 399
    .line 400
    move-result-object v4

    .line 401
    invoke-virtual {v4, v6}, Landroid/app/appsearch/stats/SchemaMigrationStats$Builder;->setTotalLatencyMillis(I)Landroid/app/appsearch/stats/SchemaMigrationStats$Builder;

    .line 402
    .line 403
    .line 404
    move-result-object v4

    .line 405
    invoke-virtual {v4, v0}, Landroid/app/appsearch/stats/SchemaMigrationStats$Builder;->setSaveDocumentLatencyMillis(I)Landroid/app/appsearch/stats/SchemaMigrationStats$Builder;

    .line 406
    .line 407
    .line 408
    move-result-object v0

    .line 409
    invoke-virtual {v0, v1, v2}, Landroid/app/appsearch/stats/SchemaMigrationStats$Builder;->setEnabledFeatures(J)Landroid/app/appsearch/stats/SchemaMigrationStats$Builder;

    .line 410
    .line 411
    .line 412
    move-result-object v0

    .line 413
    invoke-virtual {v0}, Landroid/app/appsearch/stats/SchemaMigrationStats$Builder;->build()Landroid/app/appsearch/stats/SchemaMigrationStats;

    .line 414
    .line 415
    .line 416
    move-result-object v0

    .line 417
    check-cast v3, Lcom/android/server/appsearch/stats/PlatformLogger;

    .line 418
    .line 419
    invoke-virtual {v3, v0}, Lcom/android/server/appsearch/stats/PlatformLogger;->logStats(Landroid/app/appsearch/stats/SchemaMigrationStats;)V

    .line 420
    .line 421
    .line 422
    goto/16 :goto_2cb

    .line 423
    .line 424
    :catchall_1a7
    move-exception v0

    .line 425
    move-wide/from16 v8, p8

    .line 426
    .line 427
    move/from16 v2, v24

    .line 428
    .line 429
    const/4 v4, 0x1

    .line 430
    const/16 v7, 0x17

    .line 431
    .line 432
    :goto_1af
    move v7, v13

    .line 433
    move-wide/from16 v25, v8

    .line 434
    .line 435
    move-object v9, v3

    .line 436
    move v3, v12

    .line 437
    move-object v8, v15

    .line 438
    move-wide/from16 v12, v25

    .line 439
    .line 440
    goto/16 :goto_2d2

    .line 441
    .line 442
    :catch_1b9
    move-exception v0

    .line 443
    move-wide/from16 v8, p8

    .line 444
    .line 445
    move/from16 v2, v24

    .line 446
    .line 447
    const/4 v4, 0x1

    .line 448
    const/16 v7, 0x17

    .line 449
    .line 450
    :goto_1c1
    move v6, v7

    .line 451
    move v7, v2

    .line 452
    move v2, v6

    .line 453
    move v6, v12

    .line 454
    move-wide/from16 v25, v8

    .line 455
    .line 456
    move v8, v13

    .line 457
    move-wide/from16 v12, v25

    .line 458
    .line 459
    goto/16 :goto_227

    .line 460
    .line 461
    :catchall_1cc
    move-exception v0

    .line 462
    move-object/from16 v3, p3

    .line 463
    .line 464
    move v13, v4

    .line 465
    move v2, v7

    .line 466
    move-wide/from16 v22, v14

    .line 467
    .line 468
    move-object/from16 v14, v18

    .line 469
    .line 470
    move/from16 v12, v19

    .line 471
    .line 472
    const/4 v4, 0x1

    .line 473
    const/16 v7, 0x17

    .line 474
    .line 475
    move-object v15, v8

    .line 476
    move-wide/from16 v8, p8

    .line 477
    .line 478
    goto :goto_1af

    .line 479
    :catch_1de
    move-exception v0

    .line 480
    move-object/from16 v3, p3

    .line 481
    .line 482
    move v13, v4

    .line 483
    move v2, v7

    .line 484
    move-wide/from16 v22, v14

    .line 485
    .line 486
    move-object/from16 v14, v18

    .line 487
    .line 488
    move/from16 v12, v19

    .line 489
    .line 490
    const/4 v4, 0x1

    .line 491
    const/16 v7, 0x17

    .line 492
    .line 493
    move-object v15, v8

    .line 494
    move-wide/from16 v8, p8

    .line 495
    .line 496
    goto :goto_1c1

    .line 497
    :catchall_1f0
    move-exception v0

    .line 498
    move-wide/from16 v22, v14

    .line 499
    .line 500
    const/4 v4, 0x1

    .line 501
    move-object v14, v2

    .line 502
    move-object v15, v8

    .line 503
    const/16 v2, 0x17

    .line 504
    .line 505
    move-wide/from16 v8, p8

    .line 506
    .line 507
    move v2, v7

    .line 508
    move-wide v12, v8

    .line 509
    move-object v8, v15

    .line 510
    move-object v9, v3

    .line 511
    :goto_1fe
    move v3, v2

    .line 512
    goto/16 :goto_2d2

    .line 513
    .line 514
    :catch_201
    move-exception v0

    .line 515
    move-wide/from16 v22, v14

    .line 516
    .line 517
    const/4 v4, 0x1

    .line 518
    move-object v14, v2

    .line 519
    move-object v15, v8

    .line 520
    const/16 v2, 0x17

    .line 521
    .line 522
    move-wide/from16 v8, p8

    .line 523
    .line 524
    move v6, v7

    .line 525
    move-wide v12, v8

    .line 526
    :goto_20d
    move v8, v6

    .line 527
    goto :goto_227

    .line 528
    :catchall_20f
    move-exception v0

    .line 529
    move-wide/from16 v12, p8

    .line 530
    .line 531
    move-wide/from16 v22, v14

    .line 532
    .line 533
    const/4 v4, 0x1

    .line 534
    move-object v14, v2

    .line 535
    const/16 v2, 0x17

    .line 536
    .line 537
    move-object v9, v3

    .line 538
    move v2, v7

    .line 539
    goto :goto_1fe

    .line 540
    :catch_21b
    move-exception v0

    .line 541
    move-wide/from16 v12, p8

    .line 542
    .line 543
    move-wide/from16 v22, v14

    .line 544
    .line 545
    const/4 v4, 0x1

    .line 546
    move-object v14, v2

    .line 547
    const/16 v2, 0x17

    .line 548
    .line 549
    move v6, v7

    .line 550
    move-object v15, v8

    .line 551
    goto :goto_20d

    .line 552
    :goto_227
    add-int/2addr v7, v4

    .line 553
    :try_start_228
    invoke-static {v0}, Landroid/app/appsearch/AppSearchResult;->throwableToFailedResult(Ljava/lang/Throwable;)Landroid/app/appsearch/AppSearchResult;

    .line 554
    .line 555
    .line 556
    move-result-object v0

    .line 557
    invoke-virtual {v0}, Landroid/app/appsearch/AppSearchResult;->getResultCode()I

    .line 558
    .line 559
    .line 560
    move-result v8

    .line 561
    invoke-static {v0}, Landroid/app/appsearch/aidl/AppSearchResultParcel;->fromFailedResult(Landroid/app/appsearch/AppSearchResult;)Landroid/app/appsearch/aidl/AppSearchResultParcel;

    .line 562
    .line 563
    .line 564
    move-result-object v0

    .line 565
    invoke-static {v11, v0}, Lcom/android/server/appsearch/util/ServiceImplHelper;->invokeCallbackOnResult(Landroid/app/appsearch/aidl/IAppSearchResultCallback;Landroid/app/appsearch/aidl/AppSearchResultParcel;)V
    :try_end_237
    .catchall {:try_start_228 .. :try_end_237} :catchall_2cc

    .line 566
    .line 567
    .line 568
    if-eqz v15, :cond_2cb

    .line 569
    .line 570
    iget-object v0, v1, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 571
    .line 572
    invoke-static {v0, v5}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$mdropStorageInfoCacheForUser(Lcom/android/server/appsearch/AppSearchManagerService;Landroid/os/UserHandle;)V

    .line 573
    .line 574
    .line 575
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 576
    .line 577
    .line 578
    move-result-wide v0

    .line 579
    sub-long v4, v0, v22

    .line 580
    .line 581
    long-to-int v4, v4

    .line 582
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/PutDocumentsFromFileAidlRequest;->getBinderCallStartTimeMillis()J

    .line 583
    .line 584
    .line 585
    move-result-wide v16

    .line 586
    sub-long v2, p6, v16

    .line 587
    .line 588
    long-to-int v2, v2

    .line 589
    mul-int/lit8 v2, v2, 0x2

    .line 590
    .line 591
    move-wide/from16 v16, v0

    .line 592
    .line 593
    sub-long v0, v16, p6

    .line 594
    .line 595
    long-to-int v0, v0

    .line 596
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/PutDocumentsFromFileAidlRequest;->getTotalLatencyStartTimeMillis()J

    .line 597
    .line 598
    .line 599
    move-result-wide v18

    .line 600
    move v3, v6

    .line 601
    sub-long v5, v16, v18

    .line 602
    .line 603
    long-to-int v1, v5

    .line 604
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/PutDocumentsFromFileAidlRequest;->getBinderCallStartTimeMillis()J

    .line 605
    .line 606
    .line 607
    move-result-wide v5

    .line 608
    sub-long v5, v16, v5

    .line 609
    .line 610
    long-to-int v5, v5

    .line 611
    iget-object v6, v15, Lcom/android/server/appsearch/AppSearchUserInstance;->mLogger:Lcom/android/server/appsearch/InternalAppSearchLogger;

    .line 612
    .line 613
    move-object/from16 v9, p3

    .line 614
    .line 615
    iput-object v9, v10, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mPackageName:Ljava/lang/String;

    .line 616
    .line 617
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/PutDocumentsFromFileAidlRequest;->getDatabaseName()Ljava/lang/String;

    .line 618
    .line 619
    .line 620
    move-result-object v9

    .line 621
    iput-object v9, v10, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mDatabase:Ljava/lang/String;

    .line 622
    .line 623
    iput v8, v10, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mStatusCode:I

    .line 624
    .line 625
    iput v0, v10, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mTotalLatencyMillis:I

    .line 626
    .line 627
    iput-wide v12, v10, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallReceivedTimestampMillis:J

    .line 628
    .line 629
    const/16 v9, 0x17

    .line 630
    .line 631
    iput v9, v10, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallType:I

    .line 632
    .line 633
    sub-long v11, v22, p10

    .line 634
    .line 635
    long-to-int v0, v11

    .line 636
    iput v0, v10, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mExecutorAcquisitionLatencyMillis:I

    .line 637
    .line 638
    iput v4, v10, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mOnExecutorLatencyMillis:I

    .line 639
    .line 640
    iput v2, v10, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mEstimatedBinderLatencyMillis:I

    .line 641
    .line 642
    iput v3, v10, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsSucceeded:I

    .line 643
    .line 644
    iput v7, v10, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsFailed:I

    .line 645
    .line 646
    iget-object v0, v15, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 647
    .line 648
    iget-boolean v0, v0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIsVMEnabled:Z

    .line 649
    .line 650
    invoke-virtual {v10, v0}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLaunchVMEnabled(Z)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 651
    .line 652
    .line 653
    move-result-object v0

    .line 654
    check-cast v0, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 655
    .line 656
    invoke-static {v0, v0}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticOutline0;->m(Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Lcom/android/server/appsearch/external/localstorage/stats/CallStats;

    .line 657
    .line 658
    .line 659
    move-result-object v0

    .line 660
    check-cast v6, Lcom/android/server/appsearch/stats/PlatformLogger;

    .line 661
    .line 662
    invoke-virtual {v6, v0}, Lcom/android/server/appsearch/stats/PlatformLogger;->logStats(Lcom/android/server/appsearch/external/localstorage/stats/CallStats;)V

    .line 663
    .line 664
    .line 665
    new-instance v0, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 666
    .line 667
    invoke-direct {v0}, Landroid/app/appsearch/stats/BaseStats$Builder;-><init>()V

    .line 668
    .line 669
    .line 670
    const/4 v4, 0x1

    .line 671
    invoke-virtual {v0, v4}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLaunchVMEnabled(Z)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 672
    .line 673
    .line 674
    move-result-object v0

    .line 675
    check-cast v0, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 676
    .line 677
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 678
    .line 679
    .line 680
    new-instance v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats;

    .line 681
    .line 682
    invoke-direct {v2, v0}, Lcom/android/server/appsearch/external/localstorage/stats/CallStats;-><init>(Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V

    .line 683
    .line 684
    .line 685
    invoke-virtual {v2}, Landroid/app/appsearch/stats/BaseStats;->getEnabledFeatures()J

    .line 686
    .line 687
    .line 688
    move-result-wide v2

    .line 689
    iget-object v0, v15, Lcom/android/server/appsearch/AppSearchUserInstance;->mLogger:Lcom/android/server/appsearch/InternalAppSearchLogger;

    .line 690
    .line 691
    invoke-virtual {v14, v8}, Landroid/app/appsearch/stats/SchemaMigrationStats$Builder;->setStatusCode(I)Landroid/app/appsearch/stats/SchemaMigrationStats$Builder;

    .line 692
    .line 693
    .line 694
    move-result-object v4

    .line 695
    invoke-virtual {v4, v1}, Landroid/app/appsearch/stats/SchemaMigrationStats$Builder;->setTotalLatencyMillis(I)Landroid/app/appsearch/stats/SchemaMigrationStats$Builder;

    .line 696
    .line 697
    .line 698
    move-result-object v1

    .line 699
    invoke-virtual {v1, v5}, Landroid/app/appsearch/stats/SchemaMigrationStats$Builder;->setSaveDocumentLatencyMillis(I)Landroid/app/appsearch/stats/SchemaMigrationStats$Builder;

    .line 700
    .line 701
    .line 702
    move-result-object v1

    .line 703
    invoke-virtual {v1, v2, v3}, Landroid/app/appsearch/stats/SchemaMigrationStats$Builder;->setEnabledFeatures(J)Landroid/app/appsearch/stats/SchemaMigrationStats$Builder;

    .line 704
    .line 705
    .line 706
    move-result-object v1

    .line 707
    invoke-virtual {v1}, Landroid/app/appsearch/stats/SchemaMigrationStats$Builder;->build()Landroid/app/appsearch/stats/SchemaMigrationStats;

    .line 708
    .line 709
    .line 710
    move-result-object v1

    .line 711
    check-cast v0, Lcom/android/server/appsearch/stats/PlatformLogger;

    .line 712
    .line 713
    invoke-virtual {v0, v1}, Lcom/android/server/appsearch/stats/PlatformLogger;->logStats(Landroid/app/appsearch/stats/SchemaMigrationStats;)V

    .line 714
    .line 715
    .line 716
    :cond_2cb
    :goto_2cb
    return-void

    .line 717
    :catchall_2cc
    move-exception v0

    .line 718
    move-object v9, v3

    .line 719
    move v3, v6

    .line 720
    move v2, v7

    .line 721
    move v7, v8

    .line 722
    move-object v8, v15

    .line 723
    :goto_2d2
    if-eqz v8, :cond_367

    .line 724
    .line 725
    iget-object v1, v1, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 726
    .line 727
    invoke-static {v1, v5}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$mdropStorageInfoCacheForUser(Lcom/android/server/appsearch/AppSearchManagerService;Landroid/os/UserHandle;)V

    .line 728
    .line 729
    .line 730
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 731
    .line 732
    .line 733
    move-result-wide v4

    .line 734
    move-object/from16 p5, v0

    .line 735
    .line 736
    sub-long v0, v4, v22

    .line 737
    .line 738
    long-to-int v0, v0

    .line 739
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/PutDocumentsFromFileAidlRequest;->getBinderCallStartTimeMillis()J

    .line 740
    .line 741
    .line 742
    move-result-wide v15

    .line 743
    move-wide/from16 v18, v4

    .line 744
    .line 745
    sub-long v4, p6, v15

    .line 746
    .line 747
    long-to-int v1, v4

    .line 748
    mul-int/lit8 v1, v1, 0x2

    .line 749
    .line 750
    sub-long v4, v18, p6

    .line 751
    .line 752
    long-to-int v4, v4

    .line 753
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/PutDocumentsFromFileAidlRequest;->getTotalLatencyStartTimeMillis()J

    .line 754
    .line 755
    .line 756
    move-result-wide v5

    .line 757
    sub-long v5, v18, v5

    .line 758
    .line 759
    long-to-int v5, v5

    .line 760
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/PutDocumentsFromFileAidlRequest;->getBinderCallStartTimeMillis()J

    .line 761
    .line 762
    .line 763
    move-result-wide v15

    .line 764
    move v11, v5

    .line 765
    sub-long v5, v18, v15

    .line 766
    .line 767
    long-to-int v5, v5

    .line 768
    iget-object v6, v8, Lcom/android/server/appsearch/AppSearchUserInstance;->mLogger:Lcom/android/server/appsearch/InternalAppSearchLogger;

    .line 769
    .line 770
    iput-object v9, v10, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mPackageName:Ljava/lang/String;

    .line 771
    .line 772
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/PutDocumentsFromFileAidlRequest;->getDatabaseName()Ljava/lang/String;

    .line 773
    .line 774
    .line 775
    move-result-object v9

    .line 776
    iput-object v9, v10, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mDatabase:Ljava/lang/String;

    .line 777
    .line 778
    iput v7, v10, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mStatusCode:I

    .line 779
    .line 780
    iput v4, v10, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mTotalLatencyMillis:I

    .line 781
    .line 782
    iput-wide v12, v10, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallReceivedTimestampMillis:J

    .line 783
    .line 784
    const/16 v9, 0x17

    .line 785
    .line 786
    iput v9, v10, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallType:I

    .line 787
    .line 788
    sub-long v12, v22, p10

    .line 789
    .line 790
    long-to-int v4, v12

    .line 791
    iput v4, v10, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mExecutorAcquisitionLatencyMillis:I

    .line 792
    .line 793
    iput v0, v10, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mOnExecutorLatencyMillis:I

    .line 794
    .line 795
    iput v1, v10, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mEstimatedBinderLatencyMillis:I

    .line 796
    .line 797
    iput v3, v10, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsSucceeded:I

    .line 798
    .line 799
    iput v2, v10, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsFailed:I

    .line 800
    .line 801
    iget-object v0, v8, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 802
    .line 803
    iget-boolean v0, v0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIsVMEnabled:Z

    .line 804
    .line 805
    invoke-virtual {v10, v0}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLaunchVMEnabled(Z)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 806
    .line 807
    .line 808
    move-result-object v0

    .line 809
    check-cast v0, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 810
    .line 811
    invoke-static {v0, v0}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticOutline0;->m(Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Lcom/android/server/appsearch/external/localstorage/stats/CallStats;

    .line 812
    .line 813
    .line 814
    move-result-object v0

    .line 815
    check-cast v6, Lcom/android/server/appsearch/stats/PlatformLogger;

    .line 816
    .line 817
    invoke-virtual {v6, v0}, Lcom/android/server/appsearch/stats/PlatformLogger;->logStats(Lcom/android/server/appsearch/external/localstorage/stats/CallStats;)V

    .line 818
    .line 819
    .line 820
    new-instance v0, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 821
    .line 822
    invoke-direct {v0}, Landroid/app/appsearch/stats/BaseStats$Builder;-><init>()V

    .line 823
    .line 824
    .line 825
    const/4 v4, 0x1

    .line 826
    invoke-virtual {v0, v4}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLaunchVMEnabled(Z)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 827
    .line 828
    .line 829
    move-result-object v0

    .line 830
    check-cast v0, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 831
    .line 832
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 833
    .line 834
    .line 835
    new-instance v1, Lcom/android/server/appsearch/external/localstorage/stats/CallStats;

    .line 836
    .line 837
    invoke-direct {v1, v0}, Lcom/android/server/appsearch/external/localstorage/stats/CallStats;-><init>(Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V

    .line 838
    .line 839
    .line 840
    invoke-virtual {v1}, Landroid/app/appsearch/stats/BaseStats;->getEnabledFeatures()J

    .line 841
    .line 842
    .line 843
    move-result-wide v0

    .line 844
    iget-object v2, v8, Lcom/android/server/appsearch/AppSearchUserInstance;->mLogger:Lcom/android/server/appsearch/InternalAppSearchLogger;

    .line 845
    .line 846
    invoke-virtual {v14, v7}, Landroid/app/appsearch/stats/SchemaMigrationStats$Builder;->setStatusCode(I)Landroid/app/appsearch/stats/SchemaMigrationStats$Builder;

    .line 847
    .line 848
    .line 849
    move-result-object v3

    .line 850
    invoke-virtual {v3, v11}, Landroid/app/appsearch/stats/SchemaMigrationStats$Builder;->setTotalLatencyMillis(I)Landroid/app/appsearch/stats/SchemaMigrationStats$Builder;

    .line 851
    .line 852
    .line 853
    move-result-object v3

    .line 854
    invoke-virtual {v3, v5}, Landroid/app/appsearch/stats/SchemaMigrationStats$Builder;->setSaveDocumentLatencyMillis(I)Landroid/app/appsearch/stats/SchemaMigrationStats$Builder;

    .line 855
    .line 856
    .line 857
    move-result-object v3

    .line 858
    invoke-virtual {v3, v0, v1}, Landroid/app/appsearch/stats/SchemaMigrationStats$Builder;->setEnabledFeatures(J)Landroid/app/appsearch/stats/SchemaMigrationStats$Builder;

    .line 859
    .line 860
    .line 861
    move-result-object v0

    .line 862
    invoke-virtual {v0}, Landroid/app/appsearch/stats/SchemaMigrationStats$Builder;->build()Landroid/app/appsearch/stats/SchemaMigrationStats;

    .line 863
    .line 864
    .line 865
    move-result-object v0

    .line 866
    check-cast v2, Lcom/android/server/appsearch/stats/PlatformLogger;

    .line 867
    .line 868
    invoke-virtual {v2, v0}, Lcom/android/server/appsearch/stats/PlatformLogger;->logStats(Landroid/app/appsearch/stats/SchemaMigrationStats;)V

    .line 869
    .line 870
    .line 871
    goto :goto_369

    .line 872
    :cond_367
    move-object/from16 p5, v0

    .line 873
    .line 874
    :goto_369
    throw p5
.end method

.method public final lambda$removeBlob$6(Landroid/os/UserHandle;Landroid/app/appsearch/aidl/RemoveBlobAidlRequest;Ljava/lang/String;Ljava/lang/String;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;Landroid/app/appsearch/aidl/IAppSearchResultCallback;JJJ)V
    .registers 32

    .line 1
    move-object/from16 v1, p0

    .line 2
    .line 3
    move-object/from16 v2, p1

    .line 4
    .line 5
    move-object/from16 v3, p3

    .line 6
    .line 7
    move-object/from16 v4, p5

    .line 8
    .line 9
    move-object/from16 v5, p6

    .line 10
    .line 11
    move-wide/from16 v6, p9

    .line 12
    .line 13
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 14
    .line 15
    .line 16
    move-result-wide v8

    .line 17
    :try_start_10
    new-instance v13, Landroid/app/appsearch/AppSearchBatchResult$Builder;

    .line 18
    .line 19
    invoke-direct {v13}, Landroid/app/appsearch/AppSearchBatchResult$Builder;-><init>()V

    .line 20
    .line 21
    .line 22
    iget-object v0, v1, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 23
    .line 24
    invoke-static {v0}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmAppSearchUserInstanceManager(Lcom/android/server/appsearch/AppSearchManagerService;)Lcom/android/server/appsearch/AppSearchUserInstanceManager;

    .line 25
    .line 26
    .line 27
    move-result-object v0

    .line 28
    invoke-virtual {v0, v2}, Lcom/android/server/appsearch/AppSearchUserInstanceManager;->getUserInstance(Landroid/os/UserHandle;)Lcom/android/server/appsearch/AppSearchUserInstance;

    .line 29
    .line 30
    .line 31
    move-result-object v14
    :try_end_1f
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_10 .. :try_end_1f} :catch_101
    .catch Ljava/lang/RuntimeException; {:try_start_10 .. :try_end_1f} :catch_101
    .catch Ljava/lang/InterruptedException; {:try_start_10 .. :try_end_1f} :catch_101
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_10 .. :try_end_1f} :catch_101
    .catchall {:try_start_10 .. :try_end_1f} :catchall_fb

    .line 32
    :try_start_1f
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/RemoveBlobAidlRequest;->getBlobHandles()Ljava/util/List;

    .line 33
    .line 34
    .line 35
    move-result-object v15
    :try_end_23
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_1f .. :try_end_23} :catch_f3
    .catch Ljava/lang/RuntimeException; {:try_start_1f .. :try_end_23} :catch_f3
    .catch Ljava/lang/InterruptedException; {:try_start_1f .. :try_end_23} :catch_f3
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_1f .. :try_end_23} :catch_f3
    .catchall {:try_start_1f .. :try_end_23} :catchall_eb

    .line 36
    const/4 v10, 0x0

    .line 37
    const/4 v11, 0x0

    .line 38
    const/16 v16, 0x0

    .line 39
    .line 40
    :goto_27
    :try_start_27
    invoke-interface {v15}, Ljava/util/List;->size()I

    .line 41
    .line 42
    .line 43
    move-result v0
    :try_end_2b
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_27 .. :try_end_2b} :catch_e7
    .catch Ljava/lang/RuntimeException; {:try_start_27 .. :try_end_2b} :catch_e7
    .catch Ljava/lang/InterruptedException; {:try_start_27 .. :try_end_2b} :catch_e7
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_27 .. :try_end_2b} :catch_e7
    .catchall {:try_start_27 .. :try_end_2b} :catchall_e3

    .line 44
    if-ge v11, v0, :cond_73

    .line 45
    .line 46
    :try_start_2d
    invoke-interface {v15, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 47
    .line 48
    .line 49
    move-result-object v0

    .line 50
    move-object v12, v0

    .line 51
    check-cast v12, Landroid/app/appsearch/AppSearchBlobHandle;
    :try_end_34
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_2d .. :try_end_34} :catch_55
    .catch Ljava/lang/RuntimeException; {:try_start_2d .. :try_end_34} :catch_55
    .catch Ljava/lang/InterruptedException; {:try_start_2d .. :try_end_34} :catch_55
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_2d .. :try_end_34} :catch_55
    .catchall {:try_start_2d .. :try_end_34} :catchall_51

    .line 52
    .line 53
    :try_start_34
    iget-object v0, v14, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;
    :try_end_36
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_34 .. :try_end_36} :catch_59
    .catch Ljava/io/IOException; {:try_start_34 .. :try_end_36} :catch_59
    .catch Ljava/lang/RuntimeException; {:try_start_34 .. :try_end_36} :catch_55
    .catch Ljava/lang/InterruptedException; {:try_start_34 .. :try_end_36} :catch_55
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_34 .. :try_end_36} :catch_55
    .catchall {:try_start_34 .. :try_end_36} :catchall_51

    .line 54
    .line 55
    move-wide/from16 v17, v8

    .line 56
    .line 57
    move-object/from16 v8, p4

    .line 58
    .line 59
    :try_start_3a
    invoke-virtual {v0, v3, v8, v12, v4}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->removeBlob(Ljava/lang/String;Ljava/lang/String;Landroid/app/appsearch/AppSearchBlobHandle;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V
    :try_end_3d
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_3a .. :try_end_3d} :catch_4e
    .catch Ljava/io/IOException; {:try_start_3a .. :try_end_3d} :catch_4e
    .catch Ljava/lang/RuntimeException; {:try_start_3a .. :try_end_3d} :catch_48
    .catch Ljava/lang/InterruptedException; {:try_start_3a .. :try_end_3d} :catch_48
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_3a .. :try_end_3d} :catch_48
    .catchall {:try_start_3a .. :try_end_3d} :catchall_42

    .line 60
    .line 61
    .line 62
    const/4 v9, 0x0

    .line 63
    :try_start_3e
    invoke-virtual {v13, v12, v9}, Landroid/app/appsearch/AppSearchBatchResult$Builder;->setSuccess(Ljava/lang/Object;Ljava/lang/Object;)Landroid/app/appsearch/AppSearchBatchResult$Builder;
    :try_end_41
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_3e .. :try_end_41} :catch_4c
    .catch Ljava/io/IOException; {:try_start_3e .. :try_end_41} :catch_4c
    .catch Ljava/lang/RuntimeException; {:try_start_3e .. :try_end_41} :catch_48
    .catch Ljava/lang/InterruptedException; {:try_start_3e .. :try_end_41} :catch_48
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_3e .. :try_end_41} :catch_48
    .catchall {:try_start_3e .. :try_end_41} :catchall_42

    .line 64
    .line 65
    .line 66
    goto :goto_6e

    .line 67
    :catchall_42
    move-exception v0

    .line 68
    :goto_43
    move-object v12, v14

    .line 69
    :goto_44
    move/from16 v11, v16

    .line 70
    .line 71
    goto/16 :goto_15f

    .line 72
    .line 73
    :catch_48
    move-exception v0

    .line 74
    :goto_49
    move-object v12, v14

    .line 75
    goto/16 :goto_107

    .line 76
    .line 77
    :catch_4c
    move-exception v0

    .line 78
    goto :goto_5f

    .line 79
    :catch_4e
    move-exception v0

    .line 80
    const/4 v9, 0x0

    .line 81
    goto :goto_5f

    .line 82
    :catchall_51
    move-exception v0

    .line 83
    move-wide/from16 v17, v8

    .line 84
    .line 85
    goto :goto_43

    .line 86
    :catch_55
    move-exception v0

    .line 87
    move-wide/from16 v17, v8

    .line 88
    .line 89
    goto :goto_49

    .line 90
    :catch_59
    move-exception v0

    .line 91
    move-wide/from16 v17, v8

    .line 92
    .line 93
    const/4 v9, 0x0

    .line 94
    move-object/from16 v8, p4

    .line 95
    .line 96
    :goto_5f
    :try_start_5f
    invoke-static {v0}, Landroid/app/appsearch/AppSearchResult;->throwableToFailedResult(Ljava/lang/Throwable;)Landroid/app/appsearch/AppSearchResult;

    .line 97
    .line 98
    .line 99
    move-result-object v0

    .line 100
    invoke-virtual {v13, v12, v0}, Landroid/app/appsearch/AppSearchBatchResult$Builder;->setResult(Ljava/lang/Object;Landroid/app/appsearch/AppSearchResult;)Landroid/app/appsearch/AppSearchBatchResult$Builder;

    .line 101
    .line 102
    .line 103
    invoke-virtual {v0}, Landroid/app/appsearch/AppSearchResult;->getResultCode()I

    .line 104
    .line 105
    .line 106
    move-result v0
    :try_end_6a
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_5f .. :try_end_6a} :catch_48
    .catch Ljava/lang/RuntimeException; {:try_start_5f .. :try_end_6a} :catch_48
    .catch Ljava/lang/InterruptedException; {:try_start_5f .. :try_end_6a} :catch_48
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_5f .. :try_end_6a} :catch_48
    .catchall {:try_start_5f .. :try_end_6a} :catchall_42

    .line 107
    add-int/lit8 v10, v10, 0x1

    .line 108
    .line 109
    move/from16 v16, v0

    .line 110
    .line 111
    :goto_6e
    add-int/lit8 v11, v11, 0x1

    .line 112
    .line 113
    move-wide/from16 v8, v17

    .line 114
    .line 115
    goto :goto_27

    .line 116
    :cond_73
    move-wide/from16 v17, v8

    .line 117
    .line 118
    :try_start_75
    new-instance v0, Landroid/app/appsearch/RemoveBlobResponse;

    .line 119
    .line 120
    invoke-virtual {v13}, Landroid/app/appsearch/AppSearchBatchResult$Builder;->build()Landroid/app/appsearch/AppSearchBatchResult;

    .line 121
    .line 122
    .line 123
    move-result-object v8

    .line 124
    invoke-direct {v0, v8}, Landroid/app/appsearch/RemoveBlobResponse;-><init>(Landroid/app/appsearch/AppSearchBatchResult;)V

    .line 125
    .line 126
    .line 127
    invoke-static {v0}, Landroid/app/appsearch/aidl/AppSearchResultParcelV2;->fromRemoveBlobResponseParcel(Landroid/app/appsearch/RemoveBlobResponse;)Landroid/app/appsearch/aidl/AppSearchResultParcelV2;

    .line 128
    .line 129
    .line 130
    move-result-object v0

    .line 131
    invoke-static {v5, v0}, Lcom/android/server/appsearch/util/ServiceImplHelper;->invokeCallbackOnResult(Landroid/app/appsearch/aidl/IAppSearchResultCallback;Landroid/app/appsearch/aidl/AppSearchResultParcelV2;)V
    :try_end_85
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_75 .. :try_end_85} :catch_de
    .catch Ljava/lang/RuntimeException; {:try_start_75 .. :try_end_85} :catch_de
    .catch Ljava/lang/InterruptedException; {:try_start_75 .. :try_end_85} :catch_de
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_75 .. :try_end_85} :catch_de
    .catchall {:try_start_75 .. :try_end_85} :catchall_d8

    .line 132
    .line 133
    .line 134
    if-eqz v14, :cond_158

    .line 135
    .line 136
    iget-object v0, v1, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 137
    .line 138
    invoke-static {v0, v2}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$mdropStorageInfoCacheForUser(Lcom/android/server/appsearch/AppSearchManagerService;Landroid/os/UserHandle;)V

    .line 139
    .line 140
    .line 141
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/RemoveBlobAidlRequest;->getBinderCallStartTimeMillis()J

    .line 142
    .line 143
    .line 144
    move-result-wide v0

    .line 145
    sub-long v0, p7, v0

    .line 146
    .line 147
    long-to-int v0, v0

    .line 148
    mul-int/lit8 v0, v0, 0x2

    .line 149
    .line 150
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 151
    .line 152
    .line 153
    move-result-wide v1

    .line 154
    sub-long v8, v1, v17

    .line 155
    .line 156
    long-to-int v5, v8

    .line 157
    sub-long v1, v1, p7

    .line 158
    .line 159
    long-to-int v1, v1

    .line 160
    iget-object v2, v14, Lcom/android/server/appsearch/AppSearchUserInstance;->mLogger:Lcom/android/server/appsearch/InternalAppSearchLogger;

    .line 161
    .line 162
    iput-object v3, v4, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mPackageName:Ljava/lang/String;

    .line 163
    .line 164
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/RemoveBlobAidlRequest;->getCallingDatabaseName()Ljava/lang/String;

    .line 165
    .line 166
    .line 167
    move-result-object v3

    .line 168
    iput-object v3, v4, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mDatabase:Ljava/lang/String;

    .line 169
    .line 170
    const/16 v3, 0x24

    .line 171
    .line 172
    iput v3, v4, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallType:I

    .line 173
    .line 174
    move/from16 v11, v16

    .line 175
    .line 176
    iput v11, v4, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mStatusCode:I

    .line 177
    .line 178
    iput-wide v6, v4, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallReceivedTimestampMillis:J

    .line 179
    .line 180
    iput v1, v4, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mTotalLatencyMillis:I

    .line 181
    .line 182
    sub-long v8, v17, p11

    .line 183
    .line 184
    long-to-int v1, v8

    .line 185
    iput v1, v4, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mExecutorAcquisitionLatencyMillis:I

    .line 186
    .line 187
    iput v5, v4, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mOnExecutorLatencyMillis:I

    .line 188
    .line 189
    iput v0, v4, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mEstimatedBinderLatencyMillis:I

    .line 190
    .line 191
    const/4 v1, 0x0

    .line 192
    iput v1, v4, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsSucceeded:I

    .line 193
    .line 194
    iput v10, v4, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsFailed:I

    .line 195
    .line 196
    iget-object v0, v14, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 197
    .line 198
    :goto_c5
    iget-boolean v0, v0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIsVMEnabled:Z

    .line 199
    .line 200
    invoke-virtual {v4, v0}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLaunchVMEnabled(Z)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 201
    .line 202
    .line 203
    move-result-object v0

    .line 204
    check-cast v0, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 205
    .line 206
    invoke-static {v0, v0}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticOutline0;->m(Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Lcom/android/server/appsearch/external/localstorage/stats/CallStats;

    .line 207
    .line 208
    .line 209
    move-result-object v0

    .line 210
    check-cast v2, Lcom/android/server/appsearch/stats/PlatformLogger;

    .line 211
    .line 212
    invoke-virtual {v2, v0}, Lcom/android/server/appsearch/stats/PlatformLogger;->logStats(Lcom/android/server/appsearch/external/localstorage/stats/CallStats;)V

    .line 213
    .line 214
    .line 215
    goto/16 :goto_158

    .line 216
    .line 217
    :catchall_d8
    move-exception v0

    .line 218
    :goto_d9
    move/from16 v11, v16

    .line 219
    .line 220
    move-object v12, v14

    .line 221
    goto/16 :goto_15f

    .line 222
    .line 223
    :catch_de
    move-exception v0

    .line 224
    :goto_df
    move/from16 v11, v16

    .line 225
    .line 226
    goto/16 :goto_49

    .line 227
    .line 228
    :catchall_e3
    move-exception v0

    .line 229
    move-wide/from16 v17, v8

    .line 230
    .line 231
    goto :goto_d9

    .line 232
    :catch_e7
    move-exception v0

    .line 233
    move-wide/from16 v17, v8

    .line 234
    .line 235
    goto :goto_df

    .line 236
    :catchall_eb
    move-exception v0

    .line 237
    move-wide/from16 v17, v8

    .line 238
    .line 239
    move-object v12, v14

    .line 240
    :goto_ef
    const/4 v10, 0x0

    .line 241
    const/4 v11, 0x0

    .line 242
    goto/16 :goto_15f

    .line 243
    .line 244
    :catch_f3
    move-exception v0

    .line 245
    move-wide/from16 v17, v8

    .line 246
    .line 247
    move-object v12, v14

    .line 248
    :goto_f7
    const/4 v10, 0x0

    .line 249
    const/16 v16, 0x0

    .line 250
    .line 251
    goto :goto_107

    .line 252
    :catchall_fb
    move-exception v0

    .line 253
    move-wide/from16 v17, v8

    .line 254
    .line 255
    const/4 v9, 0x0

    .line 256
    move-object v12, v9

    .line 257
    goto :goto_ef

    .line 258
    :catch_101
    move-exception v0

    .line 259
    move-wide/from16 v17, v8

    .line 260
    .line 261
    const/4 v9, 0x0

    .line 262
    move-object v12, v9

    .line 263
    goto :goto_f7

    .line 264
    :goto_107
    add-int/lit8 v10, v10, 0x1

    .line 265
    .line 266
    :try_start_109
    invoke-static {v0}, Landroid/app/appsearch/AppSearchResult;->throwableToFailedResult(Ljava/lang/Throwable;)Landroid/app/appsearch/AppSearchResult;

    .line 267
    .line 268
    .line 269
    move-result-object v0

    .line 270
    invoke-virtual {v0}, Landroid/app/appsearch/AppSearchResult;->getResultCode()I

    .line 271
    .line 272
    .line 273
    move-result v8
    :try_end_111
    .catchall {:try_start_109 .. :try_end_111} :catchall_15c

    .line 274
    :try_start_111
    invoke-static {v0}, Landroid/app/appsearch/aidl/AppSearchResultParcelV2;->fromFailedResult(Landroid/app/appsearch/AppSearchResult;)Landroid/app/appsearch/aidl/AppSearchResultParcelV2;

    .line 275
    .line 276
    .line 277
    move-result-object v0

    .line 278
    invoke-static {v5, v0}, Lcom/android/server/appsearch/util/ServiceImplHelper;->invokeCallbackOnResult(Landroid/app/appsearch/aidl/IAppSearchResultCallback;Landroid/app/appsearch/aidl/AppSearchResultParcelV2;)V
    :try_end_118
    .catchall {:try_start_111 .. :try_end_118} :catchall_159

    .line 279
    .line 280
    .line 281
    if-eqz v12, :cond_158

    .line 282
    .line 283
    iget-object v0, v1, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 284
    .line 285
    invoke-static {v0, v2}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$mdropStorageInfoCacheForUser(Lcom/android/server/appsearch/AppSearchManagerService;Landroid/os/UserHandle;)V

    .line 286
    .line 287
    .line 288
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/RemoveBlobAidlRequest;->getBinderCallStartTimeMillis()J

    .line 289
    .line 290
    .line 291
    move-result-wide v0

    .line 292
    sub-long v0, p7, v0

    .line 293
    .line 294
    long-to-int v0, v0

    .line 295
    mul-int/lit8 v0, v0, 0x2

    .line 296
    .line 297
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 298
    .line 299
    .line 300
    move-result-wide v1

    .line 301
    sub-long v13, v1, v17

    .line 302
    .line 303
    long-to-int v5, v13

    .line 304
    sub-long v1, v1, p7

    .line 305
    .line 306
    long-to-int v1, v1

    .line 307
    iget-object v2, v12, Lcom/android/server/appsearch/AppSearchUserInstance;->mLogger:Lcom/android/server/appsearch/InternalAppSearchLogger;

    .line 308
    .line 309
    iput-object v3, v4, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mPackageName:Ljava/lang/String;

    .line 310
    .line 311
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/RemoveBlobAidlRequest;->getCallingDatabaseName()Ljava/lang/String;

    .line 312
    .line 313
    .line 314
    move-result-object v3

    .line 315
    iput-object v3, v4, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mDatabase:Ljava/lang/String;

    .line 316
    .line 317
    const/16 v3, 0x24

    .line 318
    .line 319
    iput v3, v4, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallType:I

    .line 320
    .line 321
    iput v8, v4, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mStatusCode:I

    .line 322
    .line 323
    iput-wide v6, v4, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallReceivedTimestampMillis:J

    .line 324
    .line 325
    iput v1, v4, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mTotalLatencyMillis:I

    .line 326
    .line 327
    sub-long v8, v17, p11

    .line 328
    .line 329
    long-to-int v1, v8

    .line 330
    iput v1, v4, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mExecutorAcquisitionLatencyMillis:I

    .line 331
    .line 332
    iput v5, v4, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mOnExecutorLatencyMillis:I

    .line 333
    .line 334
    iput v0, v4, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mEstimatedBinderLatencyMillis:I

    .line 335
    .line 336
    const/4 v1, 0x0

    .line 337
    iput v1, v4, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsSucceeded:I

    .line 338
    .line 339
    iput v10, v4, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsFailed:I

    .line 340
    .line 341
    iget-object v0, v12, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 342
    .line 343
    goto/16 :goto_c5

    .line 344
    .line 345
    :cond_158
    :goto_158
    return-void

    .line 346
    :catchall_159
    move-exception v0

    .line 347
    move v11, v8

    .line 348
    goto :goto_15f

    .line 349
    :catchall_15c
    move-exception v0

    .line 350
    goto/16 :goto_44

    .line 351
    .line 352
    :goto_15f
    if-eqz v12, :cond_1ae

    .line 353
    .line 354
    iget-object v1, v1, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 355
    .line 356
    invoke-static {v1, v2}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$mdropStorageInfoCacheForUser(Lcom/android/server/appsearch/AppSearchManagerService;Landroid/os/UserHandle;)V

    .line 357
    .line 358
    .line 359
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/RemoveBlobAidlRequest;->getBinderCallStartTimeMillis()J

    .line 360
    .line 361
    .line 362
    move-result-wide v1

    .line 363
    sub-long v1, p7, v1

    .line 364
    .line 365
    long-to-int v1, v1

    .line 366
    mul-int/lit8 v1, v1, 0x2

    .line 367
    .line 368
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 369
    .line 370
    .line 371
    move-result-wide v8

    .line 372
    sub-long v13, v8, v17

    .line 373
    .line 374
    long-to-int v2, v13

    .line 375
    sub-long v8, v8, p7

    .line 376
    .line 377
    long-to-int v5, v8

    .line 378
    iget-object v8, v12, Lcom/android/server/appsearch/AppSearchUserInstance;->mLogger:Lcom/android/server/appsearch/InternalAppSearchLogger;

    .line 379
    .line 380
    iput-object v3, v4, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mPackageName:Ljava/lang/String;

    .line 381
    .line 382
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/RemoveBlobAidlRequest;->getCallingDatabaseName()Ljava/lang/String;

    .line 383
    .line 384
    .line 385
    move-result-object v3

    .line 386
    iput-object v3, v4, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mDatabase:Ljava/lang/String;

    .line 387
    .line 388
    const/16 v3, 0x24

    .line 389
    .line 390
    iput v3, v4, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallType:I

    .line 391
    .line 392
    iput v11, v4, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mStatusCode:I

    .line 393
    .line 394
    iput-wide v6, v4, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallReceivedTimestampMillis:J

    .line 395
    .line 396
    iput v5, v4, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mTotalLatencyMillis:I

    .line 397
    .line 398
    sub-long v5, v17, p11

    .line 399
    .line 400
    long-to-int v3, v5

    .line 401
    iput v3, v4, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mExecutorAcquisitionLatencyMillis:I

    .line 402
    .line 403
    iput v2, v4, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mOnExecutorLatencyMillis:I

    .line 404
    .line 405
    iput v1, v4, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mEstimatedBinderLatencyMillis:I

    .line 406
    .line 407
    const/4 v1, 0x0

    .line 408
    iput v1, v4, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsSucceeded:I

    .line 409
    .line 410
    iput v10, v4, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsFailed:I

    .line 411
    .line 412
    iget-object v1, v12, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 413
    .line 414
    iget-boolean v1, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIsVMEnabled:Z

    .line 415
    .line 416
    invoke-virtual {v4, v1}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLaunchVMEnabled(Z)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 417
    .line 418
    .line 419
    move-result-object v1

    .line 420
    check-cast v1, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 421
    .line 422
    invoke-static {v1, v1}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticOutline0;->m(Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Lcom/android/server/appsearch/external/localstorage/stats/CallStats;

    .line 423
    .line 424
    .line 425
    move-result-object v1

    .line 426
    check-cast v8, Lcom/android/server/appsearch/stats/PlatformLogger;

    .line 427
    .line 428
    invoke-virtual {v8, v1}, Lcom/android/server/appsearch/stats/PlatformLogger;->logStats(Lcom/android/server/appsearch/external/localstorage/stats/CallStats;)V

    .line 429
    .line 430
    .line 431
    :cond_1ae
    throw v0
.end method

.method public final lambda$removeByDocumentId$18(Landroid/os/UserHandle;Landroid/app/appsearch/aidl/RemoveByDocumentIdAidlRequest;Landroid/app/appsearch/aidl/IAppSearchBatchResultCallback;Ljava/lang/String;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;JJJ)V
    .registers 34

    .line 1
    move-object/from16 v1, p0

    .line 2
    .line 3
    move-object/from16 v5, p1

    .line 4
    .line 5
    move-object/from16 v10, p3

    .line 6
    .line 7
    move-object/from16 v12, p4

    .line 8
    .line 9
    move-object/from16 v2, p5

    .line 10
    .line 11
    move-wide/from16 v3, p8

    .line 12
    .line 13
    const-string v0, "Request to delete items in namespace "

    .line 14
    .line 15
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 16
    .line 17
    .line 18
    move-result-wide v18

    .line 19
    const/4 v6, 0x5

    .line 20
    const/4 v7, 0x0

    .line 21
    const/4 v8, 0x0

    .line 22
    :try_start_15
    new-instance v9, Landroid/app/appsearch/AppSearchBatchResult$Builder;

    .line 23
    .line 24
    invoke-direct {v9}, Landroid/app/appsearch/AppSearchBatchResult$Builder;-><init>()V

    .line 25
    .line 26
    .line 27
    iget-object v11, v1, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 28
    .line 29
    invoke-static {v11}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmAppSearchUserInstanceManager(Lcom/android/server/appsearch/AppSearchManagerService;)Lcom/android/server/appsearch/AppSearchUserInstanceManager;

    .line 30
    .line 31
    .line 32
    move-result-object v11

    .line 33
    invoke-virtual {v11, v5}, Lcom/android/server/appsearch/AppSearchUserInstanceManager;->getUserInstance(Landroid/os/UserHandle;)Lcom/android/server/appsearch/AppSearchUserInstance;

    .line 34
    .line 35
    .line 36
    move-result-object v11
    :try_end_24
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_15 .. :try_end_24} :catch_2cd
    .catch Ljava/lang/RuntimeException; {:try_start_15 .. :try_end_24} :catch_2cd
    .catch Ljava/lang/InterruptedException; {:try_start_15 .. :try_end_24} :catch_2cd
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_15 .. :try_end_24} :catch_2cd
    .catchall {:try_start_15 .. :try_end_24} :catchall_2c7

    .line 37
    :try_start_24
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/RemoveByDocumentIdAidlRequest;->getRemoveByDocumentIdRequest()Landroid/app/appsearch/RemoveByDocumentIdRequest;

    .line 38
    .line 39
    .line 40
    move-result-object v13

    .line 41
    invoke-virtual {v13}, Landroid/app/appsearch/RemoveByDocumentIdRequest;->getIds()Ljava/util/Set;

    .line 42
    .line 43
    .line 44
    move-result-object v13

    .line 45
    invoke-interface {v13}, Ljava/util/Set;->isEmpty()Z

    .line 46
    .line 47
    .line 48
    move-result v13
    :try_end_30
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_24 .. :try_end_30} :catch_2c0
    .catch Ljava/lang/RuntimeException; {:try_start_24 .. :try_end_30} :catch_2c0
    .catch Ljava/lang/InterruptedException; {:try_start_24 .. :try_end_30} :catch_2c0
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_24 .. :try_end_30} :catch_2c0
    .catchall {:try_start_24 .. :try_end_30} :catchall_2b9

    .line 49
    if-eqz v13, :cond_c1

    .line 50
    .line 51
    :try_start_32
    sget-boolean v8, Landroid/app/appsearch/util/LogUtil;->DEBUG:Z

    .line 52
    .line 53
    if-eqz v8, :cond_69

    .line 54
    .line 55
    const-string v8, "AppSearchManagerService"

    .line 56
    .line 57
    new-instance v13, Ljava/lang/StringBuilder;

    .line 58
    .line 59
    invoke-direct {v13, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 60
    .line 61
    .line 62
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/RemoveByDocumentIdAidlRequest;->getRemoveByDocumentIdRequest()Landroid/app/appsearch/RemoveByDocumentIdRequest;

    .line 63
    .line 64
    .line 65
    move-result-object v0

    .line 66
    invoke-virtual {v0}, Landroid/app/appsearch/RemoveByDocumentIdRequest;->getNamespace()Ljava/lang/String;

    .line 67
    .line 68
    .line 69
    move-result-object v0

    .line 70
    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 71
    .line 72
    .line 73
    const-string v0, " specified no ids!"

    .line 74
    .line 75
    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 76
    .line 77
    .line 78
    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 79
    .line 80
    .line 81
    move-result-object v0

    .line 82
    invoke-static {v8, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 83
    .line 84
    .line 85
    goto :goto_69

    .line 86
    :catchall_55
    move-exception v0

    .line 87
    move-object v14, v2

    .line 88
    move v13, v6

    .line 89
    move-object v8, v11

    .line 90
    move v11, v7

    .line 91
    move-wide v6, v3

    .line 92
    move-object v3, v12

    .line 93
    move v12, v11

    .line 94
    goto/16 :goto_334

    .line 95
    .line 96
    :catch_5f
    move-exception v0

    .line 97
    move-object v14, v2

    .line 98
    move v13, v6

    .line 99
    move-object v8, v11

    .line 100
    move v11, v7

    .line 101
    move-wide v6, v3

    .line 102
    move-object v3, v12

    .line 103
    move v12, v11

    .line 104
    goto/16 :goto_2d3

    .line 105
    .line 106
    :cond_69
    :goto_69
    invoke-virtual {v9}, Landroid/app/appsearch/AppSearchBatchResult$Builder;->build()Landroid/app/appsearch/AppSearchBatchResult;

    .line 107
    .line 108
    .line 109
    move-result-object v0

    .line 110
    invoke-static {v0}, Landroid/app/appsearch/aidl/AppSearchBatchResultParcel;->fromStringToVoid(Landroid/app/appsearch/AppSearchBatchResult;)Landroid/app/appsearch/aidl/AppSearchBatchResultParcel;

    .line 111
    .line 112
    .line 113
    move-result-object v0

    .line 114
    invoke-static {v10, v0}, Lcom/android/server/appsearch/util/ServiceImplHelper;->invokeCallbackOnResult(Landroid/app/appsearch/aidl/IAppSearchBatchResultCallback;Landroid/app/appsearch/aidl/AppSearchBatchResultParcel;)V
    :try_end_74
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_32 .. :try_end_74} :catch_5f
    .catch Ljava/lang/RuntimeException; {:try_start_32 .. :try_end_74} :catch_5f
    .catch Ljava/lang/InterruptedException; {:try_start_32 .. :try_end_74} :catch_5f
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_32 .. :try_end_74} :catch_5f
    .catchall {:try_start_32 .. :try_end_74} :catchall_55

    .line 115
    .line 116
    .line 117
    if-eqz v11, :cond_32d

    .line 118
    .line 119
    iget-object v0, v1, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 120
    .line 121
    invoke-static {v0, v5}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$mdropStorageInfoCacheForUser(Lcom/android/server/appsearch/AppSearchManagerService;Landroid/os/UserHandle;)V

    .line 122
    .line 123
    .line 124
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/RemoveByDocumentIdAidlRequest;->getBinderCallStartTimeMillis()J

    .line 125
    .line 126
    .line 127
    move-result-wide v0

    .line 128
    sub-long v0, p6, v0

    .line 129
    .line 130
    long-to-int v0, v0

    .line 131
    mul-int/lit8 v0, v0, 0x2

    .line 132
    .line 133
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 134
    .line 135
    .line 136
    move-result-wide v8

    .line 137
    sub-long v13, v8, v18

    .line 138
    .line 139
    long-to-int v1, v13

    .line 140
    sub-long v8, v8, p6

    .line 141
    .line 142
    long-to-int v5, v8

    .line 143
    iget-object v8, v11, Lcom/android/server/appsearch/AppSearchUserInstance;->mLogger:Lcom/android/server/appsearch/InternalAppSearchLogger;

    .line 144
    .line 145
    iput-object v12, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mPackageName:Ljava/lang/String;

    .line 146
    .line 147
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/RemoveByDocumentIdAidlRequest;->getDatabaseName()Ljava/lang/String;

    .line 148
    .line 149
    .line 150
    move-result-object v9

    .line 151
    iput-object v9, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mDatabase:Ljava/lang/String;

    .line 152
    .line 153
    iput v7, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mStatusCode:I

    .line 154
    .line 155
    iput v5, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mTotalLatencyMillis:I

    .line 156
    .line 157
    iput-wide v3, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallReceivedTimestampMillis:J

    .line 158
    .line 159
    iput v6, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallType:I

    .line 160
    .line 161
    sub-long v3, v18, p10

    .line 162
    .line 163
    long-to-int v3, v3

    .line 164
    iput v3, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mExecutorAcquisitionLatencyMillis:I

    .line 165
    .line 166
    iput v1, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mOnExecutorLatencyMillis:I

    .line 167
    .line 168
    iput v0, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mEstimatedBinderLatencyMillis:I

    .line 169
    .line 170
    iput v7, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsSucceeded:I

    .line 171
    .line 172
    iput v7, v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsFailed:I

    .line 173
    .line 174
    iget-object v0, v11, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 175
    .line 176
    iget-boolean v0, v0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIsVMEnabled:Z

    .line 177
    .line 178
    invoke-virtual {v2, v0}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLaunchVMEnabled(Z)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 179
    .line 180
    .line 181
    move-result-object v0

    .line 182
    check-cast v0, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 183
    .line 184
    invoke-static {v0, v0}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticOutline0;->m(Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Lcom/android/server/appsearch/external/localstorage/stats/CallStats;

    .line 185
    .line 186
    .line 187
    move-result-object v0

    .line 188
    check-cast v8, Lcom/android/server/appsearch/stats/PlatformLogger;

    .line 189
    .line 190
    invoke-virtual {v8, v0}, Lcom/android/server/appsearch/stats/PlatformLogger;->logStats(Lcom/android/server/appsearch/external/localstorage/stats/CallStats;)V

    .line 191
    .line 192
    .line 193
    return-void

    .line 194
    :cond_c1
    :try_start_c1
    new-instance v16, Landroid/util/ArrayMap;

    .line 195
    .line 196
    invoke-direct/range {v16 .. v16}, Landroid/util/ArrayMap;-><init>()V

    .line 197
    .line 198
    .line 199
    new-instance v0, Landroid/app/appsearch/SearchSpec$Builder;

    .line 200
    .line 201
    invoke-direct {v0}, Landroid/app/appsearch/SearchSpec$Builder;-><init>()V

    .line 202
    .line 203
    .line 204
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/RemoveByDocumentIdAidlRequest;->getRemoveByDocumentIdRequest()Landroid/app/appsearch/RemoveByDocumentIdRequest;

    .line 205
    .line 206
    .line 207
    move-result-object v13

    .line 208
    invoke-virtual {v13}, Landroid/app/appsearch/RemoveByDocumentIdRequest;->getIds()Ljava/util/Set;

    .line 209
    .line 210
    .line 211
    move-result-object v13

    .line 212
    invoke-virtual {v0, v13}, Landroid/app/appsearch/SearchSpec$Builder;->addFilterDocumentIds(Ljava/util/Collection;)Landroid/app/appsearch/SearchSpec$Builder;

    .line 213
    .line 214
    .line 215
    move-result-object v0

    .line 216
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/RemoveByDocumentIdAidlRequest;->getRemoveByDocumentIdRequest()Landroid/app/appsearch/RemoveByDocumentIdRequest;

    .line 217
    .line 218
    .line 219
    move-result-object v13

    .line 220
    invoke-virtual {v13}, Landroid/app/appsearch/RemoveByDocumentIdRequest;->getNamespace()Ljava/lang/String;

    .line 221
    .line 222
    .line 223
    move-result-object v13

    .line 224
    filled-new-array {v13}, [Ljava/lang/String;

    .line 225
    .line 226
    .line 227
    move-result-object v13

    .line 228
    invoke-virtual {v0, v13}, Landroid/app/appsearch/SearchSpec$Builder;->addFilterNamespaces([Ljava/lang/String;)Landroid/app/appsearch/SearchSpec$Builder;

    .line 229
    .line 230
    .line 231
    move-result-object v0

    .line 232
    filled-new-array {v12}, [Ljava/lang/String;

    .line 233
    .line 234
    .line 235
    move-result-object v13

    .line 236
    invoke-virtual {v0, v13}, Landroid/app/appsearch/SearchSpec$Builder;->addFilterPackageNames([Ljava/lang/String;)Landroid/app/appsearch/SearchSpec$Builder;

    .line 237
    .line 238
    .line 239
    move-result-object v0

    .line 240
    invoke-virtual {v0}, Landroid/app/appsearch/SearchSpec$Builder;->build()Landroid/app/appsearch/SearchSpec;

    .line 241
    .line 242
    .line 243
    move-result-object v15
    :try_end_f3
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_c1 .. :try_end_f3} :catch_18f
    .catch Ljava/lang/RuntimeException; {:try_start_c1 .. :try_end_f3} :catch_18f
    .catch Ljava/lang/InterruptedException; {:try_start_c1 .. :try_end_f3} :catch_18b
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_c1 .. :try_end_f3} :catch_18b
    .catchall {:try_start_c1 .. :try_end_f3} :catchall_187

    .line 244
    move-object v13, v11

    .line 245
    :try_start_f4
    iget-object v11, v13, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;
    :try_end_f6
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_f4 .. :try_end_f6} :catch_183
    .catch Ljava/lang/RuntimeException; {:try_start_f4 .. :try_end_f6} :catch_183
    .catch Ljava/lang/InterruptedException; {:try_start_f4 .. :try_end_f6} :catch_17f
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_f4 .. :try_end_f6} :catch_17f
    .catchall {:try_start_f4 .. :try_end_f6} :catchall_17b

    .line 246
    .line 247
    move-object v14, v13

    .line 248
    :try_start_f7
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/RemoveByDocumentIdAidlRequest;->getDatabaseName()Ljava/lang/String;

    .line 249
    .line 250
    .line 251
    move-result-object v13
    :try_end_fb
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_f7 .. :try_end_fb} :catch_177
    .catch Ljava/lang/RuntimeException; {:try_start_f7 .. :try_end_fb} :catch_177
    .catch Ljava/lang/InterruptedException; {:try_start_f7 .. :try_end_fb} :catch_173
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_f7 .. :try_end_fb} :catch_173
    .catchall {:try_start_f7 .. :try_end_fb} :catchall_16f

    .line 252
    move-object/from16 v17, v14

    .line 253
    .line 254
    :try_start_fd
    const-string v14, ""
    :try_end_ff
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_fd .. :try_end_ff} :catch_16b
    .catch Ljava/lang/RuntimeException; {:try_start_fd .. :try_end_ff} :catch_16b
    .catch Ljava/lang/InterruptedException; {:try_start_fd .. :try_end_ff} :catch_167
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_fd .. :try_end_ff} :catch_167
    .catchall {:try_start_fd .. :try_end_ff} :catchall_163

    .line 255
    .line 256
    move-object/from16 v20, v17

    .line 257
    .line 258
    const/16 v17, 0x0

    .line 259
    .line 260
    move-object/from16 v21, v20

    .line 261
    .line 262
    :try_start_105
    invoke-virtual/range {v11 .. v17}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->removeByQuery(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/app/appsearch/SearchSpec;Ljava/util/Map;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V

    .line 263
    .line 264
    .line 265
    move-object/from16 v0, v16

    .line 266
    .line 267
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/RemoveByDocumentIdAidlRequest;->getRemoveByDocumentIdRequest()Landroid/app/appsearch/RemoveByDocumentIdRequest;

    .line 268
    .line 269
    .line 270
    move-result-object v11

    .line 271
    invoke-virtual {v11}, Landroid/app/appsearch/RemoveByDocumentIdRequest;->getNamespace()Ljava/lang/String;

    .line 272
    .line 273
    .line 274
    move-result-object v11

    .line 275
    invoke-virtual {v0, v11}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 276
    .line 277
    .line 278
    move-result-object v0

    .line 279
    check-cast v0, Ljava/util/Set;

    .line 280
    .line 281
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/RemoveByDocumentIdAidlRequest;->getRemoveByDocumentIdRequest()Landroid/app/appsearch/RemoveByDocumentIdRequest;

    .line 282
    .line 283
    .line 284
    move-result-object v11

    .line 285
    invoke-virtual {v11}, Landroid/app/appsearch/RemoveByDocumentIdRequest;->getIds()Ljava/util/Set;

    .line 286
    .line 287
    .line 288
    move-result-object v11

    .line 289
    invoke-interface {v11}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 290
    .line 291
    .line 292
    move-result-object v11

    .line 293
    :goto_124
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    .line 294
    .line 295
    .line 296
    move-result v12

    .line 297
    if-eqz v12, :cond_15f

    .line 298
    .line 299
    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 300
    .line 301
    .line 302
    move-result-object v12

    .line 303
    check-cast v12, Ljava/lang/String;

    .line 304
    .line 305
    if-eqz v0, :cond_156

    .line 306
    .line 307
    invoke-interface {v0, v12}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 308
    .line 309
    .line 310
    move-result v13

    .line 311
    if-eqz v13, :cond_156

    .line 312
    .line 313
    invoke-virtual {v9, v12, v8}, Landroid/app/appsearch/AppSearchBatchResult$Builder;->setSuccess(Ljava/lang/Object;Ljava/lang/Object;)Landroid/app/appsearch/AppSearchBatchResult$Builder;

    .line 314
    .line 315
    .line 316
    goto :goto_124

    .line 317
    :catchall_13c
    move-exception v0

    .line 318
    :goto_13d
    move-object v14, v2

    .line 319
    move v13, v6

    .line 320
    move v11, v7

    .line 321
    move v12, v11

    .line 322
    move-object/from16 v8, v21

    .line 323
    .line 324
    move-wide v6, v3

    .line 325
    move-object/from16 v3, p4

    .line 326
    .line 327
    goto/16 :goto_334

    .line 328
    .line 329
    :catch_148
    move-exception v0

    .line 330
    :goto_149
    move-object v14, v2

    .line 331
    move v13, v6

    .line 332
    move v11, v7

    .line 333
    move v12, v11

    .line 334
    move-object/from16 v8, v21

    .line 335
    .line 336
    move-wide v6, v3

    .line 337
    move-object/from16 v3, p4

    .line 338
    .line 339
    goto/16 :goto_2d3

    .line 340
    .line 341
    :catch_154
    move-exception v0

    .line 342
    goto :goto_192

    .line 343
    :cond_156
    const/4 v13, 0x6

    .line 344
    invoke-static {v13, v8}, Landroid/app/appsearch/AppSearchResult;->newFailedResult(ILjava/lang/String;)Landroid/app/appsearch/AppSearchResult;

    .line 345
    .line 346
    .line 347
    move-result-object v13

    .line 348
    invoke-virtual {v9, v12, v13}, Landroid/app/appsearch/AppSearchBatchResult$Builder;->setResult(Ljava/lang/Object;Landroid/app/appsearch/AppSearchResult;)Landroid/app/appsearch/AppSearchBatchResult$Builder;
    :try_end_15e
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_105 .. :try_end_15e} :catch_154
    .catch Ljava/lang/RuntimeException; {:try_start_105 .. :try_end_15e} :catch_154
    .catch Ljava/lang/InterruptedException; {:try_start_105 .. :try_end_15e} :catch_148
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_105 .. :try_end_15e} :catch_148
    .catchall {:try_start_105 .. :try_end_15e} :catchall_13c

    .line 349
    .line 350
    .line 351
    goto :goto_124

    .line 352
    :cond_15f
    move v11, v7

    .line 353
    move v12, v11

    .line 354
    goto/16 :goto_1c4

    .line 355
    .line 356
    :catchall_163
    move-exception v0

    .line 357
    move-object/from16 v21, v17

    .line 358
    .line 359
    goto :goto_13d

    .line 360
    :catch_167
    move-exception v0

    .line 361
    move-object/from16 v21, v17

    .line 362
    .line 363
    goto :goto_149

    .line 364
    :catch_16b
    move-exception v0

    .line 365
    move-object/from16 v21, v17

    .line 366
    .line 367
    goto :goto_192

    .line 368
    :catchall_16f
    move-exception v0

    .line 369
    move-object/from16 v21, v14

    .line 370
    .line 371
    goto :goto_13d

    .line 372
    :catch_173
    move-exception v0

    .line 373
    move-object/from16 v21, v14

    .line 374
    .line 375
    goto :goto_149

    .line 376
    :catch_177
    move-exception v0

    .line 377
    move-object/from16 v21, v14

    .line 378
    .line 379
    goto :goto_192

    .line 380
    :catchall_17b
    move-exception v0

    .line 381
    move-object/from16 v21, v13

    .line 382
    .line 383
    goto :goto_13d

    .line 384
    :catch_17f
    move-exception v0

    .line 385
    move-object/from16 v21, v13

    .line 386
    .line 387
    goto :goto_149

    .line 388
    :catch_183
    move-exception v0

    .line 389
    move-object/from16 v21, v13

    .line 390
    .line 391
    goto :goto_192

    .line 392
    :catchall_187
    move-exception v0

    .line 393
    move-object/from16 v21, v11

    .line 394
    .line 395
    goto :goto_13d

    .line 396
    :catch_18b
    move-exception v0

    .line 397
    move-object/from16 v21, v11

    .line 398
    .line 399
    goto :goto_149

    .line 400
    :catch_18f
    move-exception v0

    .line 401
    move-object/from16 v21, v11

    .line 402
    .line 403
    :goto_192
    :try_start_192
    invoke-static {v0}, Landroid/app/appsearch/AppSearchResult;->throwableToFailedResult(Ljava/lang/Throwable;)Landroid/app/appsearch/AppSearchResult;

    .line 404
    .line 405
    .line 406
    move-result-object v0

    .line 407
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/RemoveByDocumentIdAidlRequest;->getRemoveByDocumentIdRequest()Landroid/app/appsearch/RemoveByDocumentIdRequest;

    .line 408
    .line 409
    .line 410
    move-result-object v8

    .line 411
    invoke-virtual {v8}, Landroid/app/appsearch/RemoveByDocumentIdRequest;->getIds()Ljava/util/Set;

    .line 412
    .line 413
    .line 414
    move-result-object v8

    .line 415
    invoke-interface {v8}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 416
    .line 417
    .line 418
    move-result-object v8

    .line 419
    :goto_1a2
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    .line 420
    .line 421
    .line 422
    move-result v11
    :try_end_1a6
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_192 .. :try_end_1a6} :catch_2ad
    .catch Ljava/lang/RuntimeException; {:try_start_192 .. :try_end_1a6} :catch_2ad
    .catch Ljava/lang/InterruptedException; {:try_start_192 .. :try_end_1a6} :catch_2ad
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_192 .. :try_end_1a6} :catch_2ad
    .catchall {:try_start_192 .. :try_end_1a6} :catchall_2a0

    .line 423
    if-eqz v11, :cond_1b2

    .line 424
    .line 425
    :try_start_1a8
    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 426
    .line 427
    .line 428
    move-result-object v11

    .line 429
    check-cast v11, Ljava/lang/String;

    .line 430
    .line 431
    invoke-virtual {v9, v11, v0}, Landroid/app/appsearch/AppSearchBatchResult$Builder;->setResult(Ljava/lang/Object;Landroid/app/appsearch/AppSearchResult;)Landroid/app/appsearch/AppSearchBatchResult$Builder;
    :try_end_1b1
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_1a8 .. :try_end_1b1} :catch_148
    .catch Ljava/lang/RuntimeException; {:try_start_1a8 .. :try_end_1b1} :catch_148
    .catch Ljava/lang/InterruptedException; {:try_start_1a8 .. :try_end_1b1} :catch_148
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_1a8 .. :try_end_1b1} :catch_148
    .catchall {:try_start_1a8 .. :try_end_1b1} :catchall_13c

    .line 432
    .line 433
    .line 434
    goto :goto_1a2

    .line 435
    :cond_1b2
    :try_start_1b2
    invoke-virtual {v0}, Landroid/app/appsearch/AppSearchResult;->getResultCode()I

    .line 436
    .line 437
    .line 438
    move-result v8
    :try_end_1b6
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_1b2 .. :try_end_1b6} :catch_2ad
    .catch Ljava/lang/RuntimeException; {:try_start_1b2 .. :try_end_1b6} :catch_2ad
    .catch Ljava/lang/InterruptedException; {:try_start_1b2 .. :try_end_1b6} :catch_2ad
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_1b2 .. :try_end_1b6} :catch_2ad
    .catchall {:try_start_1b2 .. :try_end_1b6} :catchall_2a0

    .line 439
    :try_start_1b6
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/RemoveByDocumentIdAidlRequest;->getRemoveByDocumentIdRequest()Landroid/app/appsearch/RemoveByDocumentIdRequest;

    .line 440
    .line 441
    .line 442
    move-result-object v0

    .line 443
    invoke-virtual {v0}, Landroid/app/appsearch/RemoveByDocumentIdRequest;->getIds()Ljava/util/Set;

    .line 444
    .line 445
    .line 446
    move-result-object v0

    .line 447
    invoke-interface {v0}, Ljava/util/Set;->size()I

    .line 448
    .line 449
    .line 450
    move-result v0
    :try_end_1c2
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_1b6 .. :try_end_1c2} :catch_295
    .catch Ljava/lang/RuntimeException; {:try_start_1b6 .. :try_end_1c2} :catch_295
    .catch Ljava/lang/InterruptedException; {:try_start_1b6 .. :try_end_1c2} :catch_295
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_1b6 .. :try_end_1c2} :catch_295
    .catchall {:try_start_1b6 .. :try_end_1c2} :catchall_28a

    .line 451
    move v11, v0

    .line 452
    move v12, v8

    .line 453
    :goto_1c4
    :try_start_1c4
    iget-object v2, v1, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 454
    .line 455
    invoke-static {v2}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmAppSearchConfig(Lcom/android/server/appsearch/AppSearchManagerService;)Lcom/android/server/appsearch/ServiceAppSearchConfig;

    .line 456
    .line 457
    .line 458
    move-result-object v0

    .line 459
    check-cast v0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;

    .line 460
    .line 461
    invoke-virtual {v0}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->getLightweightPersistType()Lcom/android/server/appsearch/icing/proto/PersistType$Code;

    .line 462
    .line 463
    .line 464
    move-result-object v0

    .line 465
    iget-object v8, v1, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 466
    .line 467
    invoke-static {v8}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmAppSearchConfig(Lcom/android/server/appsearch/AppSearchManagerService;)Lcom/android/server/appsearch/ServiceAppSearchConfig;

    .line 468
    .line 469
    .line 470
    move-result-object v8

    .line 471
    check-cast v8, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;

    .line 472
    .line 473
    invoke-virtual {v8}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->getCachedPersistDelayMillis()J

    .line 474
    .line 475
    .line 476
    move-result-wide v13
    :try_end_1dc
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_1c4 .. :try_end_1dc} :catch_280
    .catch Ljava/lang/RuntimeException; {:try_start_1c4 .. :try_end_1dc} :catch_280
    .catch Ljava/lang/InterruptedException; {:try_start_1c4 .. :try_end_1dc} :catch_280
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_1c4 .. :try_end_1dc} :catch_280
    .catchall {:try_start_1c4 .. :try_end_1dc} :catchall_276

    .line 477
    move-object v8, v9

    .line 478
    const/4 v9, 0x0

    .line 479
    const/4 v4, 0x5

    .line 480
    move-object/from16 v3, p4

    .line 481
    .line 482
    move-object v15, v8

    .line 483
    move-wide v7, v13

    .line 484
    move-object/from16 v14, p5

    .line 485
    .line 486
    move v13, v6

    .line 487
    move-object v6, v0

    .line 488
    :try_start_1e7
    invoke-static/range {v2 .. v9}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$mmaybeSchedulePersistToDisk(Lcom/android/server/appsearch/AppSearchManagerService;Ljava/lang/String;ILandroid/os/UserHandle;Lcom/android/server/appsearch/icing/proto/PersistType$Code;JZ)V

    .line 489
    .line 490
    .line 491
    invoke-virtual {v15}, Landroid/app/appsearch/AppSearchBatchResult$Builder;->build()Landroid/app/appsearch/AppSearchBatchResult;

    .line 492
    .line 493
    .line 494
    move-result-object v0

    .line 495
    invoke-static {v0}, Landroid/app/appsearch/aidl/AppSearchBatchResultParcel;->fromStringToVoid(Landroid/app/appsearch/AppSearchBatchResult;)Landroid/app/appsearch/aidl/AppSearchBatchResultParcel;

    .line 496
    .line 497
    .line 498
    move-result-object v0

    .line 499
    invoke-static {v10, v0}, Lcom/android/server/appsearch/util/ServiceImplHelper;->invokeCallbackOnResult(Landroid/app/appsearch/aidl/IAppSearchBatchResultCallback;Landroid/app/appsearch/aidl/AppSearchBatchResultParcel;)V

    .line 500
    .line 501
    .line 502
    iget-object v0, v1, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;
    :try_end_1f7
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_1e7 .. :try_end_1f7} :catch_270
    .catch Ljava/lang/RuntimeException; {:try_start_1e7 .. :try_end_1f7} :catch_270
    .catch Ljava/lang/InterruptedException; {:try_start_1e7 .. :try_end_1f7} :catch_270
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_1e7 .. :try_end_1f7} :catch_270
    .catchall {:try_start_1e7 .. :try_end_1f7} :catchall_26a

    .line 503
    .line 504
    move-object/from16 v2, v21

    .line 505
    .line 506
    :try_start_1f9
    invoke-static {v0, v2}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$mdispatchChangeNotifications(Lcom/android/server/appsearch/AppSearchManagerService;Lcom/android/server/appsearch/AppSearchUserInstance;)V

    .line 507
    .line 508
    .line 509
    iget-object v0, v1, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 510
    .line 511
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/RemoveByDocumentIdAidlRequest;->getRemoveByDocumentIdRequest()Landroid/app/appsearch/RemoveByDocumentIdRequest;

    .line 512
    .line 513
    .line 514
    move-result-object v4

    .line 515
    invoke-virtual {v4}, Landroid/app/appsearch/RemoveByDocumentIdRequest;->getIds()Ljava/util/Set;

    .line 516
    .line 517
    .line 518
    move-result-object v4

    .line 519
    invoke-interface {v4}, Ljava/util/Set;->size()I

    .line 520
    .line 521
    .line 522
    move-result v4

    .line 523
    invoke-static {v0, v5, v2, v4}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$mcheckForOptimize(Lcom/android/server/appsearch/AppSearchManagerService;Landroid/os/UserHandle;Lcom/android/server/appsearch/AppSearchUserInstance;I)V
    :try_end_20d
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_1f9 .. :try_end_20d} :catch_264
    .catch Ljava/lang/RuntimeException; {:try_start_1f9 .. :try_end_20d} :catch_264
    .catch Ljava/lang/InterruptedException; {:try_start_1f9 .. :try_end_20d} :catch_264
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_1f9 .. :try_end_20d} :catch_264
    .catchall {:try_start_1f9 .. :try_end_20d} :catchall_25e

    .line 524
    .line 525
    .line 526
    if-eqz v2, :cond_32d

    .line 527
    .line 528
    iget-object v0, v1, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 529
    .line 530
    invoke-static {v0, v5}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$mdropStorageInfoCacheForUser(Lcom/android/server/appsearch/AppSearchManagerService;Landroid/os/UserHandle;)V

    .line 531
    .line 532
    .line 533
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/RemoveByDocumentIdAidlRequest;->getBinderCallStartTimeMillis()J

    .line 534
    .line 535
    .line 536
    move-result-wide v0

    .line 537
    sub-long v0, p6, v0

    .line 538
    .line 539
    long-to-int v0, v0

    .line 540
    mul-int/lit8 v0, v0, 0x2

    .line 541
    .line 542
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 543
    .line 544
    .line 545
    move-result-wide v4

    .line 546
    sub-long v6, v4, v18

    .line 547
    .line 548
    long-to-int v1, v6

    .line 549
    sub-long v4, v4, p6

    .line 550
    .line 551
    long-to-int v4, v4

    .line 552
    iget-object v5, v2, Lcom/android/server/appsearch/AppSearchUserInstance;->mLogger:Lcom/android/server/appsearch/InternalAppSearchLogger;

    .line 553
    .line 554
    iput-object v3, v14, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mPackageName:Ljava/lang/String;

    .line 555
    .line 556
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/RemoveByDocumentIdAidlRequest;->getDatabaseName()Ljava/lang/String;

    .line 557
    .line 558
    .line 559
    move-result-object v3

    .line 560
    iput-object v3, v14, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mDatabase:Ljava/lang/String;

    .line 561
    .line 562
    iput v12, v14, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mStatusCode:I

    .line 563
    .line 564
    iput v4, v14, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mTotalLatencyMillis:I

    .line 565
    .line 566
    move-wide/from16 v6, p8

    .line 567
    .line 568
    iput-wide v6, v14, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallReceivedTimestampMillis:J

    .line 569
    .line 570
    iput v13, v14, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallType:I

    .line 571
    .line 572
    sub-long v3, v18, p10

    .line 573
    .line 574
    long-to-int v3, v3

    .line 575
    iput v3, v14, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mExecutorAcquisitionLatencyMillis:I

    .line 576
    .line 577
    iput v1, v14, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mOnExecutorLatencyMillis:I

    .line 578
    .line 579
    iput v0, v14, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mEstimatedBinderLatencyMillis:I

    .line 580
    .line 581
    const/4 v1, 0x0

    .line 582
    iput v1, v14, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsSucceeded:I

    .line 583
    .line 584
    iput v11, v14, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsFailed:I

    .line 585
    .line 586
    iget-object v0, v2, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 587
    .line 588
    iget-boolean v0, v0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIsVMEnabled:Z

    .line 589
    .line 590
    invoke-virtual {v14, v0}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLaunchVMEnabled(Z)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 591
    .line 592
    .line 593
    move-result-object v0

    .line 594
    check-cast v0, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 595
    .line 596
    invoke-static {v0, v0}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticOutline0;->m(Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Lcom/android/server/appsearch/external/localstorage/stats/CallStats;

    .line 597
    .line 598
    .line 599
    move-result-object v0

    .line 600
    check-cast v5, Lcom/android/server/appsearch/stats/PlatformLogger;

    .line 601
    .line 602
    invoke-virtual {v5, v0}, Lcom/android/server/appsearch/stats/PlatformLogger;->logStats(Lcom/android/server/appsearch/external/localstorage/stats/CallStats;)V

    .line 603
    .line 604
    .line 605
    goto/16 :goto_32d

    .line 606
    .line 607
    :catchall_25e
    move-exception v0

    .line 608
    move-wide/from16 v6, p8

    .line 609
    .line 610
    :goto_261
    move-object v8, v2

    .line 611
    goto/16 :goto_334

    .line 612
    .line 613
    :catch_264
    move-exception v0

    .line 614
    move-wide/from16 v6, p8

    .line 615
    .line 616
    :goto_267
    move-object v8, v2

    .line 617
    goto/16 :goto_2d3

    .line 618
    .line 619
    :catchall_26a
    move-exception v0

    .line 620
    move-wide/from16 v6, p8

    .line 621
    .line 622
    move-object/from16 v2, v21

    .line 623
    .line 624
    goto :goto_261

    .line 625
    :catch_270
    move-exception v0

    .line 626
    move-wide/from16 v6, p8

    .line 627
    .line 628
    move-object/from16 v2, v21

    .line 629
    .line 630
    goto :goto_267

    .line 631
    :catchall_276
    move-exception v0

    .line 632
    move-object/from16 v14, p5

    .line 633
    .line 634
    move v13, v6

    .line 635
    move-object/from16 v2, v21

    .line 636
    .line 637
    move-wide v6, v3

    .line 638
    move-object/from16 v3, p4

    .line 639
    .line 640
    goto :goto_261

    .line 641
    :catch_280
    move-exception v0

    .line 642
    move-object/from16 v14, p5

    .line 643
    .line 644
    move v13, v6

    .line 645
    move-object/from16 v2, v21

    .line 646
    .line 647
    move-wide v6, v3

    .line 648
    move-object/from16 v3, p4

    .line 649
    .line 650
    goto :goto_267

    .line 651
    :catchall_28a
    move-exception v0

    .line 652
    move-object v14, v2

    .line 653
    move v13, v6

    .line 654
    move-object/from16 v2, v21

    .line 655
    .line 656
    move-wide v6, v3

    .line 657
    move-object/from16 v3, p4

    .line 658
    .line 659
    move v12, v8

    .line 660
    const/4 v11, 0x0

    .line 661
    goto :goto_261

    .line 662
    :catch_295
    move-exception v0

    .line 663
    move-object v14, v2

    .line 664
    move v13, v6

    .line 665
    move-object/from16 v2, v21

    .line 666
    .line 667
    move-wide v6, v3

    .line 668
    move-object/from16 v3, p4

    .line 669
    .line 670
    move v12, v8

    .line 671
    const/4 v11, 0x0

    .line 672
    goto :goto_267

    .line 673
    :catchall_2a0
    move-exception v0

    .line 674
    move-object v14, v2

    .line 675
    move v13, v6

    .line 676
    move-object/from16 v2, v21

    .line 677
    .line 678
    move-wide v6, v3

    .line 679
    move-object/from16 v3, p4

    .line 680
    .line 681
    :goto_2a8
    move-object v8, v2

    .line 682
    :goto_2a9
    const/4 v11, 0x0

    .line 683
    const/4 v12, 0x0

    .line 684
    goto/16 :goto_334

    .line 685
    .line 686
    :catch_2ad
    move-exception v0

    .line 687
    move-object v14, v2

    .line 688
    move v13, v6

    .line 689
    move-object/from16 v2, v21

    .line 690
    .line 691
    move-wide v6, v3

    .line 692
    move-object/from16 v3, p4

    .line 693
    .line 694
    :goto_2b5
    move-object v8, v2

    .line 695
    :goto_2b6
    const/4 v11, 0x0

    .line 696
    const/4 v12, 0x0

    .line 697
    goto :goto_2d3

    .line 698
    :catchall_2b9
    move-exception v0

    .line 699
    move-object v14, v2

    .line 700
    move v13, v6

    .line 701
    move-object v2, v11

    .line 702
    move-wide v6, v3

    .line 703
    move-object v3, v12

    .line 704
    goto :goto_2a8

    .line 705
    :catch_2c0
    move-exception v0

    .line 706
    move-object v14, v2

    .line 707
    move v13, v6

    .line 708
    move-object v2, v11

    .line 709
    move-wide v6, v3

    .line 710
    move-object v3, v12

    .line 711
    goto :goto_2b5

    .line 712
    :catchall_2c7
    move-exception v0

    .line 713
    move-object v14, v2

    .line 714
    move v13, v6

    .line 715
    move-wide v6, v3

    .line 716
    move-object v3, v12

    .line 717
    goto :goto_2a9

    .line 718
    :catch_2cd
    move-exception v0

    .line 719
    move-object v14, v2

    .line 720
    move v13, v6

    .line 721
    move-wide v6, v3

    .line 722
    move-object v3, v12

    .line 723
    goto :goto_2b6

    .line 724
    :goto_2d3
    add-int/lit8 v2, v11, 0x1

    .line 725
    .line 726
    :try_start_2d5
    invoke-static {v0}, Landroid/app/appsearch/AppSearchResult;->throwableToFailedResult(Ljava/lang/Throwable;)Landroid/app/appsearch/AppSearchResult;

    .line 727
    .line 728
    .line 729
    move-result-object v0

    .line 730
    invoke-virtual {v0}, Landroid/app/appsearch/AppSearchResult;->getResultCode()I

    .line 731
    .line 732
    .line 733
    move-result v4
    :try_end_2dd
    .catchall {:try_start_2d5 .. :try_end_2dd} :catchall_332

    .line 734
    :try_start_2dd
    invoke-static {v10, v0}, Lcom/android/server/appsearch/util/ServiceImplHelper;->invokeCallbackOnError(Landroid/app/appsearch/aidl/IAppSearchBatchResultCallback;Landroid/app/appsearch/AppSearchResult;)V
    :try_end_2e0
    .catchall {:try_start_2dd .. :try_end_2e0} :catchall_32e

    .line 735
    .line 736
    .line 737
    if-eqz v8, :cond_32d

    .line 738
    .line 739
    iget-object v0, v1, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 740
    .line 741
    invoke-static {v0, v5}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$mdropStorageInfoCacheForUser(Lcom/android/server/appsearch/AppSearchManagerService;Landroid/os/UserHandle;)V

    .line 742
    .line 743
    .line 744
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/RemoveByDocumentIdAidlRequest;->getBinderCallStartTimeMillis()J

    .line 745
    .line 746
    .line 747
    move-result-wide v0

    .line 748
    sub-long v0, p6, v0

    .line 749
    .line 750
    long-to-int v0, v0

    .line 751
    mul-int/lit8 v0, v0, 0x2

    .line 752
    .line 753
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 754
    .line 755
    .line 756
    move-result-wide v9

    .line 757
    sub-long v11, v9, v18

    .line 758
    .line 759
    long-to-int v1, v11

    .line 760
    sub-long v9, v9, p6

    .line 761
    .line 762
    long-to-int v5, v9

    .line 763
    iget-object v9, v8, Lcom/android/server/appsearch/AppSearchUserInstance;->mLogger:Lcom/android/server/appsearch/InternalAppSearchLogger;

    .line 764
    .line 765
    iput-object v3, v14, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mPackageName:Ljava/lang/String;

    .line 766
    .line 767
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/RemoveByDocumentIdAidlRequest;->getDatabaseName()Ljava/lang/String;

    .line 768
    .line 769
    .line 770
    move-result-object v3

    .line 771
    iput-object v3, v14, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mDatabase:Ljava/lang/String;

    .line 772
    .line 773
    iput v4, v14, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mStatusCode:I

    .line 774
    .line 775
    iput v5, v14, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mTotalLatencyMillis:I

    .line 776
    .line 777
    iput-wide v6, v14, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallReceivedTimestampMillis:J

    .line 778
    .line 779
    iput v13, v14, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallType:I

    .line 780
    .line 781
    sub-long v3, v18, p10

    .line 782
    .line 783
    long-to-int v3, v3

    .line 784
    iput v3, v14, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mExecutorAcquisitionLatencyMillis:I

    .line 785
    .line 786
    iput v1, v14, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mOnExecutorLatencyMillis:I

    .line 787
    .line 788
    iput v0, v14, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mEstimatedBinderLatencyMillis:I

    .line 789
    .line 790
    const/4 v1, 0x0

    .line 791
    iput v1, v14, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsSucceeded:I

    .line 792
    .line 793
    iput v2, v14, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsFailed:I

    .line 794
    .line 795
    iget-object v0, v8, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 796
    .line 797
    iget-boolean v0, v0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIsVMEnabled:Z

    .line 798
    .line 799
    invoke-virtual {v14, v0}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLaunchVMEnabled(Z)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 800
    .line 801
    .line 802
    move-result-object v0

    .line 803
    check-cast v0, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 804
    .line 805
    invoke-static {v0, v0}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticOutline0;->m(Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Lcom/android/server/appsearch/external/localstorage/stats/CallStats;

    .line 806
    .line 807
    .line 808
    move-result-object v0

    .line 809
    check-cast v9, Lcom/android/server/appsearch/stats/PlatformLogger;

    .line 810
    .line 811
    invoke-virtual {v9, v0}, Lcom/android/server/appsearch/stats/PlatformLogger;->logStats(Lcom/android/server/appsearch/external/localstorage/stats/CallStats;)V

    .line 812
    .line 813
    .line 814
    :cond_32d
    :goto_32d
    return-void

    .line 815
    :catchall_32e
    move-exception v0

    .line 816
    move v11, v2

    .line 817
    move v12, v4

    .line 818
    goto :goto_334

    .line 819
    :catchall_332
    move-exception v0

    .line 820
    move v11, v2

    .line 821
    :goto_334
    if-eqz v8, :cond_381

    .line 822
    .line 823
    iget-object v1, v1, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 824
    .line 825
    invoke-static {v1, v5}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$mdropStorageInfoCacheForUser(Lcom/android/server/appsearch/AppSearchManagerService;Landroid/os/UserHandle;)V

    .line 826
    .line 827
    .line 828
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/RemoveByDocumentIdAidlRequest;->getBinderCallStartTimeMillis()J

    .line 829
    .line 830
    .line 831
    move-result-wide v1

    .line 832
    sub-long v1, p6, v1

    .line 833
    .line 834
    long-to-int v1, v1

    .line 835
    mul-int/lit8 v1, v1, 0x2

    .line 836
    .line 837
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 838
    .line 839
    .line 840
    move-result-wide v4

    .line 841
    sub-long v9, v4, v18

    .line 842
    .line 843
    long-to-int v2, v9

    .line 844
    sub-long v4, v4, p6

    .line 845
    .line 846
    long-to-int v4, v4

    .line 847
    iget-object v5, v8, Lcom/android/server/appsearch/AppSearchUserInstance;->mLogger:Lcom/android/server/appsearch/InternalAppSearchLogger;

    .line 848
    .line 849
    iput-object v3, v14, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mPackageName:Ljava/lang/String;

    .line 850
    .line 851
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/RemoveByDocumentIdAidlRequest;->getDatabaseName()Ljava/lang/String;

    .line 852
    .line 853
    .line 854
    move-result-object v3

    .line 855
    iput-object v3, v14, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mDatabase:Ljava/lang/String;

    .line 856
    .line 857
    iput v12, v14, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mStatusCode:I

    .line 858
    .line 859
    iput v4, v14, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mTotalLatencyMillis:I

    .line 860
    .line 861
    iput-wide v6, v14, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallReceivedTimestampMillis:J

    .line 862
    .line 863
    iput v13, v14, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallType:I

    .line 864
    .line 865
    sub-long v3, v18, p10

    .line 866
    .line 867
    long-to-int v3, v3

    .line 868
    iput v3, v14, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mExecutorAcquisitionLatencyMillis:I

    .line 869
    .line 870
    iput v2, v14, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mOnExecutorLatencyMillis:I

    .line 871
    .line 872
    iput v1, v14, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mEstimatedBinderLatencyMillis:I

    .line 873
    .line 874
    const/4 v1, 0x0

    .line 875
    iput v1, v14, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsSucceeded:I

    .line 876
    .line 877
    iput v11, v14, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsFailed:I

    .line 878
    .line 879
    iget-object v1, v8, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 880
    .line 881
    iget-boolean v1, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIsVMEnabled:Z

    .line 882
    .line 883
    invoke-virtual {v14, v1}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLaunchVMEnabled(Z)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 884
    .line 885
    .line 886
    move-result-object v1

    .line 887
    check-cast v1, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 888
    .line 889
    invoke-static {v1, v1}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticOutline0;->m(Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Lcom/android/server/appsearch/external/localstorage/stats/CallStats;

    .line 890
    .line 891
    .line 892
    move-result-object v1

    .line 893
    check-cast v5, Lcom/android/server/appsearch/stats/PlatformLogger;

    .line 894
    .line 895
    invoke-virtual {v5, v1}, Lcom/android/server/appsearch/stats/PlatformLogger;->logStats(Lcom/android/server/appsearch/external/localstorage/stats/CallStats;)V

    .line 896
    .line 897
    .line 898
    :cond_381
    throw v0
.end method

.method public final lambda$removeByQuery$19(Landroid/os/UserHandle;Ljava/lang/String;Landroid/app/appsearch/aidl/RemoveByQueryAidlRequest;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;Landroid/app/appsearch/aidl/IAppSearchResultCallback;JJJ)V
    .registers 31

    .line 1
    move-object/from16 v1, p0

    .line 2
    .line 3
    move-object/from16 v5, p1

    .line 4
    .line 5
    move-object/from16 v13, p5

    .line 6
    .line 7
    move-wide/from16 v14, p8

    .line 8
    .line 9
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 10
    .line 11
    .line 12
    move-result-wide v16

    .line 13
    const/4 v2, 0x1

    .line 14
    const/16 v3, 0xd

    .line 15
    .line 16
    const/4 v4, 0x0

    .line 17
    const/4 v6, 0x0

    .line 18
    :try_start_11
    iget-object v0, v1, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 19
    .line 20
    invoke-static {v0}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmAppSearchUserInstanceManager(Lcom/android/server/appsearch/AppSearchManagerService;)Lcom/android/server/appsearch/AppSearchUserInstanceManager;

    .line 21
    .line 22
    .line 23
    move-result-object v0

    .line 24
    invoke-virtual {v0, v5}, Lcom/android/server/appsearch/AppSearchUserInstanceManager;->getUserInstance(Landroid/os/UserHandle;)Lcom/android/server/appsearch/AppSearchUserInstance;

    .line 25
    .line 26
    .line 27
    move-result-object v6
    :try_end_1b
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_11 .. :try_end_1b} :catch_113
    .catch Ljava/lang/RuntimeException; {:try_start_11 .. :try_end_1b} :catch_113
    .catch Ljava/lang/InterruptedException; {:try_start_11 .. :try_end_1b} :catch_113
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_11 .. :try_end_1b} :catch_113
    .catchall {:try_start_11 .. :try_end_1b} :catchall_10b

    .line 28
    move-object v7, v6

    .line 29
    :try_start_1c
    iget-object v6, v7, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 30
    .line 31
    invoke-virtual/range {p3 .. p3}, Landroid/app/appsearch/aidl/RemoveByQueryAidlRequest;->getDatabaseName()Ljava/lang/String;

    .line 32
    .line 33
    .line 34
    move-result-object v8

    .line 35
    invoke-virtual/range {p3 .. p3}, Landroid/app/appsearch/aidl/RemoveByQueryAidlRequest;->getQueryExpression()Ljava/lang/String;

    .line 36
    .line 37
    .line 38
    move-result-object v9

    .line 39
    invoke-virtual/range {p3 .. p3}, Landroid/app/appsearch/aidl/RemoveByQueryAidlRequest;->getSearchSpec()Landroid/app/appsearch/SearchSpec;

    .line 40
    .line 41
    .line 42
    move-result-object v10
    :try_end_2a
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_1c .. :try_end_2a} :catch_102
    .catch Ljava/lang/RuntimeException; {:try_start_1c .. :try_end_2a} :catch_102
    .catch Ljava/lang/InterruptedException; {:try_start_1c .. :try_end_2a} :catch_102
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_1c .. :try_end_2a} :catch_102
    .catchall {:try_start_1c .. :try_end_2a} :catchall_f9

    .line 43
    const/4 v11, 0x0

    .line 44
    move-object/from16 v12, p4

    .line 45
    .line 46
    move-object/from16 v18, v7

    .line 47
    .line 48
    move-object/from16 v7, p2

    .line 49
    .line 50
    :try_start_31
    invoke-virtual/range {v6 .. v12}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->removeByQuery(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/app/appsearch/SearchSpec;Ljava/util/Map;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V
    :try_end_34
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_31 .. :try_end_34} :catch_f7
    .catch Ljava/lang/RuntimeException; {:try_start_31 .. :try_end_34} :catch_f7
    .catch Ljava/lang/InterruptedException; {:try_start_31 .. :try_end_34} :catch_f7
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_31 .. :try_end_34} :catch_f7
    .catchall {:try_start_31 .. :try_end_34} :catchall_f5

    .line 51
    .line 52
    .line 53
    move v6, v2

    .line 54
    :try_start_35
    iget-object v2, v1, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 55
    .line 56
    invoke-static {v2}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmAppSearchConfig(Lcom/android/server/appsearch/AppSearchManagerService;)Lcom/android/server/appsearch/ServiceAppSearchConfig;

    .line 57
    .line 58
    .line 59
    move-result-object v0
    :try_end_3b
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_35 .. :try_end_3b} :catch_ef
    .catch Ljava/lang/RuntimeException; {:try_start_35 .. :try_end_3b} :catch_ef
    .catch Ljava/lang/InterruptedException; {:try_start_35 .. :try_end_3b} :catch_ef
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_35 .. :try_end_3b} :catch_ef
    .catchall {:try_start_35 .. :try_end_3b} :catchall_e9

    .line 60
    :try_start_3b
    check-cast v0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;

    .line 61
    .line 62
    invoke-virtual {v0}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->getLightweightPersistType()Lcom/android/server/appsearch/icing/proto/PersistType$Code;

    .line 63
    .line 64
    .line 65
    move-result-object v0
    :try_end_41
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_3b .. :try_end_41} :catch_e3
    .catch Ljava/lang/RuntimeException; {:try_start_3b .. :try_end_41} :catch_e3
    .catch Ljava/lang/InterruptedException; {:try_start_3b .. :try_end_41} :catch_e3
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_3b .. :try_end_41} :catch_e3
    .catchall {:try_start_3b .. :try_end_41} :catchall_dd

    .line 66
    :try_start_41
    iget-object v7, v1, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 67
    .line 68
    invoke-static {v7}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmAppSearchConfig(Lcom/android/server/appsearch/AppSearchManagerService;)Lcom/android/server/appsearch/ServiceAppSearchConfig;

    .line 69
    .line 70
    .line 71
    move-result-object v7
    :try_end_47
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_41 .. :try_end_47} :catch_ef
    .catch Ljava/lang/RuntimeException; {:try_start_41 .. :try_end_47} :catch_ef
    .catch Ljava/lang/InterruptedException; {:try_start_41 .. :try_end_47} :catch_ef
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_41 .. :try_end_47} :catch_ef
    .catchall {:try_start_41 .. :try_end_47} :catchall_e9

    .line 72
    :try_start_47
    check-cast v7, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;

    .line 73
    .line 74
    invoke-virtual {v7}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->getCachedPersistDelayMillis()J

    .line 75
    .line 76
    .line 77
    move-result-wide v7
    :try_end_4d
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_47 .. :try_end_4d} :catch_e3
    .catch Ljava/lang/RuntimeException; {:try_start_47 .. :try_end_4d} :catch_e3
    .catch Ljava/lang/InterruptedException; {:try_start_47 .. :try_end_4d} :catch_e3
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_47 .. :try_end_4d} :catch_e3
    .catchall {:try_start_47 .. :try_end_4d} :catchall_dd

    .line 78
    const/4 v9, 0x0

    .line 79
    move v10, v4

    .line 80
    const/16 v4, 0xd

    .line 81
    .line 82
    move-object v6, v0

    .line 83
    move v11, v10

    .line 84
    move v10, v3

    .line 85
    move-object/from16 v3, p2

    .line 86
    .line 87
    :try_start_56
    invoke-static/range {v2 .. v9}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$mmaybeSchedulePersistToDisk(Lcom/android/server/appsearch/AppSearchManagerService;Ljava/lang/String;ILandroid/os/UserHandle;Lcom/android/server/appsearch/icing/proto/PersistType$Code;JZ)V
    :try_end_59
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_56 .. :try_end_59} :catch_d5
    .catch Ljava/lang/RuntimeException; {:try_start_56 .. :try_end_59} :catch_d5
    .catch Ljava/lang/InterruptedException; {:try_start_56 .. :try_end_59} :catch_d5
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_56 .. :try_end_59} :catch_d5
    .catchall {:try_start_56 .. :try_end_59} :catchall_cc

    .line 88
    .line 89
    .line 90
    move-object v7, v3

    .line 91
    :try_start_5a
    invoke-static {}, Landroid/app/appsearch/aidl/AppSearchResultParcel;->fromVoid()Landroid/app/appsearch/aidl/AppSearchResultParcel;

    .line 92
    .line 93
    .line 94
    move-result-object v0

    .line 95
    invoke-static {v13, v0}, Lcom/android/server/appsearch/util/ServiceImplHelper;->invokeCallbackOnResult(Landroid/app/appsearch/aidl/IAppSearchResultCallback;Landroid/app/appsearch/aidl/AppSearchResultParcel;)V

    .line 96
    .line 97
    .line 98
    iget-object v0, v1, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;
    :try_end_63
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_5a .. :try_end_63} :catch_c8
    .catch Ljava/lang/RuntimeException; {:try_start_5a .. :try_end_63} :catch_c8
    .catch Ljava/lang/InterruptedException; {:try_start_5a .. :try_end_63} :catch_c8
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_5a .. :try_end_63} :catch_c8
    .catchall {:try_start_5a .. :try_end_63} :catchall_c4

    .line 99
    .line 100
    move-object/from16 v2, v18

    .line 101
    .line 102
    :try_start_65
    invoke-static {v0, v2}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$mdispatchChangeNotifications(Lcom/android/server/appsearch/AppSearchManagerService;Lcom/android/server/appsearch/AppSearchUserInstance;)V

    .line 103
    .line 104
    .line 105
    iget-object v0, v1, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 106
    .line 107
    invoke-static {v0, v5, v2}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$mcheckForOptimize(Lcom/android/server/appsearch/AppSearchManagerService;Landroid/os/UserHandle;Lcom/android/server/appsearch/AppSearchUserInstance;)V
    :try_end_6d
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_65 .. :try_end_6d} :catch_bf
    .catch Ljava/lang/RuntimeException; {:try_start_65 .. :try_end_6d} :catch_bf
    .catch Ljava/lang/InterruptedException; {:try_start_65 .. :try_end_6d} :catch_bf
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_65 .. :try_end_6d} :catch_bf
    .catchall {:try_start_65 .. :try_end_6d} :catchall_b9

    .line 108
    .line 109
    .line 110
    iget-object v0, v1, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 111
    .line 112
    invoke-static {v0, v5}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$mdropStorageInfoCacheForUser(Lcom/android/server/appsearch/AppSearchManagerService;Landroid/os/UserHandle;)V

    .line 113
    .line 114
    .line 115
    invoke-virtual/range {p3 .. p3}, Landroid/app/appsearch/aidl/RemoveByQueryAidlRequest;->getBinderCallStartTimeMillis()J

    .line 116
    .line 117
    .line 118
    move-result-wide v0

    .line 119
    sub-long v0, p6, v0

    .line 120
    .line 121
    long-to-int v0, v0

    .line 122
    mul-int/lit8 v0, v0, 0x2

    .line 123
    .line 124
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 125
    .line 126
    .line 127
    move-result-wide v3

    .line 128
    sub-long v5, v3, v16

    .line 129
    .line 130
    long-to-int v1, v5

    .line 131
    sub-long v3, v3, p6

    .line 132
    .line 133
    long-to-int v3, v3

    .line 134
    iget-object v4, v2, Lcom/android/server/appsearch/AppSearchUserInstance;->mLogger:Lcom/android/server/appsearch/InternalAppSearchLogger;

    .line 135
    .line 136
    iput-object v7, v12, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mPackageName:Ljava/lang/String;

    .line 137
    .line 138
    invoke-virtual/range {p3 .. p3}, Landroid/app/appsearch/aidl/RemoveByQueryAidlRequest;->getDatabaseName()Ljava/lang/String;

    .line 139
    .line 140
    .line 141
    move-result-object v5

    .line 142
    iput-object v5, v12, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mDatabase:Ljava/lang/String;

    .line 143
    .line 144
    iput v11, v12, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mStatusCode:I

    .line 145
    .line 146
    iput v3, v12, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mTotalLatencyMillis:I

    .line 147
    .line 148
    iput-wide v14, v12, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallReceivedTimestampMillis:J

    .line 149
    .line 150
    iput v10, v12, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallType:I

    .line 151
    .line 152
    sub-long v5, v16, p10

    .line 153
    .line 154
    long-to-int v3, v5

    .line 155
    iput v3, v12, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mExecutorAcquisitionLatencyMillis:I

    .line 156
    .line 157
    iput v1, v12, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mOnExecutorLatencyMillis:I

    .line 158
    .line 159
    iput v0, v12, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mEstimatedBinderLatencyMillis:I

    .line 160
    .line 161
    const/4 v6, 0x1

    .line 162
    iput v6, v12, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsSucceeded:I

    .line 163
    .line 164
    iput v11, v12, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsFailed:I

    .line 165
    .line 166
    iget-object v0, v2, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 167
    .line 168
    iget-boolean v0, v0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIsVMEnabled:Z

    .line 169
    .line 170
    invoke-virtual {v12, v0}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLaunchVMEnabled(Z)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 171
    .line 172
    .line 173
    move-result-object v0

    .line 174
    check-cast v0, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 175
    .line 176
    invoke-static {v0, v0}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticOutline0;->m(Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Lcom/android/server/appsearch/external/localstorage/stats/CallStats;

    .line 177
    .line 178
    .line 179
    move-result-object v0

    .line 180
    check-cast v4, Lcom/android/server/appsearch/stats/PlatformLogger;

    .line 181
    .line 182
    invoke-virtual {v4, v0}, Lcom/android/server/appsearch/stats/PlatformLogger;->logStats(Lcom/android/server/appsearch/external/localstorage/stats/CallStats;)V

    .line 183
    .line 184
    .line 185
    return-void

    .line 186
    :catchall_b9
    move-exception v0

    .line 187
    :goto_ba
    move-object v6, v2

    .line 188
    move v4, v11

    .line 189
    const/4 v2, 0x1

    .line 190
    goto/16 :goto_182

    .line 191
    .line 192
    :catch_bf
    move-exception v0

    .line 193
    :goto_c0
    move-object v6, v2

    .line 194
    const/4 v2, 0x1

    .line 195
    goto/16 :goto_11b

    .line 196
    .line 197
    :catchall_c4
    move-exception v0

    .line 198
    move-object/from16 v2, v18

    .line 199
    .line 200
    goto :goto_ba

    .line 201
    :catch_c8
    move-exception v0

    .line 202
    move-object/from16 v2, v18

    .line 203
    .line 204
    goto :goto_c0

    .line 205
    :catchall_cc
    move-exception v0

    .line 206
    move-object v7, v3

    .line 207
    :goto_ce
    move-object/from16 v2, v18

    .line 208
    .line 209
    :goto_d0
    move-object v6, v2

    .line 210
    :goto_d1
    move v2, v11

    .line 211
    move v4, v2

    .line 212
    goto/16 :goto_182

    .line 213
    .line 214
    :catch_d5
    move-exception v0

    .line 215
    move-object v7, v3

    .line 216
    :goto_d7
    move-object/from16 v2, v18

    .line 217
    .line 218
    :goto_d9
    move-object v6, v2

    .line 219
    :goto_da
    move v2, v11

    .line 220
    goto/16 :goto_11b

    .line 221
    .line 222
    :catchall_dd
    move-exception v0

    .line 223
    move-object/from16 v7, p2

    .line 224
    .line 225
    move v10, v3

    .line 226
    move v11, v4

    .line 227
    goto :goto_ce

    .line 228
    :catch_e3
    move-exception v0

    .line 229
    move-object/from16 v7, p2

    .line 230
    .line 231
    move v10, v3

    .line 232
    move v11, v4

    .line 233
    goto :goto_d7

    .line 234
    :catchall_e9
    move-exception v0

    .line 235
    move-object/from16 v7, p2

    .line 236
    .line 237
    :goto_ec
    move v10, v3

    .line 238
    move v11, v4

    .line 239
    goto :goto_ce

    .line 240
    :catch_ef
    move-exception v0

    .line 241
    move-object/from16 v7, p2

    .line 242
    .line 243
    :goto_f2
    move v10, v3

    .line 244
    move v11, v4

    .line 245
    goto :goto_d7

    .line 246
    :catchall_f5
    move-exception v0

    .line 247
    goto :goto_ec

    .line 248
    :catch_f7
    move-exception v0

    .line 249
    goto :goto_f2

    .line 250
    :catchall_f9
    move-exception v0

    .line 251
    move-object/from16 v12, p4

    .line 252
    .line 253
    move v10, v3

    .line 254
    move v11, v4

    .line 255
    move-object v2, v7

    .line 256
    move-object/from16 v7, p2

    .line 257
    .line 258
    goto :goto_d0

    .line 259
    :catch_102
    move-exception v0

    .line 260
    move-object/from16 v12, p4

    .line 261
    .line 262
    move v10, v3

    .line 263
    move v11, v4

    .line 264
    move-object v2, v7

    .line 265
    move-object/from16 v7, p2

    .line 266
    .line 267
    goto :goto_d9

    .line 268
    :catchall_10b
    move-exception v0

    .line 269
    move-object/from16 v7, p2

    .line 270
    .line 271
    move-object/from16 v12, p4

    .line 272
    .line 273
    move v10, v3

    .line 274
    move v11, v4

    .line 275
    goto :goto_d1

    .line 276
    :catch_113
    move-exception v0

    .line 277
    move-object/from16 v7, p2

    .line 278
    .line 279
    move-object/from16 v12, p4

    .line 280
    .line 281
    move v10, v3

    .line 282
    move v11, v4

    .line 283
    goto :goto_da

    .line 284
    :goto_11b
    :try_start_11b
    invoke-static {v0}, Landroid/app/appsearch/AppSearchResult;->throwableToFailedResult(Ljava/lang/Throwable;)Landroid/app/appsearch/AppSearchResult;

    .line 285
    .line 286
    .line 287
    move-result-object v0

    .line 288
    invoke-virtual {v0}, Landroid/app/appsearch/AppSearchResult;->getResultCode()I

    .line 289
    .line 290
    .line 291
    move-result v4
    :try_end_123
    .catchall {:try_start_11b .. :try_end_123} :catchall_17e

    .line 292
    :try_start_123
    invoke-static {v0}, Landroid/app/appsearch/aidl/AppSearchResultParcel;->fromFailedResult(Landroid/app/appsearch/AppSearchResult;)Landroid/app/appsearch/aidl/AppSearchResultParcel;

    .line 293
    .line 294
    .line 295
    move-result-object v0

    .line 296
    invoke-static {v13, v0}, Lcom/android/server/appsearch/util/ServiceImplHelper;->invokeCallbackOnResult(Landroid/app/appsearch/aidl/IAppSearchResultCallback;Landroid/app/appsearch/aidl/AppSearchResultParcel;)V
    :try_end_12a
    .catchall {:try_start_123 .. :try_end_12a} :catchall_17a

    .line 297
    .line 298
    .line 299
    if-eqz v6, :cond_179

    .line 300
    .line 301
    iget-object v0, v1, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 302
    .line 303
    invoke-static {v0, v5}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$mdropStorageInfoCacheForUser(Lcom/android/server/appsearch/AppSearchManagerService;Landroid/os/UserHandle;)V

    .line 304
    .line 305
    .line 306
    invoke-virtual/range {p3 .. p3}, Landroid/app/appsearch/aidl/RemoveByQueryAidlRequest;->getBinderCallStartTimeMillis()J

    .line 307
    .line 308
    .line 309
    move-result-wide v0

    .line 310
    sub-long v0, p6, v0

    .line 311
    .line 312
    long-to-int v0, v0

    .line 313
    mul-int/lit8 v0, v0, 0x2

    .line 314
    .line 315
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 316
    .line 317
    .line 318
    move-result-wide v8

    .line 319
    sub-long v10, v8, v16

    .line 320
    .line 321
    long-to-int v1, v10

    .line 322
    sub-long v8, v8, p6

    .line 323
    .line 324
    long-to-int v5, v8

    .line 325
    iget-object v8, v6, Lcom/android/server/appsearch/AppSearchUserInstance;->mLogger:Lcom/android/server/appsearch/InternalAppSearchLogger;

    .line 326
    .line 327
    iput-object v7, v12, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mPackageName:Ljava/lang/String;

    .line 328
    .line 329
    invoke-virtual/range {p3 .. p3}, Landroid/app/appsearch/aidl/RemoveByQueryAidlRequest;->getDatabaseName()Ljava/lang/String;

    .line 330
    .line 331
    .line 332
    move-result-object v7

    .line 333
    iput-object v7, v12, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mDatabase:Ljava/lang/String;

    .line 334
    .line 335
    iput v4, v12, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mStatusCode:I

    .line 336
    .line 337
    iput v5, v12, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mTotalLatencyMillis:I

    .line 338
    .line 339
    iput-wide v14, v12, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallReceivedTimestampMillis:J

    .line 340
    .line 341
    const/16 v3, 0xd

    .line 342
    .line 343
    iput v3, v12, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallType:I

    .line 344
    .line 345
    sub-long v3, v16, p10

    .line 346
    .line 347
    long-to-int v3, v3

    .line 348
    iput v3, v12, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mExecutorAcquisitionLatencyMillis:I

    .line 349
    .line 350
    iput v1, v12, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mOnExecutorLatencyMillis:I

    .line 351
    .line 352
    iput v0, v12, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mEstimatedBinderLatencyMillis:I

    .line 353
    .line 354
    iput v2, v12, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsSucceeded:I

    .line 355
    .line 356
    const/4 v9, 0x1

    .line 357
    iput v9, v12, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsFailed:I

    .line 358
    .line 359
    iget-object v0, v6, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 360
    .line 361
    iget-boolean v0, v0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIsVMEnabled:Z

    .line 362
    .line 363
    invoke-virtual {v12, v0}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLaunchVMEnabled(Z)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 364
    .line 365
    .line 366
    move-result-object v0

    .line 367
    check-cast v0, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 368
    .line 369
    invoke-static {v0, v0}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticOutline0;->m(Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Lcom/android/server/appsearch/external/localstorage/stats/CallStats;

    .line 370
    .line 371
    .line 372
    move-result-object v0

    .line 373
    check-cast v8, Lcom/android/server/appsearch/stats/PlatformLogger;

    .line 374
    .line 375
    invoke-virtual {v8, v0}, Lcom/android/server/appsearch/stats/PlatformLogger;->logStats(Lcom/android/server/appsearch/external/localstorage/stats/CallStats;)V

    .line 376
    .line 377
    .line 378
    :cond_179
    return-void

    .line 379
    :catchall_17a
    move-exception v0

    .line 380
    const/4 v9, 0x1

    .line 381
    :goto_17c
    move v11, v9

    .line 382
    goto :goto_182

    .line 383
    :catchall_17e
    move-exception v0

    .line 384
    const/4 v9, 0x1

    .line 385
    move v4, v11

    .line 386
    goto :goto_17c

    .line 387
    :goto_182
    if-eqz v6, :cond_1d1

    .line 388
    .line 389
    iget-object v1, v1, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 390
    .line 391
    invoke-static {v1, v5}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$mdropStorageInfoCacheForUser(Lcom/android/server/appsearch/AppSearchManagerService;Landroid/os/UserHandle;)V

    .line 392
    .line 393
    .line 394
    invoke-virtual/range {p3 .. p3}, Landroid/app/appsearch/aidl/RemoveByQueryAidlRequest;->getBinderCallStartTimeMillis()J

    .line 395
    .line 396
    .line 397
    move-result-wide v8

    .line 398
    sub-long v8, p6, v8

    .line 399
    .line 400
    long-to-int v1, v8

    .line 401
    mul-int/lit8 v1, v1, 0x2

    .line 402
    .line 403
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 404
    .line 405
    .line 406
    move-result-wide v8

    .line 407
    move v5, v4

    .line 408
    sub-long v3, v8, v16

    .line 409
    .line 410
    long-to-int v3, v3

    .line 411
    sub-long v8, v8, p6

    .line 412
    .line 413
    long-to-int v4, v8

    .line 414
    iget-object v8, v6, Lcom/android/server/appsearch/AppSearchUserInstance;->mLogger:Lcom/android/server/appsearch/InternalAppSearchLogger;

    .line 415
    .line 416
    iput-object v7, v12, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mPackageName:Ljava/lang/String;

    .line 417
    .line 418
    invoke-virtual/range {p3 .. p3}, Landroid/app/appsearch/aidl/RemoveByQueryAidlRequest;->getDatabaseName()Ljava/lang/String;

    .line 419
    .line 420
    .line 421
    move-result-object v7

    .line 422
    iput-object v7, v12, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mDatabase:Ljava/lang/String;

    .line 423
    .line 424
    iput v5, v12, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mStatusCode:I

    .line 425
    .line 426
    iput v4, v12, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mTotalLatencyMillis:I

    .line 427
    .line 428
    iput-wide v14, v12, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallReceivedTimestampMillis:J

    .line 429
    .line 430
    const/16 v10, 0xd

    .line 431
    .line 432
    iput v10, v12, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallType:I

    .line 433
    .line 434
    sub-long v4, v16, p10

    .line 435
    .line 436
    long-to-int v4, v4

    .line 437
    iput v4, v12, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mExecutorAcquisitionLatencyMillis:I

    .line 438
    .line 439
    iput v3, v12, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mOnExecutorLatencyMillis:I

    .line 440
    .line 441
    iput v1, v12, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mEstimatedBinderLatencyMillis:I

    .line 442
    .line 443
    iput v2, v12, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsSucceeded:I

    .line 444
    .line 445
    iput v11, v12, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsFailed:I

    .line 446
    .line 447
    iget-object v1, v6, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 448
    .line 449
    iget-boolean v1, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIsVMEnabled:Z

    .line 450
    .line 451
    invoke-virtual {v12, v1}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLaunchVMEnabled(Z)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 452
    .line 453
    .line 454
    move-result-object v1

    .line 455
    check-cast v1, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 456
    .line 457
    invoke-static {v1, v1}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticOutline0;->m(Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Lcom/android/server/appsearch/external/localstorage/stats/CallStats;

    .line 458
    .line 459
    .line 460
    move-result-object v1

    .line 461
    check-cast v8, Lcom/android/server/appsearch/stats/PlatformLogger;

    .line 462
    .line 463
    invoke-virtual {v8, v1}, Lcom/android/server/appsearch/stats/PlatformLogger;->logStats(Lcom/android/server/appsearch/external/localstorage/stats/CallStats;)V

    .line 464
    .line 465
    .line 466
    :cond_1d1
    throw v0
.end method

.method public final lambda$reportUsage$17(Landroid/os/UserHandle;Landroid/app/appsearch/aidl/ReportUsageAidlRequest;Ljava/lang/String;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;Landroid/app/appsearch/aidl/IAppSearchResultCallback;JJIJ)V
    .registers 34

    .line 1
    move-object/from16 v1, p0

    .line 2
    .line 3
    move-object/from16 v2, p1

    .line 4
    .line 5
    move-object/from16 v3, p3

    .line 6
    .line 7
    move-object/from16 v13, p5

    .line 8
    .line 9
    const-string v0, "Cannot report usage to different package: "

    .line 10
    .line 11
    const-string v4, " does not have access to report system usage"

    .line 12
    .line 13
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 14
    .line 15
    .line 16
    move-result-wide v16

    .line 17
    const/4 v5, 0x1

    .line 18
    const/4 v6, 0x0

    .line 19
    const/4 v7, 0x0

    .line 20
    :try_start_13
    iget-object v8, v1, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 21
    .line 22
    invoke-static {v8}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmAppSearchUserInstanceManager(Lcom/android/server/appsearch/AppSearchManagerService;)Lcom/android/server/appsearch/AppSearchUserInstanceManager;

    .line 23
    .line 24
    .line 25
    move-result-object v8

    .line 26
    invoke-virtual {v8, v2}, Lcom/android/server/appsearch/AppSearchUserInstanceManager;->getUserInstance(Landroid/os/UserHandle;)Lcom/android/server/appsearch/AppSearchUserInstance;

    .line 27
    .line 28
    .line 29
    move-result-object v7
    :try_end_1d
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_13 .. :try_end_1d} :catch_43
    .catch Ljava/lang/RuntimeException; {:try_start_13 .. :try_end_1d} :catch_43
    .catch Ljava/lang/InterruptedException; {:try_start_13 .. :try_end_1d} :catch_43
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_13 .. :try_end_1d} :catch_43
    .catchall {:try_start_13 .. :try_end_1d} :catchall_181

    .line 30
    :try_start_1d
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/ReportUsageAidlRequest;->isSystemUsage()Z

    .line 31
    .line 32
    .line 33
    move-result v8
    :try_end_21
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_1d .. :try_end_21} :catch_14d
    .catch Ljava/lang/RuntimeException; {:try_start_1d .. :try_end_21} :catch_14d
    .catch Ljava/lang/InterruptedException; {:try_start_1d .. :try_end_21} :catch_14d
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_1d .. :try_end_21} :catch_14d
    .catchall {:try_start_1d .. :try_end_21} :catchall_139

    .line 34
    const/16 v9, 0x8

    .line 35
    .line 36
    if-eqz v8, :cond_4e

    .line 37
    .line 38
    :try_start_25
    iget-object v0, v7, Lcom/android/server/appsearch/AppSearchUserInstance;->mVisibilityChecker:Lcom/android/server/appsearch/visibilitystore/VisibilityCheckerImpl;

    .line 39
    .line 40
    invoke-virtual {v0, v3}, Lcom/android/server/appsearch/visibilitystore/VisibilityCheckerImpl;->doesCallerHaveSystemAccess(Ljava/lang/String;)Z

    .line 41
    .line 42
    .line 43
    move-result v0

    .line 44
    if-eqz v0, :cond_2e

    .line 45
    .line 46
    goto :goto_58

    .line 47
    :cond_2e
    new-instance v0, Landroid/app/appsearch/exceptions/AppSearchException;

    .line 48
    .line 49
    invoke-virtual {v3, v4}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 50
    .line 51
    .line 52
    move-result-object v4

    .line 53
    invoke-direct {v0, v9, v4}, Landroid/app/appsearch/exceptions/AppSearchException;-><init>(ILjava/lang/String;)V

    .line 54
    .line 55
    .line 56
    throw v0
    :try_end_38
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_25 .. :try_end_38} :catch_43
    .catch Ljava/lang/RuntimeException; {:try_start_25 .. :try_end_38} :catch_43
    .catch Ljava/lang/InterruptedException; {:try_start_25 .. :try_end_38} :catch_43
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_25 .. :try_end_38} :catch_43
    .catchall {:try_start_25 .. :try_end_38} :catchall_38

    .line 57
    :catchall_38
    move-exception v0

    .line 58
    move-object/from16 v12, p4

    .line 59
    .line 60
    move-wide/from16 v10, p8

    .line 61
    .line 62
    move/from16 v15, p10

    .line 63
    .line 64
    move v4, v6

    .line 65
    move v5, v4

    .line 66
    goto/16 :goto_1ed

    .line 67
    .line 68
    :catch_43
    move-exception v0

    .line 69
    move-object/from16 v12, p4

    .line 70
    .line 71
    move-wide/from16 v10, p8

    .line 72
    .line 73
    move/from16 v15, p10

    .line 74
    .line 75
    move v8, v5

    .line 76
    move v5, v6

    .line 77
    goto/16 :goto_18a

    .line 78
    .line 79
    :cond_4e
    :try_start_4e
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/ReportUsageAidlRequest;->getTargetPackageName()Ljava/lang/String;

    .line 80
    .line 81
    .line 82
    move-result-object v4

    .line 83
    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 84
    .line 85
    .line 86
    move-result v4

    .line 87
    if-eqz v4, :cond_156

    .line 88
    .line 89
    :goto_58
    iget-object v4, v7, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;
    :try_end_5a
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_4e .. :try_end_5a} :catch_14d
    .catch Ljava/lang/RuntimeException; {:try_start_4e .. :try_end_5a} :catch_14d
    .catch Ljava/lang/InterruptedException; {:try_start_4e .. :try_end_5a} :catch_14d
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_4e .. :try_end_5a} :catch_14d
    .catchall {:try_start_4e .. :try_end_5a} :catchall_139

    .line 90
    .line 91
    move v8, v5

    .line 92
    :try_start_5b
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/ReportUsageAidlRequest;->getTargetPackageName()Ljava/lang/String;

    .line 93
    .line 94
    .line 95
    move-result-object v5
    :try_end_5f
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_5b .. :try_end_5f} :catch_143
    .catch Ljava/lang/RuntimeException; {:try_start_5b .. :try_end_5f} :catch_143
    .catch Ljava/lang/InterruptedException; {:try_start_5b .. :try_end_5f} :catch_143
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_5b .. :try_end_5f} :catch_143
    .catchall {:try_start_5b .. :try_end_5f} :catchall_139

    .line 96
    move v9, v6

    .line 97
    :try_start_60
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/ReportUsageAidlRequest;->getDatabaseName()Ljava/lang/String;

    .line 98
    .line 99
    .line 100
    move-result-object v6

    .line 101
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/ReportUsageAidlRequest;->getReportUsageRequest()Landroid/app/appsearch/ReportUsageRequest;

    .line 102
    .line 103
    .line 104
    move-result-object v0

    .line 105
    invoke-virtual {v0}, Landroid/app/appsearch/ReportUsageRequest;->getNamespace()Ljava/lang/String;

    .line 106
    .line 107
    .line 108
    move-result-object v0

    .line 109
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/ReportUsageAidlRequest;->getReportUsageRequest()Landroid/app/appsearch/ReportUsageRequest;

    .line 110
    .line 111
    .line 112
    move-result-object v10

    .line 113
    invoke-virtual {v10}, Landroid/app/appsearch/ReportUsageRequest;->getDocumentId()Ljava/lang/String;

    .line 114
    .line 115
    .line 116
    move-result-object v10

    .line 117
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/ReportUsageAidlRequest;->getReportUsageRequest()Landroid/app/appsearch/ReportUsageRequest;

    .line 118
    .line 119
    .line 120
    move-result-object v11

    .line 121
    invoke-virtual {v11}, Landroid/app/appsearch/ReportUsageRequest;->getUsageTimestampMillis()J

    .line 122
    .line 123
    .line 124
    move-result-wide v11
    :try_end_7c
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_60 .. :try_end_7c} :catch_12f
    .catch Ljava/lang/RuntimeException; {:try_start_60 .. :try_end_7c} :catch_12f
    .catch Ljava/lang/InterruptedException; {:try_start_60 .. :try_end_7c} :catch_12f
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_60 .. :try_end_7c} :catch_12f
    .catchall {:try_start_60 .. :try_end_7c} :catchall_125

    .line 125
    move/from16 v18, v9

    .line 126
    .line 127
    move-wide/from16 v19, v11

    .line 128
    .line 129
    move v12, v8

    .line 130
    move-object v8, v10

    .line 131
    move-wide/from16 v9, v19

    .line 132
    .line 133
    :try_start_84
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/ReportUsageAidlRequest;->isSystemUsage()Z

    .line 134
    .line 135
    .line 136
    move-result v11
    :try_end_88
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_84 .. :try_end_88} :catch_117
    .catch Ljava/lang/RuntimeException; {:try_start_84 .. :try_end_88} :catch_117
    .catch Ljava/lang/InterruptedException; {:try_start_84 .. :try_end_88} :catch_117
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_84 .. :try_end_88} :catch_117
    .catchall {:try_start_84 .. :try_end_88} :catchall_109

    .line 137
    move-object/from16 v12, p4

    .line 138
    .line 139
    move/from16 v15, p10

    .line 140
    .line 141
    move-object v14, v7

    .line 142
    move-object v7, v0

    .line 143
    :try_start_8e
    invoke-virtual/range {v4 .. v12}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->reportUsage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JZLcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V
    :try_end_91
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_8e .. :try_end_91} :catch_102
    .catch Ljava/lang/RuntimeException; {:try_start_8e .. :try_end_91} :catch_102
    .catch Ljava/lang/InterruptedException; {:try_start_8e .. :try_end_91} :catch_102
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_8e .. :try_end_91} :catch_102
    .catchall {:try_start_8e .. :try_end_91} :catchall_fb

    .line 144
    .line 145
    .line 146
    :try_start_91
    invoke-static {}, Landroid/app/appsearch/aidl/AppSearchResultParcel;->fromVoid()Landroid/app/appsearch/aidl/AppSearchResultParcel;

    .line 147
    .line 148
    .line 149
    move-result-object v0

    .line 150
    invoke-static {v13, v0}, Lcom/android/server/appsearch/util/ServiceImplHelper;->invokeCallbackOnResult(Landroid/app/appsearch/aidl/IAppSearchResultCallback;Landroid/app/appsearch/aidl/AppSearchResultParcel;)V
    :try_end_98
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_91 .. :try_end_98} :catch_f2
    .catch Ljava/lang/RuntimeException; {:try_start_91 .. :try_end_98} :catch_f2
    .catch Ljava/lang/InterruptedException; {:try_start_91 .. :try_end_98} :catch_f2
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_91 .. :try_end_98} :catch_f2
    .catchall {:try_start_91 .. :try_end_98} :catchall_e7

    .line 151
    .line 152
    .line 153
    iget-object v0, v1, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 154
    .line 155
    invoke-static {v0, v2}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$mdropStorageInfoCacheForUser(Lcom/android/server/appsearch/AppSearchManagerService;Landroid/os/UserHandle;)V

    .line 156
    .line 157
    .line 158
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/ReportUsageAidlRequest;->getBinderCallStartTimeMillis()J

    .line 159
    .line 160
    .line 161
    move-result-wide v0

    .line 162
    sub-long v0, p6, v0

    .line 163
    .line 164
    long-to-int v0, v0

    .line 165
    mul-int/lit8 v0, v0, 0x2

    .line 166
    .line 167
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 168
    .line 169
    .line 170
    move-result-wide v1

    .line 171
    sub-long v4, v1, v16

    .line 172
    .line 173
    long-to-int v4, v4

    .line 174
    sub-long v1, v1, p6

    .line 175
    .line 176
    long-to-int v1, v1

    .line 177
    iget-object v2, v14, Lcom/android/server/appsearch/AppSearchUserInstance;->mLogger:Lcom/android/server/appsearch/InternalAppSearchLogger;

    .line 178
    .line 179
    iput-object v3, v12, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mPackageName:Ljava/lang/String;

    .line 180
    .line 181
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/ReportUsageAidlRequest;->getDatabaseName()Ljava/lang/String;

    .line 182
    .line 183
    .line 184
    move-result-object v3

    .line 185
    iput-object v3, v12, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mDatabase:Ljava/lang/String;

    .line 186
    .line 187
    const/4 v5, 0x0

    .line 188
    iput v5, v12, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mStatusCode:I

    .line 189
    .line 190
    iput v1, v12, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mTotalLatencyMillis:I

    .line 191
    .line 192
    move-wide/from16 v10, p8

    .line 193
    .line 194
    iput-wide v10, v12, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallReceivedTimestampMillis:J

    .line 195
    .line 196
    iput v15, v12, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallType:I

    .line 197
    .line 198
    sub-long v6, v16, p11

    .line 199
    .line 200
    long-to-int v1, v6

    .line 201
    iput v1, v12, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mExecutorAcquisitionLatencyMillis:I

    .line 202
    .line 203
    iput v4, v12, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mOnExecutorLatencyMillis:I

    .line 204
    .line 205
    iput v0, v12, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mEstimatedBinderLatencyMillis:I

    .line 206
    .line 207
    const/4 v8, 0x1

    .line 208
    iput v8, v12, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsSucceeded:I

    .line 209
    .line 210
    iput v5, v12, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsFailed:I

    .line 211
    .line 212
    iget-object v0, v14, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 213
    .line 214
    iget-boolean v0, v0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIsVMEnabled:Z

    .line 215
    .line 216
    invoke-virtual {v12, v0}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLaunchVMEnabled(Z)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 217
    .line 218
    .line 219
    move-result-object v0

    .line 220
    check-cast v0, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 221
    .line 222
    invoke-static {v0, v0}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticOutline0;->m(Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Lcom/android/server/appsearch/external/localstorage/stats/CallStats;

    .line 223
    .line 224
    .line 225
    move-result-object v0

    .line 226
    check-cast v2, Lcom/android/server/appsearch/stats/PlatformLogger;

    .line 227
    .line 228
    invoke-virtual {v2, v0}, Lcom/android/server/appsearch/stats/PlatformLogger;->logStats(Lcom/android/server/appsearch/external/localstorage/stats/CallStats;)V

    .line 229
    .line 230
    .line 231
    return-void

    .line 232
    :catchall_e7
    move-exception v0

    .line 233
    move-wide/from16 v10, p8

    .line 234
    .line 235
    const/4 v5, 0x0

    .line 236
    const/4 v8, 0x1

    .line 237
    move v4, v5

    .line 238
    move v6, v4

    .line 239
    move v5, v8

    .line 240
    :goto_ef
    move-object v7, v14

    .line 241
    goto/16 :goto_1ed

    .line 242
    .line 243
    :catch_f2
    move-exception v0

    .line 244
    move-wide/from16 v10, p8

    .line 245
    .line 246
    const/4 v5, 0x0

    .line 247
    const/4 v8, 0x1

    .line 248
    move v6, v8

    .line 249
    :goto_f8
    move-object v7, v14

    .line 250
    goto/16 :goto_18a

    .line 251
    .line 252
    :catchall_fb
    move-exception v0

    .line 253
    move-wide/from16 v10, p8

    .line 254
    .line 255
    const/4 v5, 0x0

    .line 256
    :goto_ff
    move v4, v5

    .line 257
    move v6, v4

    .line 258
    goto :goto_ef

    .line 259
    :catch_102
    move-exception v0

    .line 260
    move-wide/from16 v10, p8

    .line 261
    .line 262
    const/4 v5, 0x0

    .line 263
    const/4 v8, 0x1

    .line 264
    :goto_107
    move v6, v5

    .line 265
    goto :goto_f8

    .line 266
    :catchall_109
    move-exception v0

    .line 267
    move-object/from16 v12, p4

    .line 268
    .line 269
    move-wide/from16 v10, p8

    .line 270
    .line 271
    move/from16 v15, p10

    .line 272
    .line 273
    move-object v14, v7

    .line 274
    move/from16 v5, v18

    .line 275
    .line 276
    :goto_113
    move v4, v5

    .line 277
    move v6, v4

    .line 278
    goto/16 :goto_1ed

    .line 279
    .line 280
    :catch_117
    move-exception v0

    .line 281
    move-wide/from16 v10, p8

    .line 282
    .line 283
    move/from16 v15, p10

    .line 284
    .line 285
    move-object v14, v7

    .line 286
    move v8, v12

    .line 287
    move/from16 v5, v18

    .line 288
    .line 289
    move-object/from16 v12, p4

    .line 290
    .line 291
    :goto_122
    move v6, v5

    .line 292
    goto/16 :goto_18a

    .line 293
    .line 294
    :catchall_125
    move-exception v0

    .line 295
    move-object/from16 v12, p4

    .line 296
    .line 297
    move-wide/from16 v10, p8

    .line 298
    .line 299
    move/from16 v15, p10

    .line 300
    .line 301
    move-object v14, v7

    .line 302
    move v5, v9

    .line 303
    goto :goto_113

    .line 304
    :catch_12f
    move-exception v0

    .line 305
    move-object/from16 v12, p4

    .line 306
    .line 307
    move-wide/from16 v10, p8

    .line 308
    .line 309
    move/from16 v15, p10

    .line 310
    .line 311
    move-object v14, v7

    .line 312
    move v5, v9

    .line 313
    goto :goto_122

    .line 314
    :catchall_139
    move-exception v0

    .line 315
    move-object/from16 v12, p4

    .line 316
    .line 317
    move-wide/from16 v10, p8

    .line 318
    .line 319
    move/from16 v15, p10

    .line 320
    .line 321
    move v5, v6

    .line 322
    move-object v14, v7

    .line 323
    goto :goto_113

    .line 324
    :catch_143
    move-exception v0

    .line 325
    move-object/from16 v12, p4

    .line 326
    .line 327
    move-wide/from16 v10, p8

    .line 328
    .line 329
    move/from16 v15, p10

    .line 330
    .line 331
    :goto_14a
    move v5, v6

    .line 332
    move-object v14, v7

    .line 333
    goto :goto_18a

    .line 334
    :catch_14d
    move-exception v0

    .line 335
    move-object/from16 v12, p4

    .line 336
    .line 337
    move-wide/from16 v10, p8

    .line 338
    .line 339
    move/from16 v15, p10

    .line 340
    .line 341
    move v8, v5

    .line 342
    goto :goto_14a

    .line 343
    :cond_156
    move-object/from16 v12, p4

    .line 344
    .line 345
    move-wide/from16 v10, p8

    .line 346
    .line 347
    move/from16 v15, p10

    .line 348
    .line 349
    move v8, v5

    .line 350
    move v5, v6

    .line 351
    move-object v14, v7

    .line 352
    :try_start_15f
    new-instance v4, Landroid/app/appsearch/exceptions/AppSearchException;

    .line 353
    .line 354
    new-instance v6, Ljava/lang/StringBuilder;

    .line 355
    .line 356
    invoke-direct {v6, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 357
    .line 358
    .line 359
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/ReportUsageAidlRequest;->getTargetPackageName()Ljava/lang/String;

    .line 360
    .line 361
    .line 362
    move-result-object v0

    .line 363
    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 364
    .line 365
    .line 366
    const-string v0, " from package: "

    .line 367
    .line 368
    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 369
    .line 370
    .line 371
    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 372
    .line 373
    .line 374
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 375
    .line 376
    .line 377
    move-result-object v0

    .line 378
    invoke-direct {v4, v9, v0}, Landroid/app/appsearch/exceptions/AppSearchException;-><init>(ILjava/lang/String;)V

    .line 379
    .line 380
    .line 381
    throw v4
    :try_end_17d
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_15f .. :try_end_17d} :catch_17f
    .catch Ljava/lang/RuntimeException; {:try_start_15f .. :try_end_17d} :catch_17f
    .catch Ljava/lang/InterruptedException; {:try_start_15f .. :try_end_17d} :catch_17f
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_15f .. :try_end_17d} :catch_17f
    .catchall {:try_start_15f .. :try_end_17d} :catchall_17d

    .line 382
    :catchall_17d
    move-exception v0

    .line 383
    goto :goto_ff

    .line 384
    :catch_17f
    move-exception v0

    .line 385
    goto :goto_107

    .line 386
    :catchall_181
    move-exception v0

    .line 387
    move-object/from16 v12, p4

    .line 388
    .line 389
    move-wide/from16 v10, p8

    .line 390
    .line 391
    move/from16 v15, p10

    .line 392
    .line 393
    move v5, v6

    .line 394
    goto :goto_113

    .line 395
    :goto_18a
    :try_start_18a
    invoke-static {v0}, Landroid/app/appsearch/AppSearchResult;->throwableToFailedResult(Ljava/lang/Throwable;)Landroid/app/appsearch/AppSearchResult;

    .line 396
    .line 397
    .line 398
    move-result-object v0

    .line 399
    invoke-virtual {v0}, Landroid/app/appsearch/AppSearchResult;->getResultCode()I

    .line 400
    .line 401
    .line 402
    move-result v4
    :try_end_192
    .catchall {:try_start_18a .. :try_end_192} :catchall_1ea

    .line 403
    :try_start_192
    invoke-static {v0}, Landroid/app/appsearch/aidl/AppSearchResultParcel;->fromFailedResult(Landroid/app/appsearch/AppSearchResult;)Landroid/app/appsearch/aidl/AppSearchResultParcel;

    .line 404
    .line 405
    .line 406
    move-result-object v0

    .line 407
    invoke-static {v13, v0}, Lcom/android/server/appsearch/util/ServiceImplHelper;->invokeCallbackOnResult(Landroid/app/appsearch/aidl/IAppSearchResultCallback;Landroid/app/appsearch/aidl/AppSearchResultParcel;)V
    :try_end_199
    .catchall {:try_start_192 .. :try_end_199} :catchall_1e6

    .line 408
    .line 409
    .line 410
    if-eqz v7, :cond_1e5

    .line 411
    .line 412
    iget-object v0, v1, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 413
    .line 414
    invoke-static {v0, v2}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$mdropStorageInfoCacheForUser(Lcom/android/server/appsearch/AppSearchManagerService;Landroid/os/UserHandle;)V

    .line 415
    .line 416
    .line 417
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/ReportUsageAidlRequest;->getBinderCallStartTimeMillis()J

    .line 418
    .line 419
    .line 420
    move-result-wide v0

    .line 421
    sub-long v0, p6, v0

    .line 422
    .line 423
    long-to-int v0, v0

    .line 424
    mul-int/lit8 v0, v0, 0x2

    .line 425
    .line 426
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 427
    .line 428
    .line 429
    move-result-wide v1

    .line 430
    sub-long v13, v1, v16

    .line 431
    .line 432
    long-to-int v5, v13

    .line 433
    sub-long v1, v1, p6

    .line 434
    .line 435
    long-to-int v1, v1

    .line 436
    iget-object v2, v7, Lcom/android/server/appsearch/AppSearchUserInstance;->mLogger:Lcom/android/server/appsearch/InternalAppSearchLogger;

    .line 437
    .line 438
    iput-object v3, v12, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mPackageName:Ljava/lang/String;

    .line 439
    .line 440
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/ReportUsageAidlRequest;->getDatabaseName()Ljava/lang/String;

    .line 441
    .line 442
    .line 443
    move-result-object v3

    .line 444
    iput-object v3, v12, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mDatabase:Ljava/lang/String;

    .line 445
    .line 446
    iput v4, v12, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mStatusCode:I

    .line 447
    .line 448
    iput v1, v12, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mTotalLatencyMillis:I

    .line 449
    .line 450
    iput-wide v10, v12, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallReceivedTimestampMillis:J

    .line 451
    .line 452
    iput v15, v12, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallType:I

    .line 453
    .line 454
    sub-long v3, v16, p11

    .line 455
    .line 456
    long-to-int v1, v3

    .line 457
    iput v1, v12, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mExecutorAcquisitionLatencyMillis:I

    .line 458
    .line 459
    iput v5, v12, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mOnExecutorLatencyMillis:I

    .line 460
    .line 461
    iput v0, v12, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mEstimatedBinderLatencyMillis:I

    .line 462
    .line 463
    iput v6, v12, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsSucceeded:I

    .line 464
    .line 465
    iput v8, v12, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsFailed:I

    .line 466
    .line 467
    iget-object v0, v7, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 468
    .line 469
    iget-boolean v0, v0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIsVMEnabled:Z

    .line 470
    .line 471
    invoke-virtual {v12, v0}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLaunchVMEnabled(Z)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 472
    .line 473
    .line 474
    move-result-object v0

    .line 475
    check-cast v0, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 476
    .line 477
    invoke-static {v0, v0}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticOutline0;->m(Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Lcom/android/server/appsearch/external/localstorage/stats/CallStats;

    .line 478
    .line 479
    .line 480
    move-result-object v0

    .line 481
    check-cast v2, Lcom/android/server/appsearch/stats/PlatformLogger;

    .line 482
    .line 483
    invoke-virtual {v2, v0}, Lcom/android/server/appsearch/stats/PlatformLogger;->logStats(Lcom/android/server/appsearch/external/localstorage/stats/CallStats;)V

    .line 484
    .line 485
    .line 486
    :cond_1e5
    return-void

    .line 487
    :catchall_1e6
    move-exception v0

    .line 488
    :goto_1e7
    move v5, v6

    .line 489
    move v6, v8

    .line 490
    goto :goto_1ed

    .line 491
    :catchall_1ea
    move-exception v0

    .line 492
    move v4, v5

    .line 493
    goto :goto_1e7

    .line 494
    :goto_1ed
    if-eqz v7, :cond_239

    .line 495
    .line 496
    iget-object v1, v1, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 497
    .line 498
    invoke-static {v1, v2}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$mdropStorageInfoCacheForUser(Lcom/android/server/appsearch/AppSearchManagerService;Landroid/os/UserHandle;)V

    .line 499
    .line 500
    .line 501
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/ReportUsageAidlRequest;->getBinderCallStartTimeMillis()J

    .line 502
    .line 503
    .line 504
    move-result-wide v1

    .line 505
    sub-long v1, p6, v1

    .line 506
    .line 507
    long-to-int v1, v1

    .line 508
    mul-int/lit8 v1, v1, 0x2

    .line 509
    .line 510
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 511
    .line 512
    .line 513
    move-result-wide v8

    .line 514
    sub-long v13, v8, v16

    .line 515
    .line 516
    long-to-int v2, v13

    .line 517
    sub-long v8, v8, p6

    .line 518
    .line 519
    long-to-int v8, v8

    .line 520
    iget-object v9, v7, Lcom/android/server/appsearch/AppSearchUserInstance;->mLogger:Lcom/android/server/appsearch/InternalAppSearchLogger;

    .line 521
    .line 522
    iput-object v3, v12, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mPackageName:Ljava/lang/String;

    .line 523
    .line 524
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/ReportUsageAidlRequest;->getDatabaseName()Ljava/lang/String;

    .line 525
    .line 526
    .line 527
    move-result-object v3

    .line 528
    iput-object v3, v12, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mDatabase:Ljava/lang/String;

    .line 529
    .line 530
    iput v4, v12, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mStatusCode:I

    .line 531
    .line 532
    iput v8, v12, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mTotalLatencyMillis:I

    .line 533
    .line 534
    iput-wide v10, v12, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallReceivedTimestampMillis:J

    .line 535
    .line 536
    iput v15, v12, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallType:I

    .line 537
    .line 538
    sub-long v3, v16, p11

    .line 539
    .line 540
    long-to-int v3, v3

    .line 541
    iput v3, v12, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mExecutorAcquisitionLatencyMillis:I

    .line 542
    .line 543
    iput v2, v12, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mOnExecutorLatencyMillis:I

    .line 544
    .line 545
    iput v1, v12, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mEstimatedBinderLatencyMillis:I

    .line 546
    .line 547
    iput v5, v12, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsSucceeded:I

    .line 548
    .line 549
    iput v6, v12, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsFailed:I

    .line 550
    .line 551
    iget-object v1, v7, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 552
    .line 553
    iget-boolean v1, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIsVMEnabled:Z

    .line 554
    .line 555
    invoke-virtual {v12, v1}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLaunchVMEnabled(Z)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 556
    .line 557
    .line 558
    move-result-object v1

    .line 559
    check-cast v1, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 560
    .line 561
    invoke-static {v1, v1}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticOutline0;->m(Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Lcom/android/server/appsearch/external/localstorage/stats/CallStats;

    .line 562
    .line 563
    .line 564
    move-result-object v1

    .line 565
    check-cast v9, Lcom/android/server/appsearch/stats/PlatformLogger;

    .line 566
    .line 567
    invoke-virtual {v9, v1}, Lcom/android/server/appsearch/stats/PlatformLogger;->logStats(Lcom/android/server/appsearch/external/localstorage/stats/CallStats;)V

    .line 568
    .line 569
    .line 570
    :cond_239
    throw v0
.end method

.method public final lambda$search$10(Landroid/os/UserHandle;Ljava/lang/String;Landroid/app/appsearch/aidl/SearchAidlRequest;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;Landroid/app/appsearch/aidl/IAppSearchResultCallback;JJJ)V
    .registers 30

    .line 1
    move-object/from16 v7, p5

    .line 2
    .line 3
    move-wide/from16 v8, p8

    .line 4
    .line 5
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 6
    .line 7
    .line 8
    move-result-wide v10

    .line 9
    const/4 v14, 0x0

    .line 10
    const/4 v1, 0x0

    .line 11
    move-object/from16 v0, p0

    .line 12
    .line 13
    :try_start_c
    iget-object v0, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 14
    .line 15
    invoke-static {v0}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmAppSearchUserInstanceManager(Lcom/android/server/appsearch/AppSearchManagerService;)Lcom/android/server/appsearch/AppSearchUserInstanceManager;

    .line 16
    .line 17
    .line 18
    move-result-object v0

    .line 19
    move-object/from16 v2, p1

    .line 20
    .line 21
    invoke-virtual {v0, v2}, Lcom/android/server/appsearch/AppSearchUserInstanceManager;->getUserInstance(Landroid/os/UserHandle;)Lcom/android/server/appsearch/AppSearchUserInstance;

    .line 22
    .line 23
    .line 24
    move-result-object v15
    :try_end_18
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_c .. :try_end_18} :catch_ae
    .catch Ljava/lang/RuntimeException; {:try_start_c .. :try_end_18} :catch_ae
    .catch Ljava/lang/InterruptedException; {:try_start_c .. :try_end_18} :catch_ae
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_c .. :try_end_18} :catch_ae
    .catchall {:try_start_c .. :try_end_18} :catchall_a5

    .line 25
    :try_start_18
    iget-object v0, v15, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 26
    .line 27
    invoke-virtual/range {p3 .. p3}, Landroid/app/appsearch/aidl/SearchAidlRequest;->getDatabaseName()Ljava/lang/String;

    .line 28
    .line 29
    .line 30
    move-result-object v2

    .line 31
    invoke-virtual/range {p3 .. p3}, Landroid/app/appsearch/aidl/SearchAidlRequest;->getSearchExpression()Ljava/lang/String;

    .line 32
    .line 33
    .line 34
    move-result-object v3

    .line 35
    invoke-virtual/range {p3 .. p3}, Landroid/app/appsearch/aidl/SearchAidlRequest;->getSearchSpec()Landroid/app/appsearch/SearchSpec;

    .line 36
    .line 37
    .line 38
    move-result-object v4

    .line 39
    iget-object v5, v15, Lcom/android/server/appsearch/AppSearchUserInstance;->mLogger:Lcom/android/server/appsearch/InternalAppSearchLogger;
    :try_end_28
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_18 .. :try_end_28} :catch_9f
    .catch Ljava/lang/RuntimeException; {:try_start_18 .. :try_end_28} :catch_9f
    .catch Ljava/lang/InterruptedException; {:try_start_18 .. :try_end_28} :catch_9f
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_18 .. :try_end_28} :catch_9f
    .catchall {:try_start_18 .. :try_end_28} :catchall_99

    .line 40
    .line 41
    move-object/from16 v1, p2

    .line 42
    .line 43
    move-object/from16 v6, p4

    .line 44
    .line 45
    :try_start_2c
    invoke-virtual/range {v0 .. v6}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->query(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/app/appsearch/SearchSpec;Lcom/android/server/appsearch/InternalAppSearchLogger;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Landroid/app/appsearch/SearchResultPage;

    .line 46
    .line 47
    .line 48
    move-result-object v0
    :try_end_30
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_2c .. :try_end_30} :catch_94
    .catch Ljava/lang/RuntimeException; {:try_start_2c .. :try_end_30} :catch_94
    .catch Ljava/lang/InterruptedException; {:try_start_2c .. :try_end_30} :catch_94
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_2c .. :try_end_30} :catch_94
    .catchall {:try_start_2c .. :try_end_30} :catchall_8c

    .line 49
    move-object v2, v1

    .line 50
    :try_start_31
    invoke-static {v0}, Landroid/app/appsearch/aidl/AppSearchResultParcel;->fromSearchResultPage(Landroid/app/appsearch/SearchResultPage;)Landroid/app/appsearch/aidl/AppSearchResultParcel;

    .line 51
    .line 52
    .line 53
    move-result-object v0

    .line 54
    invoke-static {v7, v0}, Lcom/android/server/appsearch/util/ServiceImplHelper;->invokeCallbackOnResult(Landroid/app/appsearch/aidl/IAppSearchResultCallback;Landroid/app/appsearch/aidl/AppSearchResultParcel;)V
    :try_end_38
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_31 .. :try_end_38} :catch_88
    .catch Ljava/lang/RuntimeException; {:try_start_31 .. :try_end_38} :catch_88
    .catch Ljava/lang/InterruptedException; {:try_start_31 .. :try_end_38} :catch_88
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_31 .. :try_end_38} :catch_88
    .catchall {:try_start_31 .. :try_end_38} :catchall_81

    .line 55
    .line 56
    .line 57
    invoke-virtual/range {p3 .. p3}, Landroid/app/appsearch/aidl/SearchAidlRequest;->getBinderCallStartTimeMillis()J

    .line 58
    .line 59
    .line 60
    move-result-wide v0

    .line 61
    sub-long v0, p6, v0

    .line 62
    .line 63
    long-to-int v0, v0

    .line 64
    mul-int/lit8 v0, v0, 0x2

    .line 65
    .line 66
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 67
    .line 68
    .line 69
    move-result-wide v3

    .line 70
    sub-long v12, v3, v10

    .line 71
    .line 72
    long-to-int v1, v12

    .line 73
    sub-long v3, v3, p6

    .line 74
    .line 75
    long-to-int v3, v3

    .line 76
    iget-object v4, v15, Lcom/android/server/appsearch/AppSearchUserInstance;->mLogger:Lcom/android/server/appsearch/InternalAppSearchLogger;

    .line 77
    .line 78
    iput-object v2, v6, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mPackageName:Ljava/lang/String;

    .line 79
    .line 80
    invoke-virtual/range {p3 .. p3}, Landroid/app/appsearch/aidl/SearchAidlRequest;->getDatabaseName()Ljava/lang/String;

    .line 81
    .line 82
    .line 83
    move-result-object v2

    .line 84
    iput-object v2, v6, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mDatabase:Ljava/lang/String;

    .line 85
    .line 86
    iput v14, v6, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mStatusCode:I

    .line 87
    .line 88
    iput v3, v6, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mTotalLatencyMillis:I

    .line 89
    .line 90
    iput-wide v8, v6, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallReceivedTimestampMillis:J

    .line 91
    .line 92
    const/16 v2, 0x9

    .line 93
    .line 94
    iput v2, v6, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallType:I

    .line 95
    .line 96
    sub-long v10, v10, p10

    .line 97
    .line 98
    long-to-int v2, v10

    .line 99
    iput v2, v6, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mExecutorAcquisitionLatencyMillis:I

    .line 100
    .line 101
    iput v1, v6, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mOnExecutorLatencyMillis:I

    .line 102
    .line 103
    iput v0, v6, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mEstimatedBinderLatencyMillis:I

    .line 104
    .line 105
    const/4 v5, 0x1

    .line 106
    iput v5, v6, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsSucceeded:I

    .line 107
    .line 108
    iput v14, v6, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsFailed:I

    .line 109
    .line 110
    iget-object v0, v15, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 111
    .line 112
    iget-boolean v0, v0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIsVMEnabled:Z

    .line 113
    .line 114
    invoke-virtual {v6, v0}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLaunchVMEnabled(Z)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 115
    .line 116
    .line 117
    move-result-object v0

    .line 118
    check-cast v0, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 119
    .line 120
    invoke-static {v0, v0}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticOutline0;->m(Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Lcom/android/server/appsearch/external/localstorage/stats/CallStats;

    .line 121
    .line 122
    .line 123
    move-result-object v0

    .line 124
    check-cast v4, Lcom/android/server/appsearch/stats/PlatformLogger;

    .line 125
    .line 126
    invoke-virtual {v4, v0}, Lcom/android/server/appsearch/stats/PlatformLogger;->logStats(Lcom/android/server/appsearch/external/localstorage/stats/CallStats;)V

    .line 127
    .line 128
    .line 129
    return-void

    .line 130
    :catchall_81
    move-exception v0

    .line 131
    move-object v7, v6

    .line 132
    move v3, v14

    .line 133
    move-object v1, v15

    .line 134
    const/4 v12, 0x1

    .line 135
    goto/16 :goto_116

    .line 136
    .line 137
    :catch_88
    move-exception v0

    .line 138
    move-object v1, v15

    .line 139
    const/4 v3, 0x1

    .line 140
    goto :goto_b4

    .line 141
    :catchall_8c
    move-exception v0

    .line 142
    move-object v2, v1

    .line 143
    :goto_8e
    move-object v7, v6

    .line 144
    move v3, v14

    .line 145
    move v12, v3

    .line 146
    move-object v1, v15

    .line 147
    goto/16 :goto_116

    .line 148
    .line 149
    :catch_94
    move-exception v0

    .line 150
    move-object v2, v1

    .line 151
    :goto_96
    move v3, v14

    .line 152
    move-object v1, v15

    .line 153
    goto :goto_b4

    .line 154
    :catchall_99
    move-exception v0

    .line 155
    move-object/from16 v2, p2

    .line 156
    .line 157
    move-object/from16 v6, p4

    .line 158
    .line 159
    goto :goto_8e

    .line 160
    :catch_9f
    move-exception v0

    .line 161
    move-object/from16 v2, p2

    .line 162
    .line 163
    move-object/from16 v6, p4

    .line 164
    .line 165
    goto :goto_96

    .line 166
    :catchall_a5
    move-exception v0

    .line 167
    move-object/from16 v2, p2

    .line 168
    .line 169
    move-object/from16 v6, p4

    .line 170
    .line 171
    move-object v7, v6

    .line 172
    move v3, v14

    .line 173
    move v12, v3

    .line 174
    goto :goto_116

    .line 175
    :catch_ae
    move-exception v0

    .line 176
    move-object/from16 v2, p2

    .line 177
    .line 178
    move-object/from16 v6, p4

    .line 179
    .line 180
    move v3, v14

    .line 181
    :goto_b4
    :try_start_b4
    invoke-static {v0}, Landroid/app/appsearch/AppSearchResult;->throwableToFailedResult(Ljava/lang/Throwable;)Landroid/app/appsearch/AppSearchResult;

    .line 182
    .line 183
    .line 184
    move-result-object v0

    .line 185
    invoke-virtual {v0}, Landroid/app/appsearch/AppSearchResult;->getResultCode()I

    .line 186
    .line 187
    .line 188
    move-result v14

    .line 189
    invoke-static {v0}, Landroid/app/appsearch/aidl/AppSearchResultParcel;->fromFailedResult(Landroid/app/appsearch/AppSearchResult;)Landroid/app/appsearch/aidl/AppSearchResultParcel;

    .line 190
    .line 191
    .line 192
    move-result-object v0

    .line 193
    invoke-static {v7, v0}, Lcom/android/server/appsearch/util/ServiceImplHelper;->invokeCallbackOnResult(Landroid/app/appsearch/aidl/IAppSearchResultCallback;Landroid/app/appsearch/aidl/AppSearchResultParcel;)V
    :try_end_c3
    .catchall {:try_start_b4 .. :try_end_c3} :catchall_110

    .line 194
    .line 195
    .line 196
    if-eqz v1, :cond_10f

    .line 197
    .line 198
    invoke-virtual/range {p3 .. p3}, Landroid/app/appsearch/aidl/SearchAidlRequest;->getBinderCallStartTimeMillis()J

    .line 199
    .line 200
    .line 201
    move-result-wide v12

    .line 202
    sub-long v12, p6, v12

    .line 203
    .line 204
    long-to-int v0, v12

    .line 205
    mul-int/lit8 v0, v0, 0x2

    .line 206
    .line 207
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 208
    .line 209
    .line 210
    move-result-wide v12

    .line 211
    sub-long v5, v12, v10

    .line 212
    .line 213
    long-to-int v4, v5

    .line 214
    sub-long v12, v12, p6

    .line 215
    .line 216
    long-to-int v5, v12

    .line 217
    iget-object v6, v1, Lcom/android/server/appsearch/AppSearchUserInstance;->mLogger:Lcom/android/server/appsearch/InternalAppSearchLogger;

    .line 218
    .line 219
    move-object/from16 v7, p4

    .line 220
    .line 221
    iput-object v2, v7, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mPackageName:Ljava/lang/String;

    .line 222
    .line 223
    invoke-virtual/range {p3 .. p3}, Landroid/app/appsearch/aidl/SearchAidlRequest;->getDatabaseName()Ljava/lang/String;

    .line 224
    .line 225
    .line 226
    move-result-object v2

    .line 227
    iput-object v2, v7, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mDatabase:Ljava/lang/String;

    .line 228
    .line 229
    iput v14, v7, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mStatusCode:I

    .line 230
    .line 231
    iput v5, v7, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mTotalLatencyMillis:I

    .line 232
    .line 233
    iput-wide v8, v7, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallReceivedTimestampMillis:J

    .line 234
    .line 235
    const/16 v2, 0x9

    .line 236
    .line 237
    iput v2, v7, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallType:I

    .line 238
    .line 239
    sub-long v10, v10, p10

    .line 240
    .line 241
    long-to-int v2, v10

    .line 242
    iput v2, v7, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mExecutorAcquisitionLatencyMillis:I

    .line 243
    .line 244
    iput v4, v7, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mOnExecutorLatencyMillis:I

    .line 245
    .line 246
    iput v0, v7, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mEstimatedBinderLatencyMillis:I

    .line 247
    .line 248
    iput v3, v7, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsSucceeded:I

    .line 249
    .line 250
    const/4 v5, 0x1

    .line 251
    iput v5, v7, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsFailed:I

    .line 252
    .line 253
    iget-object v0, v1, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 254
    .line 255
    iget-boolean v0, v0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIsVMEnabled:Z

    .line 256
    .line 257
    invoke-virtual {v7, v0}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLaunchVMEnabled(Z)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 258
    .line 259
    .line 260
    move-result-object v0

    .line 261
    check-cast v0, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 262
    .line 263
    invoke-static {v0, v0}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticOutline0;->m(Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Lcom/android/server/appsearch/external/localstorage/stats/CallStats;

    .line 264
    .line 265
    .line 266
    move-result-object v0

    .line 267
    check-cast v6, Lcom/android/server/appsearch/stats/PlatformLogger;

    .line 268
    .line 269
    invoke-virtual {v6, v0}, Lcom/android/server/appsearch/stats/PlatformLogger;->logStats(Lcom/android/server/appsearch/external/localstorage/stats/CallStats;)V

    .line 270
    .line 271
    .line 272
    :cond_10f
    return-void

    .line 273
    :catchall_110
    move-exception v0

    .line 274
    move-object v7, v6

    .line 275
    const/4 v5, 0x1

    .line 276
    move v12, v3

    .line 277
    move v3, v14

    .line 278
    move v14, v5

    .line 279
    :goto_116
    if-eqz v1, :cond_163

    .line 280
    .line 281
    invoke-virtual/range {p3 .. p3}, Landroid/app/appsearch/aidl/SearchAidlRequest;->getBinderCallStartTimeMillis()J

    .line 282
    .line 283
    .line 284
    move-result-wide v4

    .line 285
    sub-long v4, p6, v4

    .line 286
    .line 287
    long-to-int v4, v4

    .line 288
    mul-int/lit8 v4, v4, 0x2

    .line 289
    .line 290
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 291
    .line 292
    .line 293
    move-result-wide v5

    .line 294
    move-wide/from16 p0, v5

    .line 295
    .line 296
    sub-long v5, p0, v10

    .line 297
    .line 298
    long-to-int v5, v5

    .line 299
    move-wide/from16 v16, v10

    .line 300
    .line 301
    sub-long v10, p0, p6

    .line 302
    .line 303
    long-to-int v6, v10

    .line 304
    iget-object v10, v1, Lcom/android/server/appsearch/AppSearchUserInstance;->mLogger:Lcom/android/server/appsearch/InternalAppSearchLogger;

    .line 305
    .line 306
    iput-object v2, v7, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mPackageName:Ljava/lang/String;

    .line 307
    .line 308
    invoke-virtual/range {p3 .. p3}, Landroid/app/appsearch/aidl/SearchAidlRequest;->getDatabaseName()Ljava/lang/String;

    .line 309
    .line 310
    .line 311
    move-result-object v2

    .line 312
    iput-object v2, v7, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mDatabase:Ljava/lang/String;

    .line 313
    .line 314
    iput v3, v7, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mStatusCode:I

    .line 315
    .line 316
    iput v6, v7, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mTotalLatencyMillis:I

    .line 317
    .line 318
    iput-wide v8, v7, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallReceivedTimestampMillis:J

    .line 319
    .line 320
    const/16 v2, 0x9

    .line 321
    .line 322
    iput v2, v7, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallType:I

    .line 323
    .line 324
    sub-long v2, v16, p10

    .line 325
    .line 326
    long-to-int v2, v2

    .line 327
    iput v2, v7, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mExecutorAcquisitionLatencyMillis:I

    .line 328
    .line 329
    iput v5, v7, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mOnExecutorLatencyMillis:I

    .line 330
    .line 331
    iput v4, v7, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mEstimatedBinderLatencyMillis:I

    .line 332
    .line 333
    iput v12, v7, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsSucceeded:I

    .line 334
    .line 335
    iput v14, v7, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsFailed:I

    .line 336
    .line 337
    iget-object v1, v1, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 338
    .line 339
    iget-boolean v1, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIsVMEnabled:Z

    .line 340
    .line 341
    invoke-virtual {v7, v1}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLaunchVMEnabled(Z)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 342
    .line 343
    .line 344
    move-result-object v1

    .line 345
    check-cast v1, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 346
    .line 347
    invoke-static {v1, v1}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticOutline0;->m(Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Lcom/android/server/appsearch/external/localstorage/stats/CallStats;

    .line 348
    .line 349
    .line 350
    move-result-object v1

    .line 351
    check-cast v10, Lcom/android/server/appsearch/stats/PlatformLogger;

    .line 352
    .line 353
    invoke-virtual {v10, v1}, Lcom/android/server/appsearch/stats/PlatformLogger;->logStats(Lcom/android/server/appsearch/external/localstorage/stats/CallStats;)V

    .line 354
    .line 355
    .line 356
    :cond_163
    throw v0
.end method

.method public final lambda$searchSuggestion$16(Landroid/os/UserHandle;Ljava/lang/String;Landroid/app/appsearch/aidl/SearchSuggestionAidlRequest;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;Landroid/app/appsearch/aidl/IAppSearchResultCallback;JJJ)V
    .registers 30

    .line 1
    move-object/from16 v6, p5

    .line 2
    .line 3
    move-wide/from16 v7, p8

    .line 4
    .line 5
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 6
    .line 7
    .line 8
    move-result-wide v9

    .line 9
    const/4 v13, 0x0

    .line 10
    const/4 v1, 0x0

    .line 11
    move-object/from16 v0, p0

    .line 12
    .line 13
    :try_start_c
    iget-object v0, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 14
    .line 15
    invoke-static {v0}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmAppSearchUserInstanceManager(Lcom/android/server/appsearch/AppSearchManagerService;)Lcom/android/server/appsearch/AppSearchUserInstanceManager;

    .line 16
    .line 17
    .line 18
    move-result-object v0

    .line 19
    move-object/from16 v2, p1

    .line 20
    .line 21
    invoke-virtual {v0, v2}, Lcom/android/server/appsearch/AppSearchUserInstanceManager;->getUserInstance(Landroid/os/UserHandle;)Lcom/android/server/appsearch/AppSearchUserInstance;

    .line 22
    .line 23
    .line 24
    move-result-object v14
    :try_end_18
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_c .. :try_end_18} :catch_af
    .catch Ljava/lang/RuntimeException; {:try_start_c .. :try_end_18} :catch_af
    .catch Ljava/lang/InterruptedException; {:try_start_c .. :try_end_18} :catch_af
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_c .. :try_end_18} :catch_af
    .catchall {:try_start_c .. :try_end_18} :catchall_a5

    .line 25
    :try_start_18
    iget-object v0, v14, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 26
    .line 27
    invoke-virtual/range {p3 .. p3}, Landroid/app/appsearch/aidl/SearchSuggestionAidlRequest;->getDatabaseName()Ljava/lang/String;

    .line 28
    .line 29
    .line 30
    move-result-object v2

    .line 31
    invoke-virtual/range {p3 .. p3}, Landroid/app/appsearch/aidl/SearchSuggestionAidlRequest;->getSuggestionQueryExpression()Ljava/lang/String;

    .line 32
    .line 33
    .line 34
    move-result-object v3

    .line 35
    invoke-virtual/range {p3 .. p3}, Landroid/app/appsearch/aidl/SearchSuggestionAidlRequest;->getSearchSuggestionSpec()Landroid/app/appsearch/SearchSuggestionSpec;

    .line 36
    .line 37
    .line 38
    move-result-object v4
    :try_end_26
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_18 .. :try_end_26} :catch_9f
    .catch Ljava/lang/RuntimeException; {:try_start_18 .. :try_end_26} :catch_9f
    .catch Ljava/lang/InterruptedException; {:try_start_18 .. :try_end_26} :catch_9f
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_18 .. :try_end_26} :catch_9f
    .catchall {:try_start_18 .. :try_end_26} :catchall_99

    .line 39
    move-object/from16 v1, p2

    .line 40
    .line 41
    move-object/from16 v5, p4

    .line 42
    .line 43
    :try_start_2a
    invoke-virtual/range {v0 .. v5}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->searchSuggestion(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/app/appsearch/SearchSuggestionSpec;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Ljava/util/List;

    .line 44
    .line 45
    .line 46
    move-result-object v0
    :try_end_2e
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_2a .. :try_end_2e} :catch_94
    .catch Ljava/lang/RuntimeException; {:try_start_2a .. :try_end_2e} :catch_94
    .catch Ljava/lang/InterruptedException; {:try_start_2a .. :try_end_2e} :catch_94
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_2a .. :try_end_2e} :catch_94
    .catchall {:try_start_2a .. :try_end_2e} :catchall_8b

    .line 47
    move-object v2, v1

    .line 48
    :try_start_2f
    invoke-static {v0}, Landroid/app/appsearch/aidl/AppSearchResultParcel;->fromSearchSuggestionResultList(Ljava/util/List;)Landroid/app/appsearch/aidl/AppSearchResultParcel;

    .line 49
    .line 50
    .line 51
    move-result-object v0

    .line 52
    invoke-static {v6, v0}, Lcom/android/server/appsearch/util/ServiceImplHelper;->invokeCallbackOnResult(Landroid/app/appsearch/aidl/IAppSearchResultCallback;Landroid/app/appsearch/aidl/AppSearchResultParcel;)V
    :try_end_36
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_2f .. :try_end_36} :catch_87
    .catch Ljava/lang/RuntimeException; {:try_start_2f .. :try_end_36} :catch_87
    .catch Ljava/lang/InterruptedException; {:try_start_2f .. :try_end_36} :catch_87
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_2f .. :try_end_36} :catch_87
    .catchall {:try_start_2f .. :try_end_36} :catchall_7f

    .line 53
    .line 54
    .line 55
    invoke-virtual/range {p3 .. p3}, Landroid/app/appsearch/aidl/SearchSuggestionAidlRequest;->getBinderCallStartTimeMillis()J

    .line 56
    .line 57
    .line 58
    move-result-wide v0

    .line 59
    sub-long v0, p6, v0

    .line 60
    .line 61
    long-to-int v0, v0

    .line 62
    mul-int/lit8 v0, v0, 0x2

    .line 63
    .line 64
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 65
    .line 66
    .line 67
    move-result-wide v3

    .line 68
    sub-long v11, v3, v9

    .line 69
    .line 70
    long-to-int v1, v11

    .line 71
    sub-long v3, v3, p6

    .line 72
    .line 73
    long-to-int v3, v3

    .line 74
    iget-object v4, v14, Lcom/android/server/appsearch/AppSearchUserInstance;->mLogger:Lcom/android/server/appsearch/InternalAppSearchLogger;

    .line 75
    .line 76
    iput-object v2, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mPackageName:Ljava/lang/String;

    .line 77
    .line 78
    invoke-virtual/range {p3 .. p3}, Landroid/app/appsearch/aidl/SearchSuggestionAidlRequest;->getDatabaseName()Ljava/lang/String;

    .line 79
    .line 80
    .line 81
    move-result-object v2

    .line 82
    iput-object v2, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mDatabase:Ljava/lang/String;

    .line 83
    .line 84
    iput v13, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mStatusCode:I

    .line 85
    .line 86
    iput v3, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mTotalLatencyMillis:I

    .line 87
    .line 88
    iput-wide v7, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallReceivedTimestampMillis:J

    .line 89
    .line 90
    const/16 v2, 0x18

    .line 91
    .line 92
    iput v2, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallType:I

    .line 93
    .line 94
    sub-long v9, v9, p10

    .line 95
    .line 96
    long-to-int v2, v9

    .line 97
    iput v2, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mExecutorAcquisitionLatencyMillis:I

    .line 98
    .line 99
    iput v1, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mOnExecutorLatencyMillis:I

    .line 100
    .line 101
    iput v0, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mEstimatedBinderLatencyMillis:I

    .line 102
    .line 103
    const/4 v15, 0x1

    .line 104
    iput v15, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsSucceeded:I

    .line 105
    .line 106
    iput v13, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsFailed:I

    .line 107
    .line 108
    iget-object v0, v14, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 109
    .line 110
    iget-boolean v0, v0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIsVMEnabled:Z

    .line 111
    .line 112
    invoke-virtual {v5, v0}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLaunchVMEnabled(Z)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 113
    .line 114
    .line 115
    move-result-object v0

    .line 116
    check-cast v0, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 117
    .line 118
    invoke-static {v0, v0}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticOutline0;->m(Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Lcom/android/server/appsearch/external/localstorage/stats/CallStats;

    .line 119
    .line 120
    .line 121
    move-result-object v0

    .line 122
    check-cast v4, Lcom/android/server/appsearch/stats/PlatformLogger;

    .line 123
    .line 124
    invoke-virtual {v4, v0}, Lcom/android/server/appsearch/stats/PlatformLogger;->logStats(Lcom/android/server/appsearch/external/localstorage/stats/CallStats;)V

    .line 125
    .line 126
    .line 127
    return-void

    .line 128
    :catchall_7f
    move-exception v0

    .line 129
    move-wide/from16 v16, v9

    .line 130
    .line 131
    move v3, v13

    .line 132
    move-object v1, v14

    .line 133
    const/4 v11, 0x1

    .line 134
    goto/16 :goto_118

    .line 135
    .line 136
    :catch_87
    move-exception v0

    .line 137
    move-object v1, v14

    .line 138
    const/4 v3, 0x1

    .line 139
    goto :goto_b5

    .line 140
    :catchall_8b
    move-exception v0

    .line 141
    move-object v2, v1

    .line 142
    :goto_8d
    move-wide/from16 v16, v9

    .line 143
    .line 144
    move v3, v13

    .line 145
    move v11, v3

    .line 146
    move-object v1, v14

    .line 147
    goto/16 :goto_118

    .line 148
    .line 149
    :catch_94
    move-exception v0

    .line 150
    move-object v2, v1

    .line 151
    :goto_96
    move v3, v13

    .line 152
    move-object v1, v14

    .line 153
    goto :goto_b5

    .line 154
    :catchall_99
    move-exception v0

    .line 155
    move-object/from16 v2, p2

    .line 156
    .line 157
    move-object/from16 v5, p4

    .line 158
    .line 159
    goto :goto_8d

    .line 160
    :catch_9f
    move-exception v0

    .line 161
    move-object/from16 v2, p2

    .line 162
    .line 163
    move-object/from16 v5, p4

    .line 164
    .line 165
    goto :goto_96

    .line 166
    :catchall_a5
    move-exception v0

    .line 167
    move-object/from16 v2, p2

    .line 168
    .line 169
    move-object/from16 v5, p4

    .line 170
    .line 171
    move-wide/from16 v16, v9

    .line 172
    .line 173
    move v3, v13

    .line 174
    move v11, v3

    .line 175
    goto :goto_118

    .line 176
    :catch_af
    move-exception v0

    .line 177
    move-object/from16 v2, p2

    .line 178
    .line 179
    move-object/from16 v5, p4

    .line 180
    .line 181
    move v3, v13

    .line 182
    :goto_b5
    :try_start_b5
    invoke-static {v0}, Landroid/app/appsearch/AppSearchResult;->throwableToFailedResult(Ljava/lang/Throwable;)Landroid/app/appsearch/AppSearchResult;

    .line 183
    .line 184
    .line 185
    move-result-object v0

    .line 186
    invoke-virtual {v0}, Landroid/app/appsearch/AppSearchResult;->getResultCode()I

    .line 187
    .line 188
    .line 189
    move-result v13

    .line 190
    invoke-static {v0}, Landroid/app/appsearch/aidl/AppSearchResultParcel;->fromFailedResult(Landroid/app/appsearch/AppSearchResult;)Landroid/app/appsearch/aidl/AppSearchResultParcel;

    .line 191
    .line 192
    .line 193
    move-result-object v0

    .line 194
    invoke-static {v6, v0}, Lcom/android/server/appsearch/util/ServiceImplHelper;->invokeCallbackOnResult(Landroid/app/appsearch/aidl/IAppSearchResultCallback;Landroid/app/appsearch/aidl/AppSearchResultParcel;)V
    :try_end_c4
    .catchall {:try_start_b5 .. :try_end_c4} :catchall_111

    .line 195
    .line 196
    .line 197
    if-eqz v1, :cond_110

    .line 198
    .line 199
    invoke-virtual/range {p3 .. p3}, Landroid/app/appsearch/aidl/SearchSuggestionAidlRequest;->getBinderCallStartTimeMillis()J

    .line 200
    .line 201
    .line 202
    move-result-wide v11

    .line 203
    sub-long v11, p6, v11

    .line 204
    .line 205
    long-to-int v0, v11

    .line 206
    mul-int/lit8 v0, v0, 0x2

    .line 207
    .line 208
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 209
    .line 210
    .line 211
    move-result-wide v11

    .line 212
    move-wide/from16 v16, v9

    .line 213
    .line 214
    sub-long v9, v11, v16

    .line 215
    .line 216
    long-to-int v4, v9

    .line 217
    sub-long v11, v11, p6

    .line 218
    .line 219
    long-to-int v6, v11

    .line 220
    iget-object v9, v1, Lcom/android/server/appsearch/AppSearchUserInstance;->mLogger:Lcom/android/server/appsearch/InternalAppSearchLogger;

    .line 221
    .line 222
    iput-object v2, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mPackageName:Ljava/lang/String;

    .line 223
    .line 224
    invoke-virtual/range {p3 .. p3}, Landroid/app/appsearch/aidl/SearchSuggestionAidlRequest;->getDatabaseName()Ljava/lang/String;

    .line 225
    .line 226
    .line 227
    move-result-object v2

    .line 228
    iput-object v2, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mDatabase:Ljava/lang/String;

    .line 229
    .line 230
    iput v13, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mStatusCode:I

    .line 231
    .line 232
    iput v6, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mTotalLatencyMillis:I

    .line 233
    .line 234
    iput-wide v7, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallReceivedTimestampMillis:J

    .line 235
    .line 236
    const/16 v2, 0x18

    .line 237
    .line 238
    iput v2, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallType:I

    .line 239
    .line 240
    sub-long v6, v16, p10

    .line 241
    .line 242
    long-to-int v2, v6

    .line 243
    iput v2, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mExecutorAcquisitionLatencyMillis:I

    .line 244
    .line 245
    iput v4, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mOnExecutorLatencyMillis:I

    .line 246
    .line 247
    iput v0, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mEstimatedBinderLatencyMillis:I

    .line 248
    .line 249
    iput v3, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsSucceeded:I

    .line 250
    .line 251
    const/4 v15, 0x1

    .line 252
    iput v15, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsFailed:I

    .line 253
    .line 254
    iget-object v0, v1, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 255
    .line 256
    iget-boolean v0, v0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIsVMEnabled:Z

    .line 257
    .line 258
    invoke-virtual {v5, v0}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLaunchVMEnabled(Z)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 259
    .line 260
    .line 261
    move-result-object v0

    .line 262
    check-cast v0, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 263
    .line 264
    invoke-static {v0, v0}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticOutline0;->m(Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Lcom/android/server/appsearch/external/localstorage/stats/CallStats;

    .line 265
    .line 266
    .line 267
    move-result-object v0

    .line 268
    check-cast v9, Lcom/android/server/appsearch/stats/PlatformLogger;

    .line 269
    .line 270
    invoke-virtual {v9, v0}, Lcom/android/server/appsearch/stats/PlatformLogger;->logStats(Lcom/android/server/appsearch/external/localstorage/stats/CallStats;)V

    .line 271
    .line 272
    .line 273
    :cond_110
    return-void

    .line 274
    :catchall_111
    move-exception v0

    .line 275
    move-wide/from16 v16, v9

    .line 276
    .line 277
    const/4 v15, 0x1

    .line 278
    move v11, v3

    .line 279
    move v3, v13

    .line 280
    move v13, v15

    .line 281
    :goto_118
    if-eqz v1, :cond_161

    .line 282
    .line 283
    invoke-virtual/range {p3 .. p3}, Landroid/app/appsearch/aidl/SearchSuggestionAidlRequest;->getBinderCallStartTimeMillis()J

    .line 284
    .line 285
    .line 286
    move-result-wide v9

    .line 287
    sub-long v9, p6, v9

    .line 288
    .line 289
    long-to-int v4, v9

    .line 290
    mul-int/lit8 v4, v4, 0x2

    .line 291
    .line 292
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 293
    .line 294
    .line 295
    move-result-wide v9

    .line 296
    sub-long v14, v9, v16

    .line 297
    .line 298
    long-to-int v6, v14

    .line 299
    sub-long v9, v9, p6

    .line 300
    .line 301
    long-to-int v9, v9

    .line 302
    iget-object v10, v1, Lcom/android/server/appsearch/AppSearchUserInstance;->mLogger:Lcom/android/server/appsearch/InternalAppSearchLogger;

    .line 303
    .line 304
    iput-object v2, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mPackageName:Ljava/lang/String;

    .line 305
    .line 306
    invoke-virtual/range {p3 .. p3}, Landroid/app/appsearch/aidl/SearchSuggestionAidlRequest;->getDatabaseName()Ljava/lang/String;

    .line 307
    .line 308
    .line 309
    move-result-object v2

    .line 310
    iput-object v2, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mDatabase:Ljava/lang/String;

    .line 311
    .line 312
    iput v3, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mStatusCode:I

    .line 313
    .line 314
    iput v9, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mTotalLatencyMillis:I

    .line 315
    .line 316
    iput-wide v7, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallReceivedTimestampMillis:J

    .line 317
    .line 318
    const/16 v2, 0x18

    .line 319
    .line 320
    iput v2, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallType:I

    .line 321
    .line 322
    sub-long v2, v16, p10

    .line 323
    .line 324
    long-to-int v2, v2

    .line 325
    iput v2, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mExecutorAcquisitionLatencyMillis:I

    .line 326
    .line 327
    iput v6, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mOnExecutorLatencyMillis:I

    .line 328
    .line 329
    iput v4, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mEstimatedBinderLatencyMillis:I

    .line 330
    .line 331
    iput v11, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsSucceeded:I

    .line 332
    .line 333
    iput v13, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsFailed:I

    .line 334
    .line 335
    iget-object v1, v1, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 336
    .line 337
    iget-boolean v1, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIsVMEnabled:Z

    .line 338
    .line 339
    invoke-virtual {v5, v1}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLaunchVMEnabled(Z)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 340
    .line 341
    .line 342
    move-result-object v1

    .line 343
    check-cast v1, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 344
    .line 345
    invoke-static {v1, v1}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticOutline0;->m(Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Lcom/android/server/appsearch/external/localstorage/stats/CallStats;

    .line 346
    .line 347
    .line 348
    move-result-object v1

    .line 349
    check-cast v10, Lcom/android/server/appsearch/stats/PlatformLogger;

    .line 350
    .line 351
    invoke-virtual {v10, v1}, Lcom/android/server/appsearch/stats/PlatformLogger;->logStats(Lcom/android/server/appsearch/external/localstorage/stats/CallStats;)V

    .line 352
    .line 353
    .line 354
    :cond_161
    throw v0
.end method

.method public final lambda$setBlobVisibility$9(Landroid/os/UserHandle;Landroid/app/appsearch/aidl/SetBlobVisibilityAidlRequest;Ljava/lang/String;Ljava/lang/String;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;Landroid/app/appsearch/aidl/IAppSearchResultCallback;JJJ)V
    .registers 32

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p3

    .line 4
    .line 5
    move-object/from16 v8, p5

    .line 6
    .line 7
    move-object/from16 v9, p6

    .line 8
    .line 9
    move-wide/from16 v10, p9

    .line 10
    .line 11
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 12
    .line 13
    .line 14
    move-result-wide v12

    .line 15
    const/16 v15, 0x25

    .line 16
    .line 17
    const/4 v2, 0x0

    .line 18
    const/4 v3, 0x0

    .line 19
    :try_start_12
    iget-object v4, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 20
    .line 21
    invoke-static {v4}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmAppSearchUserInstanceManager(Lcom/android/server/appsearch/AppSearchManagerService;)Lcom/android/server/appsearch/AppSearchUserInstanceManager;

    .line 22
    .line 23
    .line 24
    move-result-object v4

    .line 25
    move-object/from16 v5, p1

    .line 26
    .line 27
    invoke-virtual {v4, v5}, Lcom/android/server/appsearch/AppSearchUserInstanceManager;->getUserInstance(Landroid/os/UserHandle;)Lcom/android/server/appsearch/AppSearchUserInstance;

    .line 28
    .line 29
    .line 30
    move-result-object v3
    :try_end_1e
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_12 .. :try_end_1e} :catch_c9
    .catch Ljava/lang/RuntimeException; {:try_start_12 .. :try_end_1e} :catch_c9
    .catch Ljava/lang/InterruptedException; {:try_start_12 .. :try_end_1e} :catch_c9
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_12 .. :try_end_1e} :catch_c9
    .catchall {:try_start_12 .. :try_end_1e} :catchall_c6

    .line 31
    :try_start_1e
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/SetBlobVisibilityAidlRequest;->getVisibilityConfigs()Ljava/util/List;

    .line 32
    .line 33
    .line 34
    move-result-object v4

    .line 35
    iget-object v6, v3, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 36
    .line 37
    move-object/from16 v7, p4

    .line 38
    .line 39
    invoke-virtual {v6, v1, v7, v4, v8}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->setBlobNamespaceVisibility(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V

    .line 40
    .line 41
    .line 42
    iget-object v4, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 43
    .line 44
    invoke-static {v4}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmAppSearchConfig(Lcom/android/server/appsearch/AppSearchManagerService;)Lcom/android/server/appsearch/ServiceAppSearchConfig;

    .line 45
    .line 46
    .line 47
    move-result-object v6
    :try_end_2f
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_1e .. :try_end_2f} :catch_c2
    .catch Ljava/lang/RuntimeException; {:try_start_1e .. :try_end_2f} :catch_c2
    .catch Ljava/lang/InterruptedException; {:try_start_1e .. :try_end_2f} :catch_c2
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_1e .. :try_end_2f} :catch_c2
    .catchall {:try_start_1e .. :try_end_2f} :catchall_be

    .line 48
    :try_start_2f
    check-cast v6, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;

    .line 49
    .line 50
    invoke-virtual {v6}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->getLightweightPersistType()Lcom/android/server/appsearch/icing/proto/PersistType$Code;

    .line 51
    .line 52
    .line 53
    move-result-object v6
    :try_end_35
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_2f .. :try_end_35} :catch_ba
    .catch Ljava/lang/RuntimeException; {:try_start_2f .. :try_end_35} :catch_ba
    .catch Ljava/lang/InterruptedException; {:try_start_2f .. :try_end_35} :catch_ba
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_2f .. :try_end_35} :catch_ba
    .catchall {:try_start_2f .. :try_end_35} :catchall_b6

    .line 54
    :try_start_35
    iget-object v0, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 55
    .line 56
    invoke-static {v0}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmAppSearchConfig(Lcom/android/server/appsearch/AppSearchManagerService;)Lcom/android/server/appsearch/ServiceAppSearchConfig;

    .line 57
    .line 58
    .line 59
    move-result-object v0
    :try_end_3b
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_35 .. :try_end_3b} :catch_c2
    .catch Ljava/lang/RuntimeException; {:try_start_35 .. :try_end_3b} :catch_c2
    .catch Ljava/lang/InterruptedException; {:try_start_35 .. :try_end_3b} :catch_c2
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_35 .. :try_end_3b} :catch_c2
    .catchall {:try_start_35 .. :try_end_3b} :catchall_be

    .line 60
    :try_start_3b
    check-cast v0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;

    .line 61
    .line 62
    invoke-virtual {v0}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->getCachedPersistDelayMillis()J

    .line 63
    .line 64
    .line 65
    move-result-wide v16
    :try_end_41
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_3b .. :try_end_41} :catch_ba
    .catch Ljava/lang/RuntimeException; {:try_start_3b .. :try_end_41} :catch_ba
    .catch Ljava/lang/InterruptedException; {:try_start_3b .. :try_end_41} :catch_ba
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_3b .. :try_end_41} :catch_ba
    .catchall {:try_start_3b .. :try_end_41} :catchall_b6

    .line 66
    const/4 v7, 0x0

    .line 67
    move/from16 v18, v2

    .line 68
    .line 69
    const/16 v2, 0x25

    .line 70
    .line 71
    move-object v14, v3

    .line 72
    move-object v0, v4

    .line 73
    move-object v3, v5

    .line 74
    move-object v4, v6

    .line 75
    move-wide/from16 v5, v16

    .line 76
    .line 77
    :try_start_4c
    invoke-static/range {v0 .. v7}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$mmaybeSchedulePersistToDisk(Lcom/android/server/appsearch/AppSearchManagerService;Ljava/lang/String;ILandroid/os/UserHandle;Lcom/android/server/appsearch/icing/proto/PersistType$Code;JZ)V
    :try_end_4f
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_4c .. :try_end_4f} :catch_b1
    .catch Ljava/lang/RuntimeException; {:try_start_4c .. :try_end_4f} :catch_b1
    .catch Ljava/lang/InterruptedException; {:try_start_4c .. :try_end_4f} :catch_b1
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_4c .. :try_end_4f} :catch_b1
    .catchall {:try_start_4c .. :try_end_4f} :catchall_aa

    .line 78
    .line 79
    .line 80
    :try_start_4f
    invoke-static {}, Landroid/app/appsearch/aidl/AppSearchResultParcelV2;->fromVoid()Landroid/app/appsearch/aidl/AppSearchResultParcelV2;

    .line 81
    .line 82
    .line 83
    move-result-object v0

    .line 84
    invoke-static {v9, v0}, Lcom/android/server/appsearch/util/ServiceImplHelper;->invokeCallbackOnResult(Landroid/app/appsearch/aidl/IAppSearchResultCallback;Landroid/app/appsearch/aidl/AppSearchResultParcelV2;)V
    :try_end_56
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_4f .. :try_end_56} :catch_a5
    .catch Ljava/lang/RuntimeException; {:try_start_4f .. :try_end_56} :catch_a5
    .catch Ljava/lang/InterruptedException; {:try_start_4f .. :try_end_56} :catch_a5
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_4f .. :try_end_56} :catch_a5
    .catchall {:try_start_4f .. :try_end_56} :catchall_9e

    .line 85
    .line 86
    .line 87
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/SetBlobVisibilityAidlRequest;->getBinderCallStartTimeMillis()J

    .line 88
    .line 89
    .line 90
    move-result-wide v2

    .line 91
    sub-long v2, p7, v2

    .line 92
    .line 93
    long-to-int v0, v2

    .line 94
    mul-int/lit8 v0, v0, 0x2

    .line 95
    .line 96
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 97
    .line 98
    .line 99
    move-result-wide v2

    .line 100
    sub-long v4, v2, v12

    .line 101
    .line 102
    long-to-int v4, v4

    .line 103
    sub-long v2, v2, p7

    .line 104
    .line 105
    long-to-int v2, v2

    .line 106
    iget-object v3, v14, Lcom/android/server/appsearch/AppSearchUserInstance;->mLogger:Lcom/android/server/appsearch/InternalAppSearchLogger;

    .line 107
    .line 108
    iput-object v1, v8, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mPackageName:Ljava/lang/String;

    .line 109
    .line 110
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/SetBlobVisibilityAidlRequest;->getCallingDatabaseName()Ljava/lang/String;

    .line 111
    .line 112
    .line 113
    move-result-object v1

    .line 114
    iput-object v1, v8, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mDatabase:Ljava/lang/String;

    .line 115
    .line 116
    iput v15, v8, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallType:I

    .line 117
    .line 118
    const/4 v5, 0x0

    .line 119
    iput v5, v8, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mStatusCode:I

    .line 120
    .line 121
    iput-wide v10, v8, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallReceivedTimestampMillis:J

    .line 122
    .line 123
    iput v2, v8, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mTotalLatencyMillis:I

    .line 124
    .line 125
    sub-long v12, v12, p11

    .line 126
    .line 127
    long-to-int v1, v12

    .line 128
    iput v1, v8, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mExecutorAcquisitionLatencyMillis:I

    .line 129
    .line 130
    iput v4, v8, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mOnExecutorLatencyMillis:I

    .line 131
    .line 132
    iput v0, v8, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mEstimatedBinderLatencyMillis:I

    .line 133
    .line 134
    const/4 v1, 0x1

    .line 135
    iput v1, v8, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsSucceeded:I

    .line 136
    .line 137
    iput v5, v8, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsFailed:I

    .line 138
    .line 139
    iget-object v0, v14, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 140
    .line 141
    iget-boolean v0, v0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIsVMEnabled:Z

    .line 142
    .line 143
    invoke-virtual {v8, v0}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLaunchVMEnabled(Z)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 144
    .line 145
    .line 146
    move-result-object v0

    .line 147
    check-cast v0, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 148
    .line 149
    invoke-static {v0, v0}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticOutline0;->m(Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Lcom/android/server/appsearch/external/localstorage/stats/CallStats;

    .line 150
    .line 151
    .line 152
    move-result-object v0

    .line 153
    check-cast v3, Lcom/android/server/appsearch/stats/PlatformLogger;

    .line 154
    .line 155
    invoke-virtual {v3, v0}, Lcom/android/server/appsearch/stats/PlatformLogger;->logStats(Lcom/android/server/appsearch/external/localstorage/stats/CallStats;)V

    .line 156
    .line 157
    .line 158
    return-void

    .line 159
    :catchall_9e
    move-exception v0

    .line 160
    const/4 v5, 0x0

    .line 161
    move v2, v5

    .line 162
    move-object v3, v14

    .line 163
    const/4 v14, 0x1

    .line 164
    goto/16 :goto_130

    .line 165
    .line 166
    :catch_a5
    move-exception v0

    .line 167
    const/4 v5, 0x0

    .line 168
    move-object v3, v14

    .line 169
    const/4 v2, 0x1

    .line 170
    goto :goto_cb

    .line 171
    :catchall_aa
    move-exception v0

    .line 172
    const/4 v5, 0x0

    .line 173
    :goto_ac
    move v2, v5

    .line 174
    move-object v3, v14

    .line 175
    :goto_ae
    move v14, v2

    .line 176
    goto/16 :goto_130

    .line 177
    .line 178
    :catch_b1
    move-exception v0

    .line 179
    const/4 v5, 0x0

    .line 180
    :goto_b3
    move v2, v5

    .line 181
    move-object v3, v14

    .line 182
    goto :goto_cb

    .line 183
    :catchall_b6
    move-exception v0

    .line 184
    move v5, v2

    .line 185
    move-object v14, v3

    .line 186
    goto :goto_ac

    .line 187
    :catch_ba
    move-exception v0

    .line 188
    move v5, v2

    .line 189
    move-object v14, v3

    .line 190
    goto :goto_b3

    .line 191
    :catchall_be
    move-exception v0

    .line 192
    move v5, v2

    .line 193
    move-object v14, v3

    .line 194
    goto :goto_ae

    .line 195
    :catch_c2
    move-exception v0

    .line 196
    move v5, v2

    .line 197
    move-object v14, v3

    .line 198
    goto :goto_cb

    .line 199
    :catchall_c6
    move-exception v0

    .line 200
    move v5, v2

    .line 201
    goto :goto_ae

    .line 202
    :catch_c9
    move-exception v0

    .line 203
    move v5, v2

    .line 204
    :goto_cb
    :try_start_cb
    invoke-static {v0}, Landroid/app/appsearch/AppSearchResult;->throwableToFailedResult(Ljava/lang/Throwable;)Landroid/app/appsearch/AppSearchResult;

    .line 205
    .line 206
    .line 207
    move-result-object v0

    .line 208
    invoke-virtual {v0}, Landroid/app/appsearch/AppSearchResult;->getResultCode()I

    .line 209
    .line 210
    .line 211
    move-result v4
    :try_end_d3
    .catchall {:try_start_cb .. :try_end_d3} :catchall_12b

    .line 212
    :try_start_d3
    invoke-static {v0}, Landroid/app/appsearch/aidl/AppSearchResultParcelV2;->fromFailedResult(Landroid/app/appsearch/AppSearchResult;)Landroid/app/appsearch/aidl/AppSearchResultParcelV2;

    .line 213
    .line 214
    .line 215
    move-result-object v0

    .line 216
    invoke-static {v9, v0}, Lcom/android/server/appsearch/util/ServiceImplHelper;->invokeCallbackOnResult(Landroid/app/appsearch/aidl/IAppSearchResultCallback;Landroid/app/appsearch/aidl/AppSearchResultParcelV2;)V
    :try_end_da
    .catchall {:try_start_d3 .. :try_end_da} :catchall_125

    .line 217
    .line 218
    .line 219
    if-eqz v3, :cond_124

    .line 220
    .line 221
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/SetBlobVisibilityAidlRequest;->getBinderCallStartTimeMillis()J

    .line 222
    .line 223
    .line 224
    move-result-wide v5

    .line 225
    sub-long v5, p7, v5

    .line 226
    .line 227
    long-to-int v0, v5

    .line 228
    mul-int/lit8 v0, v0, 0x2

    .line 229
    .line 230
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 231
    .line 232
    .line 233
    move-result-wide v5

    .line 234
    move-wide/from16 p0, v5

    .line 235
    .line 236
    sub-long v5, p0, v12

    .line 237
    .line 238
    long-to-int v5, v5

    .line 239
    sub-long v6, p0, p7

    .line 240
    .line 241
    long-to-int v6, v6

    .line 242
    iget-object v7, v3, Lcom/android/server/appsearch/AppSearchUserInstance;->mLogger:Lcom/android/server/appsearch/InternalAppSearchLogger;

    .line 243
    .line 244
    iput-object v1, v8, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mPackageName:Ljava/lang/String;

    .line 245
    .line 246
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/SetBlobVisibilityAidlRequest;->getCallingDatabaseName()Ljava/lang/String;

    .line 247
    .line 248
    .line 249
    move-result-object v1

    .line 250
    iput-object v1, v8, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mDatabase:Ljava/lang/String;

    .line 251
    .line 252
    iput v15, v8, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallType:I

    .line 253
    .line 254
    iput v4, v8, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mStatusCode:I

    .line 255
    .line 256
    iput-wide v10, v8, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallReceivedTimestampMillis:J

    .line 257
    .line 258
    iput v6, v8, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mTotalLatencyMillis:I

    .line 259
    .line 260
    sub-long v12, v12, p11

    .line 261
    .line 262
    long-to-int v1, v12

    .line 263
    iput v1, v8, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mExecutorAcquisitionLatencyMillis:I

    .line 264
    .line 265
    iput v5, v8, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mOnExecutorLatencyMillis:I

    .line 266
    .line 267
    iput v0, v8, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mEstimatedBinderLatencyMillis:I

    .line 268
    .line 269
    iput v2, v8, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsSucceeded:I

    .line 270
    .line 271
    const/4 v6, 0x1

    .line 272
    iput v6, v8, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsFailed:I

    .line 273
    .line 274
    iget-object v0, v3, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 275
    .line 276
    iget-boolean v0, v0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIsVMEnabled:Z

    .line 277
    .line 278
    invoke-virtual {v8, v0}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLaunchVMEnabled(Z)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 279
    .line 280
    .line 281
    move-result-object v0

    .line 282
    check-cast v0, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 283
    .line 284
    invoke-static {v0, v0}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticOutline0;->m(Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Lcom/android/server/appsearch/external/localstorage/stats/CallStats;

    .line 285
    .line 286
    .line 287
    move-result-object v0

    .line 288
    check-cast v7, Lcom/android/server/appsearch/stats/PlatformLogger;

    .line 289
    .line 290
    invoke-virtual {v7, v0}, Lcom/android/server/appsearch/stats/PlatformLogger;->logStats(Lcom/android/server/appsearch/external/localstorage/stats/CallStats;)V

    .line 291
    .line 292
    .line 293
    :cond_124
    return-void

    .line 294
    :catchall_125
    move-exception v0

    .line 295
    const/4 v6, 0x1

    .line 296
    move v14, v2

    .line 297
    move v2, v4

    .line 298
    :goto_129
    move v5, v6

    .line 299
    goto :goto_130

    .line 300
    :catchall_12b
    move-exception v0

    .line 301
    const/4 v6, 0x1

    .line 302
    move v14, v2

    .line 303
    move v2, v5

    .line 304
    goto :goto_129

    .line 305
    :goto_130
    if-eqz v3, :cond_17b

    .line 306
    .line 307
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/SetBlobVisibilityAidlRequest;->getBinderCallStartTimeMillis()J

    .line 308
    .line 309
    .line 310
    move-result-wide v6

    .line 311
    sub-long v6, p7, v6

    .line 312
    .line 313
    long-to-int v4, v6

    .line 314
    mul-int/lit8 v4, v4, 0x2

    .line 315
    .line 316
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 317
    .line 318
    .line 319
    move-result-wide v6

    .line 320
    move-wide/from16 p0, v6

    .line 321
    .line 322
    sub-long v6, p0, v12

    .line 323
    .line 324
    long-to-int v6, v6

    .line 325
    move-wide/from16 v16, v12

    .line 326
    .line 327
    sub-long v12, p0, p7

    .line 328
    .line 329
    long-to-int v7, v12

    .line 330
    iget-object v9, v3, Lcom/android/server/appsearch/AppSearchUserInstance;->mLogger:Lcom/android/server/appsearch/InternalAppSearchLogger;

    .line 331
    .line 332
    iput-object v1, v8, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mPackageName:Ljava/lang/String;

    .line 333
    .line 334
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/SetBlobVisibilityAidlRequest;->getCallingDatabaseName()Ljava/lang/String;

    .line 335
    .line 336
    .line 337
    move-result-object v1

    .line 338
    iput-object v1, v8, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mDatabase:Ljava/lang/String;

    .line 339
    .line 340
    iput v15, v8, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallType:I

    .line 341
    .line 342
    iput v2, v8, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mStatusCode:I

    .line 343
    .line 344
    iput-wide v10, v8, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallReceivedTimestampMillis:J

    .line 345
    .line 346
    iput v7, v8, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mTotalLatencyMillis:I

    .line 347
    .line 348
    sub-long v12, v16, p11

    .line 349
    .line 350
    long-to-int v1, v12

    .line 351
    iput v1, v8, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mExecutorAcquisitionLatencyMillis:I

    .line 352
    .line 353
    iput v6, v8, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mOnExecutorLatencyMillis:I

    .line 354
    .line 355
    iput v4, v8, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mEstimatedBinderLatencyMillis:I

    .line 356
    .line 357
    iput v14, v8, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsSucceeded:I

    .line 358
    .line 359
    iput v5, v8, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsFailed:I

    .line 360
    .line 361
    iget-object v1, v3, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 362
    .line 363
    iget-boolean v1, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIsVMEnabled:Z

    .line 364
    .line 365
    invoke-virtual {v8, v1}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLaunchVMEnabled(Z)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 366
    .line 367
    .line 368
    move-result-object v1

    .line 369
    check-cast v1, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 370
    .line 371
    invoke-static {v1, v1}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticOutline0;->m(Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Lcom/android/server/appsearch/external/localstorage/stats/CallStats;

    .line 372
    .line 373
    .line 374
    move-result-object v1

    .line 375
    check-cast v9, Lcom/android/server/appsearch/stats/PlatformLogger;

    .line 376
    .line 377
    invoke-virtual {v9, v1}, Lcom/android/server/appsearch/stats/PlatformLogger;->logStats(Lcom/android/server/appsearch/external/localstorage/stats/CallStats;)V

    .line 378
    .line 379
    .line 380
    :cond_17b
    throw v0
.end method

.method public final lambda$setSchema$0(Ljava/lang/String;Landroid/app/appsearch/aidl/SetSchemaAidlRequest;Landroid/os/UserHandle;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;Landroid/app/appsearch/aidl/IAppSearchResultCallback;JJJJJ)V
    .registers 40

    move-object/from16 v1, p0

    move-object/from16 v3, p1

    move-object/from16 v12, p3

    move-object/from16 v13, p5

    .line 1
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v16

    .line 2
    new-instance v10, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;

    .line 3
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/SetSchemaAidlRequest;->getDatabaseName()Ljava/lang/String;

    move-result-object v0

    .line 4
    invoke-direct {v10}, Landroid/app/appsearch/stats/BaseStats$Builder;-><init>()V

    .line 5
    invoke-static {v3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    iput-object v3, v10, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;->mPackageName:Ljava/lang/String;

    .line 6
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    iput-object v0, v10, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;->mDatabase:Ljava/lang/String;

    .line 7
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    const/4 v4, 0x2

    const/4 v5, 0x0

    const/4 v6, 0x0

    .line 8
    :try_start_25
    iget-object v0, v1, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    invoke-static {v0}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmAppSearchUserInstanceManager(Lcom/android/server/appsearch/AppSearchManagerService;)Lcom/android/server/appsearch/AppSearchUserInstanceManager;

    move-result-object v0

    invoke-virtual {v0, v12}, Lcom/android/server/appsearch/AppSearchUserInstanceManager;->getUserInstance(Landroid/os/UserHandle;)Lcom/android/server/appsearch/AppSearchUserInstance;

    move-result-object v6
    :try_end_2f
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_25 .. :try_end_2f} :catch_253
    .catch Ljava/lang/RuntimeException; {:try_start_25 .. :try_end_2f} :catch_253
    .catch Ljava/lang/InterruptedException; {:try_start_25 .. :try_end_2f} :catch_253
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_25 .. :try_end_2f} :catch_253
    .catchall {:try_start_25 .. :try_end_2f} :catchall_24b

    .line 9
    :try_start_2f
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/SetSchemaAidlRequest;->getSchemasWipeoutAccountPropertyPaths()Landroid/os/Bundle;

    move-result-object v0

    .line 10
    new-instance v7, Landroid/util/ArrayMap;

    invoke-direct {v7}, Landroid/util/ArrayMap;-><init>()V
    :try_end_38
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_2f .. :try_end_38} :catch_244
    .catch Ljava/lang/RuntimeException; {:try_start_2f .. :try_end_38} :catch_244
    .catch Ljava/lang/InterruptedException; {:try_start_2f .. :try_end_38} :catch_244
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_2f .. :try_end_38} :catch_244
    .catchall {:try_start_2f .. :try_end_38} :catchall_23d

    if-eqz v0, :cond_70

    .line 11
    :try_start_3a
    invoke-virtual {v0}, Landroid/os/Bundle;->keySet()Ljava/util/Set;

    move-result-object v8

    invoke-interface {v8}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_42
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_70

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    .line 12
    new-instance v11, Landroid/util/ArraySet;

    .line 13
    invoke-virtual {v0, v9}, Landroid/os/Bundle;->getStringArrayList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v2

    invoke-direct {v11, v2}, Landroid/util/ArraySet;-><init>(Ljava/util/Collection;)V

    .line 14
    invoke-virtual {v7, v9, v11}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_5a
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_3a .. :try_end_5a} :catch_66
    .catch Ljava/lang/RuntimeException; {:try_start_3a .. :try_end_5a} :catch_66
    .catch Ljava/lang/InterruptedException; {:try_start_3a .. :try_end_5a} :catch_66
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_3a .. :try_end_5a} :catch_66
    .catchall {:try_start_3a .. :try_end_5a} :catchall_5b

    goto :goto_42

    :catchall_5b
    move-exception v0

    move-object/from16 v11, p4

    move-wide/from16 v14, p14

    move v2, v5

    move v4, v2

    move v9, v4

    move-object v5, v12

    goto/16 :goto_315

    :catch_66
    move-exception v0

    move-object/from16 v11, p4

    move-wide/from16 v14, p14

    move v2, v5

    move v9, v2

    move-object v5, v12

    goto/16 :goto_25b

    .line 15
    :cond_70
    :try_start_70
    iget-object v2, v6, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    move v8, v4

    .line 16
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/SetSchemaAidlRequest;->getDatabaseName()Ljava/lang/String;

    move-result-object v4
    :try_end_77
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_70 .. :try_end_77} :catch_244
    .catch Ljava/lang/RuntimeException; {:try_start_70 .. :try_end_77} :catch_244
    .catch Ljava/lang/InterruptedException; {:try_start_70 .. :try_end_77} :catch_244
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_70 .. :try_end_77} :catch_244
    .catchall {:try_start_70 .. :try_end_77} :catchall_23d

    move v9, v5

    .line 17
    :try_start_78
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/SetSchemaAidlRequest;->getSchemas()Ljava/util/List;

    move-result-object v5
    :try_end_7c
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_78 .. :try_end_7c} :catch_234
    .catch Ljava/lang/RuntimeException; {:try_start_78 .. :try_end_7c} :catch_234
    .catch Ljava/lang/InterruptedException; {:try_start_78 .. :try_end_7c} :catch_234
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_78 .. :try_end_7c} :catch_234
    .catchall {:try_start_78 .. :try_end_7c} :catchall_229

    move-object v11, v6

    .line 18
    :try_start_7d
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/SetSchemaAidlRequest;->getVisibilityConfigs()Ljava/util/List;

    move-result-object v6

    move/from16 v18, v8

    .line 19
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/SetSchemaAidlRequest;->isForceOverride()Z

    move-result v8
    :try_end_87
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_7d .. :try_end_87} :catch_224
    .catch Ljava/lang/RuntimeException; {:try_start_7d .. :try_end_87} :catch_224
    .catch Ljava/lang/InterruptedException; {:try_start_7d .. :try_end_87} :catch_224
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_7d .. :try_end_87} :catch_224
    .catchall {:try_start_7d .. :try_end_87} :catchall_21f

    move/from16 v19, v9

    .line 20
    :try_start_89
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/SetSchemaAidlRequest;->getSchemaVersion()I

    move-result v9
    :try_end_8d
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_89 .. :try_end_8d} :catch_215
    .catch Ljava/lang/RuntimeException; {:try_start_89 .. :try_end_8d} :catch_215
    .catch Ljava/lang/InterruptedException; {:try_start_89 .. :try_end_8d} :catch_215
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_89 .. :try_end_8d} :catch_215
    .catchall {:try_start_89 .. :try_end_8d} :catchall_20b

    move-object v12, v11

    move/from16 v14, v18

    move-object/from16 v11, p4

    .line 21
    :try_start_92
    invoke-virtual/range {v2 .. v11}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->setSchema(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/List;Ljava/util/Map;ZILcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Landroid/app/appsearch/InternalSetSchemaResponse;

    move-result-object v0
    :try_end_96
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_92 .. :try_end_96} :catch_201
    .catch Ljava/lang/RuntimeException; {:try_start_92 .. :try_end_96} :catch_201
    .catch Ljava/lang/InterruptedException; {:try_start_92 .. :try_end_96} :catch_201
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_92 .. :try_end_96} :catch_201
    .catchall {:try_start_92 .. :try_end_96} :catchall_1f6

    .line 22
    :try_start_96
    invoke-static {v0}, Landroid/app/appsearch/aidl/AppSearchResultParcel;->fromInternalSetSchemaResponse(Landroid/app/appsearch/InternalSetSchemaResponse;)Landroid/app/appsearch/aidl/AppSearchResultParcel;

    move-result-object v2

    .line 23
    invoke-static {v13, v2}, Lcom/android/server/appsearch/util/ServiceImplHelper;->invokeCallbackOnResult(Landroid/app/appsearch/aidl/IAppSearchResultCallback;Landroid/app/appsearch/aidl/AppSearchResultParcel;)V

    .line 24
    iget-object v2, v1, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    invoke-static {v2}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmAppSearchConfig(Lcom/android/server/appsearch/AppSearchManagerService;)Lcom/android/server/appsearch/ServiceAppSearchConfig;

    move-result-object v3
    :try_end_a3
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_96 .. :try_end_a3} :catch_1f0
    .catch Ljava/lang/RuntimeException; {:try_start_96 .. :try_end_a3} :catch_1f0
    .catch Ljava/lang/InterruptedException; {:try_start_96 .. :try_end_a3} :catch_1f0
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_96 .. :try_end_a3} :catch_1f0
    .catchall {:try_start_96 .. :try_end_a3} :catchall_1ea

    .line 25
    :try_start_a3
    check-cast v3, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;

    invoke-virtual {v3}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->getLightweightPersistType()Lcom/android/server/appsearch/icing/proto/PersistType$Code;

    move-result-object v6
    :try_end_a9
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_a3 .. :try_end_a9} :catch_1e4
    .catch Ljava/lang/RuntimeException; {:try_start_a3 .. :try_end_a9} :catch_1e4
    .catch Ljava/lang/InterruptedException; {:try_start_a3 .. :try_end_a9} :catch_1e4
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_a3 .. :try_end_a9} :catch_1e4
    .catchall {:try_start_a3 .. :try_end_a9} :catchall_1de

    :try_start_a9
    iget-object v3, v1, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    invoke-static {v3}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmAppSearchConfig(Lcom/android/server/appsearch/AppSearchManagerService;)Lcom/android/server/appsearch/ServiceAppSearchConfig;

    move-result-object v3
    :try_end_af
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_a9 .. :try_end_af} :catch_1f0
    .catch Ljava/lang/RuntimeException; {:try_start_a9 .. :try_end_af} :catch_1f0
    .catch Ljava/lang/InterruptedException; {:try_start_a9 .. :try_end_af} :catch_1f0
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_a9 .. :try_end_af} :catch_1f0
    .catchall {:try_start_a9 .. :try_end_af} :catchall_1ea

    .line 26
    :try_start_af
    check-cast v3, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;

    invoke-virtual {v3}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->getCachedPersistDelayMillis()J

    move-result-wide v7
    :try_end_b5
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_af .. :try_end_b5} :catch_1e4
    .catch Ljava/lang/RuntimeException; {:try_start_af .. :try_end_b5} :catch_1e4
    .catch Ljava/lang/InterruptedException; {:try_start_af .. :try_end_b5} :catch_1e4
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_af .. :try_end_b5} :catch_1e4
    .catchall {:try_start_af .. :try_end_b5} :catchall_1de

    const/4 v9, 0x0

    const/4 v4, 0x2

    move-object/from16 v3, p1

    move-object/from16 v5, p3

    .line 27
    :try_start_bb
    invoke-static/range {v2 .. v9}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$mmaybeSchedulePersistToDisk(Lcom/android/server/appsearch/AppSearchManagerService;Ljava/lang/String;ILandroid/os/UserHandle;Lcom/android/server/appsearch/icing/proto/PersistType$Code;JZ)V

    .line 28
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v6

    .line 29
    iget-object v2, v1, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    invoke-static {v2, v12}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$mdispatchChangeNotifications(Lcom/android/server/appsearch/AppSearchManagerService;Lcom/android/server/appsearch/AppSearchUserInstance;)V

    .line 30
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v8

    .line 31
    invoke-virtual {v0}, Landroid/app/appsearch/InternalSetSchemaResponse;->getSetSchemaResponse()Landroid/app/appsearch/SetSchemaResponse;

    move-result-object v0

    .line 32
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/SetSchemaAidlRequest;->isForceOverride()Z

    move-result v2
    :try_end_d3
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_bb .. :try_end_d3} :catch_1d6
    .catch Ljava/lang/RuntimeException; {:try_start_bb .. :try_end_d3} :catch_1d6
    .catch Ljava/lang/InterruptedException; {:try_start_bb .. :try_end_d3} :catch_1d6
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_bb .. :try_end_d3} :catch_1d6
    .catchall {:try_start_bb .. :try_end_d3} :catchall_1cd

    if-eqz v2, :cond_ea

    .line 33
    :try_start_d5
    invoke-virtual {v0}, Landroid/app/appsearch/SetSchemaResponse;->getDeletedTypes()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->isEmpty()Z

    move-result v2
    :try_end_dd
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_d5 .. :try_end_dd} :catch_117
    .catch Ljava/lang/RuntimeException; {:try_start_d5 .. :try_end_dd} :catch_117
    .catch Ljava/lang/InterruptedException; {:try_start_d5 .. :try_end_dd} :catch_117
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_d5 .. :try_end_dd} :catch_117
    .catchall {:try_start_d5 .. :try_end_dd} :catchall_113

    if-eqz v2, :cond_fe

    .line 34
    :try_start_df
    invoke-virtual {v0}, Landroid/app/appsearch/SetSchemaResponse;->getIncompatibleTypes()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0
    :try_end_e7
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_df .. :try_end_e7} :catch_f6
    .catch Ljava/lang/RuntimeException; {:try_start_df .. :try_end_e7} :catch_f6
    .catch Ljava/lang/InterruptedException; {:try_start_df .. :try_end_e7} :catch_f6
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_df .. :try_end_e7} :catch_f6
    .catchall {:try_start_df .. :try_end_e7} :catchall_ed

    if-nez v0, :cond_ea

    goto :goto_fe

    :cond_ea
    move/from16 v18, v14

    goto :goto_11b

    :catchall_ed
    move-exception v0

    :goto_ee
    move-wide/from16 v14, p14

    move-object v6, v12

    const/4 v2, 0x1

    const/4 v4, 0x0

    const/4 v9, 0x0

    goto/16 :goto_315

    :catch_f6
    move-exception v0

    :goto_f7
    move-wide/from16 v14, p14

    move-object v6, v12

    const/4 v2, 0x1

    const/4 v9, 0x0

    goto/16 :goto_25b

    .line 35
    :cond_fe
    :goto_fe
    :try_start_fe
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v20

    .line 36
    iget-object v0, v1, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    invoke-static {v0, v5, v12}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$mcheckForOptimize(Lcom/android/server/appsearch/AppSearchManagerService;Landroid/os/UserHandle;Lcom/android/server/appsearch/AppSearchUserInstance;)V

    .line 37
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v22
    :try_end_10b
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_fe .. :try_end_10b} :catch_117
    .catch Ljava/lang/RuntimeException; {:try_start_fe .. :try_end_10b} :catch_117
    .catch Ljava/lang/InterruptedException; {:try_start_fe .. :try_end_10b} :catch_117
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_fe .. :try_end_10b} :catch_117
    .catchall {:try_start_fe .. :try_end_10b} :catchall_113

    move/from16 v18, v14

    sub-long v14, v22, v20

    long-to-int v0, v14

    .line 38
    :try_start_110
    iput v0, v10, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;->mOptimizeLatencyMillis:I
    :try_end_112
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_110 .. :try_end_112} :catch_f6
    .catch Ljava/lang/RuntimeException; {:try_start_110 .. :try_end_112} :catch_f6
    .catch Ljava/lang/InterruptedException; {:try_start_110 .. :try_end_112} :catch_f6
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_110 .. :try_end_112} :catch_f6
    .catchall {:try_start_110 .. :try_end_112} :catchall_ed

    goto :goto_11b

    :catchall_113
    move-exception v0

    move/from16 v18, v14

    goto :goto_ee

    :catch_117
    move-exception v0

    move/from16 v18, v14

    goto :goto_f7

    :goto_11b
    sub-long v14, p6, p8

    long-to-int v0, v14

    .line 39
    :try_start_11e
    iput v0, v10, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;->mVerifyIncomingCallLatencyMillis:I

    sub-long v14, v16, p10

    long-to-int v0, v14

    .line 40
    iput v0, v10, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;->mExecutorAcquisitionLatencyMillis:I

    sub-long/2addr v8, v6

    long-to-int v2, v8

    .line 41
    iput v2, v10, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;->mDispatchChangeNotificationsLatencyMillis:I
    :try_end_129
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_11e .. :try_end_129} :catch_1d6
    .catch Ljava/lang/RuntimeException; {:try_start_11e .. :try_end_129} :catch_1d6
    .catch Ljava/lang/InterruptedException; {:try_start_11e .. :try_end_129} :catch_1d6
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_11e .. :try_end_129} :catch_1d6
    .catchall {:try_start_11e .. :try_end_129} :catchall_1cd

    .line 42
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v6

    sub-long v8, v6, v16

    long-to-int v2, v8

    sub-long v6, v6, p12

    long-to-int v4, v6

    .line 43
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/SetSchemaAidlRequest;->getBinderCallStartTimeMillis()J

    move-result-wide v6

    sub-long v6, p12, v6

    long-to-int v6, v6

    mul-int/lit8 v6, v6, 0x2

    .line 44
    iget-object v7, v12, Lcom/android/server/appsearch/AppSearchUserInstance;->mLogger:Lcom/android/server/appsearch/InternalAppSearchLogger;

    .line 45
    iput-object v3, v11, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mPackageName:Ljava/lang/String;

    .line 46
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/SetSchemaAidlRequest;->getDatabaseName()Ljava/lang/String;

    move-result-object v3

    .line 47
    iput-object v3, v11, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mDatabase:Ljava/lang/String;

    const/4 v9, 0x0

    .line 48
    iput v9, v11, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mStatusCode:I

    .line 49
    iput v4, v11, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mTotalLatencyMillis:I

    move-wide/from16 v14, p14

    .line 50
    iput-wide v14, v11, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallReceivedTimestampMillis:J

    move/from16 v8, v18

    .line 51
    iput v8, v11, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallType:I

    .line 52
    iput v0, v11, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mExecutorAcquisitionLatencyMillis:I

    .line 53
    iput v2, v11, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mOnExecutorLatencyMillis:I

    .line 54
    iput v6, v11, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mEstimatedBinderLatencyMillis:I

    const/4 v2, 0x1

    .line 55
    iput v2, v11, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsSucceeded:I

    .line 56
    iput v9, v11, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsFailed:I

    .line 57
    iget-object v0, v12, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 58
    iget-boolean v0, v0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIsVMEnabled:Z

    .line 59
    invoke-virtual {v11, v0}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLaunchVMEnabled(Z)Landroid/app/appsearch/stats/BaseStats$Builder;

    move-result-object v0

    check-cast v0, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 60
    invoke-static {v0, v0}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticOutline0;->m(Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Lcom/android/server/appsearch/external/localstorage/stats/CallStats;

    move-result-object v0

    .line 61
    check-cast v7, Lcom/android/server/appsearch/stats/PlatformLogger;

    invoke-virtual {v7, v0}, Lcom/android/server/appsearch/stats/PlatformLogger;->logStats(Lcom/android/server/appsearch/external/localstorage/stats/CallStats;)V

    .line 62
    iget-object v0, v12, Lcom/android/server/appsearch/AppSearchUserInstance;->mLogger:Lcom/android/server/appsearch/InternalAppSearchLogger;

    .line 63
    iput v9, v10, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;->mStatusCode:I

    .line 64
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/SetSchemaAidlRequest;->getSchemaMigrationCallType()I

    move-result v2

    invoke-virtual {v10, v2}, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;->setSchemaMigrationCallType(I)V

    .line 65
    iput v4, v10, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;->mTotalLatencyMillis:I

    .line 66
    iget-object v2, v12, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 67
    iget-boolean v2, v2, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIsVMEnabled:Z

    .line 68
    invoke-virtual {v10, v2}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLaunchVMEnabled(Z)Landroid/app/appsearch/stats/BaseStats$Builder;

    move-result-object v2

    check-cast v2, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;

    .line 69
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 70
    new-instance v3, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;

    invoke-direct {v3, v2}, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;-><init>(Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;)V

    .line 71
    check-cast v0, Lcom/android/server/appsearch/stats/PlatformLogger;

    invoke-virtual {v0, v3}, Lcom/android/server/appsearch/stats/PlatformLogger;->logStats(Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;)V

    const/4 v9, 0x0

    .line 72
    iput v9, v10, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;->mStatusCode:I

    .line 73
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/SetSchemaAidlRequest;->getSchemaMigrationCallType()I

    move-result v0

    .line 74
    invoke-virtual {v10, v0}, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;->setSchemaMigrationCallType(I)V

    .line 75
    iput v4, v10, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;->mTotalLatencyMillis:I

    .line 76
    iget-object v0, v12, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 77
    iget-boolean v0, v0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIsVMEnabled:Z

    .line 78
    invoke-virtual {v10, v0}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLaunchVMEnabled(Z)Landroid/app/appsearch/stats/BaseStats$Builder;

    move-result-object v0

    check-cast v0, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;

    .line 79
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 80
    new-instance v2, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;

    invoke-direct {v2, v0}, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;-><init>(Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;)V

    .line 81
    iget v0, v2, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;->mNewTypeCount:I

    if-gtz v0, :cond_1c7

    .line 82
    iget v0, v2, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;->mDeletedTypeCount:I

    if-gtz v0, :cond_1c7

    .line 83
    iget v0, v2, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;->mCompatibleTypeChangeCount:I

    if-gtz v0, :cond_1c7

    .line 84
    iget v0, v2, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;->mIndexIncompatibleTypeChangeCount:I

    if-gtz v0, :cond_1c7

    .line 85
    iget v0, v2, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;->mBackwardsIncompatibleTypeChangeCount:I

    if-lez v0, :cond_30c

    .line 86
    :cond_1c7
    iget-object v0, v1, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    invoke-static {v0, v5}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$mdropStorageInfoCacheForUser(Lcom/android/server/appsearch/AppSearchManagerService;Landroid/os/UserHandle;)V

    return-void

    :catchall_1cd
    move-exception v0

    :goto_1ce
    move-wide/from16 v14, p14

    const/4 v9, 0x0

    move v4, v9

    move-object v6, v12

    const/4 v2, 0x1

    goto/16 :goto_315

    :catch_1d6
    move-exception v0

    :goto_1d7
    move-wide/from16 v14, p14

    const/4 v9, 0x0

    move-object v6, v12

    const/4 v2, 0x1

    goto/16 :goto_25b

    :catchall_1de
    move-exception v0

    move-object/from16 v3, p1

    move-object/from16 v5, p3

    goto :goto_1ce

    :catch_1e4
    move-exception v0

    move-object/from16 v3, p1

    move-object/from16 v5, p3

    goto :goto_1d7

    :catchall_1ea
    move-exception v0

    move-object/from16 v3, p1

    move-object/from16 v5, p3

    goto :goto_1ce

    :catch_1f0
    move-exception v0

    move-object/from16 v3, p1

    move-object/from16 v5, p3

    goto :goto_1d7

    :catchall_1f6
    move-exception v0

    move-object/from16 v5, p3

    move-wide/from16 v14, p14

    const/4 v9, 0x0

    :goto_1fc
    move v2, v9

    move v4, v2

    move-object v6, v12

    goto/16 :goto_315

    :catch_201
    move-exception v0

    move-object/from16 v5, p3

    move-wide/from16 v14, p14

    const/4 v9, 0x0

    :goto_207
    move v2, v9

    move-object v6, v12

    goto/16 :goto_25b

    :catchall_20b
    move-exception v0

    move-wide/from16 v14, p14

    move-object v5, v12

    move/from16 v9, v19

    :goto_211
    move-object v12, v11

    move-object/from16 v11, p4

    goto :goto_1fc

    :catch_215
    move-exception v0

    move-wide/from16 v14, p14

    move-object v5, v12

    move/from16 v9, v19

    :goto_21b
    move-object v12, v11

    move-object/from16 v11, p4

    goto :goto_207

    :catchall_21f
    move-exception v0

    move-wide/from16 v14, p14

    move-object v5, v12

    goto :goto_211

    :catch_224
    move-exception v0

    move-wide/from16 v14, p14

    move-object v5, v12

    goto :goto_21b

    :catchall_229
    move-exception v0

    move-object/from16 v11, p4

    move-wide/from16 v14, p14

    :goto_22e
    move-object v5, v12

    move-object v12, v6

    :goto_230
    move v2, v9

    move v4, v2

    goto/16 :goto_315

    :catch_234
    move-exception v0

    move-object/from16 v11, p4

    move-wide/from16 v14, p14

    :goto_239
    move-object v5, v12

    move-object v12, v6

    :goto_23b
    move v2, v9

    goto :goto_25b

    :catchall_23d
    move-exception v0

    move-object/from16 v11, p4

    move-wide/from16 v14, p14

    move v9, v5

    goto :goto_22e

    :catch_244
    move-exception v0

    move-object/from16 v11, p4

    move-wide/from16 v14, p14

    move v9, v5

    goto :goto_239

    :catchall_24b
    move-exception v0

    move-object/from16 v11, p4

    move-wide/from16 v14, p14

    move v9, v5

    move-object v5, v12

    goto :goto_230

    :catch_253
    move-exception v0

    move-object/from16 v11, p4

    move-wide/from16 v14, p14

    move v9, v5

    move-object v5, v12

    goto :goto_23b

    .line 87
    :goto_25b
    :try_start_25b
    invoke-static {v0}, Landroid/app/appsearch/AppSearchResult;->throwableToFailedResult(Ljava/lang/Throwable;)Landroid/app/appsearch/AppSearchResult;

    move-result-object v0

    .line 88
    invoke-virtual {v0}, Landroid/app/appsearch/AppSearchResult;->getResultCode()I

    move-result v4
    :try_end_263
    .catchall {:try_start_25b .. :try_end_263} :catchall_311

    .line 89
    :try_start_263
    invoke-static {v0}, Landroid/app/appsearch/aidl/AppSearchResultParcel;->fromFailedResult(Landroid/app/appsearch/AppSearchResult;)Landroid/app/appsearch/aidl/AppSearchResultParcel;

    move-result-object v0

    invoke-static {v13, v0}, Lcom/android/server/appsearch/util/ServiceImplHelper;->invokeCallbackOnResult(Landroid/app/appsearch/aidl/IAppSearchResultCallback;Landroid/app/appsearch/aidl/AppSearchResultParcel;)V
    :try_end_26a
    .catchall {:try_start_263 .. :try_end_26a} :catchall_30d

    if-eqz v6, :cond_30c

    .line 90
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v7

    sub-long v12, v7, v16

    long-to-int v0, v12

    sub-long v7, v7, p12

    long-to-int v7, v7

    .line 91
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/SetSchemaAidlRequest;->getBinderCallStartTimeMillis()J

    move-result-wide v8

    sub-long v8, p12, v8

    long-to-int v8, v8

    const/4 v9, 0x2

    mul-int/2addr v8, v9

    .line 92
    iget-object v12, v6, Lcom/android/server/appsearch/AppSearchUserInstance;->mLogger:Lcom/android/server/appsearch/InternalAppSearchLogger;

    .line 93
    iput-object v3, v11, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mPackageName:Ljava/lang/String;

    .line 94
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/SetSchemaAidlRequest;->getDatabaseName()Ljava/lang/String;

    move-result-object v3

    .line 95
    iput-object v3, v11, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mDatabase:Ljava/lang/String;

    .line 96
    iput v4, v11, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mStatusCode:I

    .line 97
    iput v7, v11, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mTotalLatencyMillis:I

    .line 98
    iput-wide v14, v11, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallReceivedTimestampMillis:J

    .line 99
    iput v9, v11, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallType:I

    sub-long v13, v16, p10

    long-to-int v3, v13

    .line 100
    iput v3, v11, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mExecutorAcquisitionLatencyMillis:I

    .line 101
    iput v0, v11, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mOnExecutorLatencyMillis:I

    .line 102
    iput v8, v11, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mEstimatedBinderLatencyMillis:I

    .line 103
    iput v2, v11, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsSucceeded:I

    const/4 v8, 0x1

    .line 104
    iput v8, v11, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsFailed:I

    .line 105
    iget-object v0, v6, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 106
    iget-boolean v0, v0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIsVMEnabled:Z

    .line 107
    invoke-virtual {v11, v0}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLaunchVMEnabled(Z)Landroid/app/appsearch/stats/BaseStats$Builder;

    move-result-object v0

    check-cast v0, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 108
    invoke-static {v0, v0}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticOutline0;->m(Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Lcom/android/server/appsearch/external/localstorage/stats/CallStats;

    move-result-object v0

    .line 109
    check-cast v12, Lcom/android/server/appsearch/stats/PlatformLogger;

    invoke-virtual {v12, v0}, Lcom/android/server/appsearch/stats/PlatformLogger;->logStats(Lcom/android/server/appsearch/external/localstorage/stats/CallStats;)V

    .line 110
    iget-object v0, v6, Lcom/android/server/appsearch/AppSearchUserInstance;->mLogger:Lcom/android/server/appsearch/InternalAppSearchLogger;

    .line 111
    iput v4, v10, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;->mStatusCode:I

    .line 112
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/SetSchemaAidlRequest;->getSchemaMigrationCallType()I

    move-result v2

    invoke-virtual {v10, v2}, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;->setSchemaMigrationCallType(I)V

    .line 113
    iput v7, v10, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;->mTotalLatencyMillis:I

    .line 114
    iget-object v2, v6, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 115
    iget-boolean v2, v2, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIsVMEnabled:Z

    .line 116
    invoke-virtual {v10, v2}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLaunchVMEnabled(Z)Landroid/app/appsearch/stats/BaseStats$Builder;

    move-result-object v2

    check-cast v2, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;

    .line 117
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 118
    new-instance v3, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;

    invoke-direct {v3, v2}, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;-><init>(Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;)V

    .line 119
    check-cast v0, Lcom/android/server/appsearch/stats/PlatformLogger;

    invoke-virtual {v0, v3}, Lcom/android/server/appsearch/stats/PlatformLogger;->logStats(Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;)V

    .line 120
    iput v4, v10, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;->mStatusCode:I

    .line 121
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/SetSchemaAidlRequest;->getSchemaMigrationCallType()I

    move-result v0

    .line 122
    invoke-virtual {v10, v0}, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;->setSchemaMigrationCallType(I)V

    .line 123
    iput v7, v10, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;->mTotalLatencyMillis:I

    .line 124
    iget-object v0, v6, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 125
    iget-boolean v0, v0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIsVMEnabled:Z

    .line 126
    invoke-virtual {v10, v0}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLaunchVMEnabled(Z)Landroid/app/appsearch/stats/BaseStats$Builder;

    move-result-object v0

    check-cast v0, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;

    .line 127
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 128
    new-instance v2, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;

    invoke-direct {v2, v0}, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;-><init>(Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;)V

    .line 129
    iget v0, v2, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;->mNewTypeCount:I

    if-gtz v0, :cond_307

    .line 130
    iget v0, v2, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;->mDeletedTypeCount:I

    if-gtz v0, :cond_307

    .line 131
    iget v0, v2, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;->mCompatibleTypeChangeCount:I

    if-gtz v0, :cond_307

    .line 132
    iget v0, v2, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;->mIndexIncompatibleTypeChangeCount:I

    if-gtz v0, :cond_307

    .line 133
    iget v0, v2, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;->mBackwardsIncompatibleTypeChangeCount:I

    if-lez v0, :cond_30c

    .line 134
    :cond_307
    iget-object v0, v1, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    invoke-static {v0, v5}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$mdropStorageInfoCacheForUser(Lcom/android/server/appsearch/AppSearchManagerService;Landroid/os/UserHandle;)V

    :cond_30c
    return-void

    :catchall_30d
    move-exception v0

    const/4 v8, 0x1

    :goto_30f
    move v9, v8

    goto :goto_315

    :catchall_311
    move-exception v0

    const/4 v8, 0x1

    move v4, v9

    goto :goto_30f

    :goto_315
    if-eqz v6, :cond_3bb

    .line 135
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v7

    sub-long v12, v7, v16

    long-to-int v12, v12

    sub-long v7, v7, p12

    long-to-int v7, v7

    .line 136
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/SetSchemaAidlRequest;->getBinderCallStartTimeMillis()J

    move-result-wide v19

    move-object/from16 p5, v0

    sub-long v0, p12, v19

    long-to-int v0, v0

    const/4 v8, 0x2

    mul-int/2addr v0, v8

    .line 137
    iget-object v1, v6, Lcom/android/server/appsearch/AppSearchUserInstance;->mLogger:Lcom/android/server/appsearch/InternalAppSearchLogger;

    .line 138
    iput-object v3, v11, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mPackageName:Ljava/lang/String;

    .line 139
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/SetSchemaAidlRequest;->getDatabaseName()Ljava/lang/String;

    move-result-object v3

    .line 140
    iput-object v3, v11, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mDatabase:Ljava/lang/String;

    .line 141
    iput v4, v11, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mStatusCode:I

    .line 142
    iput v7, v11, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mTotalLatencyMillis:I

    .line 143
    iput-wide v14, v11, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallReceivedTimestampMillis:J

    .line 144
    iput v8, v11, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallType:I

    sub-long v13, v16, p10

    long-to-int v3, v13

    .line 145
    iput v3, v11, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mExecutorAcquisitionLatencyMillis:I

    .line 146
    iput v12, v11, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mOnExecutorLatencyMillis:I

    .line 147
    iput v0, v11, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mEstimatedBinderLatencyMillis:I

    .line 148
    iput v2, v11, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsSucceeded:I

    .line 149
    iput v9, v11, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsFailed:I

    .line 150
    iget-object v0, v6, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 151
    iget-boolean v0, v0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIsVMEnabled:Z

    .line 152
    invoke-virtual {v11, v0}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLaunchVMEnabled(Z)Landroid/app/appsearch/stats/BaseStats$Builder;

    move-result-object v0

    check-cast v0, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 153
    invoke-static {v0, v0}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticOutline0;->m(Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Lcom/android/server/appsearch/external/localstorage/stats/CallStats;

    move-result-object v0

    .line 154
    check-cast v1, Lcom/android/server/appsearch/stats/PlatformLogger;

    invoke-virtual {v1, v0}, Lcom/android/server/appsearch/stats/PlatformLogger;->logStats(Lcom/android/server/appsearch/external/localstorage/stats/CallStats;)V

    .line 155
    iget-object v0, v6, Lcom/android/server/appsearch/AppSearchUserInstance;->mLogger:Lcom/android/server/appsearch/InternalAppSearchLogger;

    .line 156
    iput v4, v10, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;->mStatusCode:I

    .line 157
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/SetSchemaAidlRequest;->getSchemaMigrationCallType()I

    move-result v1

    invoke-virtual {v10, v1}, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;->setSchemaMigrationCallType(I)V

    .line 158
    iput v7, v10, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;->mTotalLatencyMillis:I

    .line 159
    iget-object v1, v6, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 160
    iget-boolean v1, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIsVMEnabled:Z

    .line 161
    invoke-virtual {v10, v1}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLaunchVMEnabled(Z)Landroid/app/appsearch/stats/BaseStats$Builder;

    move-result-object v1

    check-cast v1, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;

    .line 162
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 163
    new-instance v2, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;

    invoke-direct {v2, v1}, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;-><init>(Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;)V

    .line 164
    check-cast v0, Lcom/android/server/appsearch/stats/PlatformLogger;

    invoke-virtual {v0, v2}, Lcom/android/server/appsearch/stats/PlatformLogger;->logStats(Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;)V

    .line 165
    iput v4, v10, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;->mStatusCode:I

    .line 166
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/SetSchemaAidlRequest;->getSchemaMigrationCallType()I

    move-result v0

    .line 167
    invoke-virtual {v10, v0}, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;->setSchemaMigrationCallType(I)V

    .line 168
    iput v7, v10, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;->mTotalLatencyMillis:I

    .line 169
    iget-object v0, v6, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 170
    iget-boolean v0, v0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIsVMEnabled:Z

    .line 171
    invoke-virtual {v10, v0}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLaunchVMEnabled(Z)Landroid/app/appsearch/stats/BaseStats$Builder;

    move-result-object v0

    check-cast v0, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;

    .line 172
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 173
    new-instance v1, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;

    invoke-direct {v1, v0}, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;-><init>(Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats$Builder;)V

    .line 174
    iget v0, v1, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;->mNewTypeCount:I

    if-gtz v0, :cond_3b3

    .line 175
    iget v0, v1, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;->mDeletedTypeCount:I

    if-gtz v0, :cond_3b3

    .line 176
    iget v0, v1, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;->mCompatibleTypeChangeCount:I

    if-gtz v0, :cond_3b3

    .line 177
    iget v0, v1, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;->mIndexIncompatibleTypeChangeCount:I

    if-gtz v0, :cond_3b3

    .line 178
    iget v0, v1, Lcom/android/server/appsearch/external/localstorage/stats/SetSchemaStats;->mBackwardsIncompatibleTypeChangeCount:I

    if-lez v0, :cond_3bd

    :cond_3b3
    move-object/from16 v1, p0

    .line 179
    iget-object v0, v1, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    invoke-static {v0, v5}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$mdropStorageInfoCacheForUser(Lcom/android/server/appsearch/AppSearchManagerService;Landroid/os/UserHandle;)V

    goto :goto_3bd

    :cond_3bb
    move-object/from16 p5, v0

    .line 180
    :cond_3bd
    :goto_3bd
    throw p5
.end method

.method public final lambda$writeSearchResultsToFile$14(Landroid/os/UserHandle;Landroid/app/appsearch/aidl/WriteSearchResultsToFileAidlRequest;Ljava/lang/String;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;Landroid/app/appsearch/aidl/IAppSearchResultCallback;JJJ)V
    .registers 28

    .line 1
    move-object/from16 v7, p5

    .line 2
    .line 3
    move-wide/from16 v8, p8

    .line 4
    .line 5
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 6
    .line 7
    .line 8
    move-result-wide v10

    .line 9
    const/16 v12, 0x16

    .line 10
    .line 11
    const/4 v13, 0x0

    .line 12
    const/4 v1, 0x0

    .line 13
    move-object/from16 v0, p0

    .line 14
    .line 15
    :try_start_e
    iget-object v0, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 16
    .line 17
    invoke-static {v0}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmAppSearchUserInstanceManager(Lcom/android/server/appsearch/AppSearchManagerService;)Lcom/android/server/appsearch/AppSearchUserInstanceManager;

    .line 18
    .line 19
    .line 20
    move-result-object v0

    .line 21
    move-object/from16 v2, p1

    .line 22
    .line 23
    invoke-virtual {v0, v2}, Lcom/android/server/appsearch/AppSearchUserInstanceManager;->getUserInstance(Landroid/os/UserHandle;)Lcom/android/server/appsearch/AppSearchUserInstance;

    .line 24
    .line 25
    .line 26
    move-result-object v14
    :try_end_1a
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_e .. :try_end_1a} :catch_12a
    .catch Ljava/io/IOException; {:try_start_e .. :try_end_1a} :catch_12a
    .catch Ljava/lang/RuntimeException; {:try_start_e .. :try_end_1a} :catch_12a
    .catch Ljava/lang/InterruptedException; {:try_start_e .. :try_end_1a} :catch_12a
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_e .. :try_end_1a} :catch_12a
    .catchall {:try_start_e .. :try_end_1a} :catchall_122

    .line 27
    :try_start_1a
    new-instance v15, Ljava/io/DataOutputStream;

    .line 28
    .line 29
    new-instance v0, Ljava/io/FileOutputStream;

    .line 30
    .line 31
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/WriteSearchResultsToFileAidlRequest;->getParcelFileDescriptor()Landroid/os/ParcelFileDescriptor;

    .line 32
    .line 33
    .line 34
    move-result-object v1

    .line 35
    invoke-virtual {v1}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    .line 36
    .line 37
    .line 38
    move-result-object v1

    .line 39
    invoke-direct {v0, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/FileDescriptor;)V

    .line 40
    .line 41
    .line 42
    invoke-direct {v15, v0}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_2c
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_1a .. :try_end_2c} :catch_11b
    .catch Ljava/io/IOException; {:try_start_1a .. :try_end_2c} :catch_11b
    .catch Ljava/lang/RuntimeException; {:try_start_1a .. :try_end_2c} :catch_11b
    .catch Ljava/lang/InterruptedException; {:try_start_1a .. :try_end_2c} :catch_11b
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_1a .. :try_end_2c} :catch_11b
    .catchall {:try_start_1a .. :try_end_2c} :catchall_113

    .line 43
    .line 44
    .line 45
    :try_start_2c
    iget-object v0, v14, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 46
    .line 47
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/WriteSearchResultsToFileAidlRequest;->getDatabaseName()Ljava/lang/String;

    .line 48
    .line 49
    .line 50
    move-result-object v2

    .line 51
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/WriteSearchResultsToFileAidlRequest;->getSearchExpression()Ljava/lang/String;

    .line 52
    .line 53
    .line 54
    move-result-object v3

    .line 55
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/WriteSearchResultsToFileAidlRequest;->getSearchSpec()Landroid/app/appsearch/SearchSpec;

    .line 56
    .line 57
    .line 58
    move-result-object v4
    :try_end_3a
    .catchall {:try_start_2c .. :try_end_3a} :catchall_100

    .line 59
    const/4 v5, 0x0

    .line 60
    move-object/from16 v1, p3

    .line 61
    .line 62
    move-object/from16 v6, p4

    .line 63
    .line 64
    :try_start_3f
    invoke-virtual/range {v0 .. v6}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->query(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/app/appsearch/SearchSpec;Lcom/android/server/appsearch/InternalAppSearchLogger;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Landroid/app/appsearch/SearchResultPage;

    .line 65
    .line 66
    .line 67
    move-result-object v0
    :try_end_43
    .catchall {:try_start_3f .. :try_end_43} :catchall_fa

    .line 68
    move v1, v13

    .line 69
    :goto_44
    :try_start_44
    invoke-virtual {v0}, Landroid/app/appsearch/SearchResultPage;->getResults()Ljava/util/List;

    .line 70
    .line 71
    .line 72
    move-result-object v2

    .line 73
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    .line 74
    .line 75
    .line 76
    move-result v2

    .line 77
    if-nez v2, :cond_9c

    .line 78
    .line 79
    move v2, v13

    .line 80
    :goto_4f
    invoke-virtual {v0}, Landroid/app/appsearch/SearchResultPage;->getResults()Ljava/util/List;

    .line 81
    .line 82
    .line 83
    move-result-object v3

    .line 84
    invoke-interface {v3}, Ljava/util/List;->size()I

    .line 85
    .line 86
    .line 87
    move-result v3

    .line 88
    if-ge v2, v3, :cond_76

    .line 89
    .line 90
    invoke-virtual {v0}, Landroid/app/appsearch/SearchResultPage;->getResults()Ljava/util/List;

    .line 91
    .line 92
    .line 93
    move-result-object v3

    .line 94
    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 95
    .line 96
    .line 97
    move-result-object v3

    .line 98
    check-cast v3, Landroid/app/appsearch/SearchResult;

    .line 99
    .line 100
    invoke-virtual {v3}, Landroid/app/appsearch/SearchResult;->getGenericDocument()Landroid/app/appsearch/GenericDocument;

    .line 101
    .line 102
    .line 103
    move-result-object v3

    .line 104
    invoke-static {v15, v3}, Landroid/app/appsearch/AppSearchMigrationHelper;->writeDocumentToOutputStream(Ljava/io/DataOutputStream;Landroid/app/appsearch/GenericDocument;)V

    .line 105
    .line 106
    .line 107
    add-int/lit8 v2, v2, 0x1

    .line 108
    .line 109
    goto :goto_4f

    .line 110
    :catchall_6d
    move-exception v0

    .line 111
    move-object/from16 v2, p3

    .line 112
    .line 113
    move-object/from16 v5, p4

    .line 114
    .line 115
    move v6, v1

    .line 116
    :goto_73
    move-object v1, v0

    .line 117
    goto/16 :goto_106

    .line 118
    .line 119
    :cond_76
    invoke-virtual {v0}, Landroid/app/appsearch/SearchResultPage;->getResults()Ljava/util/List;

    .line 120
    .line 121
    .line 122
    move-result-object v2

    .line 123
    invoke-interface {v2}, Ljava/util/List;->size()I

    .line 124
    .line 125
    .line 126
    move-result v2
    :try_end_7e
    .catchall {:try_start_44 .. :try_end_7e} :catchall_6d

    .line 127
    add-int v6, v1, v2

    .line 128
    .line 129
    move-object v1, v0

    .line 130
    :try_start_81
    iget-object v0, v14, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 131
    .line 132
    invoke-virtual {v1}, Landroid/app/appsearch/SearchResultPage;->getNextPageToken()J

    .line 133
    .line 134
    .line 135
    move-result-wide v2
    :try_end_87
    .catchall {:try_start_81 .. :try_end_87} :catchall_96

    .line 136
    const/4 v4, 0x0

    .line 137
    move-object/from16 v1, p3

    .line 138
    .line 139
    move-object/from16 v5, p4

    .line 140
    .line 141
    :try_start_8c
    invoke-virtual/range {v0 .. v5}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->getNextPage(Ljava/lang/String;JLcom/android/server/appsearch/external/localstorage/stats/QueryStats$Builder;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Landroid/app/appsearch/SearchResultPage;

    .line 142
    .line 143
    .line 144
    move-result-object v0
    :try_end_90
    .catchall {:try_start_8c .. :try_end_90} :catchall_93

    .line 145
    move-object v2, v1

    .line 146
    move v1, v6

    .line 147
    goto :goto_44

    .line 148
    :catchall_93
    move-exception v0

    .line 149
    move-object v2, v1

    .line 150
    goto :goto_73

    .line 151
    :catchall_96
    move-exception v0

    .line 152
    move-object/from16 v2, p3

    .line 153
    .line 154
    move-object/from16 v5, p4

    .line 155
    .line 156
    goto :goto_73

    .line 157
    :cond_9c
    move-object/from16 v2, p3

    .line 158
    .line 159
    move-object/from16 v5, p4

    .line 160
    .line 161
    :try_start_a0
    invoke-virtual {v15}, Ljava/io/DataOutputStream;->close()V

    .line 162
    .line 163
    .line 164
    invoke-static {}, Landroid/app/appsearch/aidl/AppSearchResultParcel;->fromVoid()Landroid/app/appsearch/aidl/AppSearchResultParcel;

    .line 165
    .line 166
    .line 167
    move-result-object v0

    .line 168
    invoke-static {v7, v0}, Lcom/android/server/appsearch/util/ServiceImplHelper;->invokeCallbackOnResult(Landroid/app/appsearch/aidl/IAppSearchResultCallback;Landroid/app/appsearch/aidl/AppSearchResultParcel;)V
    :try_end_aa
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_a0 .. :try_end_aa} :catch_f6
    .catch Ljava/io/IOException; {:try_start_a0 .. :try_end_aa} :catch_f6
    .catch Ljava/lang/RuntimeException; {:try_start_a0 .. :try_end_aa} :catch_f6
    .catch Ljava/lang/InterruptedException; {:try_start_a0 .. :try_end_aa} :catch_f6
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_a0 .. :try_end_aa} :catch_f6
    .catchall {:try_start_a0 .. :try_end_aa} :catchall_f0

    .line 169
    .line 170
    .line 171
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/WriteSearchResultsToFileAidlRequest;->getBinderCallStartTimeMillis()J

    .line 172
    .line 173
    .line 174
    move-result-wide v3

    .line 175
    sub-long v3, p6, v3

    .line 176
    .line 177
    long-to-int v0, v3

    .line 178
    mul-int/lit8 v0, v0, 0x2

    .line 179
    .line 180
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 181
    .line 182
    .line 183
    move-result-wide v3

    .line 184
    sub-long v6, v3, v10

    .line 185
    .line 186
    long-to-int v6, v6

    .line 187
    sub-long v3, v3, p6

    .line 188
    .line 189
    long-to-int v3, v3

    .line 190
    iget-object v4, v14, Lcom/android/server/appsearch/AppSearchUserInstance;->mLogger:Lcom/android/server/appsearch/InternalAppSearchLogger;

    .line 191
    .line 192
    iput-object v2, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mPackageName:Ljava/lang/String;

    .line 193
    .line 194
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/WriteSearchResultsToFileAidlRequest;->getDatabaseName()Ljava/lang/String;

    .line 195
    .line 196
    .line 197
    move-result-object v2

    .line 198
    iput-object v2, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mDatabase:Ljava/lang/String;

    .line 199
    .line 200
    iput v13, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mStatusCode:I

    .line 201
    .line 202
    iput v3, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mTotalLatencyMillis:I

    .line 203
    .line 204
    iput-wide v8, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallReceivedTimestampMillis:J

    .line 205
    .line 206
    iput v12, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallType:I

    .line 207
    .line 208
    sub-long v10, v10, p10

    .line 209
    .line 210
    long-to-int v2, v10

    .line 211
    iput v2, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mExecutorAcquisitionLatencyMillis:I

    .line 212
    .line 213
    iput v6, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mOnExecutorLatencyMillis:I

    .line 214
    .line 215
    iput v0, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mEstimatedBinderLatencyMillis:I

    .line 216
    .line 217
    iput v1, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsSucceeded:I

    .line 218
    .line 219
    iput v13, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsFailed:I

    .line 220
    .line 221
    iget-object v0, v14, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 222
    .line 223
    iget-boolean v0, v0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIsVMEnabled:Z

    .line 224
    .line 225
    invoke-virtual {v5, v0}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLaunchVMEnabled(Z)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 226
    .line 227
    .line 228
    move-result-object v0

    .line 229
    check-cast v0, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 230
    .line 231
    invoke-static {v0, v0}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticOutline0;->m(Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Lcom/android/server/appsearch/external/localstorage/stats/CallStats;

    .line 232
    .line 233
    .line 234
    move-result-object v0

    .line 235
    check-cast v4, Lcom/android/server/appsearch/stats/PlatformLogger;

    .line 236
    .line 237
    invoke-virtual {v4, v0}, Lcom/android/server/appsearch/stats/PlatformLogger;->logStats(Lcom/android/server/appsearch/external/localstorage/stats/CallStats;)V

    .line 238
    .line 239
    .line 240
    return-void

    .line 241
    :catchall_f0
    move-exception v0

    .line 242
    move v6, v1

    .line 243
    :goto_f2
    move v3, v13

    .line 244
    :goto_f3
    move-object v1, v14

    .line 245
    goto/16 :goto_18a

    .line 246
    .line 247
    :catch_f6
    move-exception v0

    .line 248
    move v6, v1

    .line 249
    :goto_f8
    move-object v1, v14

    .line 250
    goto :goto_130

    .line 251
    :catchall_fa
    move-exception v0

    .line 252
    move-object v2, v1

    .line 253
    move-object v5, v6

    .line 254
    :goto_fd
    move-object v1, v0

    .line 255
    move v6, v13

    .line 256
    goto :goto_106

    .line 257
    :catchall_100
    move-exception v0

    .line 258
    move-object/from16 v2, p3

    .line 259
    .line 260
    move-object/from16 v5, p4

    .line 261
    .line 262
    goto :goto_fd

    .line 263
    :goto_106
    :try_start_106
    invoke-virtual {v15}, Ljava/io/DataOutputStream;->close()V
    :try_end_109
    .catchall {:try_start_106 .. :try_end_109} :catchall_10a

    .line 264
    .line 265
    .line 266
    goto :goto_10e

    .line 267
    :catchall_10a
    move-exception v0

    .line 268
    :try_start_10b
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 269
    .line 270
    .line 271
    :goto_10e
    throw v1
    :try_end_10f
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_10b .. :try_end_10f} :catch_111
    .catch Ljava/io/IOException; {:try_start_10b .. :try_end_10f} :catch_111
    .catch Ljava/lang/RuntimeException; {:try_start_10b .. :try_end_10f} :catch_111
    .catch Ljava/lang/InterruptedException; {:try_start_10b .. :try_end_10f} :catch_111
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_10b .. :try_end_10f} :catch_111
    .catchall {:try_start_10b .. :try_end_10f} :catchall_10f

    .line 272
    :catchall_10f
    move-exception v0

    .line 273
    goto :goto_f2

    .line 274
    :catch_111
    move-exception v0

    .line 275
    goto :goto_f8

    .line 276
    :catchall_113
    move-exception v0

    .line 277
    move-object/from16 v2, p3

    .line 278
    .line 279
    move-object/from16 v5, p4

    .line 280
    .line 281
    move v3, v13

    .line 282
    move v6, v3

    .line 283
    goto :goto_f3

    .line 284
    :catch_11b
    move-exception v0

    .line 285
    move-object/from16 v2, p3

    .line 286
    .line 287
    move-object/from16 v5, p4

    .line 288
    .line 289
    move v6, v13

    .line 290
    goto :goto_f8

    .line 291
    :catchall_122
    move-exception v0

    .line 292
    move-object/from16 v2, p3

    .line 293
    .line 294
    move-object/from16 v5, p4

    .line 295
    .line 296
    move v3, v13

    .line 297
    move v6, v3

    .line 298
    goto :goto_18a

    .line 299
    :catch_12a
    move-exception v0

    .line 300
    move-object/from16 v2, p3

    .line 301
    .line 302
    move-object/from16 v5, p4

    .line 303
    .line 304
    move v6, v13

    .line 305
    :goto_130
    :try_start_130
    invoke-static {v0}, Landroid/app/appsearch/AppSearchResult;->throwableToFailedResult(Ljava/lang/Throwable;)Landroid/app/appsearch/AppSearchResult;

    .line 306
    .line 307
    .line 308
    move-result-object v0

    .line 309
    invoke-virtual {v0}, Landroid/app/appsearch/AppSearchResult;->getResultCode()I

    .line 310
    .line 311
    .line 312
    move-result v13

    .line 313
    invoke-static {v0}, Landroid/app/appsearch/aidl/AppSearchResultParcel;->fromFailedResult(Landroid/app/appsearch/AppSearchResult;)Landroid/app/appsearch/aidl/AppSearchResultParcel;

    .line 314
    .line 315
    .line 316
    move-result-object v0

    .line 317
    invoke-static {v7, v0}, Lcom/android/server/appsearch/util/ServiceImplHelper;->invokeCallbackOnResult(Landroid/app/appsearch/aidl/IAppSearchResultCallback;Landroid/app/appsearch/aidl/AppSearchResultParcel;)V
    :try_end_13f
    .catchall {:try_start_130 .. :try_end_13f} :catchall_188

    .line 318
    .line 319
    .line 320
    if-eqz v1, :cond_187

    .line 321
    .line 322
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/WriteSearchResultsToFileAidlRequest;->getBinderCallStartTimeMillis()J

    .line 323
    .line 324
    .line 325
    move-result-wide v14

    .line 326
    sub-long v14, p6, v14

    .line 327
    .line 328
    long-to-int v0, v14

    .line 329
    mul-int/lit8 v0, v0, 0x2

    .line 330
    .line 331
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 332
    .line 333
    .line 334
    move-result-wide v14

    .line 335
    sub-long v3, v14, v10

    .line 336
    .line 337
    long-to-int v3, v3

    .line 338
    sub-long v14, v14, p6

    .line 339
    .line 340
    long-to-int v4, v14

    .line 341
    iget-object v7, v1, Lcom/android/server/appsearch/AppSearchUserInstance;->mLogger:Lcom/android/server/appsearch/InternalAppSearchLogger;

    .line 342
    .line 343
    iput-object v2, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mPackageName:Ljava/lang/String;

    .line 344
    .line 345
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/WriteSearchResultsToFileAidlRequest;->getDatabaseName()Ljava/lang/String;

    .line 346
    .line 347
    .line 348
    move-result-object v2

    .line 349
    iput-object v2, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mDatabase:Ljava/lang/String;

    .line 350
    .line 351
    iput v13, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mStatusCode:I

    .line 352
    .line 353
    iput v4, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mTotalLatencyMillis:I

    .line 354
    .line 355
    iput-wide v8, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallReceivedTimestampMillis:J

    .line 356
    .line 357
    iput v12, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallType:I

    .line 358
    .line 359
    sub-long v10, v10, p10

    .line 360
    .line 361
    long-to-int v2, v10

    .line 362
    iput v2, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mExecutorAcquisitionLatencyMillis:I

    .line 363
    .line 364
    iput v3, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mOnExecutorLatencyMillis:I

    .line 365
    .line 366
    iput v0, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mEstimatedBinderLatencyMillis:I

    .line 367
    .line 368
    iput v6, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsSucceeded:I

    .line 369
    .line 370
    const/4 v3, 0x1

    .line 371
    iput v3, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsFailed:I

    .line 372
    .line 373
    iget-object v0, v1, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 374
    .line 375
    iget-boolean v0, v0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIsVMEnabled:Z

    .line 376
    .line 377
    invoke-virtual {v5, v0}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLaunchVMEnabled(Z)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 378
    .line 379
    .line 380
    move-result-object v0

    .line 381
    check-cast v0, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 382
    .line 383
    invoke-static {v0, v0}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticOutline0;->m(Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Lcom/android/server/appsearch/external/localstorage/stats/CallStats;

    .line 384
    .line 385
    .line 386
    move-result-object v0

    .line 387
    check-cast v7, Lcom/android/server/appsearch/stats/PlatformLogger;

    .line 388
    .line 389
    invoke-virtual {v7, v0}, Lcom/android/server/appsearch/stats/PlatformLogger;->logStats(Lcom/android/server/appsearch/external/localstorage/stats/CallStats;)V

    .line 390
    .line 391
    .line 392
    :cond_187
    return-void

    .line 393
    :catchall_188
    move-exception v0

    .line 394
    const/4 v3, 0x1

    .line 395
    :goto_18a
    if-eqz v1, :cond_1d7

    .line 396
    .line 397
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/WriteSearchResultsToFileAidlRequest;->getBinderCallStartTimeMillis()J

    .line 398
    .line 399
    .line 400
    move-result-wide v14

    .line 401
    sub-long v14, p6, v14

    .line 402
    .line 403
    long-to-int v4, v14

    .line 404
    mul-int/lit8 v4, v4, 0x2

    .line 405
    .line 406
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 407
    .line 408
    .line 409
    move-result-wide v14

    .line 410
    move/from16 p0, v13

    .line 411
    .line 412
    sub-long v12, v14, v10

    .line 413
    .line 414
    long-to-int v12, v12

    .line 415
    sub-long v14, v14, p6

    .line 416
    .line 417
    long-to-int v13, v14

    .line 418
    iget-object v14, v1, Lcom/android/server/appsearch/AppSearchUserInstance;->mLogger:Lcom/android/server/appsearch/InternalAppSearchLogger;

    .line 419
    .line 420
    iput-object v2, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mPackageName:Ljava/lang/String;

    .line 421
    .line 422
    invoke-virtual/range {p2 .. p2}, Landroid/app/appsearch/aidl/WriteSearchResultsToFileAidlRequest;->getDatabaseName()Ljava/lang/String;

    .line 423
    .line 424
    .line 425
    move-result-object v2

    .line 426
    iput-object v2, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mDatabase:Ljava/lang/String;

    .line 427
    .line 428
    move/from16 v2, p0

    .line 429
    .line 430
    iput v2, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mStatusCode:I

    .line 431
    .line 432
    iput v13, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mTotalLatencyMillis:I

    .line 433
    .line 434
    iput-wide v8, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallReceivedTimestampMillis:J

    .line 435
    .line 436
    const/16 v7, 0x16

    .line 437
    .line 438
    iput v7, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallType:I

    .line 439
    .line 440
    sub-long v10, v10, p10

    .line 441
    .line 442
    long-to-int v2, v10

    .line 443
    iput v2, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mExecutorAcquisitionLatencyMillis:I

    .line 444
    .line 445
    iput v12, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mOnExecutorLatencyMillis:I

    .line 446
    .line 447
    iput v4, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mEstimatedBinderLatencyMillis:I

    .line 448
    .line 449
    iput v6, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsSucceeded:I

    .line 450
    .line 451
    iput v3, v5, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsFailed:I

    .line 452
    .line 453
    iget-object v1, v1, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 454
    .line 455
    iget-boolean v1, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIsVMEnabled:Z

    .line 456
    .line 457
    invoke-virtual {v5, v1}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLaunchVMEnabled(Z)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 458
    .line 459
    .line 460
    move-result-object v1

    .line 461
    check-cast v1, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 462
    .line 463
    invoke-static {v1, v1}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticOutline0;->m(Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Lcom/android/server/appsearch/external/localstorage/stats/CallStats;

    .line 464
    .line 465
    .line 466
    move-result-object v1

    .line 467
    check-cast v14, Lcom/android/server/appsearch/stats/PlatformLogger;

    .line 468
    .line 469
    invoke-virtual {v14, v1}, Lcom/android/server/appsearch/stats/PlatformLogger;->logStats(Lcom/android/server/appsearch/external/localstorage/stats/CallStats;)V

    .line 470
    .line 471
    .line 472
    :cond_1d7
    throw v0
.end method

.method public final openBlobForRead(Landroid/app/appsearch/aidl/OpenBlobForReadAidlRequest;Landroid/app/appsearch/aidl/IAppSearchResultCallback;)V
    .registers 22

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v3, p2

    .line 4
    .line 5
    invoke-static/range {p1 .. p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 6
    .line 7
    .line 8
    invoke-static {v3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 9
    .line 10
    .line 11
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 12
    .line 13
    .line 14
    move-result-wide v12

    .line 15
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 16
    .line 17
    .line 18
    move-result-wide v7

    .line 19
    iget-object v1, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 20
    .line 21
    invoke-static {v1}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmServiceImplHelper(Lcom/android/server/appsearch/AppSearchManagerService;)Lcom/android/server/appsearch/util/ServiceImplHelper;

    .line 22
    .line 23
    .line 24
    move-result-object v1

    .line 25
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/OpenBlobForReadAidlRequest;->getCallerAttributionSource()Landroid/app/appsearch/aidl/AppSearchAttributionSource;

    .line 26
    .line 27
    .line 28
    move-result-object v2

    .line 29
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/OpenBlobForReadAidlRequest;->getUserHandle()Landroid/os/UserHandle;

    .line 30
    .line 31
    .line 32
    move-result-object v4

    .line 33
    invoke-virtual {v1, v2, v4, v3}, Lcom/android/server/appsearch/util/ServiceImplHelper;->verifyIncomingCallWithCallback(Landroid/app/appsearch/aidl/AppSearchAttributionSource;Landroid/os/UserHandle;Landroid/app/appsearch/aidl/IAppSearchResultCallback;)Landroid/os/UserHandle;

    .line 34
    .line 35
    .line 36
    move-result-object v2

    .line 37
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/OpenBlobForReadAidlRequest;->getCallerAttributionSource()Landroid/app/appsearch/aidl/AppSearchAttributionSource;

    .line 38
    .line 39
    .line 40
    move-result-object v1

    .line 41
    invoke-virtual {v1}, Landroid/app/appsearch/aidl/AppSearchAttributionSource;->getPackageName()Ljava/lang/String;

    .line 42
    .line 43
    .line 44
    move-result-object v1

    .line 45
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/OpenBlobForReadAidlRequest;->getCallingDatabaseName()Ljava/lang/String;

    .line 46
    .line 47
    .line 48
    move-result-object v3

    .line 49
    if-nez v3, :cond_35

    .line 50
    .line 51
    const/4 v4, 0x1

    .line 52
    :goto_33
    move v14, v4

    .line 53
    goto :goto_37

    .line 54
    :cond_35
    const/4 v4, 0x0

    .line 55
    goto :goto_33

    .line 56
    :goto_37
    if-eqz v14, :cond_3c

    .line 57
    .line 58
    const/16 v4, 0x23

    .line 59
    .line 60
    goto :goto_3e

    .line 61
    :cond_3c
    const/16 v4, 0x22

    .line 62
    .line 63
    :goto_3e
    if-nez v2, :cond_42

    .line 64
    .line 65
    goto/16 :goto_c3

    .line 66
    .line 67
    :cond_42
    move-object v6, v2

    .line 68
    move-object v2, v1

    .line 69
    iget-object v1, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 70
    .line 71
    move-wide v9, v7

    .line 72
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/OpenBlobForReadAidlRequest;->getBinderCallStartTimeMillis()J

    .line 73
    .line 74
    .line 75
    move-result-wide v7

    .line 76
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/OpenBlobForReadAidlRequest;->getBlobHandles()Ljava/util/List;

    .line 77
    .line 78
    .line 79
    move-result-object v5

    .line 80
    invoke-interface {v5}, Ljava/util/List;->size()I

    .line 81
    .line 82
    .line 83
    move-result v11

    .line 84
    move-object/from16 v5, p2

    .line 85
    .line 86
    invoke-static/range {v1 .. v11}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$mcheckCallDenied(Lcom/android/server/appsearch/AppSearchManagerService;Ljava/lang/String;Ljava/lang/String;ILandroid/app/appsearch/aidl/IAppSearchResultCallback;Landroid/os/UserHandle;JJI)Z

    .line 87
    .line 88
    .line 89
    move-result v1

    .line 90
    move/from16 v17, v4

    .line 91
    .line 92
    move-object v4, v3

    .line 93
    move-object v3, v5

    .line 94
    move/from16 v5, v17

    .line 95
    .line 96
    if-eqz v1, :cond_62

    .line 97
    .line 98
    goto :goto_c3

    .line 99
    :cond_62
    new-instance v1, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 100
    .line 101
    invoke-direct {v1}, Landroid/app/appsearch/stats/BaseStats$Builder;-><init>()V

    .line 102
    .line 103
    .line 104
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 105
    .line 106
    .line 107
    move-result-wide v7

    .line 108
    iget-object v11, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 109
    .line 110
    invoke-static {v11}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmExecutorManager(Lcom/android/server/appsearch/AppSearchManagerService;)Lcom/android/server/appsearch/util/ExecutorManager;

    .line 111
    .line 112
    .line 113
    move-result-object v11

    .line 114
    new-instance v15, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda1;

    .line 115
    .line 116
    invoke-direct {v15}, Ljava/lang/Object;-><init>()V

    .line 117
    .line 118
    .line 119
    iput-object v0, v15, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/appsearch/AppSearchManagerService$Stub;

    .line 120
    .line 121
    iput-object v6, v15, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda1;->f$1:Landroid/os/UserHandle;

    .line 122
    .line 123
    move-object/from16 v16, v11

    .line 124
    .line 125
    move-object/from16 v11, p1

    .line 126
    .line 127
    iput-object v11, v15, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda1;->f$2:Landroid/app/appsearch/aidl/OpenBlobForReadAidlRequest;

    .line 128
    .line 129
    iput-boolean v14, v15, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda1;->f$3:Z

    .line 130
    .line 131
    iput-object v2, v15, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda1;->f$4:Ljava/lang/String;

    .line 132
    .line 133
    iput-object v1, v15, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda1;->f$5:Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 134
    .line 135
    iput-object v4, v15, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda1;->f$6:Ljava/lang/String;

    .line 136
    .line 137
    iput-object v3, v15, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda1;->f$7:Landroid/app/appsearch/aidl/IAppSearchResultCallback;

    .line 138
    .line 139
    iput-wide v9, v15, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda1;->f$8:J

    .line 140
    .line 141
    iput v5, v15, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda1;->f$9:I

    .line 142
    .line 143
    iput-wide v12, v15, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda1;->f$10:J

    .line 144
    .line 145
    iput-wide v7, v15, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda1;->f$11:J

    .line 146
    .line 147
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 148
    .line 149
    .line 150
    move-object v4, v2

    .line 151
    move-object v2, v6

    .line 152
    move-object v6, v15

    .line 153
    move-object/from16 v1, v16

    .line 154
    .line 155
    invoke-virtual/range {v1 .. v6}, Lcom/android/server/appsearch/util/ExecutorManager;->executeLambdaForUserAsync(Landroid/os/UserHandle;Landroid/app/appsearch/aidl/IAppSearchResultCallback;Ljava/lang/String;ILjava/lang/Runnable;)Z

    .line 156
    .line 157
    .line 158
    move-result v1

    .line 159
    move-object v6, v2

    .line 160
    move-object v2, v4

    .line 161
    if-nez v1, :cond_c3

    .line 162
    .line 163
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 164
    .line 165
    .line 166
    move-result-wide v3

    .line 167
    sub-long/2addr v3, v7

    .line 168
    long-to-int v1, v3

    .line 169
    iget-object v0, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 170
    .line 171
    move v3, v5

    .line 172
    move-object v4, v6

    .line 173
    invoke-virtual {v11}, Landroid/app/appsearch/aidl/OpenBlobForReadAidlRequest;->getBinderCallStartTimeMillis()J

    .line 174
    .line 175
    .line 176
    move-result-wide v5

    .line 177
    invoke-virtual {v11}, Landroid/app/appsearch/aidl/OpenBlobForReadAidlRequest;->getBlobHandles()Ljava/util/List;

    .line 178
    .line 179
    .line 180
    move-result-object v7

    .line 181
    invoke-interface {v7}, Ljava/util/List;->size()I

    .line 182
    .line 183
    .line 184
    move-result v7

    .line 185
    move-wide/from16 v17, v9

    .line 186
    .line 187
    move v10, v7

    .line 188
    move-wide/from16 v7, v17

    .line 189
    .line 190
    move v9, v1

    .line 191
    move-object v1, v2

    .line 192
    const/4 v2, 0x0

    .line 193
    invoke-static/range {v0 .. v10}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$mlogRateLimitedOrCallDeniedCallStats(Lcom/android/server/appsearch/AppSearchManagerService;Ljava/lang/String;Ljava/lang/String;ILandroid/os/UserHandle;JJII)V

    .line 194
    .line 195
    .line 196
    :cond_c3
    :goto_c3
    return-void
.end method

.method public final openBlobForWrite(Landroid/app/appsearch/aidl/OpenBlobForWriteAidlRequest;Landroid/app/appsearch/aidl/IAppSearchResultCallback;)V
    .registers 17

    .line 1
    move-object/from16 v2, p2

    .line 2
    .line 3
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 7
    .line 8
    .line 9
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 10
    .line 11
    .line 12
    move-result-wide v11

    .line 13
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 14
    .line 15
    .line 16
    move-result-wide v7

    .line 17
    iget-object v0, p0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 18
    .line 19
    invoke-static {v0}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmServiceImplHelper(Lcom/android/server/appsearch/AppSearchManagerService;)Lcom/android/server/appsearch/util/ServiceImplHelper;

    .line 20
    .line 21
    .line 22
    move-result-object v0

    .line 23
    invoke-virtual {p1}, Landroid/app/appsearch/aidl/OpenBlobForWriteAidlRequest;->getCallerAttributionSource()Landroid/app/appsearch/aidl/AppSearchAttributionSource;

    .line 24
    .line 25
    .line 26
    move-result-object v1

    .line 27
    invoke-virtual {p1}, Landroid/app/appsearch/aidl/OpenBlobForWriteAidlRequest;->getUserHandle()Landroid/os/UserHandle;

    .line 28
    .line 29
    .line 30
    move-result-object v3

    .line 31
    invoke-virtual {v0, v1, v3, v2}, Lcom/android/server/appsearch/util/ServiceImplHelper;->verifyIncomingCallWithCallback(Landroid/app/appsearch/aidl/AppSearchAttributionSource;Landroid/os/UserHandle;Landroid/app/appsearch/aidl/IAppSearchResultCallback;)Landroid/os/UserHandle;

    .line 32
    .line 33
    .line 34
    move-result-object v1

    .line 35
    invoke-virtual {p1}, Landroid/app/appsearch/aidl/OpenBlobForWriteAidlRequest;->getCallerAttributionSource()Landroid/app/appsearch/aidl/AppSearchAttributionSource;

    .line 36
    .line 37
    .line 38
    move-result-object v0

    .line 39
    invoke-virtual {v0}, Landroid/app/appsearch/aidl/AppSearchAttributionSource;->getPackageName()Ljava/lang/String;

    .line 40
    .line 41
    .line 42
    move-result-object v3

    .line 43
    invoke-virtual {p1}, Landroid/app/appsearch/aidl/OpenBlobForWriteAidlRequest;->getCallingDatabaseName()Ljava/lang/String;

    .line 44
    .line 45
    .line 46
    move-result-object v2

    .line 47
    if-nez v1, :cond_32

    .line 48
    .line 49
    goto/16 :goto_a9

    .line 50
    .line 51
    :cond_32
    iget-object v0, p0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 52
    .line 53
    move-wide v8, v7

    .line 54
    invoke-virtual {p1}, Landroid/app/appsearch/aidl/OpenBlobForWriteAidlRequest;->getBinderCallStartTimeMillis()J

    .line 55
    .line 56
    .line 57
    move-result-wide v6

    .line 58
    invoke-virtual {p1}, Landroid/app/appsearch/aidl/OpenBlobForWriteAidlRequest;->getBlobHandles()Ljava/util/List;

    .line 59
    .line 60
    .line 61
    move-result-object v4

    .line 62
    invoke-interface {v4}, Ljava/util/List;->size()I

    .line 63
    .line 64
    .line 65
    move-result v10

    .line 66
    move-object v4, v1

    .line 67
    move-object v1, v3

    .line 68
    const/16 v3, 0x20

    .line 69
    .line 70
    move-object v5, v4

    .line 71
    move-object/from16 v4, p2

    .line 72
    .line 73
    invoke-static/range {v0 .. v10}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$mcheckCallDenied(Lcom/android/server/appsearch/AppSearchManagerService;Ljava/lang/String;Ljava/lang/String;ILandroid/app/appsearch/aidl/IAppSearchResultCallback;Landroid/os/UserHandle;JJI)Z

    .line 74
    .line 75
    .line 76
    move-result v0

    .line 77
    move-object v3, v2

    .line 78
    move-object v2, v4

    .line 79
    move-object v4, v5

    .line 80
    if-eqz v0, :cond_52

    .line 81
    .line 82
    goto :goto_a9

    .line 83
    :cond_52
    new-instance v0, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 84
    .line 85
    invoke-direct {v0}, Landroid/app/appsearch/stats/BaseStats$Builder;-><init>()V

    .line 86
    .line 87
    .line 88
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 89
    .line 90
    .line 91
    move-result-wide v6

    .line 92
    iget-object v5, p0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 93
    .line 94
    invoke-static {v5}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmExecutorManager(Lcom/android/server/appsearch/AppSearchManagerService;)Lcom/android/server/appsearch/util/ExecutorManager;

    .line 95
    .line 96
    .line 97
    move-result-object v5

    .line 98
    move-object v10, v5

    .line 99
    new-instance v5, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda3;

    .line 100
    .line 101
    const/4 v13, 0x0

    .line 102
    invoke-direct {v5, v13}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda3;-><init>(I)V

    .line 103
    .line 104
    .line 105
    iput-object p0, v5, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda3;->f$0:Lcom/android/server/appsearch/AppSearchManagerService$Stub;

    .line 106
    .line 107
    iput-object v4, v5, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda3;->f$1:Landroid/os/UserHandle;

    .line 108
    .line 109
    iput-object p1, v5, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda3;->f$2:Ljava/lang/Object;

    .line 110
    .line 111
    iput-object v1, v5, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda3;->f$3:Ljava/lang/String;

    .line 112
    .line 113
    iput-object v3, v5, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda3;->f$4:Ljava/lang/String;

    .line 114
    .line 115
    iput-object v0, v5, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda3;->f$5:Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 116
    .line 117
    iput-object v2, v5, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda3;->f$6:Landroid/app/appsearch/aidl/IAppSearchResultCallback;

    .line 118
    .line 119
    iput-wide v8, v5, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda3;->f$7:J

    .line 120
    .line 121
    iput-wide v11, v5, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda3;->f$8:J

    .line 122
    .line 123
    iput-wide v6, v5, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda3;->f$9:J

    .line 124
    .line 125
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 126
    .line 127
    .line 128
    move-object v3, v1

    .line 129
    move-object v1, v4

    .line 130
    const/16 v4, 0x20

    .line 131
    .line 132
    move-object v0, v10

    .line 133
    invoke-virtual/range {v0 .. v5}, Lcom/android/server/appsearch/util/ExecutorManager;->executeLambdaForUserAsync(Landroid/os/UserHandle;Landroid/app/appsearch/aidl/IAppSearchResultCallback;Ljava/lang/String;ILjava/lang/Runnable;)Z

    .line 134
    .line 135
    .line 136
    move-result v0

    .line 137
    move-object v4, v1

    .line 138
    move-object v1, v3

    .line 139
    if-nez v0, :cond_a9

    .line 140
    .line 141
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 142
    .line 143
    .line 144
    move-result-wide v2

    .line 145
    sub-long/2addr v2, v6

    .line 146
    long-to-int v0, v2

    .line 147
    iget-object p0, p0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 148
    .line 149
    invoke-virtual {p1}, Landroid/app/appsearch/aidl/OpenBlobForWriteAidlRequest;->getBinderCallStartTimeMillis()J

    .line 150
    .line 151
    .line 152
    move-result-wide v5

    .line 153
    invoke-virtual {p1}, Landroid/app/appsearch/aidl/OpenBlobForWriteAidlRequest;->getBlobHandles()Ljava/util/List;

    .line 154
    .line 155
    .line 156
    move-result-object v2

    .line 157
    invoke-interface {v2}, Ljava/util/List;->size()I

    .line 158
    .line 159
    .line 160
    move-result v10

    .line 161
    const/4 v2, 0x0

    .line 162
    const/16 v3, 0x20

    .line 163
    .line 164
    move-wide v7, v8

    .line 165
    move v9, v0

    .line 166
    move-object v0, p0

    .line 167
    invoke-static/range {v0 .. v10}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$mlogRateLimitedOrCallDeniedCallStats(Lcom/android/server/appsearch/AppSearchManagerService;Ljava/lang/String;Ljava/lang/String;ILandroid/os/UserHandle;JJII)V

    .line 168
    .line 169
    .line 170
    :cond_a9
    :goto_a9
    return-void
.end method

.method public final persistToDisk(Landroid/app/appsearch/aidl/PersistToDiskAidlRequest;)V
    .registers 23

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    const-string v1, "AppSearchManagerService"

    .line 4
    .line 5
    invoke-static/range {p1 .. p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 6
    .line 7
    .line 8
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 9
    .line 10
    .line 11
    move-result-wide v2

    .line 12
    new-instance v4, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 13
    .line 14
    invoke-direct {v4}, Landroid/app/appsearch/stats/BaseStats$Builder;-><init>()V

    .line 15
    .line 16
    .line 17
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 18
    .line 19
    .line 20
    move-result-wide v11

    .line 21
    :try_start_14
    iget-object v5, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 22
    .line 23
    invoke-static {v5}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmServiceImplHelper(Lcom/android/server/appsearch/AppSearchManagerService;)Lcom/android/server/appsearch/util/ServiceImplHelper;

    .line 24
    .line 25
    .line 26
    move-result-object v5

    .line 27
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/PersistToDiskAidlRequest;->getCallerAttributionSource()Landroid/app/appsearch/aidl/AppSearchAttributionSource;

    .line 28
    .line 29
    .line 30
    move-result-object v6

    .line 31
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/PersistToDiskAidlRequest;->getUserHandle()Landroid/os/UserHandle;

    .line 32
    .line 33
    .line 34
    move-result-object v7

    .line 35
    invoke-virtual {v5, v6, v7}, Lcom/android/server/appsearch/util/ServiceImplHelper;->verifyIncomingCall(Landroid/app/appsearch/aidl/AppSearchAttributionSource;Landroid/os/UserHandle;)Landroid/os/UserHandle;

    .line 36
    .line 37
    .line 38
    move-result-object v16

    .line 39
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/PersistToDiskAidlRequest;->getCallerAttributionSource()Landroid/app/appsearch/aidl/AppSearchAttributionSource;

    .line 40
    .line 41
    .line 42
    move-result-object v5

    .line 43
    invoke-virtual {v5}, Landroid/app/appsearch/aidl/AppSearchAttributionSource;->getPackageName()Ljava/lang/String;

    .line 44
    .line 45
    .line 46
    move-result-object v14

    .line 47
    iget-object v5, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 48
    .line 49
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/PersistToDiskAidlRequest;->getBinderCallStartTimeMillis()J

    .line 50
    .line 51
    .line 52
    move-result-wide v9

    .line 53
    const/16 v7, 0xb

    .line 54
    .line 55
    move-object v6, v14

    .line 56
    move-object/from16 v8, v16

    .line 57
    .line 58
    invoke-static/range {v5 .. v12}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$mcheckCallDenied(Lcom/android/server/appsearch/AppSearchManagerService;Ljava/lang/String;ILandroid/os/UserHandle;JJ)Z

    .line 59
    .line 60
    .line 61
    move-result v5

    .line 62
    if-eqz v5, :cond_41

    .line 63
    .line 64
    goto/16 :goto_bb

    .line 65
    .line 66
    :cond_41
    iget-object v5, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 67
    .line 68
    invoke-static {v5, v8}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$misVmEnabledForUser(Lcom/android/server/appsearch/AppSearchManagerService;Landroid/os/UserHandle;)Z

    .line 69
    .line 70
    .line 71
    const-string v5, "Received persistToDisk call. Use AppSearchManagerService persistence schedule."

    .line 72
    .line 73
    invoke-static {v1, v5}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 74
    .line 75
    .line 76
    iget-object v13, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 77
    .line 78
    invoke-static {v13}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmAppSearchConfig(Lcom/android/server/appsearch/AppSearchManagerService;)Lcom/android/server/appsearch/ServiceAppSearchConfig;

    .line 79
    .line 80
    .line 81
    move-result-object v5

    .line 82
    check-cast v5, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;

    .line 83
    .line 84
    invoke-virtual {v5}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->getLightweightPersistType()Lcom/android/server/appsearch/icing/proto/PersistType$Code;

    .line 85
    .line 86
    .line 87
    move-result-object v17

    .line 88
    iget-object v5, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 89
    .line 90
    invoke-static {v5}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmAppSearchConfig(Lcom/android/server/appsearch/AppSearchManagerService;)Lcom/android/server/appsearch/ServiceAppSearchConfig;

    .line 91
    .line 92
    .line 93
    move-result-object v5

    .line 94
    check-cast v5, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;

    .line 95
    .line 96
    invoke-virtual {v5}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->getCachedPersistDelayMillis()J

    .line 97
    .line 98
    .line 99
    move-result-wide v18

    .line 100
    const/16 v20, 0x1

    .line 101
    .line 102
    const/16 v15, 0xb

    .line 103
    .line 104
    move-object/from16 v16, v8

    .line 105
    .line 106
    invoke-static/range {v13 .. v20}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$mmaybeSchedulePersistToDisk(Lcom/android/server/appsearch/AppSearchManagerService;Ljava/lang/String;ILandroid/os/UserHandle;Lcom/android/server/appsearch/icing/proto/PersistType$Code;JZ)V
    :try_end_6c
    .catch Ljava/lang/RuntimeException; {:try_start_14 .. :try_end_6c} :catch_b3

    .line 107
    .line 108
    .line 109
    :try_start_6c
    iget-object v0, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 110
    .line 111
    invoke-static {v0}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmAppSearchUserInstanceManager(Lcom/android/server/appsearch/AppSearchManagerService;)Lcom/android/server/appsearch/AppSearchUserInstanceManager;

    .line 112
    .line 113
    .line 114
    move-result-object v0

    .line 115
    invoke-virtual {v0, v8}, Lcom/android/server/appsearch/AppSearchUserInstanceManager;->getUserInstance(Landroid/os/UserHandle;)Lcom/android/server/appsearch/AppSearchUserInstance;

    .line 116
    .line 117
    .line 118
    move-result-object v0

    .line 119
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/PersistToDiskAidlRequest;->getBinderCallStartTimeMillis()J

    .line 120
    .line 121
    .line 122
    move-result-wide v5

    .line 123
    sub-long v5, v11, v5

    .line 124
    .line 125
    long-to-int v5, v5

    .line 126
    mul-int/lit8 v5, v5, 0x2

    .line 127
    .line 128
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 129
    .line 130
    .line 131
    move-result-wide v6

    .line 132
    sub-long/2addr v6, v11

    .line 133
    long-to-int v6, v6

    .line 134
    iget-object v7, v0, Lcom/android/server/appsearch/AppSearchUserInstance;->mLogger:Lcom/android/server/appsearch/InternalAppSearchLogger;

    .line 135
    .line 136
    iput-object v14, v4, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mPackageName:Ljava/lang/String;

    .line 137
    .line 138
    const/4 v8, 0x0

    .line 139
    iput v8, v4, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mStatusCode:I

    .line 140
    .line 141
    iput v6, v4, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mTotalLatencyMillis:I

    .line 142
    .line 143
    iput-wide v2, v4, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallReceivedTimestampMillis:J

    .line 144
    .line 145
    const/16 v2, 0x2e

    .line 146
    .line 147
    iput v2, v4, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallType:I

    .line 148
    .line 149
    iput v5, v4, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mEstimatedBinderLatencyMillis:I

    .line 150
    .line 151
    const/4 v2, 0x1

    .line 152
    iput v2, v4, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsSucceeded:I

    .line 153
    .line 154
    iput v8, v4, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsFailed:I

    .line 155
    .line 156
    iget-object v0, v0, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 157
    .line 158
    iget-boolean v0, v0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIsVMEnabled:Z

    .line 159
    .line 160
    invoke-virtual {v4, v0}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLaunchVMEnabled(Z)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 161
    .line 162
    .line 163
    move-result-object v0

    .line 164
    check-cast v0, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 165
    .line 166
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 167
    .line 168
    .line 169
    new-instance v2, Lcom/android/server/appsearch/external/localstorage/stats/CallStats;

    .line 170
    .line 171
    invoke-direct {v2, v0}, Lcom/android/server/appsearch/external/localstorage/stats/CallStats;-><init>(Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)V

    .line 172
    .line 173
    .line 174
    check-cast v7, Lcom/android/server/appsearch/stats/PlatformLogger;

    .line 175
    .line 176
    invoke-virtual {v7, v2}, Lcom/android/server/appsearch/stats/PlatformLogger;->logStats(Lcom/android/server/appsearch/external/localstorage/stats/CallStats;)V
    :try_end_b2
    .catch Ljava/util/concurrent/CancellationException; {:try_start_6c .. :try_end_b2} :catch_b5
    .catch Ljava/lang/InterruptedException; {:try_start_6c .. :try_end_b2} :catch_b5
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_6c .. :try_end_b2} :catch_b5
    .catch Ljava/lang/RuntimeException; {:try_start_6c .. :try_end_b2} :catch_b3

    .line 177
    .line 178
    .line 179
    return-void

    .line 180
    :catch_b3
    move-exception v0

    .line 181
    goto :goto_bc

    .line 182
    :catch_b5
    move-exception v0

    .line 183
    :try_start_b6
    const-string v2, "Unable to report CallStats for manually schedule flush"

    .line 184
    .line 185
    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_bb
    .catch Ljava/lang/RuntimeException; {:try_start_b6 .. :try_end_bb} :catch_b3

    .line 186
    .line 187
    .line 188
    :goto_bb
    return-void

    .line 189
    :goto_bc
    const-string v2, "Unable to persist the data to disk"

    .line 190
    .line 191
    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 192
    .line 193
    .line 194
    invoke-static {v0}, Landroid/app/appsearch/util/ExceptionUtil;->handleException(Ljava/lang/Exception;)V

    .line 195
    .line 196
    .line 197
    return-void
.end method

.method public final putDocuments(Landroid/app/appsearch/aidl/PutDocumentsAidlRequest;Landroid/app/appsearch/aidl/IAppSearchBatchResultCallback;)V
    .registers 19

    .line 1
    move-object/from16 v1, p0

    .line 2
    .line 3
    move-object/from16 v4, p2

    .line 4
    .line 5
    invoke-static/range {p1 .. p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 6
    .line 7
    .line 8
    invoke-static {v4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 9
    .line 10
    .line 11
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 12
    .line 13
    .line 14
    move-result-wide v13

    .line 15
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 16
    .line 17
    .line 18
    move-result-wide v7

    .line 19
    iget-object v0, v1, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 20
    .line 21
    invoke-static {v0}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmServiceImplHelper(Lcom/android/server/appsearch/AppSearchManagerService;)Lcom/android/server/appsearch/util/ServiceImplHelper;

    .line 22
    .line 23
    .line 24
    move-result-object v0

    .line 25
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/PutDocumentsAidlRequest;->getCallerAttributionSource()Landroid/app/appsearch/aidl/AppSearchAttributionSource;

    .line 26
    .line 27
    .line 28
    move-result-object v2

    .line 29
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/PutDocumentsAidlRequest;->getUserHandle()Landroid/os/UserHandle;

    .line 30
    .line 31
    .line 32
    move-result-object v3

    .line 33
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 34
    .line 35
    .line 36
    :try_start_23
    invoke-virtual {v0, v2, v3}, Lcom/android/server/appsearch/util/ServiceImplHelper;->verifyIncomingCall(Landroid/app/appsearch/aidl/AppSearchAttributionSource;Landroid/os/UserHandle;)Landroid/os/UserHandle;

    .line 37
    .line 38
    .line 39
    move-result-object v0
    :try_end_27
    .catchall {:try_start_23 .. :try_end_27} :catchall_29

    .line 40
    :goto_27
    move-object v3, v0

    .line 41
    goto :goto_2f

    .line 42
    :catchall_29
    move-exception v0

    .line 43
    invoke-static {v4, v0}, Lcom/android/server/appsearch/util/ServiceImplHelper;->invokeCallbackOnError(Landroid/app/appsearch/aidl/IAppSearchBatchResultCallback;Ljava/lang/Throwable;)V

    .line 44
    .line 45
    .line 46
    const/4 v0, 0x0

    .line 47
    goto :goto_27

    .line 48
    :goto_2f
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/PutDocumentsAidlRequest;->getCallerAttributionSource()Landroid/app/appsearch/aidl/AppSearchAttributionSource;

    .line 49
    .line 50
    .line 51
    move-result-object v0

    .line 52
    invoke-virtual {v0}, Landroid/app/appsearch/aidl/AppSearchAttributionSource;->getPackageName()Ljava/lang/String;

    .line 53
    .line 54
    .line 55
    move-result-object v5

    .line 56
    if-nez v3, :cond_3b

    .line 57
    .line 58
    goto/16 :goto_b4

    .line 59
    .line 60
    :cond_3b
    iget-object v2, v1, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 61
    .line 62
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/PutDocumentsAidlRequest;->getDatabaseName()Ljava/lang/String;

    .line 63
    .line 64
    .line 65
    move-result-object v4

    .line 66
    move-wide v10, v7

    .line 67
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/PutDocumentsAidlRequest;->getBinderCallStartTimeMillis()J

    .line 68
    .line 69
    .line 70
    move-result-wide v8

    .line 71
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/PutDocumentsAidlRequest;->getDocumentsParcel()Landroid/app/appsearch/aidl/DocumentsParcel;

    .line 72
    .line 73
    .line 74
    move-result-object v0

    .line 75
    invoke-virtual {v0}, Landroid/app/appsearch/aidl/DocumentsParcel;->getTotalDocumentCount()I

    .line 76
    .line 77
    .line 78
    move-result v12

    .line 79
    move-object v7, v3

    .line 80
    move-object v3, v5

    .line 81
    const/4 v5, 0x3

    .line 82
    move-object/from16 v6, p2

    .line 83
    .line 84
    invoke-static/range {v2 .. v12}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$mcheckCallDenied(Lcom/android/server/appsearch/AppSearchManagerService;Ljava/lang/String;Ljava/lang/String;ILandroid/app/appsearch/aidl/IAppSearchBatchResultCallback;Landroid/os/UserHandle;JJI)Z

    .line 85
    .line 86
    .line 87
    move-result v0

    .line 88
    move-object v4, v6

    .line 89
    if-eqz v0, :cond_5b

    .line 90
    .line 91
    goto :goto_b4

    .line 92
    :cond_5b
    new-instance v0, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 93
    .line 94
    invoke-direct {v0}, Landroid/app/appsearch/stats/BaseStats$Builder;-><init>()V

    .line 95
    .line 96
    .line 97
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 98
    .line 99
    .line 100
    move-result-wide v8

    .line 101
    iget-object v2, v1, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 102
    .line 103
    invoke-static {v2}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmExecutorManager(Lcom/android/server/appsearch/AppSearchManagerService;)Lcom/android/server/appsearch/util/ExecutorManager;

    .line 104
    .line 105
    .line 106
    move-result-object v2

    .line 107
    new-instance v5, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;

    .line 108
    .line 109
    const/4 v6, 0x4

    .line 110
    invoke-direct {v5, v6}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;-><init>(I)V

    .line 111
    .line 112
    .line 113
    iput-object v1, v5, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$0:Lcom/android/server/appsearch/AppSearchManagerService$Stub;

    .line 114
    .line 115
    iput-object v7, v5, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$1:Landroid/os/UserHandle;

    .line 116
    .line 117
    move-object/from16 v12, p1

    .line 118
    .line 119
    iput-object v12, v5, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$2:Ljava/lang/Object;

    .line 120
    .line 121
    iput-object v3, v5, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$3:Ljava/lang/String;

    .line 122
    .line 123
    iput-object v0, v5, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$4:Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 124
    .line 125
    iput-object v4, v5, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$5:Ljava/lang/Object;

    .line 126
    .line 127
    iput-wide v10, v5, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$6:J

    .line 128
    .line 129
    iput-wide v13, v5, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$7:J

    .line 130
    .line 131
    iput-wide v8, v5, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$8:J

    .line 132
    .line 133
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 134
    .line 135
    .line 136
    const/4 v6, 0x3

    .line 137
    move-object v15, v5

    .line 138
    move-object v5, v3

    .line 139
    move-object v3, v7

    .line 140
    move-object v7, v15

    .line 141
    invoke-virtual/range {v2 .. v7}, Lcom/android/server/appsearch/util/ExecutorManager;->executeLambdaForUserAsync(Landroid/os/UserHandle;Landroid/app/appsearch/aidl/IAppSearchBatchResultCallback;Ljava/lang/String;ILjava/lang/Runnable;)Z

    .line 142
    .line 143
    .line 144
    move-result v0

    .line 145
    move-object v7, v3

    .line 146
    move-object v3, v5

    .line 147
    if-nez v0, :cond_b4

    .line 148
    .line 149
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 150
    .line 151
    .line 152
    move-result-wide v4

    .line 153
    sub-long/2addr v4, v8

    .line 154
    long-to-int v9, v4

    .line 155
    iget-object v0, v1, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 156
    .line 157
    invoke-virtual {v12}, Landroid/app/appsearch/aidl/PutDocumentsAidlRequest;->getDatabaseName()Ljava/lang/String;

    .line 158
    .line 159
    .line 160
    move-result-object v2

    .line 161
    invoke-virtual {v12}, Landroid/app/appsearch/aidl/PutDocumentsAidlRequest;->getBinderCallStartTimeMillis()J

    .line 162
    .line 163
    .line 164
    move-result-wide v5

    .line 165
    invoke-virtual {v12}, Landroid/app/appsearch/aidl/PutDocumentsAidlRequest;->getDocumentsParcel()Landroid/app/appsearch/aidl/DocumentsParcel;

    .line 166
    .line 167
    .line 168
    move-result-object v1

    .line 169
    invoke-virtual {v1}, Landroid/app/appsearch/aidl/DocumentsParcel;->getTotalDocumentCount()I

    .line 170
    .line 171
    .line 172
    move-result v1

    .line 173
    move-object v4, v7

    .line 174
    move-wide v7, v10

    .line 175
    move v10, v1

    .line 176
    move-object v1, v3

    .line 177
    const/4 v3, 0x3

    .line 178
    invoke-static/range {v0 .. v10}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$mlogRateLimitedOrCallDeniedCallStats(Lcom/android/server/appsearch/AppSearchManagerService;Ljava/lang/String;Ljava/lang/String;ILandroid/os/UserHandle;JJII)V

    .line 179
    .line 180
    .line 181
    :cond_b4
    :goto_b4
    return-void
.end method

.method public final putDocumentsFromFile(Landroid/app/appsearch/aidl/PutDocumentsFromFileAidlRequest;Landroid/app/appsearch/aidl/IAppSearchResultCallback;)V
    .registers 19

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v3, p2

    .line 4
    .line 5
    invoke-static/range {p1 .. p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 6
    .line 7
    .line 8
    invoke-static {v3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 9
    .line 10
    .line 11
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 12
    .line 13
    .line 14
    move-result-wide v12

    .line 15
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 16
    .line 17
    .line 18
    move-result-wide v7

    .line 19
    iget-object v1, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 20
    .line 21
    invoke-static {v1}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmServiceImplHelper(Lcom/android/server/appsearch/AppSearchManagerService;)Lcom/android/server/appsearch/util/ServiceImplHelper;

    .line 22
    .line 23
    .line 24
    move-result-object v1

    .line 25
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/PutDocumentsFromFileAidlRequest;->getCallerAttributionSource()Landroid/app/appsearch/aidl/AppSearchAttributionSource;

    .line 26
    .line 27
    .line 28
    move-result-object v2

    .line 29
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/PutDocumentsFromFileAidlRequest;->getUserHandle()Landroid/os/UserHandle;

    .line 30
    .line 31
    .line 32
    move-result-object v4

    .line 33
    invoke-virtual {v1, v2, v4, v3}, Lcom/android/server/appsearch/util/ServiceImplHelper;->verifyIncomingCallWithCallback(Landroid/app/appsearch/aidl/AppSearchAttributionSource;Landroid/os/UserHandle;Landroid/app/appsearch/aidl/IAppSearchResultCallback;)Landroid/os/UserHandle;

    .line 34
    .line 35
    .line 36
    move-result-object v2

    .line 37
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/PutDocumentsFromFileAidlRequest;->getCallerAttributionSource()Landroid/app/appsearch/aidl/AppSearchAttributionSource;

    .line 38
    .line 39
    .line 40
    move-result-object v1

    .line 41
    invoke-virtual {v1}, Landroid/app/appsearch/aidl/AppSearchAttributionSource;->getPackageName()Ljava/lang/String;

    .line 42
    .line 43
    .line 44
    move-result-object v1

    .line 45
    if-nez v2, :cond_30

    .line 46
    .line 47
    goto/16 :goto_a4

    .line 48
    .line 49
    :cond_30
    move-object v4, v1

    .line 50
    iget-object v1, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 51
    .line 52
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/PutDocumentsFromFileAidlRequest;->getDatabaseName()Ljava/lang/String;

    .line 53
    .line 54
    .line 55
    move-result-object v3

    .line 56
    move-wide v9, v7

    .line 57
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/PutDocumentsFromFileAidlRequest;->getBinderCallStartTimeMillis()J

    .line 58
    .line 59
    .line 60
    move-result-wide v7

    .line 61
    const/4 v11, 0x1

    .line 62
    move-object v6, v2

    .line 63
    move-object v2, v4

    .line 64
    const/16 v4, 0x17

    .line 65
    .line 66
    move-object/from16 v5, p2

    .line 67
    .line 68
    invoke-static/range {v1 .. v11}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$mcheckCallDenied(Lcom/android/server/appsearch/AppSearchManagerService;Ljava/lang/String;Ljava/lang/String;ILandroid/app/appsearch/aidl/IAppSearchResultCallback;Landroid/os/UserHandle;JJI)Z

    .line 69
    .line 70
    .line 71
    move-result v1

    .line 72
    move-object v3, v5

    .line 73
    if-eqz v1, :cond_4b

    .line 74
    .line 75
    goto :goto_a4

    .line 76
    :cond_4b
    new-instance v1, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 77
    .line 78
    invoke-direct {v1}, Landroid/app/appsearch/stats/BaseStats$Builder;-><init>()V

    .line 79
    .line 80
    .line 81
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 82
    .line 83
    .line 84
    move-result-wide v7

    .line 85
    iget-object v4, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 86
    .line 87
    invoke-static {v4}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmExecutorManager(Lcom/android/server/appsearch/AppSearchManagerService;)Lcom/android/server/appsearch/util/ExecutorManager;

    .line 88
    .line 89
    .line 90
    move-result-object v4

    .line 91
    new-instance v5, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;

    .line 92
    .line 93
    const/4 v11, 0x6

    .line 94
    invoke-direct {v5, v11}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;-><init>(I)V

    .line 95
    .line 96
    .line 97
    iput-object v0, v5, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$0:Lcom/android/server/appsearch/AppSearchManagerService$Stub;

    .line 98
    .line 99
    move-object/from16 v11, p1

    .line 100
    .line 101
    iput-object v11, v5, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$2:Ljava/lang/Object;

    .line 102
    .line 103
    iput-object v6, v5, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$1:Landroid/os/UserHandle;

    .line 104
    .line 105
    iput-object v2, v5, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$3:Ljava/lang/String;

    .line 106
    .line 107
    iput-object v1, v5, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$4:Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 108
    .line 109
    iput-object v3, v5, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$5:Ljava/lang/Object;

    .line 110
    .line 111
    iput-wide v9, v5, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$6:J

    .line 112
    .line 113
    iput-wide v12, v5, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$7:J

    .line 114
    .line 115
    iput-wide v7, v5, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$8:J

    .line 116
    .line 117
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 118
    .line 119
    .line 120
    move-object v1, v2

    .line 121
    move-object v2, v6

    .line 122
    move-object v6, v5

    .line 123
    const/16 v5, 0x17

    .line 124
    .line 125
    move-object v14, v4

    .line 126
    move-object v4, v1

    .line 127
    move-object v1, v14

    .line 128
    invoke-virtual/range {v1 .. v6}, Lcom/android/server/appsearch/util/ExecutorManager;->executeLambdaForUserAsync(Landroid/os/UserHandle;Landroid/app/appsearch/aidl/IAppSearchResultCallback;Ljava/lang/String;ILjava/lang/Runnable;)Z

    .line 129
    .line 130
    .line 131
    move-result v1

    .line 132
    move-object v6, v2

    .line 133
    move-object v2, v4

    .line 134
    if-nez v1, :cond_a4

    .line 135
    .line 136
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 137
    .line 138
    .line 139
    move-result-wide v3

    .line 140
    sub-long/2addr v3, v7

    .line 141
    long-to-int v1, v3

    .line 142
    iget-object v0, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 143
    .line 144
    move-object v4, v2

    .line 145
    invoke-virtual {v11}, Landroid/app/appsearch/aidl/PutDocumentsFromFileAidlRequest;->getDatabaseName()Ljava/lang/String;

    .line 146
    .line 147
    .line 148
    move-result-object v2

    .line 149
    invoke-virtual {v11}, Landroid/app/appsearch/aidl/PutDocumentsFromFileAidlRequest;->getBinderCallStartTimeMillis()J

    .line 150
    .line 151
    .line 152
    move-result-wide v7

    .line 153
    move-wide v14, v9

    .line 154
    move v9, v1

    .line 155
    move-object v1, v4

    .line 156
    move-object v4, v6

    .line 157
    move-wide v5, v7

    .line 158
    move-wide v7, v14

    .line 159
    const/4 v10, 0x1

    .line 160
    const/16 v3, 0x17

    .line 161
    .line 162
    invoke-static/range {v0 .. v10}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$mlogRateLimitedOrCallDeniedCallStats(Lcom/android/server/appsearch/AppSearchManagerService;Ljava/lang/String;Ljava/lang/String;ILandroid/os/UserHandle;JJII)V

    .line 163
    .line 164
    .line 165
    :cond_a4
    :goto_a4
    return-void
.end method

.method public final registerObserverCallback(Landroid/app/appsearch/aidl/RegisterObserverCallbackAidlRequest;Landroid/app/appsearch/aidl/IAppSearchObserverProxy;)Landroid/app/appsearch/aidl/AppSearchResultParcel;
    .registers 26

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p2

    .line 4
    .line 5
    invoke-static/range {p1 .. p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 6
    .line 7
    .line 8
    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 9
    .line 10
    .line 11
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 12
    .line 13
    .line 14
    move-result-wide v2

    .line 15
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 16
    .line 17
    .line 18
    move-result-wide v10

    .line 19
    const/4 v14, 0x0

    .line 20
    const/4 v15, 0x0

    .line 21
    :try_start_14
    iget-object v4, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 22
    .line 23
    invoke-static {v4}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmServiceImplHelper(Lcom/android/server/appsearch/AppSearchManagerService;)Lcom/android/server/appsearch/util/ServiceImplHelper;

    .line 24
    .line 25
    .line 26
    move-result-object v4

    .line 27
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/RegisterObserverCallbackAidlRequest;->getCallerAttributionSource()Landroid/app/appsearch/aidl/AppSearchAttributionSource;

    .line 28
    .line 29
    .line 30
    move-result-object v5

    .line 31
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/RegisterObserverCallbackAidlRequest;->getUserHandle()Landroid/os/UserHandle;

    .line 32
    .line 33
    .line 34
    move-result-object v6

    .line 35
    invoke-virtual {v4, v5, v6}, Lcom/android/server/appsearch/util/ServiceImplHelper;->verifyIncomingCall(Landroid/app/appsearch/aidl/AppSearchAttributionSource;Landroid/os/UserHandle;)Landroid/os/UserHandle;

    .line 36
    .line 37
    .line 38
    move-result-object v7

    .line 39
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/RegisterObserverCallbackAidlRequest;->getCallerAttributionSource()Landroid/app/appsearch/aidl/AppSearchAttributionSource;

    .line 40
    .line 41
    .line 42
    move-result-object v4

    .line 43
    invoke-virtual {v4}, Landroid/app/appsearch/aidl/AppSearchAttributionSource;->getPackageName()Ljava/lang/String;

    .line 44
    .line 45
    .line 46
    move-result-object v5
    :try_end_2e
    .catch Landroid/os/RemoteException; {:try_start_14 .. :try_end_2e} :catch_123
    .catch Ljava/lang/RuntimeException; {:try_start_14 .. :try_end_2e} :catch_123
    .catch Ljava/lang/InterruptedException; {:try_start_14 .. :try_end_2e} :catch_123
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_14 .. :try_end_2e} :catch_123
    .catchall {:try_start_14 .. :try_end_2e} :catchall_11c

    .line 47
    :try_start_2e
    iget-object v4, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 48
    .line 49
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/RegisterObserverCallbackAidlRequest;->getBinderCallStartTimeMillis()J

    .line 50
    .line 51
    .line 52
    move-result-wide v8

    .line 53
    const/16 v6, 0x1c

    .line 54
    .line 55
    invoke-static/range {v4 .. v11}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$mcheckCallDenied(Lcom/android/server/appsearch/AppSearchManagerService;Ljava/lang/String;ILandroid/os/UserHandle;JJ)Z

    .line 56
    .line 57
    .line 58
    move-result v4

    .line 59
    if-eqz v4, :cond_54

    .line 60
    .line 61
    const/16 v0, 0x9

    .line 62
    .line 63
    invoke-static {v0, v15}, Landroid/app/appsearch/AppSearchResult;->newFailedResult(ILjava/lang/String;)Landroid/app/appsearch/AppSearchResult;

    .line 64
    .line 65
    .line 66
    move-result-object v0

    .line 67
    invoke-static {v0}, Landroid/app/appsearch/aidl/AppSearchResultParcel;->fromFailedResult(Landroid/app/appsearch/AppSearchResult;)Landroid/app/appsearch/aidl/AppSearchResultParcel;

    .line 68
    .line 69
    .line 70
    move-result-object v0

    .line 71
    return-object v0

    .line 72
    :catchall_47
    move-exception v0

    .line 73
    move-object/from16 v13, p1

    .line 74
    .line 75
    move v1, v14

    .line 76
    :goto_4b
    move v4, v1

    .line 77
    goto/16 :goto_17a

    .line 78
    .line 79
    :catch_4e
    move-exception v0

    .line 80
    move-object/from16 v13, p1

    .line 81
    .line 82
    move v4, v14

    .line 83
    goto/16 :goto_128

    .line 84
    .line 85
    :cond_54
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    .line 86
    .line 87
    .line 88
    move-result-wide v8
    :try_end_58
    .catch Landroid/os/RemoteException; {:try_start_2e .. :try_end_58} :catch_4e
    .catch Ljava/lang/RuntimeException; {:try_start_2e .. :try_end_58} :catch_4e
    .catch Ljava/lang/InterruptedException; {:try_start_2e .. :try_end_58} :catch_4e
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_2e .. :try_end_58} :catch_4e
    .catchall {:try_start_2e .. :try_end_58} :catchall_47

    .line 89
    :try_start_58
    iget-object v4, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 90
    .line 91
    invoke-static {v4}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmAppSearchUserInstanceManager(Lcom/android/server/appsearch/AppSearchManagerService;)Lcom/android/server/appsearch/AppSearchUserInstanceManager;

    .line 92
    .line 93
    .line 94
    move-result-object v4

    .line 95
    invoke-virtual {v4, v7}, Lcom/android/server/appsearch/AppSearchUserInstanceManager;->getUserInstance(Landroid/os/UserHandle;)Lcom/android/server/appsearch/AppSearchUserInstance;

    .line 96
    .line 97
    .line 98
    move-result-object v15

    .line 99
    new-instance v4, Lcom/android/server/appsearch/observer/AppSearchObserverProxy;

    .line 100
    .line 101
    invoke-direct {v4}, Ljava/lang/Object;-><init>()V

    .line 102
    .line 103
    .line 104
    iput-object v1, v4, Lcom/android/server/appsearch/observer/AppSearchObserverProxy;->mStub:Landroid/app/appsearch/aidl/IAppSearchObserverProxy;

    .line 105
    .line 106
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 107
    .line 108
    .line 109
    invoke-interface {v1}, Landroid/app/appsearch/aidl/IAppSearchObserverProxy;->asBinder()Landroid/os/IBinder;

    .line 110
    .line 111
    .line 112
    move-result-object v6

    .line 113
    new-instance v12, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda7;

    .line 114
    .line 115
    invoke-direct {v12}, Ljava/lang/Object;-><init>()V

    .line 116
    .line 117
    .line 118
    iput-object v15, v12, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda7;->f$0:Lcom/android/server/appsearch/AppSearchUserInstance;
    :try_end_77
    .catchall {:try_start_58 .. :try_end_77} :catchall_10d

    .line 119
    .line 120
    move-object/from16 v13, p1

    .line 121
    .line 122
    :try_start_79
    iput-object v13, v12, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda7;->f$1:Landroid/app/appsearch/aidl/RegisterObserverCallbackAidlRequest;

    .line 123
    .line 124
    iput-object v4, v12, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda7;->f$2:Lcom/android/server/appsearch/observer/AppSearchObserverProxy;

    .line 125
    .line 126
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 127
    .line 128
    .line 129
    invoke-interface {v6, v12, v14}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V

    .line 130
    .line 131
    .line 132
    iget-object v4, v15, Lcom/android/server/appsearch/AppSearchUserInstance;->mVisibilityChecker:Lcom/android/server/appsearch/visibilitystore/VisibilityCheckerImpl;

    .line 133
    .line 134
    invoke-virtual {v4, v5}, Lcom/android/server/appsearch/visibilitystore/VisibilityCheckerImpl;->doesCallerHaveSystemAccess(Ljava/lang/String;)Z

    .line 135
    .line 136
    .line 137
    move-result v4

    .line 138
    iget-object v6, v15, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 139
    .line 140
    new-instance v12, Lcom/android/server/appsearch/visibilitystore/FrameworkCallerAccess;

    .line 141
    .line 142
    move-object/from16 v16, v6

    .line 143
    .line 144
    invoke-virtual {v13}, Landroid/app/appsearch/aidl/RegisterObserverCallbackAidlRequest;->getCallerAttributionSource()Landroid/app/appsearch/aidl/AppSearchAttributionSource;

    .line 145
    .line 146
    .line 147
    move-result-object v6

    .line 148
    invoke-direct {v12, v6, v4, v14}, Lcom/android/server/appsearch/visibilitystore/FrameworkCallerAccess;-><init>(Landroid/app/appsearch/aidl/AppSearchAttributionSource;ZZ)V

    .line 149
    .line 150
    .line 151
    invoke-virtual {v13}, Landroid/app/appsearch/aidl/RegisterObserverCallbackAidlRequest;->getTargetPackageName()Ljava/lang/String;

    .line 152
    .line 153
    .line 154
    move-result-object v18

    .line 155
    invoke-virtual {v13}, Landroid/app/appsearch/aidl/RegisterObserverCallbackAidlRequest;->getObserverSpec()Landroid/app/appsearch/observer/ObserverSpec;

    .line 156
    .line 157
    .line 158
    move-result-object v19

    .line 159
    iget-object v0, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 160
    .line 161
    invoke-static {v0}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmExecutorManager(Lcom/android/server/appsearch/AppSearchManagerService;)Lcom/android/server/appsearch/util/ExecutorManager;

    .line 162
    .line 163
    .line 164
    move-result-object v0

    .line 165
    const/4 v4, 0x1

    .line 166
    invoke-virtual {v0, v7, v4}, Lcom/android/server/appsearch/util/ExecutorManager;->getOrCreateUserExecutor(Landroid/os/UserHandle;Z)Ljava/util/concurrent/Executor;

    .line 167
    .line 168
    .line 169
    move-result-object v20

    .line 170
    new-instance v0, Lcom/android/server/appsearch/observer/AppSearchObserverProxy;

    .line 171
    .line 172
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 173
    .line 174
    .line 175
    iput-object v1, v0, Lcom/android/server/appsearch/observer/AppSearchObserverProxy;->mStub:Landroid/app/appsearch/aidl/IAppSearchObserverProxy;

    .line 176
    .line 177
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 178
    .line 179
    .line 180
    move-object/from16 v21, v0

    .line 181
    .line 182
    move-object/from16 v17, v12

    .line 183
    .line 184
    invoke-virtual/range {v16 .. v21}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->registerObserverCallback(Lcom/android/server/appsearch/visibilitystore/FrameworkCallerAccess;Ljava/lang/String;Landroid/app/appsearch/observer/ObserverSpec;Ljava/util/concurrent/Executor;Lcom/android/server/appsearch/observer/AppSearchObserverProxy;)V
    :try_end_ba
    .catchall {:try_start_79 .. :try_end_ba} :catchall_10a

    .line 185
    .line 186
    .line 187
    :try_start_ba
    invoke-static {}, Landroid/app/appsearch/aidl/AppSearchResultParcel;->fromVoid()Landroid/app/appsearch/aidl/AppSearchResultParcel;

    .line 188
    .line 189
    .line 190
    move-result-object v0
    :try_end_be
    .catchall {:try_start_ba .. :try_end_be} :catchall_107

    .line 191
    :try_start_be
    invoke-static {v8, v9}, Landroid/os/Binder;->restoreCallingIdentity(J)V
    :try_end_c1
    .catch Landroid/os/RemoteException; {:try_start_be .. :try_end_c1} :catch_104
    .catch Ljava/lang/RuntimeException; {:try_start_be .. :try_end_c1} :catch_104
    .catch Ljava/lang/InterruptedException; {:try_start_be .. :try_end_c1} :catch_104
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_be .. :try_end_c1} :catch_104
    .catchall {:try_start_be .. :try_end_c1} :catchall_fe

    .line 192
    .line 193
    .line 194
    invoke-virtual {v13}, Landroid/app/appsearch/aidl/RegisterObserverCallbackAidlRequest;->getBinderCallStartTimeMillis()J

    .line 195
    .line 196
    .line 197
    move-result-wide v6

    .line 198
    sub-long v6, v10, v6

    .line 199
    .line 200
    long-to-int v1, v6

    .line 201
    mul-int/lit8 v1, v1, 0x2

    .line 202
    .line 203
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 204
    .line 205
    .line 206
    move-result-wide v6

    .line 207
    sub-long/2addr v6, v10

    .line 208
    long-to-int v4, v6

    .line 209
    iget-object v6, v15, Lcom/android/server/appsearch/AppSearchUserInstance;->mLogger:Lcom/android/server/appsearch/InternalAppSearchLogger;

    .line 210
    .line 211
    new-instance v7, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 212
    .line 213
    invoke-direct {v7}, Landroid/app/appsearch/stats/BaseStats$Builder;-><init>()V

    .line 214
    .line 215
    .line 216
    iput-object v5, v7, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mPackageName:Ljava/lang/String;

    .line 217
    .line 218
    iput v14, v7, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mStatusCode:I

    .line 219
    .line 220
    iput v4, v7, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mTotalLatencyMillis:I

    .line 221
    .line 222
    iput-wide v2, v7, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallReceivedTimestampMillis:J

    .line 223
    .line 224
    const/16 v2, 0x1c

    .line 225
    .line 226
    iput v2, v7, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallType:I

    .line 227
    .line 228
    iput v1, v7, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mEstimatedBinderLatencyMillis:I

    .line 229
    .line 230
    const/4 v4, 0x1

    .line 231
    iput v4, v7, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsSucceeded:I

    .line 232
    .line 233
    iput v14, v7, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsFailed:I

    .line 234
    .line 235
    iget-object v1, v15, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 236
    .line 237
    iget-boolean v1, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIsVMEnabled:Z

    .line 238
    .line 239
    invoke-virtual {v7, v1}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLaunchVMEnabled(Z)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 240
    .line 241
    .line 242
    move-result-object v1

    .line 243
    check-cast v1, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 244
    .line 245
    invoke-static {v1, v1}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticOutline0;->m(Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Lcom/android/server/appsearch/external/localstorage/stats/CallStats;

    .line 246
    .line 247
    .line 248
    move-result-object v1

    .line 249
    check-cast v6, Lcom/android/server/appsearch/stats/PlatformLogger;

    .line 250
    .line 251
    invoke-virtual {v6, v1}, Lcom/android/server/appsearch/stats/PlatformLogger;->logStats(Lcom/android/server/appsearch/external/localstorage/stats/CallStats;)V

    .line 252
    .line 253
    .line 254
    return-object v0

    .line 255
    :catchall_fe
    move-exception v0

    .line 256
    move v1, v14

    .line 257
    move v4, v1

    .line 258
    const/4 v14, 0x1

    .line 259
    goto/16 :goto_17a

    .line 260
    .line 261
    :catch_104
    move-exception v0

    .line 262
    const/4 v4, 0x1

    .line 263
    goto :goto_128

    .line 264
    :catchall_107
    move-exception v0

    .line 265
    const/4 v4, 0x1

    .line 266
    goto :goto_111

    .line 267
    :catchall_10a
    move-exception v0

    .line 268
    :goto_10b
    move v4, v14

    .line 269
    goto :goto_111

    .line 270
    :catchall_10d
    move-exception v0

    .line 271
    move-object/from16 v13, p1

    .line 272
    .line 273
    goto :goto_10b

    .line 274
    :goto_111
    :try_start_111
    invoke-static {v8, v9}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 275
    .line 276
    .line 277
    throw v0
    :try_end_115
    .catch Landroid/os/RemoteException; {:try_start_111 .. :try_end_115} :catch_11a
    .catch Ljava/lang/RuntimeException; {:try_start_111 .. :try_end_115} :catch_11a
    .catch Ljava/lang/InterruptedException; {:try_start_111 .. :try_end_115} :catch_11a
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_111 .. :try_end_115} :catch_11a
    .catchall {:try_start_111 .. :try_end_115} :catchall_115

    .line 278
    :catchall_115
    move-exception v0

    .line 279
    move v1, v14

    .line 280
    move v14, v4

    .line 281
    goto/16 :goto_4b

    .line 282
    .line 283
    :catch_11a
    move-exception v0

    .line 284
    goto :goto_128

    .line 285
    :catchall_11c
    move-exception v0

    .line 286
    move-object/from16 v13, p1

    .line 287
    .line 288
    move v1, v14

    .line 289
    move v4, v1

    .line 290
    move-object v5, v15

    .line 291
    goto :goto_17a

    .line 292
    :catch_123
    move-exception v0

    .line 293
    move-object/from16 v13, p1

    .line 294
    .line 295
    move v4, v14

    .line 296
    move-object v5, v15

    .line 297
    :goto_128
    :try_start_128
    invoke-static {v0}, Landroid/app/appsearch/AppSearchResult;->throwableToFailedResult(Ljava/lang/Throwable;)Landroid/app/appsearch/AppSearchResult;

    .line 298
    .line 299
    .line 300
    move-result-object v0

    .line 301
    invoke-virtual {v0}, Landroid/app/appsearch/AppSearchResult;->getResultCode()I

    .line 302
    .line 303
    .line 304
    move-result v14

    .line 305
    invoke-static {v0}, Landroid/app/appsearch/aidl/AppSearchResultParcel;->fromFailedResult(Landroid/app/appsearch/AppSearchResult;)Landroid/app/appsearch/aidl/AppSearchResultParcel;

    .line 306
    .line 307
    .line 308
    move-result-object v0
    :try_end_134
    .catchall {:try_start_128 .. :try_end_134} :catchall_173

    .line 309
    if-eqz v15, :cond_172

    .line 310
    .line 311
    invoke-virtual {v13}, Landroid/app/appsearch/aidl/RegisterObserverCallbackAidlRequest;->getBinderCallStartTimeMillis()J

    .line 312
    .line 313
    .line 314
    move-result-wide v6

    .line 315
    sub-long v6, v10, v6

    .line 316
    .line 317
    long-to-int v1, v6

    .line 318
    mul-int/lit8 v1, v1, 0x2

    .line 319
    .line 320
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 321
    .line 322
    .line 323
    move-result-wide v6

    .line 324
    sub-long/2addr v6, v10

    .line 325
    long-to-int v6, v6

    .line 326
    iget-object v7, v15, Lcom/android/server/appsearch/AppSearchUserInstance;->mLogger:Lcom/android/server/appsearch/InternalAppSearchLogger;

    .line 327
    .line 328
    new-instance v8, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 329
    .line 330
    invoke-direct {v8}, Landroid/app/appsearch/stats/BaseStats$Builder;-><init>()V

    .line 331
    .line 332
    .line 333
    iput-object v5, v8, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mPackageName:Ljava/lang/String;

    .line 334
    .line 335
    iput v14, v8, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mStatusCode:I

    .line 336
    .line 337
    iput v6, v8, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mTotalLatencyMillis:I

    .line 338
    .line 339
    iput-wide v2, v8, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallReceivedTimestampMillis:J

    .line 340
    .line 341
    const/16 v2, 0x1c

    .line 342
    .line 343
    iput v2, v8, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallType:I

    .line 344
    .line 345
    iput v1, v8, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mEstimatedBinderLatencyMillis:I

    .line 346
    .line 347
    iput v4, v8, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsSucceeded:I

    .line 348
    .line 349
    const/4 v1, 0x1

    .line 350
    iput v1, v8, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsFailed:I

    .line 351
    .line 352
    iget-object v1, v15, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 353
    .line 354
    iget-boolean v1, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIsVMEnabled:Z

    .line 355
    .line 356
    invoke-virtual {v8, v1}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLaunchVMEnabled(Z)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 357
    .line 358
    .line 359
    move-result-object v1

    .line 360
    check-cast v1, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 361
    .line 362
    invoke-static {v1, v1}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticOutline0;->m(Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Lcom/android/server/appsearch/external/localstorage/stats/CallStats;

    .line 363
    .line 364
    .line 365
    move-result-object v1

    .line 366
    check-cast v7, Lcom/android/server/appsearch/stats/PlatformLogger;

    .line 367
    .line 368
    invoke-virtual {v7, v1}, Lcom/android/server/appsearch/stats/PlatformLogger;->logStats(Lcom/android/server/appsearch/external/localstorage/stats/CallStats;)V

    .line 369
    .line 370
    .line 371
    :cond_172
    return-object v0

    .line 372
    :catchall_173
    move-exception v0

    .line 373
    const/4 v1, 0x1

    .line 374
    move/from16 v22, v14

    .line 375
    .line 376
    move v14, v4

    .line 377
    move/from16 v4, v22

    .line 378
    .line 379
    :goto_17a
    if-eqz v15, :cond_1b7

    .line 380
    .line 381
    invoke-virtual {v13}, Landroid/app/appsearch/aidl/RegisterObserverCallbackAidlRequest;->getBinderCallStartTimeMillis()J

    .line 382
    .line 383
    .line 384
    move-result-wide v6

    .line 385
    sub-long v6, v10, v6

    .line 386
    .line 387
    long-to-int v6, v6

    .line 388
    mul-int/lit8 v6, v6, 0x2

    .line 389
    .line 390
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 391
    .line 392
    .line 393
    move-result-wide v7

    .line 394
    sub-long/2addr v7, v10

    .line 395
    long-to-int v7, v7

    .line 396
    iget-object v8, v15, Lcom/android/server/appsearch/AppSearchUserInstance;->mLogger:Lcom/android/server/appsearch/InternalAppSearchLogger;

    .line 397
    .line 398
    new-instance v9, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 399
    .line 400
    invoke-direct {v9}, Landroid/app/appsearch/stats/BaseStats$Builder;-><init>()V

    .line 401
    .line 402
    .line 403
    iput-object v5, v9, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mPackageName:Ljava/lang/String;

    .line 404
    .line 405
    iput v4, v9, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mStatusCode:I

    .line 406
    .line 407
    iput v7, v9, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mTotalLatencyMillis:I

    .line 408
    .line 409
    iput-wide v2, v9, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallReceivedTimestampMillis:J

    .line 410
    .line 411
    const/16 v2, 0x1c

    .line 412
    .line 413
    iput v2, v9, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallType:I

    .line 414
    .line 415
    iput v6, v9, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mEstimatedBinderLatencyMillis:I

    .line 416
    .line 417
    iput v14, v9, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsSucceeded:I

    .line 418
    .line 419
    iput v1, v9, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsFailed:I

    .line 420
    .line 421
    iget-object v1, v15, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 422
    .line 423
    iget-boolean v1, v1, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIsVMEnabled:Z

    .line 424
    .line 425
    invoke-virtual {v9, v1}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLaunchVMEnabled(Z)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 426
    .line 427
    .line 428
    move-result-object v1

    .line 429
    check-cast v1, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 430
    .line 431
    invoke-static {v1, v1}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticOutline0;->m(Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Lcom/android/server/appsearch/external/localstorage/stats/CallStats;

    .line 432
    .line 433
    .line 434
    move-result-object v1

    .line 435
    check-cast v8, Lcom/android/server/appsearch/stats/PlatformLogger;

    .line 436
    .line 437
    invoke-virtual {v8, v1}, Lcom/android/server/appsearch/stats/PlatformLogger;->logStats(Lcom/android/server/appsearch/external/localstorage/stats/CallStats;)V

    .line 438
    .line 439
    .line 440
    :cond_1b7
    throw v0
.end method

.method public final removeBlob(Landroid/app/appsearch/aidl/RemoveBlobAidlRequest;Landroid/app/appsearch/aidl/IAppSearchResultCallback;)V
    .registers 17

    .line 1
    move-object/from16 v2, p2

    .line 2
    .line 3
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 7
    .line 8
    .line 9
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 10
    .line 11
    .line 12
    move-result-wide v11

    .line 13
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 14
    .line 15
    .line 16
    move-result-wide v7

    .line 17
    iget-object v0, p0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 18
    .line 19
    invoke-static {v0}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmServiceImplHelper(Lcom/android/server/appsearch/AppSearchManagerService;)Lcom/android/server/appsearch/util/ServiceImplHelper;

    .line 20
    .line 21
    .line 22
    move-result-object v0

    .line 23
    invoke-virtual {p1}, Landroid/app/appsearch/aidl/RemoveBlobAidlRequest;->getCallerAttributionSource()Landroid/app/appsearch/aidl/AppSearchAttributionSource;

    .line 24
    .line 25
    .line 26
    move-result-object v1

    .line 27
    invoke-virtual {p1}, Landroid/app/appsearch/aidl/RemoveBlobAidlRequest;->getUserHandle()Landroid/os/UserHandle;

    .line 28
    .line 29
    .line 30
    move-result-object v3

    .line 31
    invoke-virtual {v0, v1, v3, v2}, Lcom/android/server/appsearch/util/ServiceImplHelper;->verifyIncomingCallWithCallback(Landroid/app/appsearch/aidl/AppSearchAttributionSource;Landroid/os/UserHandle;Landroid/app/appsearch/aidl/IAppSearchResultCallback;)Landroid/os/UserHandle;

    .line 32
    .line 33
    .line 34
    move-result-object v1

    .line 35
    invoke-virtual {p1}, Landroid/app/appsearch/aidl/RemoveBlobAidlRequest;->getCallerAttributionSource()Landroid/app/appsearch/aidl/AppSearchAttributionSource;

    .line 36
    .line 37
    .line 38
    move-result-object v0

    .line 39
    invoke-virtual {v0}, Landroid/app/appsearch/aidl/AppSearchAttributionSource;->getPackageName()Ljava/lang/String;

    .line 40
    .line 41
    .line 42
    move-result-object v3

    .line 43
    invoke-virtual {p1}, Landroid/app/appsearch/aidl/RemoveBlobAidlRequest;->getCallingDatabaseName()Ljava/lang/String;

    .line 44
    .line 45
    .line 46
    move-result-object v2

    .line 47
    if-nez v1, :cond_32

    .line 48
    .line 49
    goto/16 :goto_a9

    .line 50
    .line 51
    :cond_32
    iget-object v0, p0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 52
    .line 53
    move-wide v8, v7

    .line 54
    invoke-virtual {p1}, Landroid/app/appsearch/aidl/RemoveBlobAidlRequest;->getBinderCallStartTimeMillis()J

    .line 55
    .line 56
    .line 57
    move-result-wide v6

    .line 58
    invoke-virtual {p1}, Landroid/app/appsearch/aidl/RemoveBlobAidlRequest;->getBlobHandles()Ljava/util/List;

    .line 59
    .line 60
    .line 61
    move-result-object v4

    .line 62
    invoke-interface {v4}, Ljava/util/List;->size()I

    .line 63
    .line 64
    .line 65
    move-result v10

    .line 66
    move-object v4, v1

    .line 67
    move-object v1, v3

    .line 68
    const/16 v3, 0x24

    .line 69
    .line 70
    move-object v5, v4

    .line 71
    move-object/from16 v4, p2

    .line 72
    .line 73
    invoke-static/range {v0 .. v10}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$mcheckCallDenied(Lcom/android/server/appsearch/AppSearchManagerService;Ljava/lang/String;Ljava/lang/String;ILandroid/app/appsearch/aidl/IAppSearchResultCallback;Landroid/os/UserHandle;JJI)Z

    .line 74
    .line 75
    .line 76
    move-result v0

    .line 77
    move-object v3, v2

    .line 78
    move-object v2, v4

    .line 79
    move-object v4, v5

    .line 80
    if-eqz v0, :cond_52

    .line 81
    .line 82
    goto :goto_a9

    .line 83
    :cond_52
    new-instance v0, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 84
    .line 85
    invoke-direct {v0}, Landroid/app/appsearch/stats/BaseStats$Builder;-><init>()V

    .line 86
    .line 87
    .line 88
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 89
    .line 90
    .line 91
    move-result-wide v6

    .line 92
    iget-object v5, p0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 93
    .line 94
    invoke-static {v5}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmExecutorManager(Lcom/android/server/appsearch/AppSearchManagerService;)Lcom/android/server/appsearch/util/ExecutorManager;

    .line 95
    .line 96
    .line 97
    move-result-object v5

    .line 98
    move-object v10, v5

    .line 99
    new-instance v5, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda3;

    .line 100
    .line 101
    const/4 v13, 0x1

    .line 102
    invoke-direct {v5, v13}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda3;-><init>(I)V

    .line 103
    .line 104
    .line 105
    iput-object p0, v5, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda3;->f$0:Lcom/android/server/appsearch/AppSearchManagerService$Stub;

    .line 106
    .line 107
    iput-object v4, v5, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda3;->f$1:Landroid/os/UserHandle;

    .line 108
    .line 109
    iput-object p1, v5, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda3;->f$2:Ljava/lang/Object;

    .line 110
    .line 111
    iput-object v1, v5, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda3;->f$3:Ljava/lang/String;

    .line 112
    .line 113
    iput-object v3, v5, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda3;->f$4:Ljava/lang/String;

    .line 114
    .line 115
    iput-object v0, v5, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda3;->f$5:Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 116
    .line 117
    iput-object v2, v5, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda3;->f$6:Landroid/app/appsearch/aidl/IAppSearchResultCallback;

    .line 118
    .line 119
    iput-wide v8, v5, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda3;->f$7:J

    .line 120
    .line 121
    iput-wide v11, v5, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda3;->f$8:J

    .line 122
    .line 123
    iput-wide v6, v5, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda3;->f$9:J

    .line 124
    .line 125
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 126
    .line 127
    .line 128
    move-object v3, v1

    .line 129
    move-object v1, v4

    .line 130
    const/16 v4, 0x24

    .line 131
    .line 132
    move-object v0, v10

    .line 133
    invoke-virtual/range {v0 .. v5}, Lcom/android/server/appsearch/util/ExecutorManager;->executeLambdaForUserAsync(Landroid/os/UserHandle;Landroid/app/appsearch/aidl/IAppSearchResultCallback;Ljava/lang/String;ILjava/lang/Runnable;)Z

    .line 134
    .line 135
    .line 136
    move-result v0

    .line 137
    move-object v4, v1

    .line 138
    move-object v1, v3

    .line 139
    if-nez v0, :cond_a9

    .line 140
    .line 141
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 142
    .line 143
    .line 144
    move-result-wide v2

    .line 145
    sub-long/2addr v2, v6

    .line 146
    long-to-int v0, v2

    .line 147
    iget-object p0, p0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 148
    .line 149
    invoke-virtual {p1}, Landroid/app/appsearch/aidl/RemoveBlobAidlRequest;->getBinderCallStartTimeMillis()J

    .line 150
    .line 151
    .line 152
    move-result-wide v5

    .line 153
    invoke-virtual {p1}, Landroid/app/appsearch/aidl/RemoveBlobAidlRequest;->getBlobHandles()Ljava/util/List;

    .line 154
    .line 155
    .line 156
    move-result-object v2

    .line 157
    invoke-interface {v2}, Ljava/util/List;->size()I

    .line 158
    .line 159
    .line 160
    move-result v10

    .line 161
    const/4 v2, 0x0

    .line 162
    const/16 v3, 0x24

    .line 163
    .line 164
    move-wide v7, v8

    .line 165
    move v9, v0

    .line 166
    move-object v0, p0

    .line 167
    invoke-static/range {v0 .. v10}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$mlogRateLimitedOrCallDeniedCallStats(Lcom/android/server/appsearch/AppSearchManagerService;Ljava/lang/String;Ljava/lang/String;ILandroid/os/UserHandle;JJII)V

    .line 168
    .line 169
    .line 170
    :cond_a9
    :goto_a9
    return-void
.end method

.method public final removeByDocumentId(Landroid/app/appsearch/aidl/RemoveByDocumentIdAidlRequest;Landroid/app/appsearch/aidl/IAppSearchBatchResultCallback;)V
    .registers 19

    .line 1
    move-object/from16 v1, p0

    .line 2
    .line 3
    move-object/from16 v4, p2

    .line 4
    .line 5
    invoke-static/range {p1 .. p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 6
    .line 7
    .line 8
    invoke-static {v4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 9
    .line 10
    .line 11
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 12
    .line 13
    .line 14
    move-result-wide v13

    .line 15
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 16
    .line 17
    .line 18
    move-result-wide v7

    .line 19
    iget-object v0, v1, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 20
    .line 21
    invoke-static {v0}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmServiceImplHelper(Lcom/android/server/appsearch/AppSearchManagerService;)Lcom/android/server/appsearch/util/ServiceImplHelper;

    .line 22
    .line 23
    .line 24
    move-result-object v0

    .line 25
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/RemoveByDocumentIdAidlRequest;->getCallerAttributionSource()Landroid/app/appsearch/aidl/AppSearchAttributionSource;

    .line 26
    .line 27
    .line 28
    move-result-object v2

    .line 29
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/RemoveByDocumentIdAidlRequest;->getUserHandle()Landroid/os/UserHandle;

    .line 30
    .line 31
    .line 32
    move-result-object v3

    .line 33
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 34
    .line 35
    .line 36
    :try_start_23
    invoke-virtual {v0, v2, v3}, Lcom/android/server/appsearch/util/ServiceImplHelper;->verifyIncomingCall(Landroid/app/appsearch/aidl/AppSearchAttributionSource;Landroid/os/UserHandle;)Landroid/os/UserHandle;

    .line 37
    .line 38
    .line 39
    move-result-object v0
    :try_end_27
    .catchall {:try_start_23 .. :try_end_27} :catchall_29

    .line 40
    :goto_27
    move-object v3, v0

    .line 41
    goto :goto_2f

    .line 42
    :catchall_29
    move-exception v0

    .line 43
    invoke-static {v4, v0}, Lcom/android/server/appsearch/util/ServiceImplHelper;->invokeCallbackOnError(Landroid/app/appsearch/aidl/IAppSearchBatchResultCallback;Ljava/lang/Throwable;)V

    .line 44
    .line 45
    .line 46
    const/4 v0, 0x0

    .line 47
    goto :goto_27

    .line 48
    :goto_2f
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/RemoveByDocumentIdAidlRequest;->getCallerAttributionSource()Landroid/app/appsearch/aidl/AppSearchAttributionSource;

    .line 49
    .line 50
    .line 51
    move-result-object v0

    .line 52
    invoke-virtual {v0}, Landroid/app/appsearch/aidl/AppSearchAttributionSource;->getPackageName()Ljava/lang/String;

    .line 53
    .line 54
    .line 55
    move-result-object v5

    .line 56
    if-nez v3, :cond_3b

    .line 57
    .line 58
    goto/16 :goto_c2

    .line 59
    .line 60
    :cond_3b
    iget-object v2, v1, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 61
    .line 62
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/RemoveByDocumentIdAidlRequest;->getDatabaseName()Ljava/lang/String;

    .line 63
    .line 64
    .line 65
    move-result-object v4

    .line 66
    move-wide v10, v7

    .line 67
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/RemoveByDocumentIdAidlRequest;->getBinderCallStartTimeMillis()J

    .line 68
    .line 69
    .line 70
    move-result-wide v8

    .line 71
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/RemoveByDocumentIdAidlRequest;->getRemoveByDocumentIdRequest()Landroid/app/appsearch/RemoveByDocumentIdRequest;

    .line 72
    .line 73
    .line 74
    move-result-object v0

    .line 75
    invoke-virtual {v0}, Landroid/app/appsearch/RemoveByDocumentIdRequest;->getIds()Ljava/util/Set;

    .line 76
    .line 77
    .line 78
    move-result-object v0

    .line 79
    invoke-interface {v0}, Ljava/util/Set;->size()I

    .line 80
    .line 81
    .line 82
    move-result v12

    .line 83
    move-object v7, v3

    .line 84
    move-object v3, v5

    .line 85
    const/4 v5, 0x5

    .line 86
    move-object/from16 v6, p2

    .line 87
    .line 88
    invoke-static/range {v2 .. v12}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$mcheckCallDenied(Lcom/android/server/appsearch/AppSearchManagerService;Ljava/lang/String;Ljava/lang/String;ILandroid/app/appsearch/aidl/IAppSearchBatchResultCallback;Landroid/os/UserHandle;JJI)Z

    .line 89
    .line 90
    .line 91
    move-result v0

    .line 92
    move-object v4, v6

    .line 93
    if-eqz v0, :cond_5f

    .line 94
    .line 95
    goto :goto_c2

    .line 96
    :cond_5f
    iget-object v0, v1, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 97
    .line 98
    invoke-static {v0, v7}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$misVmEnabledForUser(Lcom/android/server/appsearch/AppSearchManagerService;Landroid/os/UserHandle;)Z

    .line 99
    .line 100
    .line 101
    new-instance v0, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 102
    .line 103
    invoke-direct {v0}, Landroid/app/appsearch/stats/BaseStats$Builder;-><init>()V

    .line 104
    .line 105
    .line 106
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 107
    .line 108
    .line 109
    move-result-wide v8

    .line 110
    iget-object v2, v1, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 111
    .line 112
    invoke-static {v2}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmExecutorManager(Lcom/android/server/appsearch/AppSearchManagerService;)Lcom/android/server/appsearch/util/ExecutorManager;

    .line 113
    .line 114
    .line 115
    move-result-object v2

    .line 116
    new-instance v5, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;

    .line 117
    .line 118
    const/16 v6, 0xa

    .line 119
    .line 120
    invoke-direct {v5, v6}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;-><init>(I)V

    .line 121
    .line 122
    .line 123
    iput-object v1, v5, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$0:Lcom/android/server/appsearch/AppSearchManagerService$Stub;

    .line 124
    .line 125
    iput-object v7, v5, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$1:Landroid/os/UserHandle;

    .line 126
    .line 127
    move-object/from16 v12, p1

    .line 128
    .line 129
    iput-object v12, v5, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$2:Ljava/lang/Object;

    .line 130
    .line 131
    iput-object v4, v5, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$5:Ljava/lang/Object;

    .line 132
    .line 133
    iput-object v3, v5, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$3:Ljava/lang/String;

    .line 134
    .line 135
    iput-object v0, v5, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$4:Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 136
    .line 137
    iput-wide v10, v5, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$6:J

    .line 138
    .line 139
    iput-wide v13, v5, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$7:J

    .line 140
    .line 141
    iput-wide v8, v5, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$8:J

    .line 142
    .line 143
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 144
    .line 145
    .line 146
    const/4 v6, 0x5

    .line 147
    move-object v15, v5

    .line 148
    move-object v5, v3

    .line 149
    move-object v3, v7

    .line 150
    move-object v7, v15

    .line 151
    invoke-virtual/range {v2 .. v7}, Lcom/android/server/appsearch/util/ExecutorManager;->executeLambdaForUserAsync(Landroid/os/UserHandle;Landroid/app/appsearch/aidl/IAppSearchBatchResultCallback;Ljava/lang/String;ILjava/lang/Runnable;)Z

    .line 152
    .line 153
    .line 154
    move-result v0

    .line 155
    move-object v7, v3

    .line 156
    move-object v3, v5

    .line 157
    if-nez v0, :cond_c2

    .line 158
    .line 159
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 160
    .line 161
    .line 162
    move-result-wide v4

    .line 163
    sub-long/2addr v4, v8

    .line 164
    long-to-int v9, v4

    .line 165
    iget-object v0, v1, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 166
    .line 167
    invoke-virtual {v12}, Landroid/app/appsearch/aidl/RemoveByDocumentIdAidlRequest;->getDatabaseName()Ljava/lang/String;

    .line 168
    .line 169
    .line 170
    move-result-object v2

    .line 171
    invoke-virtual {v12}, Landroid/app/appsearch/aidl/RemoveByDocumentIdAidlRequest;->getBinderCallStartTimeMillis()J

    .line 172
    .line 173
    .line 174
    move-result-wide v5

    .line 175
    invoke-virtual {v12}, Landroid/app/appsearch/aidl/RemoveByDocumentIdAidlRequest;->getRemoveByDocumentIdRequest()Landroid/app/appsearch/RemoveByDocumentIdRequest;

    .line 176
    .line 177
    .line 178
    move-result-object v1

    .line 179
    invoke-virtual {v1}, Landroid/app/appsearch/RemoveByDocumentIdRequest;->getIds()Ljava/util/Set;

    .line 180
    .line 181
    .line 182
    move-result-object v1

    .line 183
    invoke-interface {v1}, Ljava/util/Set;->size()I

    .line 184
    .line 185
    .line 186
    move-result v1

    .line 187
    move-object v4, v7

    .line 188
    move-wide v7, v10

    .line 189
    move v10, v1

    .line 190
    move-object v1, v3

    .line 191
    const/4 v3, 0x5

    .line 192
    invoke-static/range {v0 .. v10}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$mlogRateLimitedOrCallDeniedCallStats(Lcom/android/server/appsearch/AppSearchManagerService;Ljava/lang/String;Ljava/lang/String;ILandroid/os/UserHandle;JJII)V

    .line 193
    .line 194
    .line 195
    :cond_c2
    :goto_c2
    return-void
.end method

.method public final removeByQuery(Landroid/app/appsearch/aidl/RemoveByQueryAidlRequest;Landroid/app/appsearch/aidl/IAppSearchResultCallback;)V
    .registers 28

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v3, p2

    .line 4
    .line 5
    invoke-static/range {p1 .. p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 6
    .line 7
    .line 8
    invoke-static {v3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 9
    .line 10
    .line 11
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 12
    .line 13
    .line 14
    move-result-wide v12

    .line 15
    iget-object v1, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 16
    .line 17
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/RemoveByQueryAidlRequest;->getSearchSpec()Landroid/app/appsearch/SearchSpec;

    .line 18
    .line 19
    .line 20
    move-result-object v2

    .line 21
    invoke-static {v1, v2}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$mcheckUnsupportedEmbeddingUse(Lcom/android/server/appsearch/AppSearchManagerService;Landroid/app/appsearch/SearchSpec;)V

    .line 22
    .line 23
    .line 24
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 25
    .line 26
    .line 27
    move-result-wide v21

    .line 28
    iget-object v1, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 29
    .line 30
    invoke-static {v1}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmServiceImplHelper(Lcom/android/server/appsearch/AppSearchManagerService;)Lcom/android/server/appsearch/util/ServiceImplHelper;

    .line 31
    .line 32
    .line 33
    move-result-object v1

    .line 34
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/RemoveByQueryAidlRequest;->getCallerAttributionSource()Landroid/app/appsearch/aidl/AppSearchAttributionSource;

    .line 35
    .line 36
    .line 37
    move-result-object v2

    .line 38
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/RemoveByQueryAidlRequest;->getUserHandle()Landroid/os/UserHandle;

    .line 39
    .line 40
    .line 41
    move-result-object v4

    .line 42
    invoke-virtual {v1, v2, v4, v3}, Lcom/android/server/appsearch/util/ServiceImplHelper;->verifyIncomingCallWithCallback(Landroid/app/appsearch/aidl/AppSearchAttributionSource;Landroid/os/UserHandle;Landroid/app/appsearch/aidl/IAppSearchResultCallback;)Landroid/os/UserHandle;

    .line 43
    .line 44
    .line 45
    move-result-object v2

    .line 46
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/RemoveByQueryAidlRequest;->getCallerAttributionSource()Landroid/app/appsearch/aidl/AppSearchAttributionSource;

    .line 47
    .line 48
    .line 49
    move-result-object v1

    .line 50
    invoke-virtual {v1}, Landroid/app/appsearch/aidl/AppSearchAttributionSource;->getPackageName()Ljava/lang/String;

    .line 51
    .line 52
    .line 53
    move-result-object v15

    .line 54
    if-nez v2, :cond_39

    .line 55
    .line 56
    goto/16 :goto_a9

    .line 57
    .line 58
    :cond_39
    iget-object v1, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 59
    .line 60
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/RemoveByQueryAidlRequest;->getDatabaseName()Ljava/lang/String;

    .line 61
    .line 62
    .line 63
    move-result-object v3

    .line 64
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/RemoveByQueryAidlRequest;->getBinderCallStartTimeMillis()J

    .line 65
    .line 66
    .line 67
    move-result-wide v7

    .line 68
    const/4 v11, 0x1

    .line 69
    const/16 v4, 0xd

    .line 70
    .line 71
    move-object/from16 v5, p2

    .line 72
    .line 73
    move-object v6, v2

    .line 74
    move-object v2, v15

    .line 75
    move-wide/from16 v9, v21

    .line 76
    .line 77
    invoke-static/range {v1 .. v11}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$mcheckCallDenied(Lcom/android/server/appsearch/AppSearchManagerService;Ljava/lang/String;Ljava/lang/String;ILandroid/app/appsearch/aidl/IAppSearchResultCallback;Landroid/os/UserHandle;JJI)Z

    .line 78
    .line 79
    .line 80
    move-result v1

    .line 81
    move-object v3, v5

    .line 82
    move-object v2, v6

    .line 83
    if-eqz v1, :cond_55

    .line 84
    .line 85
    goto :goto_a9

    .line 86
    :cond_55
    new-instance v1, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 87
    .line 88
    invoke-direct {v1}, Landroid/app/appsearch/stats/BaseStats$Builder;-><init>()V

    .line 89
    .line 90
    .line 91
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 92
    .line 93
    .line 94
    move-result-wide v7

    .line 95
    iget-object v4, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 96
    .line 97
    invoke-static {v4}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmExecutorManager(Lcom/android/server/appsearch/AppSearchManagerService;)Lcom/android/server/appsearch/util/ExecutorManager;

    .line 98
    .line 99
    .line 100
    move-result-object v4

    .line 101
    new-instance v6, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;

    .line 102
    .line 103
    const/16 v5, 0x8

    .line 104
    .line 105
    invoke-direct {v6, v5}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;-><init>(I)V

    .line 106
    .line 107
    .line 108
    iput-object v0, v6, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$0:Lcom/android/server/appsearch/AppSearchManagerService$Stub;

    .line 109
    .line 110
    iput-object v2, v6, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$1:Landroid/os/UserHandle;

    .line 111
    .line 112
    iput-object v15, v6, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$3:Ljava/lang/String;

    .line 113
    .line 114
    move-object/from16 v11, p1

    .line 115
    .line 116
    iput-object v11, v6, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$2:Ljava/lang/Object;

    .line 117
    .line 118
    iput-object v1, v6, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$4:Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 119
    .line 120
    iput-object v3, v6, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$5:Ljava/lang/Object;

    .line 121
    .line 122
    iput-wide v9, v6, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$6:J

    .line 123
    .line 124
    iput-wide v12, v6, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$7:J

    .line 125
    .line 126
    iput-wide v7, v6, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$8:J

    .line 127
    .line 128
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 129
    .line 130
    .line 131
    const/16 v5, 0xd

    .line 132
    .line 133
    move-object v1, v4

    .line 134
    move-object v4, v15

    .line 135
    invoke-virtual/range {v1 .. v6}, Lcom/android/server/appsearch/util/ExecutorManager;->executeLambdaForUserAsync(Landroid/os/UserHandle;Landroid/app/appsearch/aidl/IAppSearchResultCallback;Ljava/lang/String;ILjava/lang/Runnable;)Z

    .line 136
    .line 137
    .line 138
    move-result v1

    .line 139
    if-nez v1, :cond_a9

    .line 140
    .line 141
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 142
    .line 143
    .line 144
    move-result-wide v3

    .line 145
    sub-long/2addr v3, v7

    .line 146
    long-to-int v1, v3

    .line 147
    iget-object v14, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 148
    .line 149
    invoke-virtual {v11}, Landroid/app/appsearch/aidl/RemoveByQueryAidlRequest;->getDatabaseName()Ljava/lang/String;

    .line 150
    .line 151
    .line 152
    move-result-object v16

    .line 153
    invoke-virtual {v11}, Landroid/app/appsearch/aidl/RemoveByQueryAidlRequest;->getBinderCallStartTimeMillis()J

    .line 154
    .line 155
    .line 156
    move-result-wide v19

    .line 157
    const/16 v24, 0x1

    .line 158
    .line 159
    const/16 v17, 0xd

    .line 160
    .line 161
    move/from16 v23, v1

    .line 162
    .line 163
    move-object/from16 v18, v2

    .line 164
    .line 165
    move-wide/from16 v21, v9

    .line 166
    .line 167
    invoke-static/range {v14 .. v24}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$mlogRateLimitedOrCallDeniedCallStats(Lcom/android/server/appsearch/AppSearchManagerService;Ljava/lang/String;Ljava/lang/String;ILandroid/os/UserHandle;JJII)V

    .line 168
    .line 169
    .line 170
    :cond_a9
    :goto_a9
    return-void
.end method

.method public final reportUsage(Landroid/app/appsearch/aidl/ReportUsageAidlRequest;Landroid/app/appsearch/aidl/IAppSearchResultCallback;)V
    .registers 21

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v3, p2

    .line 4
    .line 5
    invoke-static/range {p1 .. p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 6
    .line 7
    .line 8
    invoke-static {v3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 9
    .line 10
    .line 11
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 12
    .line 13
    .line 14
    move-result-wide v12

    .line 15
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 16
    .line 17
    .line 18
    move-result-wide v7

    .line 19
    iget-object v1, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 20
    .line 21
    invoke-static {v1}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmServiceImplHelper(Lcom/android/server/appsearch/AppSearchManagerService;)Lcom/android/server/appsearch/util/ServiceImplHelper;

    .line 22
    .line 23
    .line 24
    move-result-object v1

    .line 25
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/ReportUsageAidlRequest;->getCallerAttributionSource()Landroid/app/appsearch/aidl/AppSearchAttributionSource;

    .line 26
    .line 27
    .line 28
    move-result-object v2

    .line 29
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/ReportUsageAidlRequest;->getUserHandle()Landroid/os/UserHandle;

    .line 30
    .line 31
    .line 32
    move-result-object v4

    .line 33
    invoke-virtual {v1, v2, v4, v3}, Lcom/android/server/appsearch/util/ServiceImplHelper;->verifyIncomingCallWithCallback(Landroid/app/appsearch/aidl/AppSearchAttributionSource;Landroid/os/UserHandle;Landroid/app/appsearch/aidl/IAppSearchResultCallback;)Landroid/os/UserHandle;

    .line 34
    .line 35
    .line 36
    move-result-object v2

    .line 37
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/ReportUsageAidlRequest;->getCallerAttributionSource()Landroid/app/appsearch/aidl/AppSearchAttributionSource;

    .line 38
    .line 39
    .line 40
    move-result-object v1

    .line 41
    invoke-virtual {v1}, Landroid/app/appsearch/aidl/AppSearchAttributionSource;->getPackageName()Ljava/lang/String;

    .line 42
    .line 43
    .line 44
    move-result-object v1

    .line 45
    if-nez v2, :cond_30

    .line 46
    .line 47
    goto/16 :goto_bf

    .line 48
    .line 49
    :cond_30
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/ReportUsageAidlRequest;->isSystemUsage()Z

    .line 50
    .line 51
    .line 52
    move-result v4

    .line 53
    if-eqz v4, :cond_38

    .line 54
    .line 55
    const/4 v4, 0x0

    .line 56
    goto :goto_3c

    .line 57
    :cond_38
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/ReportUsageAidlRequest;->getDatabaseName()Ljava/lang/String;

    .line 58
    .line 59
    .line 60
    move-result-object v4

    .line 61
    :goto_3c
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/ReportUsageAidlRequest;->isSystemUsage()Z

    .line 62
    .line 63
    .line 64
    move-result v5

    .line 65
    if-eqz v5, :cond_47

    .line 66
    .line 67
    const/16 v5, 0x19

    .line 68
    .line 69
    :goto_44
    move-object v6, v2

    .line 70
    move-object v2, v1

    .line 71
    goto :goto_4a

    .line 72
    :cond_47
    const/16 v5, 0x1a

    .line 73
    .line 74
    goto :goto_44

    .line 75
    :goto_4a
    iget-object v1, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 76
    .line 77
    move-wide v9, v7

    .line 78
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/ReportUsageAidlRequest;->getBinderCallStartTimeMillis()J

    .line 79
    .line 80
    .line 81
    move-result-wide v7

    .line 82
    const/4 v11, 0x1

    .line 83
    move/from16 v16, v5

    .line 84
    .line 85
    move-object v5, v3

    .line 86
    move-object v3, v4

    .line 87
    move/from16 v4, v16

    .line 88
    .line 89
    invoke-static/range {v1 .. v11}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$mcheckCallDenied(Lcom/android/server/appsearch/AppSearchManagerService;Ljava/lang/String;Ljava/lang/String;ILandroid/app/appsearch/aidl/IAppSearchResultCallback;Landroid/os/UserHandle;JJI)Z

    .line 90
    .line 91
    .line 92
    move-result v1

    .line 93
    move-object v7, v3

    .line 94
    move v8, v4

    .line 95
    move-object v3, v5

    .line 96
    if-eqz v1, :cond_62

    .line 97
    .line 98
    goto :goto_bf

    .line 99
    :cond_62
    new-instance v1, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 100
    .line 101
    invoke-direct {v1}, Landroid/app/appsearch/stats/BaseStats$Builder;-><init>()V

    .line 102
    .line 103
    .line 104
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 105
    .line 106
    .line 107
    move-result-wide v14

    .line 108
    iget-object v4, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 109
    .line 110
    invoke-static {v4}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmExecutorManager(Lcom/android/server/appsearch/AppSearchManagerService;)Lcom/android/server/appsearch/util/ExecutorManager;

    .line 111
    .line 112
    .line 113
    move-result-object v4

    .line 114
    new-instance v5, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda2;

    .line 115
    .line 116
    const/4 v11, 0x1

    .line 117
    invoke-direct {v5, v11}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda2;-><init>(I)V

    .line 118
    .line 119
    .line 120
    iput-object v0, v5, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda2;->f$0:Lcom/android/server/appsearch/AppSearchManagerService$Stub;

    .line 121
    .line 122
    iput-object v6, v5, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda2;->f$1:Landroid/os/UserHandle;

    .line 123
    .line 124
    move-object/from16 v11, p1

    .line 125
    .line 126
    iput-object v11, v5, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda2;->f$3:Ljava/lang/Object;

    .line 127
    .line 128
    iput-object v2, v5, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda2;->f$2:Ljava/lang/String;

    .line 129
    .line 130
    iput-object v1, v5, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda2;->f$4:Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 131
    .line 132
    iput-object v3, v5, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda2;->f$5:Landroid/app/appsearch/aidl/IAppSearchResultCallback;

    .line 133
    .line 134
    iput-wide v9, v5, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda2;->f$6:J

    .line 135
    .line 136
    iput-wide v12, v5, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda2;->f$7:J

    .line 137
    .line 138
    iput v8, v5, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda2;->f$8:I

    .line 139
    .line 140
    iput-wide v14, v5, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda2;->f$9:J

    .line 141
    .line 142
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 143
    .line 144
    .line 145
    move-object v1, v2

    .line 146
    move-object v2, v6

    .line 147
    move-object v6, v5

    .line 148
    const/16 v5, 0x1a

    .line 149
    .line 150
    move-object/from16 v16, v4

    .line 151
    .line 152
    move-object v4, v1

    .line 153
    move-object/from16 v1, v16

    .line 154
    .line 155
    invoke-virtual/range {v1 .. v6}, Lcom/android/server/appsearch/util/ExecutorManager;->executeLambdaForUserAsync(Landroid/os/UserHandle;Landroid/app/appsearch/aidl/IAppSearchResultCallback;Ljava/lang/String;ILjava/lang/Runnable;)Z

    .line 156
    .line 157
    .line 158
    move-result v1

    .line 159
    move-object v6, v2

    .line 160
    move-object v2, v4

    .line 161
    if-nez v1, :cond_bf

    .line 162
    .line 163
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 164
    .line 165
    .line 166
    move-result-wide v3

    .line 167
    sub-long/2addr v3, v14

    .line 168
    long-to-int v1, v3

    .line 169
    iget-object v0, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 170
    .line 171
    invoke-virtual {v11}, Landroid/app/appsearch/aidl/ReportUsageAidlRequest;->getBinderCallStartTimeMillis()J

    .line 172
    .line 173
    .line 174
    move-result-wide v3

    .line 175
    move-wide/from16 v16, v3

    .line 176
    .line 177
    move-object v4, v6

    .line 178
    move-wide/from16 v5, v16

    .line 179
    .line 180
    move v3, v8

    .line 181
    move-wide/from16 v16, v9

    .line 182
    .line 183
    move v9, v1

    .line 184
    move-object v1, v2

    .line 185
    move-object v2, v7

    .line 186
    move-wide/from16 v7, v16

    .line 187
    .line 188
    const/4 v10, 0x1

    .line 189
    invoke-static/range {v0 .. v10}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$mlogRateLimitedOrCallDeniedCallStats(Lcom/android/server/appsearch/AppSearchManagerService;Ljava/lang/String;Ljava/lang/String;ILandroid/os/UserHandle;JJII)V

    .line 190
    .line 191
    .line 192
    :cond_bf
    :goto_bf
    return-void
.end method

.method public final search(Landroid/app/appsearch/aidl/SearchAidlRequest;Landroid/app/appsearch/aidl/IAppSearchResultCallback;)V
    .registers 28

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v3, p2

    .line 4
    .line 5
    invoke-static/range {p1 .. p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 6
    .line 7
    .line 8
    invoke-static {v3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 9
    .line 10
    .line 11
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 12
    .line 13
    .line 14
    move-result-wide v12

    .line 15
    iget-object v1, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 16
    .line 17
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/SearchAidlRequest;->getSearchSpec()Landroid/app/appsearch/SearchSpec;

    .line 18
    .line 19
    .line 20
    move-result-object v2

    .line 21
    invoke-static {v1, v2}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$mcheckUnsupportedEmbeddingUse(Lcom/android/server/appsearch/AppSearchManagerService;Landroid/app/appsearch/SearchSpec;)V

    .line 22
    .line 23
    .line 24
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 25
    .line 26
    .line 27
    move-result-wide v21

    .line 28
    iget-object v1, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 29
    .line 30
    invoke-static {v1}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmServiceImplHelper(Lcom/android/server/appsearch/AppSearchManagerService;)Lcom/android/server/appsearch/util/ServiceImplHelper;

    .line 31
    .line 32
    .line 33
    move-result-object v1

    .line 34
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/SearchAidlRequest;->getCallerAttributionSource()Landroid/app/appsearch/aidl/AppSearchAttributionSource;

    .line 35
    .line 36
    .line 37
    move-result-object v2

    .line 38
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/SearchAidlRequest;->getUserHandle()Landroid/os/UserHandle;

    .line 39
    .line 40
    .line 41
    move-result-object v4

    .line 42
    invoke-virtual {v1, v2, v4, v3}, Lcom/android/server/appsearch/util/ServiceImplHelper;->verifyIncomingCallWithCallback(Landroid/app/appsearch/aidl/AppSearchAttributionSource;Landroid/os/UserHandle;Landroid/app/appsearch/aidl/IAppSearchResultCallback;)Landroid/os/UserHandle;

    .line 43
    .line 44
    .line 45
    move-result-object v2

    .line 46
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/SearchAidlRequest;->getCallerAttributionSource()Landroid/app/appsearch/aidl/AppSearchAttributionSource;

    .line 47
    .line 48
    .line 49
    move-result-object v1

    .line 50
    invoke-virtual {v1}, Landroid/app/appsearch/aidl/AppSearchAttributionSource;->getPackageName()Ljava/lang/String;

    .line 51
    .line 52
    .line 53
    move-result-object v15

    .line 54
    if-nez v2, :cond_39

    .line 55
    .line 56
    goto/16 :goto_a8

    .line 57
    .line 58
    :cond_39
    iget-object v1, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 59
    .line 60
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/SearchAidlRequest;->getDatabaseName()Ljava/lang/String;

    .line 61
    .line 62
    .line 63
    move-result-object v3

    .line 64
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/SearchAidlRequest;->getBinderCallStartTimeMillis()J

    .line 65
    .line 66
    .line 67
    move-result-wide v7

    .line 68
    const/4 v11, 0x1

    .line 69
    const/16 v4, 0x9

    .line 70
    .line 71
    move-object/from16 v5, p2

    .line 72
    .line 73
    move-object v6, v2

    .line 74
    move-object v2, v15

    .line 75
    move-wide/from16 v9, v21

    .line 76
    .line 77
    invoke-static/range {v1 .. v11}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$mcheckCallDenied(Lcom/android/server/appsearch/AppSearchManagerService;Ljava/lang/String;Ljava/lang/String;ILandroid/app/appsearch/aidl/IAppSearchResultCallback;Landroid/os/UserHandle;JJI)Z

    .line 78
    .line 79
    .line 80
    move-result v1

    .line 81
    move-object v3, v5

    .line 82
    move-object v2, v6

    .line 83
    if-eqz v1, :cond_55

    .line 84
    .line 85
    goto :goto_a8

    .line 86
    :cond_55
    new-instance v1, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 87
    .line 88
    invoke-direct {v1}, Landroid/app/appsearch/stats/BaseStats$Builder;-><init>()V

    .line 89
    .line 90
    .line 91
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 92
    .line 93
    .line 94
    move-result-wide v7

    .line 95
    iget-object v4, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 96
    .line 97
    invoke-static {v4}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmExecutorManager(Lcom/android/server/appsearch/AppSearchManagerService;)Lcom/android/server/appsearch/util/ExecutorManager;

    .line 98
    .line 99
    .line 100
    move-result-object v4

    .line 101
    new-instance v6, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;

    .line 102
    .line 103
    const/4 v5, 0x2

    .line 104
    invoke-direct {v6, v5}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;-><init>(I)V

    .line 105
    .line 106
    .line 107
    iput-object v0, v6, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$0:Lcom/android/server/appsearch/AppSearchManagerService$Stub;

    .line 108
    .line 109
    iput-object v2, v6, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$1:Landroid/os/UserHandle;

    .line 110
    .line 111
    iput-object v15, v6, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$3:Ljava/lang/String;

    .line 112
    .line 113
    move-object/from16 v11, p1

    .line 114
    .line 115
    iput-object v11, v6, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$2:Ljava/lang/Object;

    .line 116
    .line 117
    iput-object v1, v6, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$4:Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 118
    .line 119
    iput-object v3, v6, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$5:Ljava/lang/Object;

    .line 120
    .line 121
    iput-wide v9, v6, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$6:J

    .line 122
    .line 123
    iput-wide v12, v6, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$7:J

    .line 124
    .line 125
    iput-wide v7, v6, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$8:J

    .line 126
    .line 127
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 128
    .line 129
    .line 130
    const/16 v5, 0x9

    .line 131
    .line 132
    move-object v1, v4

    .line 133
    move-object v4, v15

    .line 134
    invoke-virtual/range {v1 .. v6}, Lcom/android/server/appsearch/util/ExecutorManager;->executeLambdaForUserAsync(Landroid/os/UserHandle;Landroid/app/appsearch/aidl/IAppSearchResultCallback;Ljava/lang/String;ILjava/lang/Runnable;)Z

    .line 135
    .line 136
    .line 137
    move-result v1

    .line 138
    if-nez v1, :cond_a8

    .line 139
    .line 140
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 141
    .line 142
    .line 143
    move-result-wide v3

    .line 144
    sub-long/2addr v3, v7

    .line 145
    long-to-int v1, v3

    .line 146
    iget-object v14, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 147
    .line 148
    invoke-virtual {v11}, Landroid/app/appsearch/aidl/SearchAidlRequest;->getDatabaseName()Ljava/lang/String;

    .line 149
    .line 150
    .line 151
    move-result-object v16

    .line 152
    invoke-virtual {v11}, Landroid/app/appsearch/aidl/SearchAidlRequest;->getBinderCallStartTimeMillis()J

    .line 153
    .line 154
    .line 155
    move-result-wide v19

    .line 156
    const/16 v24, 0x1

    .line 157
    .line 158
    const/16 v17, 0x9

    .line 159
    .line 160
    move/from16 v23, v1

    .line 161
    .line 162
    move-object/from16 v18, v2

    .line 163
    .line 164
    move-wide/from16 v21, v9

    .line 165
    .line 166
    invoke-static/range {v14 .. v24}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$mlogRateLimitedOrCallDeniedCallStats(Lcom/android/server/appsearch/AppSearchManagerService;Ljava/lang/String;Ljava/lang/String;ILandroid/os/UserHandle;JJII)V

    .line 167
    .line 168
    .line 169
    :cond_a8
    :goto_a8
    return-void
.end method

.method public final searchSuggestion(Landroid/app/appsearch/aidl/SearchSuggestionAidlRequest;Landroid/app/appsearch/aidl/IAppSearchResultCallback;)V
    .registers 19

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v3, p2

    .line 4
    .line 5
    invoke-static/range {p1 .. p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 6
    .line 7
    .line 8
    invoke-static {v3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 9
    .line 10
    .line 11
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 12
    .line 13
    .line 14
    move-result-wide v12

    .line 15
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 16
    .line 17
    .line 18
    move-result-wide v7

    .line 19
    iget-object v1, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 20
    .line 21
    invoke-static {v1}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmServiceImplHelper(Lcom/android/server/appsearch/AppSearchManagerService;)Lcom/android/server/appsearch/util/ServiceImplHelper;

    .line 22
    .line 23
    .line 24
    move-result-object v1

    .line 25
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/SearchSuggestionAidlRequest;->getCallerAttributionSource()Landroid/app/appsearch/aidl/AppSearchAttributionSource;

    .line 26
    .line 27
    .line 28
    move-result-object v2

    .line 29
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/SearchSuggestionAidlRequest;->getUserHandle()Landroid/os/UserHandle;

    .line 30
    .line 31
    .line 32
    move-result-object v4

    .line 33
    invoke-virtual {v1, v2, v4, v3}, Lcom/android/server/appsearch/util/ServiceImplHelper;->verifyIncomingCallWithCallback(Landroid/app/appsearch/aidl/AppSearchAttributionSource;Landroid/os/UserHandle;Landroid/app/appsearch/aidl/IAppSearchResultCallback;)Landroid/os/UserHandle;

    .line 34
    .line 35
    .line 36
    move-result-object v2

    .line 37
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/SearchSuggestionAidlRequest;->getCallerAttributionSource()Landroid/app/appsearch/aidl/AppSearchAttributionSource;

    .line 38
    .line 39
    .line 40
    move-result-object v1

    .line 41
    invoke-virtual {v1}, Landroid/app/appsearch/aidl/AppSearchAttributionSource;->getPackageName()Ljava/lang/String;

    .line 42
    .line 43
    .line 44
    move-result-object v1

    .line 45
    if-nez v2, :cond_30

    .line 46
    .line 47
    goto/16 :goto_a4

    .line 48
    .line 49
    :cond_30
    move-object v4, v1

    .line 50
    iget-object v1, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 51
    .line 52
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/SearchSuggestionAidlRequest;->getDatabaseName()Ljava/lang/String;

    .line 53
    .line 54
    .line 55
    move-result-object v3

    .line 56
    move-wide v9, v7

    .line 57
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/SearchSuggestionAidlRequest;->getBinderCallStartTimeMillis()J

    .line 58
    .line 59
    .line 60
    move-result-wide v7

    .line 61
    const/4 v11, 0x1

    .line 62
    move-object v6, v2

    .line 63
    move-object v2, v4

    .line 64
    const/16 v4, 0x18

    .line 65
    .line 66
    move-object/from16 v5, p2

    .line 67
    .line 68
    invoke-static/range {v1 .. v11}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$mcheckCallDenied(Lcom/android/server/appsearch/AppSearchManagerService;Ljava/lang/String;Ljava/lang/String;ILandroid/app/appsearch/aidl/IAppSearchResultCallback;Landroid/os/UserHandle;JJI)Z

    .line 69
    .line 70
    .line 71
    move-result v1

    .line 72
    move-object v3, v5

    .line 73
    if-eqz v1, :cond_4b

    .line 74
    .line 75
    goto :goto_a4

    .line 76
    :cond_4b
    new-instance v1, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 77
    .line 78
    invoke-direct {v1}, Landroid/app/appsearch/stats/BaseStats$Builder;-><init>()V

    .line 79
    .line 80
    .line 81
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 82
    .line 83
    .line 84
    move-result-wide v7

    .line 85
    iget-object v4, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 86
    .line 87
    invoke-static {v4}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmExecutorManager(Lcom/android/server/appsearch/AppSearchManagerService;)Lcom/android/server/appsearch/util/ExecutorManager;

    .line 88
    .line 89
    .line 90
    move-result-object v4

    .line 91
    new-instance v5, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;

    .line 92
    .line 93
    const/4 v11, 0x1

    .line 94
    invoke-direct {v5, v11}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;-><init>(I)V

    .line 95
    .line 96
    .line 97
    iput-object v0, v5, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$0:Lcom/android/server/appsearch/AppSearchManagerService$Stub;

    .line 98
    .line 99
    iput-object v6, v5, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$1:Landroid/os/UserHandle;

    .line 100
    .line 101
    iput-object v2, v5, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$3:Ljava/lang/String;

    .line 102
    .line 103
    move-object/from16 v11, p1

    .line 104
    .line 105
    iput-object v11, v5, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$2:Ljava/lang/Object;

    .line 106
    .line 107
    iput-object v1, v5, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$4:Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 108
    .line 109
    iput-object v3, v5, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$5:Ljava/lang/Object;

    .line 110
    .line 111
    iput-wide v9, v5, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$6:J

    .line 112
    .line 113
    iput-wide v12, v5, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$7:J

    .line 114
    .line 115
    iput-wide v7, v5, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$8:J

    .line 116
    .line 117
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 118
    .line 119
    .line 120
    move-object v1, v2

    .line 121
    move-object v2, v6

    .line 122
    move-object v6, v5

    .line 123
    const/16 v5, 0x18

    .line 124
    .line 125
    move-object v14, v4

    .line 126
    move-object v4, v1

    .line 127
    move-object v1, v14

    .line 128
    invoke-virtual/range {v1 .. v6}, Lcom/android/server/appsearch/util/ExecutorManager;->executeLambdaForUserAsync(Landroid/os/UserHandle;Landroid/app/appsearch/aidl/IAppSearchResultCallback;Ljava/lang/String;ILjava/lang/Runnable;)Z

    .line 129
    .line 130
    .line 131
    move-result v1

    .line 132
    move-object v6, v2

    .line 133
    move-object v2, v4

    .line 134
    if-nez v1, :cond_a4

    .line 135
    .line 136
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 137
    .line 138
    .line 139
    move-result-wide v3

    .line 140
    sub-long/2addr v3, v7

    .line 141
    long-to-int v1, v3

    .line 142
    iget-object v0, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 143
    .line 144
    move-object v4, v2

    .line 145
    invoke-virtual {v11}, Landroid/app/appsearch/aidl/SearchSuggestionAidlRequest;->getDatabaseName()Ljava/lang/String;

    .line 146
    .line 147
    .line 148
    move-result-object v2

    .line 149
    invoke-virtual {v11}, Landroid/app/appsearch/aidl/SearchSuggestionAidlRequest;->getBinderCallStartTimeMillis()J

    .line 150
    .line 151
    .line 152
    move-result-wide v7

    .line 153
    move-wide v14, v9

    .line 154
    move v9, v1

    .line 155
    move-object v1, v4

    .line 156
    move-object v4, v6

    .line 157
    move-wide v5, v7

    .line 158
    move-wide v7, v14

    .line 159
    const/4 v10, 0x1

    .line 160
    const/16 v3, 0x18

    .line 161
    .line 162
    invoke-static/range {v0 .. v10}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$mlogRateLimitedOrCallDeniedCallStats(Lcom/android/server/appsearch/AppSearchManagerService;Ljava/lang/String;Ljava/lang/String;ILandroid/os/UserHandle;JJII)V

    .line 163
    .line 164
    .line 165
    :cond_a4
    :goto_a4
    return-void
.end method

.method public final setBlobVisibility(Landroid/app/appsearch/aidl/SetBlobVisibilityAidlRequest;Landroid/app/appsearch/aidl/IAppSearchResultCallback;)V
    .registers 20

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v3, p2

    .line 4
    .line 5
    invoke-static/range {p1 .. p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 6
    .line 7
    .line 8
    invoke-static {v3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 9
    .line 10
    .line 11
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 12
    .line 13
    .line 14
    move-result-wide v12

    .line 15
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 16
    .line 17
    .line 18
    move-result-wide v7

    .line 19
    iget-object v1, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 20
    .line 21
    invoke-static {v1}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmServiceImplHelper(Lcom/android/server/appsearch/AppSearchManagerService;)Lcom/android/server/appsearch/util/ServiceImplHelper;

    .line 22
    .line 23
    .line 24
    move-result-object v1

    .line 25
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/SetBlobVisibilityAidlRequest;->getCallerAttributionSource()Landroid/app/appsearch/aidl/AppSearchAttributionSource;

    .line 26
    .line 27
    .line 28
    move-result-object v2

    .line 29
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/SetBlobVisibilityAidlRequest;->getUserHandle()Landroid/os/UserHandle;

    .line 30
    .line 31
    .line 32
    move-result-object v4

    .line 33
    invoke-virtual {v1, v2, v4, v3}, Lcom/android/server/appsearch/util/ServiceImplHelper;->verifyIncomingCallWithCallback(Landroid/app/appsearch/aidl/AppSearchAttributionSource;Landroid/os/UserHandle;Landroid/app/appsearch/aidl/IAppSearchResultCallback;)Landroid/os/UserHandle;

    .line 34
    .line 35
    .line 36
    move-result-object v2

    .line 37
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/SetBlobVisibilityAidlRequest;->getCallerAttributionSource()Landroid/app/appsearch/aidl/AppSearchAttributionSource;

    .line 38
    .line 39
    .line 40
    move-result-object v1

    .line 41
    invoke-virtual {v1}, Landroid/app/appsearch/aidl/AppSearchAttributionSource;->getPackageName()Ljava/lang/String;

    .line 42
    .line 43
    .line 44
    move-result-object v1

    .line 45
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/SetBlobVisibilityAidlRequest;->getCallingDatabaseName()Ljava/lang/String;

    .line 46
    .line 47
    .line 48
    move-result-object v3

    .line 49
    if-nez v2, :cond_34

    .line 50
    .line 51
    goto/16 :goto_a1

    .line 52
    .line 53
    :cond_34
    move-object v4, v1

    .line 54
    iget-object v1, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 55
    .line 56
    move-wide v9, v7

    .line 57
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/SetBlobVisibilityAidlRequest;->getBinderCallStartTimeMillis()J

    .line 58
    .line 59
    .line 60
    move-result-wide v7

    .line 61
    const/4 v11, 0x1

    .line 62
    move-object v6, v2

    .line 63
    move-object v2, v4

    .line 64
    const/16 v4, 0x25

    .line 65
    .line 66
    move-object/from16 v5, p2

    .line 67
    .line 68
    invoke-static/range {v1 .. v11}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$mcheckCallDenied(Lcom/android/server/appsearch/AppSearchManagerService;Ljava/lang/String;Ljava/lang/String;ILandroid/app/appsearch/aidl/IAppSearchResultCallback;Landroid/os/UserHandle;JJI)Z

    .line 69
    .line 70
    .line 71
    move-result v1

    .line 72
    move-object v4, v3

    .line 73
    move-object v3, v5

    .line 74
    if-eqz v1, :cond_4c

    .line 75
    .line 76
    goto :goto_a1

    .line 77
    :cond_4c
    new-instance v1, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 78
    .line 79
    invoke-direct {v1}, Landroid/app/appsearch/stats/BaseStats$Builder;-><init>()V

    .line 80
    .line 81
    .line 82
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 83
    .line 84
    .line 85
    move-result-wide v7

    .line 86
    iget-object v5, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 87
    .line 88
    invoke-static {v5}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmExecutorManager(Lcom/android/server/appsearch/AppSearchManagerService;)Lcom/android/server/appsearch/util/ExecutorManager;

    .line 89
    .line 90
    .line 91
    move-result-object v5

    .line 92
    new-instance v11, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda3;

    .line 93
    .line 94
    const/4 v14, 0x2

    .line 95
    invoke-direct {v11, v14}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda3;-><init>(I)V

    .line 96
    .line 97
    .line 98
    iput-object v0, v11, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda3;->f$0:Lcom/android/server/appsearch/AppSearchManagerService$Stub;

    .line 99
    .line 100
    iput-object v6, v11, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda3;->f$1:Landroid/os/UserHandle;

    .line 101
    .line 102
    move-object/from16 v14, p1

    .line 103
    .line 104
    iput-object v14, v11, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda3;->f$2:Ljava/lang/Object;

    .line 105
    .line 106
    iput-object v2, v11, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda3;->f$3:Ljava/lang/String;

    .line 107
    .line 108
    iput-object v4, v11, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda3;->f$4:Ljava/lang/String;

    .line 109
    .line 110
    iput-object v1, v11, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda3;->f$5:Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 111
    .line 112
    iput-object v3, v11, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda3;->f$6:Landroid/app/appsearch/aidl/IAppSearchResultCallback;

    .line 113
    .line 114
    iput-wide v9, v11, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda3;->f$7:J

    .line 115
    .line 116
    iput-wide v12, v11, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda3;->f$8:J

    .line 117
    .line 118
    iput-wide v7, v11, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda3;->f$9:J

    .line 119
    .line 120
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 121
    .line 122
    .line 123
    move-object v1, v5

    .line 124
    const/16 v5, 0x25

    .line 125
    .line 126
    move-object v4, v2

    .line 127
    move-object v2, v6

    .line 128
    move-object v6, v11

    .line 129
    invoke-virtual/range {v1 .. v6}, Lcom/android/server/appsearch/util/ExecutorManager;->executeLambdaForUserAsync(Landroid/os/UserHandle;Landroid/app/appsearch/aidl/IAppSearchResultCallback;Ljava/lang/String;ILjava/lang/Runnable;)Z

    .line 130
    .line 131
    .line 132
    move-result v1

    .line 133
    move-object v6, v2

    .line 134
    move-object v2, v4

    .line 135
    if-nez v1, :cond_a1

    .line 136
    .line 137
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 138
    .line 139
    .line 140
    move-result-wide v3

    .line 141
    sub-long/2addr v3, v7

    .line 142
    long-to-int v1, v3

    .line 143
    iget-object v0, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 144
    .line 145
    invoke-virtual {v14}, Landroid/app/appsearch/aidl/SetBlobVisibilityAidlRequest;->getBinderCallStartTimeMillis()J

    .line 146
    .line 147
    .line 148
    move-result-wide v3

    .line 149
    move-wide v7, v9

    .line 150
    const/4 v10, 0x1

    .line 151
    move v9, v1

    .line 152
    move-object v1, v2

    .line 153
    const/4 v2, 0x0

    .line 154
    move-wide v15, v3

    .line 155
    move-object v4, v6

    .line 156
    move-wide v5, v15

    .line 157
    const/16 v3, 0x25

    .line 158
    .line 159
    invoke-static/range {v0 .. v10}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$mlogRateLimitedOrCallDeniedCallStats(Lcom/android/server/appsearch/AppSearchManagerService;Ljava/lang/String;Ljava/lang/String;ILandroid/os/UserHandle;JJII)V

    .line 160
    .line 161
    .line 162
    :cond_a1
    :goto_a1
    return-void
.end method

.method public final setSchema(Landroid/app/appsearch/aidl/SetSchemaAidlRequest;Landroid/app/appsearch/aidl/IAppSearchResultCallback;)V
    .registers 28

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v3, p2

    .line 4
    .line 5
    invoke-static/range {p1 .. p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 6
    .line 7
    .line 8
    invoke-static {v3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 9
    .line 10
    .line 11
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 12
    .line 13
    .line 14
    move-result-wide v12

    .line 15
    iget-object v1, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 16
    .line 17
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/SetSchemaAidlRequest;->getSchemas()Ljava/util/List;

    .line 18
    .line 19
    .line 20
    move-result-object v2

    .line 21
    invoke-static {v1, v2}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$mcheckUnsupportedEmbeddingUse(Lcom/android/server/appsearch/AppSearchManagerService;Ljava/util/List;)V

    .line 22
    .line 23
    .line 24
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 25
    .line 26
    .line 27
    move-result-wide v21

    .line 28
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 29
    .line 30
    .line 31
    move-result-wide v14

    .line 32
    iget-object v1, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 33
    .line 34
    invoke-static {v1}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmServiceImplHelper(Lcom/android/server/appsearch/AppSearchManagerService;)Lcom/android/server/appsearch/util/ServiceImplHelper;

    .line 35
    .line 36
    .line 37
    move-result-object v1

    .line 38
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/SetSchemaAidlRequest;->getCallerAttributionSource()Landroid/app/appsearch/aidl/AppSearchAttributionSource;

    .line 39
    .line 40
    .line 41
    move-result-object v2

    .line 42
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/SetSchemaAidlRequest;->getUserHandle()Landroid/os/UserHandle;

    .line 43
    .line 44
    .line 45
    move-result-object v4

    .line 46
    invoke-virtual {v1, v2, v4, v3}, Lcom/android/server/appsearch/util/ServiceImplHelper;->verifyIncomingCallWithCallback(Landroid/app/appsearch/aidl/AppSearchAttributionSource;Landroid/os/UserHandle;Landroid/app/appsearch/aidl/IAppSearchResultCallback;)Landroid/os/UserHandle;

    .line 47
    .line 48
    .line 49
    move-result-object v2

    .line 50
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/SetSchemaAidlRequest;->getCallerAttributionSource()Landroid/app/appsearch/aidl/AppSearchAttributionSource;

    .line 51
    .line 52
    .line 53
    move-result-object v1

    .line 54
    invoke-virtual {v1}, Landroid/app/appsearch/aidl/AppSearchAttributionSource;->getPackageName()Ljava/lang/String;

    .line 55
    .line 56
    .line 57
    move-result-object v4

    .line 58
    if-nez v2, :cond_3d

    .line 59
    .line 60
    goto/16 :goto_bb

    .line 61
    .line 62
    :cond_3d
    iget-object v1, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 63
    .line 64
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/SetSchemaAidlRequest;->getDatabaseName()Ljava/lang/String;

    .line 65
    .line 66
    .line 67
    move-result-object v3

    .line 68
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/SetSchemaAidlRequest;->getBinderCallStartTimeMillis()J

    .line 69
    .line 70
    .line 71
    move-result-wide v7

    .line 72
    const/4 v11, 0x1

    .line 73
    move-object/from16 v18, v2

    .line 74
    .line 75
    move-object v2, v4

    .line 76
    const/4 v4, 0x2

    .line 77
    move-object/from16 v5, p2

    .line 78
    .line 79
    move-object/from16 v6, v18

    .line 80
    .line 81
    move-wide/from16 v9, v21

    .line 82
    .line 83
    invoke-static/range {v1 .. v11}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$mcheckCallDenied(Lcom/android/server/appsearch/AppSearchManagerService;Ljava/lang/String;Ljava/lang/String;ILandroid/app/appsearch/aidl/IAppSearchResultCallback;Landroid/os/UserHandle;JJI)Z

    .line 84
    .line 85
    .line 86
    move-result v1

    .line 87
    move-object v4, v2

    .line 88
    move-object v3, v5

    .line 89
    move-object v2, v6

    .line 90
    if-eqz v1, :cond_5c

    .line 91
    .line 92
    goto :goto_bb

    .line 93
    :cond_5c
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 94
    .line 95
    .line 96
    move-result-wide v5

    .line 97
    new-instance v1, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 98
    .line 99
    invoke-direct {v1}, Landroid/app/appsearch/stats/BaseStats$Builder;-><init>()V

    .line 100
    .line 101
    .line 102
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 103
    .line 104
    .line 105
    move-result-wide v7

    .line 106
    iget-object v11, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 107
    .line 108
    invoke-static {v11}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmExecutorManager(Lcom/android/server/appsearch/AppSearchManagerService;)Lcom/android/server/appsearch/util/ExecutorManager;

    .line 109
    .line 110
    .line 111
    move-result-object v11

    .line 112
    move-object/from16 v16, v11

    .line 113
    .line 114
    new-instance v11, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda10;

    .line 115
    .line 116
    invoke-direct {v11}, Ljava/lang/Object;-><init>()V

    .line 117
    .line 118
    .line 119
    iput-object v0, v11, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda10;->f$0:Lcom/android/server/appsearch/AppSearchManagerService$Stub;

    .line 120
    .line 121
    iput-object v4, v11, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda10;->f$1:Ljava/lang/String;

    .line 122
    .line 123
    move-object/from16 v0, p1

    .line 124
    .line 125
    iput-object v0, v11, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda10;->f$2:Landroid/app/appsearch/aidl/SetSchemaAidlRequest;

    .line 126
    .line 127
    iput-object v2, v11, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda10;->f$3:Landroid/os/UserHandle;

    .line 128
    .line 129
    iput-object v1, v11, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda10;->f$4:Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 130
    .line 131
    iput-object v3, v11, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda10;->f$5:Landroid/app/appsearch/aidl/IAppSearchResultCallback;

    .line 132
    .line 133
    iput-wide v5, v11, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda10;->f$6:J

    .line 134
    .line 135
    iput-wide v14, v11, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda10;->f$7:J

    .line 136
    .line 137
    iput-wide v7, v11, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda10;->f$8:J

    .line 138
    .line 139
    iput-wide v9, v11, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda10;->f$9:J

    .line 140
    .line 141
    iput-wide v12, v11, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda10;->f$10:J

    .line 142
    .line 143
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 144
    .line 145
    .line 146
    const/4 v5, 0x2

    .line 147
    move-object v6, v11

    .line 148
    move-object/from16 v1, v16

    .line 149
    .line 150
    invoke-virtual/range {v1 .. v6}, Lcom/android/server/appsearch/util/ExecutorManager;->executeLambdaForUserAsync(Landroid/os/UserHandle;Landroid/app/appsearch/aidl/IAppSearchResultCallback;Ljava/lang/String;ILjava/lang/Runnable;)Z

    .line 151
    .line 152
    .line 153
    move-result v1

    .line 154
    if-nez v1, :cond_bb

    .line 155
    .line 156
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 157
    .line 158
    .line 159
    move-result-wide v5

    .line 160
    sub-long/2addr v5, v7

    .line 161
    long-to-int v1, v5

    .line 162
    move-object/from16 v3, p0

    .line 163
    .line 164
    iget-object v14, v3, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 165
    .line 166
    invoke-virtual {v0}, Landroid/app/appsearch/aidl/SetSchemaAidlRequest;->getDatabaseName()Ljava/lang/String;

    .line 167
    .line 168
    .line 169
    move-result-object v16

    .line 170
    invoke-virtual {v0}, Landroid/app/appsearch/aidl/SetSchemaAidlRequest;->getBinderCallStartTimeMillis()J

    .line 171
    .line 172
    .line 173
    move-result-wide v19

    .line 174
    const/16 v24, 0x1

    .line 175
    .line 176
    const/16 v17, 0x2

    .line 177
    .line 178
    move/from16 v23, v1

    .line 179
    .line 180
    move-object/from16 v18, v2

    .line 181
    .line 182
    move-object v15, v4

    .line 183
    move-wide/from16 v21, v9

    .line 184
    .line 185
    invoke-static/range {v14 .. v24}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$mlogRateLimitedOrCallDeniedCallStats(Lcom/android/server/appsearch/AppSearchManagerService;Ljava/lang/String;Ljava/lang/String;ILandroid/os/UserHandle;JJII)V

    .line 186
    .line 187
    .line 188
    :cond_bb
    :goto_bb
    return-void
.end method

.method public final unregisterObserverCallback(Landroid/app/appsearch/aidl/UnregisterObserverCallbackAidlRequest;Landroid/app/appsearch/aidl/IAppSearchObserverProxy;)Landroid/app/appsearch/aidl/AppSearchResultParcel;
    .registers 18

    .line 1
    invoke-static/range {p1 .. p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    invoke-static/range {p2 .. p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 5
    .line 6
    .line 7
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 8
    .line 9
    .line 10
    move-result-wide v1

    .line 11
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 12
    .line 13
    .line 14
    move-result-wide v9

    .line 15
    const/4 v11, 0x1

    .line 16
    const/16 v12, 0x1d

    .line 17
    .line 18
    const/4 v13, 0x0

    .line 19
    const/4 v14, 0x0

    .line 20
    :try_start_13
    iget-object v0, p0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 21
    .line 22
    invoke-static {v0}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmServiceImplHelper(Lcom/android/server/appsearch/AppSearchManagerService;)Lcom/android/server/appsearch/util/ServiceImplHelper;

    .line 23
    .line 24
    .line 25
    move-result-object v0

    .line 26
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/UnregisterObserverCallbackAidlRequest;->getCallerAttributionSource()Landroid/app/appsearch/aidl/AppSearchAttributionSource;

    .line 27
    .line 28
    .line 29
    move-result-object v3

    .line 30
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/UnregisterObserverCallbackAidlRequest;->getUserHandle()Landroid/os/UserHandle;

    .line 31
    .line 32
    .line 33
    move-result-object v4

    .line 34
    invoke-virtual {v0, v3, v4}, Lcom/android/server/appsearch/util/ServiceImplHelper;->verifyIncomingCall(Landroid/app/appsearch/aidl/AppSearchAttributionSource;Landroid/os/UserHandle;)Landroid/os/UserHandle;

    .line 35
    .line 36
    .line 37
    move-result-object v6

    .line 38
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/UnregisterObserverCallbackAidlRequest;->getCallerAttributionSource()Landroid/app/appsearch/aidl/AppSearchAttributionSource;

    .line 39
    .line 40
    .line 41
    move-result-object v0

    .line 42
    invoke-virtual {v0}, Landroid/app/appsearch/aidl/AppSearchAttributionSource;->getPackageName()Ljava/lang/String;

    .line 43
    .line 44
    .line 45
    move-result-object v4

    .line 46
    iget-object v3, p0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 47
    .line 48
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/UnregisterObserverCallbackAidlRequest;->getBinderCallStartTimeMillis()J

    .line 49
    .line 50
    .line 51
    move-result-wide v7

    .line 52
    const/16 v5, 0x1d

    .line 53
    .line 54
    invoke-static/range {v3 .. v10}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$mcheckCallDenied(Lcom/android/server/appsearch/AppSearchManagerService;Ljava/lang/String;ILandroid/os/UserHandle;JJ)Z

    .line 55
    .line 56
    .line 57
    move-result v0

    .line 58
    if-eqz v0, :cond_51

    .line 59
    .line 60
    const/16 p0, 0x9

    .line 61
    .line 62
    invoke-static {p0, v14}, Landroid/app/appsearch/AppSearchResult;->newFailedResult(ILjava/lang/String;)Landroid/app/appsearch/AppSearchResult;

    .line 63
    .line 64
    .line 65
    move-result-object p0

    .line 66
    invoke-static {p0}, Landroid/app/appsearch/aidl/AppSearchResultParcel;->fromFailedResult(Landroid/app/appsearch/AppSearchResult;)Landroid/app/appsearch/aidl/AppSearchResultParcel;

    .line 67
    .line 68
    .line 69
    move-result-object p0

    .line 70
    return-object p0

    .line 71
    :catchall_46
    move-exception v0

    .line 72
    move-object p0, v0

    .line 73
    move v0, v13

    .line 74
    move v11, v0

    .line 75
    goto/16 :goto_12c

    .line 76
    .line 77
    :catch_4c
    move-exception v0

    .line 78
    move-object p0, v0

    .line 79
    move v5, v13

    .line 80
    goto/16 :goto_d7

    .line 81
    .line 82
    :cond_51
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    .line 83
    .line 84
    .line 85
    move-result-wide v3
    :try_end_55
    .catch Ljava/lang/RuntimeException; {:try_start_13 .. :try_end_55} :catch_4c
    .catch Ljava/lang/InterruptedException; {:try_start_13 .. :try_end_55} :catch_4c
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_13 .. :try_end_55} :catch_4c
    .catchall {:try_start_13 .. :try_end_55} :catchall_46

    .line 86
    :try_start_55
    iget-object p0, p0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 87
    .line 88
    invoke-static {p0}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmAppSearchUserInstanceManager(Lcom/android/server/appsearch/AppSearchManagerService;)Lcom/android/server/appsearch/AppSearchUserInstanceManager;

    .line 89
    .line 90
    .line 91
    move-result-object p0

    .line 92
    invoke-virtual {p0, v6}, Lcom/android/server/appsearch/AppSearchUserInstanceManager;->getUserInstance(Landroid/os/UserHandle;)Lcom/android/server/appsearch/AppSearchUserInstance;

    .line 93
    .line 94
    .line 95
    move-result-object v14

    .line 96
    iget-object p0, v14, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 97
    .line 98
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/UnregisterObserverCallbackAidlRequest;->getObservedPackage()Ljava/lang/String;

    .line 99
    .line 100
    .line 101
    move-result-object v0

    .line 102
    new-instance v5, Lcom/android/server/appsearch/observer/AppSearchObserverProxy;

    .line 103
    .line 104
    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    .line 105
    .line 106
    .line 107
    move-object/from16 v6, p2

    .line 108
    .line 109
    iput-object v6, v5, Lcom/android/server/appsearch/observer/AppSearchObserverProxy;->mStub:Landroid/app/appsearch/aidl/IAppSearchObserverProxy;

    .line 110
    .line 111
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 112
    .line 113
    .line 114
    invoke-virtual {p0, v0, v5}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->unregisterObserverCallback(Ljava/lang/String;Landroid/app/appsearch/observer/ObserverCallback;)V
    :try_end_74
    .catchall {:try_start_55 .. :try_end_74} :catchall_ca

    .line 115
    .line 116
    .line 117
    :try_start_74
    invoke-static {}, Landroid/app/appsearch/aidl/AppSearchResultParcel;->fromVoid()Landroid/app/appsearch/aidl/AppSearchResultParcel;

    .line 118
    .line 119
    .line 120
    move-result-object p0
    :try_end_78
    .catchall {:try_start_74 .. :try_end_78} :catchall_c6

    .line 121
    :try_start_78
    invoke-static {v3, v4}, Landroid/os/Binder;->restoreCallingIdentity(J)V
    :try_end_7b
    .catch Ljava/lang/RuntimeException; {:try_start_78 .. :try_end_7b} :catch_c2
    .catch Ljava/lang/InterruptedException; {:try_start_78 .. :try_end_7b} :catch_c2
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_78 .. :try_end_7b} :catch_c2
    .catchall {:try_start_78 .. :try_end_7b} :catchall_bd

    .line 122
    .line 123
    .line 124
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/UnregisterObserverCallbackAidlRequest;->getBinderCallStartTimeMillis()J

    .line 125
    .line 126
    .line 127
    move-result-wide v3

    .line 128
    sub-long v3, v9, v3

    .line 129
    .line 130
    long-to-int v0, v3

    .line 131
    mul-int/lit8 v0, v0, 0x2

    .line 132
    .line 133
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 134
    .line 135
    .line 136
    move-result-wide v3

    .line 137
    sub-long/2addr v3, v9

    .line 138
    long-to-int v3, v3

    .line 139
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/UnregisterObserverCallbackAidlRequest;->getCallerAttributionSource()Landroid/app/appsearch/aidl/AppSearchAttributionSource;

    .line 140
    .line 141
    .line 142
    move-result-object v4

    .line 143
    invoke-virtual {v4}, Landroid/app/appsearch/aidl/AppSearchAttributionSource;->getPackageName()Ljava/lang/String;

    .line 144
    .line 145
    .line 146
    move-result-object v4

    .line 147
    iget-object v5, v14, Lcom/android/server/appsearch/AppSearchUserInstance;->mLogger:Lcom/android/server/appsearch/InternalAppSearchLogger;

    .line 148
    .line 149
    new-instance v6, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 150
    .line 151
    invoke-direct {v6}, Landroid/app/appsearch/stats/BaseStats$Builder;-><init>()V

    .line 152
    .line 153
    .line 154
    iput-object v4, v6, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mPackageName:Ljava/lang/String;

    .line 155
    .line 156
    iput v13, v6, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mStatusCode:I

    .line 157
    .line 158
    iput v3, v6, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mTotalLatencyMillis:I

    .line 159
    .line 160
    iput-wide v1, v6, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallReceivedTimestampMillis:J

    .line 161
    .line 162
    iput v12, v6, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallType:I

    .line 163
    .line 164
    iput v0, v6, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mEstimatedBinderLatencyMillis:I

    .line 165
    .line 166
    iput v11, v6, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsSucceeded:I

    .line 167
    .line 168
    iput v13, v6, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsFailed:I

    .line 169
    .line 170
    iget-object v0, v14, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 171
    .line 172
    iget-boolean v0, v0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIsVMEnabled:Z

    .line 173
    .line 174
    invoke-virtual {v6, v0}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLaunchVMEnabled(Z)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 175
    .line 176
    .line 177
    move-result-object v0

    .line 178
    check-cast v0, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 179
    .line 180
    invoke-static {v0, v0}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticOutline0;->m(Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Lcom/android/server/appsearch/external/localstorage/stats/CallStats;

    .line 181
    .line 182
    .line 183
    move-result-object v0

    .line 184
    check-cast v5, Lcom/android/server/appsearch/stats/PlatformLogger;

    .line 185
    .line 186
    invoke-virtual {v5, v0}, Lcom/android/server/appsearch/stats/PlatformLogger;->logStats(Lcom/android/server/appsearch/external/localstorage/stats/CallStats;)V

    .line 187
    .line 188
    .line 189
    return-object p0

    .line 190
    :catchall_bd
    move-exception v0

    .line 191
    move-object p0, v0

    .line 192
    :goto_bf
    move v0, v13

    .line 193
    goto/16 :goto_12c

    .line 194
    .line 195
    :catch_c2
    move-exception v0

    .line 196
    move-object p0, v0

    .line 197
    move v5, v11

    .line 198
    goto :goto_d7

    .line 199
    :catchall_c6
    move-exception v0

    .line 200
    move-object p0, v0

    .line 201
    move v5, v11

    .line 202
    goto :goto_cd

    .line 203
    :catchall_ca
    move-exception v0

    .line 204
    move-object p0, v0

    .line 205
    move v5, v13

    .line 206
    :goto_cd
    :try_start_cd
    invoke-static {v3, v4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 207
    .line 208
    .line 209
    throw p0
    :try_end_d1
    .catch Ljava/lang/RuntimeException; {:try_start_cd .. :try_end_d1} :catch_d5
    .catch Ljava/lang/InterruptedException; {:try_start_cd .. :try_end_d1} :catch_d5
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_cd .. :try_end_d1} :catch_d5
    .catchall {:try_start_cd .. :try_end_d1} :catchall_d1

    .line 210
    :catchall_d1
    move-exception v0

    .line 211
    move-object p0, v0

    .line 212
    move v11, v5

    .line 213
    goto :goto_bf

    .line 214
    :catch_d5
    move-exception v0

    .line 215
    move-object p0, v0

    .line 216
    :goto_d7
    :try_start_d7
    invoke-static {p0}, Landroid/app/appsearch/AppSearchResult;->throwableToFailedResult(Ljava/lang/Throwable;)Landroid/app/appsearch/AppSearchResult;

    .line 217
    .line 218
    .line 219
    move-result-object p0

    .line 220
    invoke-virtual {p0}, Landroid/app/appsearch/AppSearchResult;->getResultCode()I

    .line 221
    .line 222
    .line 223
    move-result v13

    .line 224
    invoke-static {p0}, Landroid/app/appsearch/aidl/AppSearchResultParcel;->fromFailedResult(Landroid/app/appsearch/AppSearchResult;)Landroid/app/appsearch/aidl/AppSearchResultParcel;

    .line 225
    .line 226
    .line 227
    move-result-object p0
    :try_end_e3
    .catchall {:try_start_d7 .. :try_end_e3} :catchall_127

    .line 228
    if-eqz v14, :cond_126

    .line 229
    .line 230
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/UnregisterObserverCallbackAidlRequest;->getBinderCallStartTimeMillis()J

    .line 231
    .line 232
    .line 233
    move-result-wide v3

    .line 234
    sub-long v3, v9, v3

    .line 235
    .line 236
    long-to-int v0, v3

    .line 237
    mul-int/lit8 v0, v0, 0x2

    .line 238
    .line 239
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 240
    .line 241
    .line 242
    move-result-wide v3

    .line 243
    sub-long/2addr v3, v9

    .line 244
    long-to-int v3, v3

    .line 245
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/UnregisterObserverCallbackAidlRequest;->getCallerAttributionSource()Landroid/app/appsearch/aidl/AppSearchAttributionSource;

    .line 246
    .line 247
    .line 248
    move-result-object v4

    .line 249
    invoke-virtual {v4}, Landroid/app/appsearch/aidl/AppSearchAttributionSource;->getPackageName()Ljava/lang/String;

    .line 250
    .line 251
    .line 252
    move-result-object v4

    .line 253
    iget-object v6, v14, Lcom/android/server/appsearch/AppSearchUserInstance;->mLogger:Lcom/android/server/appsearch/InternalAppSearchLogger;

    .line 254
    .line 255
    new-instance v7, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 256
    .line 257
    invoke-direct {v7}, Landroid/app/appsearch/stats/BaseStats$Builder;-><init>()V

    .line 258
    .line 259
    .line 260
    iput-object v4, v7, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mPackageName:Ljava/lang/String;

    .line 261
    .line 262
    iput v13, v7, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mStatusCode:I

    .line 263
    .line 264
    iput v3, v7, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mTotalLatencyMillis:I

    .line 265
    .line 266
    iput-wide v1, v7, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallReceivedTimestampMillis:J

    .line 267
    .line 268
    iput v12, v7, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallType:I

    .line 269
    .line 270
    iput v0, v7, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mEstimatedBinderLatencyMillis:I

    .line 271
    .line 272
    iput v5, v7, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsSucceeded:I

    .line 273
    .line 274
    iput v11, v7, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsFailed:I

    .line 275
    .line 276
    iget-object v0, v14, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 277
    .line 278
    iget-boolean v0, v0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIsVMEnabled:Z

    .line 279
    .line 280
    invoke-virtual {v7, v0}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLaunchVMEnabled(Z)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 281
    .line 282
    .line 283
    move-result-object v0

    .line 284
    check-cast v0, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 285
    .line 286
    invoke-static {v0, v0}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticOutline0;->m(Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Lcom/android/server/appsearch/external/localstorage/stats/CallStats;

    .line 287
    .line 288
    .line 289
    move-result-object v0

    .line 290
    check-cast v6, Lcom/android/server/appsearch/stats/PlatformLogger;

    .line 291
    .line 292
    invoke-virtual {v6, v0}, Lcom/android/server/appsearch/stats/PlatformLogger;->logStats(Lcom/android/server/appsearch/external/localstorage/stats/CallStats;)V

    .line 293
    .line 294
    .line 295
    :cond_126
    return-object p0

    .line 296
    :catchall_127
    move-exception v0

    .line 297
    move-object p0, v0

    .line 298
    move v0, v13

    .line 299
    move v13, v11

    .line 300
    move v11, v5

    .line 301
    :goto_12c
    if-eqz v14, :cond_16f

    .line 302
    .line 303
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/UnregisterObserverCallbackAidlRequest;->getBinderCallStartTimeMillis()J

    .line 304
    .line 305
    .line 306
    move-result-wide v3

    .line 307
    sub-long v3, v9, v3

    .line 308
    .line 309
    long-to-int v3, v3

    .line 310
    mul-int/lit8 v3, v3, 0x2

    .line 311
    .line 312
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 313
    .line 314
    .line 315
    move-result-wide v4

    .line 316
    sub-long/2addr v4, v9

    .line 317
    long-to-int v4, v4

    .line 318
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/UnregisterObserverCallbackAidlRequest;->getCallerAttributionSource()Landroid/app/appsearch/aidl/AppSearchAttributionSource;

    .line 319
    .line 320
    .line 321
    move-result-object v5

    .line 322
    invoke-virtual {v5}, Landroid/app/appsearch/aidl/AppSearchAttributionSource;->getPackageName()Ljava/lang/String;

    .line 323
    .line 324
    .line 325
    move-result-object v5

    .line 326
    iget-object v6, v14, Lcom/android/server/appsearch/AppSearchUserInstance;->mLogger:Lcom/android/server/appsearch/InternalAppSearchLogger;

    .line 327
    .line 328
    new-instance v7, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 329
    .line 330
    invoke-direct {v7}, Landroid/app/appsearch/stats/BaseStats$Builder;-><init>()V

    .line 331
    .line 332
    .line 333
    iput-object v5, v7, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mPackageName:Ljava/lang/String;

    .line 334
    .line 335
    iput v0, v7, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mStatusCode:I

    .line 336
    .line 337
    iput v4, v7, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mTotalLatencyMillis:I

    .line 338
    .line 339
    iput-wide v1, v7, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallReceivedTimestampMillis:J

    .line 340
    .line 341
    iput v12, v7, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mCallType:I

    .line 342
    .line 343
    iput v3, v7, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mEstimatedBinderLatencyMillis:I

    .line 344
    .line 345
    iput v11, v7, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsSucceeded:I

    .line 346
    .line 347
    iput v13, v7, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;->mNumOperationsFailed:I

    .line 348
    .line 349
    iget-object v0, v14, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 350
    .line 351
    iget-boolean v0, v0, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIsVMEnabled:Z

    .line 352
    .line 353
    invoke-virtual {v7, v0}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLaunchVMEnabled(Z)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 354
    .line 355
    .line 356
    move-result-object v0

    .line 357
    check-cast v0, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 358
    .line 359
    invoke-static {v0, v0}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticOutline0;->m(Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Lcom/android/server/appsearch/external/localstorage/stats/CallStats;

    .line 360
    .line 361
    .line 362
    move-result-object v0

    .line 363
    check-cast v6, Lcom/android/server/appsearch/stats/PlatformLogger;

    .line 364
    .line 365
    invoke-virtual {v6, v0}, Lcom/android/server/appsearch/stats/PlatformLogger;->logStats(Lcom/android/server/appsearch/external/localstorage/stats/CallStats;)V

    .line 366
    .line 367
    .line 368
    :cond_16f
    throw p0
.end method

.method public final writeSearchResultsToFile(Landroid/app/appsearch/aidl/WriteSearchResultsToFileAidlRequest;Landroid/app/appsearch/aidl/IAppSearchResultCallback;)V
    .registers 28

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v3, p2

    .line 4
    .line 5
    invoke-static/range {p1 .. p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 6
    .line 7
    .line 8
    invoke-static {v3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 9
    .line 10
    .line 11
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 12
    .line 13
    .line 14
    move-result-wide v12

    .line 15
    iget-object v1, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 16
    .line 17
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/WriteSearchResultsToFileAidlRequest;->getSearchSpec()Landroid/app/appsearch/SearchSpec;

    .line 18
    .line 19
    .line 20
    move-result-object v2

    .line 21
    invoke-static {v1, v2}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$mcheckUnsupportedEmbeddingUse(Lcom/android/server/appsearch/AppSearchManagerService;Landroid/app/appsearch/SearchSpec;)V

    .line 22
    .line 23
    .line 24
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 25
    .line 26
    .line 27
    move-result-wide v21

    .line 28
    iget-object v1, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 29
    .line 30
    invoke-static {v1}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmServiceImplHelper(Lcom/android/server/appsearch/AppSearchManagerService;)Lcom/android/server/appsearch/util/ServiceImplHelper;

    .line 31
    .line 32
    .line 33
    move-result-object v1

    .line 34
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/WriteSearchResultsToFileAidlRequest;->getCallerAttributionSource()Landroid/app/appsearch/aidl/AppSearchAttributionSource;

    .line 35
    .line 36
    .line 37
    move-result-object v2

    .line 38
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/WriteSearchResultsToFileAidlRequest;->getUserHandle()Landroid/os/UserHandle;

    .line 39
    .line 40
    .line 41
    move-result-object v4

    .line 42
    invoke-virtual {v1, v2, v4, v3}, Lcom/android/server/appsearch/util/ServiceImplHelper;->verifyIncomingCallWithCallback(Landroid/app/appsearch/aidl/AppSearchAttributionSource;Landroid/os/UserHandle;Landroid/app/appsearch/aidl/IAppSearchResultCallback;)Landroid/os/UserHandle;

    .line 43
    .line 44
    .line 45
    move-result-object v2

    .line 46
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/WriteSearchResultsToFileAidlRequest;->getCallerAttributionSource()Landroid/app/appsearch/aidl/AppSearchAttributionSource;

    .line 47
    .line 48
    .line 49
    move-result-object v1

    .line 50
    invoke-virtual {v1}, Landroid/app/appsearch/aidl/AppSearchAttributionSource;->getPackageName()Ljava/lang/String;

    .line 51
    .line 52
    .line 53
    move-result-object v15

    .line 54
    if-nez v2, :cond_39

    .line 55
    .line 56
    goto/16 :goto_a8

    .line 57
    .line 58
    :cond_39
    iget-object v1, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 59
    .line 60
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/WriteSearchResultsToFileAidlRequest;->getDatabaseName()Ljava/lang/String;

    .line 61
    .line 62
    .line 63
    move-result-object v3

    .line 64
    invoke-virtual/range {p1 .. p1}, Landroid/app/appsearch/aidl/WriteSearchResultsToFileAidlRequest;->getBinderCallStartTimeMillis()J

    .line 65
    .line 66
    .line 67
    move-result-wide v7

    .line 68
    const/4 v11, 0x1

    .line 69
    const/16 v4, 0x16

    .line 70
    .line 71
    move-object/from16 v5, p2

    .line 72
    .line 73
    move-object v6, v2

    .line 74
    move-object v2, v15

    .line 75
    move-wide/from16 v9, v21

    .line 76
    .line 77
    invoke-static/range {v1 .. v11}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$mcheckCallDenied(Lcom/android/server/appsearch/AppSearchManagerService;Ljava/lang/String;Ljava/lang/String;ILandroid/app/appsearch/aidl/IAppSearchResultCallback;Landroid/os/UserHandle;JJI)Z

    .line 78
    .line 79
    .line 80
    move-result v1

    .line 81
    move-object v3, v5

    .line 82
    move-object v2, v6

    .line 83
    if-eqz v1, :cond_55

    .line 84
    .line 85
    goto :goto_a8

    .line 86
    :cond_55
    new-instance v1, Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 87
    .line 88
    invoke-direct {v1}, Landroid/app/appsearch/stats/BaseStats$Builder;-><init>()V

    .line 89
    .line 90
    .line 91
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 92
    .line 93
    .line 94
    move-result-wide v7

    .line 95
    iget-object v4, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 96
    .line 97
    invoke-static {v4}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$fgetmExecutorManager(Lcom/android/server/appsearch/AppSearchManagerService;)Lcom/android/server/appsearch/util/ExecutorManager;

    .line 98
    .line 99
    .line 100
    move-result-object v4

    .line 101
    new-instance v6, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;

    .line 102
    .line 103
    const/4 v5, 0x0

    .line 104
    invoke-direct {v6, v5}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;-><init>(I)V

    .line 105
    .line 106
    .line 107
    iput-object v0, v6, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$0:Lcom/android/server/appsearch/AppSearchManagerService$Stub;

    .line 108
    .line 109
    iput-object v2, v6, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$1:Landroid/os/UserHandle;

    .line 110
    .line 111
    move-object/from16 v11, p1

    .line 112
    .line 113
    iput-object v11, v6, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$2:Ljava/lang/Object;

    .line 114
    .line 115
    iput-object v15, v6, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$3:Ljava/lang/String;

    .line 116
    .line 117
    iput-object v1, v6, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$4:Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;

    .line 118
    .line 119
    iput-object v3, v6, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$5:Ljava/lang/Object;

    .line 120
    .line 121
    iput-wide v9, v6, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$6:J

    .line 122
    .line 123
    iput-wide v12, v6, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$7:J

    .line 124
    .line 125
    iput-wide v7, v6, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticLambda5;->f$8:J

    .line 126
    .line 127
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 128
    .line 129
    .line 130
    const/16 v5, 0x16

    .line 131
    .line 132
    move-object v1, v4

    .line 133
    move-object v4, v15

    .line 134
    invoke-virtual/range {v1 .. v6}, Lcom/android/server/appsearch/util/ExecutorManager;->executeLambdaForUserAsync(Landroid/os/UserHandle;Landroid/app/appsearch/aidl/IAppSearchResultCallback;Ljava/lang/String;ILjava/lang/Runnable;)Z

    .line 135
    .line 136
    .line 137
    move-result v1

    .line 138
    if-nez v1, :cond_a8

    .line 139
    .line 140
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 141
    .line 142
    .line 143
    move-result-wide v3

    .line 144
    sub-long/2addr v3, v7

    .line 145
    long-to-int v1, v3

    .line 146
    iget-object v14, v0, Lcom/android/server/appsearch/AppSearchManagerService$Stub;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 147
    .line 148
    invoke-virtual {v11}, Landroid/app/appsearch/aidl/WriteSearchResultsToFileAidlRequest;->getDatabaseName()Ljava/lang/String;

    .line 149
    .line 150
    .line 151
    move-result-object v16

    .line 152
    invoke-virtual {v11}, Landroid/app/appsearch/aidl/WriteSearchResultsToFileAidlRequest;->getBinderCallStartTimeMillis()J

    .line 153
    .line 154
    .line 155
    move-result-wide v19

    .line 156
    const/16 v24, 0x1

    .line 157
    .line 158
    const/16 v17, 0x16

    .line 159
    .line 160
    move/from16 v23, v1

    .line 161
    .line 162
    move-object/from16 v18, v2

    .line 163
    .line 164
    move-wide/from16 v21, v9

    .line 165
    .line 166
    invoke-static/range {v14 .. v24}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$mlogRateLimitedOrCallDeniedCallStats(Lcom/android/server/appsearch/AppSearchManagerService;Ljava/lang/String;Ljava/lang/String;ILandroid/os/UserHandle;JJII)V

    .line 167
    .line 168
    .line 169
    :cond_a8
    :goto_a8
    return-void
.end method
