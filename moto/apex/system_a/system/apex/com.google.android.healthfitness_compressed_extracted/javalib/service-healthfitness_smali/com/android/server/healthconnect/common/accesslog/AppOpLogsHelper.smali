.class public final Lcom/android/server/healthconnect/common/accesslog/AppOpLogsHelper;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# instance fields
.field public mAppOpsManager:Landroid/app/AppOpsManager;

.field public mGranularHealthAppOps:Ljava/util/Set;

.field public mPackageManager:Landroid/content/pm/PackageManager;


# direct methods
.method public static opNameToRecordType(Ljava/lang/String;)I
    .registers 4

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    .line 2
    .line 3
    .line 4
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    .line 5
    .line 6
    .line 7
    move-result v0

    .line 8
    const/4 v1, 0x0

    .line 9
    const/4 v2, -0x1

    .line 10
    sparse-switch v0, :sswitch_data_72

    .line 11
    .line 12
    .line 13
    goto :goto_59

    .line 14
    :sswitch_d
    const-string v0, "android:read_respiratory_rate"

    .line 15
    .line 16
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 17
    .line 18
    .line 19
    move-result p0

    .line 20
    if-nez p0, :cond_16

    .line 21
    .line 22
    goto :goto_59

    .line 23
    :cond_16
    const/4 v2, 0x6

    .line 24
    goto :goto_59

    .line 25
    :sswitch_18
    const-string v0, "android:read_oxygen_saturation"

    .line 26
    .line 27
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 28
    .line 29
    .line 30
    move-result p0

    .line 31
    if-nez p0, :cond_21

    .line 32
    .line 33
    goto :goto_59

    .line 34
    :cond_21
    const/4 v2, 0x5

    .line 35
    goto :goto_59

    .line 36
    :sswitch_23
    const-string v0, "android:read_blood_pressure"

    .line 37
    .line 38
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 39
    .line 40
    .line 41
    move-result p0

    .line 42
    if-nez p0, :cond_2c

    .line 43
    .line 44
    goto :goto_59

    .line 45
    :cond_2c
    const/4 v2, 0x4

    .line 46
    goto :goto_59

    .line 47
    :sswitch_2e
    const-string v0, "android:read_vo2_max"

    .line 48
    .line 49
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 50
    .line 51
    .line 52
    move-result p0

    .line 53
    if-nez p0, :cond_37

    .line 54
    .line 55
    goto :goto_59

    .line 56
    :cond_37
    const/4 v2, 0x3

    .line 57
    goto :goto_59

    .line 58
    :sswitch_39
    const-string v0, "android:read_skin_temperature"

    .line 59
    .line 60
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 61
    .line 62
    .line 63
    move-result p0

    .line 64
    if-nez p0, :cond_42

    .line 65
    .line 66
    goto :goto_59

    .line 67
    :cond_42
    const/4 v2, 0x2

    .line 68
    goto :goto_59

    .line 69
    :sswitch_44
    const-string v0, "android:read_heart_rate_variability"

    .line 70
    .line 71
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 72
    .line 73
    .line 74
    move-result p0

    .line 75
    if-nez p0, :cond_4d

    .line 76
    .line 77
    goto :goto_59

    .line 78
    :cond_4d
    const/4 v2, 0x1

    .line 79
    goto :goto_59

    .line 80
    :sswitch_4f
    const-string v0, "android:read_heart_rate"

    .line 81
    .line 82
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 83
    .line 84
    .line 85
    move-result p0

    .line 86
    if-nez p0, :cond_58

    .line 87
    .line 88
    goto :goto_59

    .line 89
    :cond_58
    move v2, v1

    .line 90
    :goto_59
    packed-switch v2, :pswitch_data_90

    .line 91
    .line 92
    .line 93
    return v1

    .line 94
    :pswitch_5d
    const/16 p0, 0x1f

    .line 95
    .line 96
    return p0

    .line 97
    :pswitch_60
    const/16 p0, 0x16

    .line 98
    .line 99
    return p0

    .line 100
    :pswitch_63
    const/16 p0, 0x17

    .line 101
    .line 102
    return p0

    .line 103
    :pswitch_66
    const/16 p0, 0x12

    .line 104
    .line 105
    return p0

    .line 106
    :pswitch_69
    const/16 p0, 0x27

    .line 107
    .line 108
    return p0

    .line 109
    :pswitch_6c
    const/16 p0, 0x23

    .line 110
    .line 111
    return p0

    .line 112
    :pswitch_6f
    const/16 p0, 0xb

    .line 113
    .line 114
    return p0

    .line 115
    :sswitch_data_72
    .sparse-switch
        -0x64a1af89 -> :sswitch_4f
        -0x4a407f00 -> :sswitch_44
        0x10eece70 -> :sswitch_39
        0x1aa52240 -> :sswitch_2e
        0x6801cb28 -> :sswitch_23
        0x756e8ad3 -> :sswitch_18
        0x776d1433 -> :sswitch_d
    .end sparse-switch

    .line 116
    .line 117
    .line 118
    .line 119
    .line 120
    .line 121
    .line 122
    .line 123
    .line 124
    .line 125
    .line 126
    .line 127
    .line 128
    .line 129
    .line 130
    .line 131
    .line 132
    .line 133
    .line 134
    .line 135
    .line 136
    .line 137
    .line 138
    .line 139
    .line 140
    .line 141
    .line 142
    .line 143
    .line 144
    .line 145
    :pswitch_data_90
    .packed-switch 0x0
        :pswitch_6f
        :pswitch_6c
        :pswitch_69
        :pswitch_66
        :pswitch_63
        :pswitch_60
        :pswitch_5d
    .end packed-switch
.end method


# virtual methods
.method public final getAccessLogsFromAppOps(ILandroid/os/UserHandle;)Ljava/util/List;
    .registers 25

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move/from16 v1, p1

    .line 4
    .line 5
    const-string v2, "AppOpLogsHelper"

    .line 6
    .line 7
    if-gtz v1, :cond_e

    .line 8
    .line 9
    new-instance v0, Ljava/util/ArrayList;

    .line 10
    .line 11
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 12
    .line 13
    .line 14
    return-object v0

    .line 15
    :cond_e
    iget-object v3, v0, Lcom/android/server/healthconnect/common/accesslog/AppOpLogsHelper;->mGranularHealthAppOps:Ljava/util/Set;

    .line 16
    .line 17
    invoke-interface {v3}, Ljava/util/Set;->isEmpty()Z

    .line 18
    .line 19
    .line 20
    move-result v3

    .line 21
    if-eqz v3, :cond_1c

    .line 22
    .line 23
    new-instance v0, Ljava/util/ArrayList;

    .line 24
    .line 25
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 26
    .line 27
    .line 28
    return-object v0

    .line 29
    :cond_1c
    iget-object v3, v0, Lcom/android/server/healthconnect/common/accesslog/AppOpLogsHelper;->mPackageManager:Landroid/content/pm/PackageManager;

    .line 30
    .line 31
    const-string v4, "android.hardware.type.watch"

    .line 32
    .line 33
    invoke-virtual {v3, v4}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    .line 34
    .line 35
    .line 36
    move-result v3

    .line 37
    const/4 v4, 0x1

    .line 38
    if-eqz v3, :cond_29

    .line 39
    .line 40
    move v3, v4

    .line 41
    goto :goto_2a

    .line 42
    :cond_29
    const/4 v3, 0x7

    .line 43
    :goto_2a
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 44
    .line 45
    .line 46
    move-result-wide v5

    .line 47
    sget-object v7, Ljava/util/concurrent/TimeUnit;->DAYS:Ljava/util/concurrent/TimeUnit;

    .line 48
    .line 49
    int-to-long v8, v3

    .line 50
    invoke-virtual {v7, v8, v9}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    .line 51
    .line 52
    .line 53
    move-result-wide v7

    .line 54
    sub-long/2addr v5, v7

    .line 55
    sget-object v3, Ljava/time/Instant;->EPOCH:Ljava/time/Instant;

    .line 56
    .line 57
    invoke-virtual {v3}, Ljava/time/Instant;->toEpochMilli()J

    .line 58
    .line 59
    .line 60
    move-result-wide v7

    .line 61
    invoke-static {v5, v6, v7, v8}, Ljava/lang/Math;->max(JJ)J

    .line 62
    .line 63
    .line 64
    move-result-wide v5

    .line 65
    new-instance v3, Ljava/util/ArrayList;

    .line 66
    .line 67
    iget-object v7, v0, Lcom/android/server/healthconnect/common/accesslog/AppOpLogsHelper;->mGranularHealthAppOps:Ljava/util/Set;

    .line 68
    .line 69
    invoke-direct {v3, v7}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 70
    .line 71
    .line 72
    new-instance v7, Landroid/app/AppOpsManager$HistoricalOpsRequest$Builder;

    .line 73
    .line 74
    const-wide v8, 0x7fffffffffffffffL

    .line 75
    .line 76
    .line 77
    .line 78
    .line 79
    invoke-direct {v7, v5, v6, v8, v9}, Landroid/app/AppOpsManager$HistoricalOpsRequest$Builder;-><init>(JJ)V

    .line 80
    .line 81
    .line 82
    invoke-virtual {v7, v3}, Landroid/app/AppOpsManager$HistoricalOpsRequest$Builder;->setOpNames(Ljava/util/List;)Landroid/app/AppOpsManager$HistoricalOpsRequest$Builder;

    .line 83
    .line 84
    .line 85
    move-result-object v3

    .line 86
    const/16 v5, 0xb

    .line 87
    .line 88
    invoke-virtual {v3, v5}, Landroid/app/AppOpsManager$HistoricalOpsRequest$Builder;->setFlags(I)Landroid/app/AppOpsManager$HistoricalOpsRequest$Builder;

    .line 89
    .line 90
    .line 91
    move-result-object v3

    .line 92
    const/4 v6, 0x6

    .line 93
    invoke-virtual {v3, v6}, Landroid/app/AppOpsManager$HistoricalOpsRequest$Builder;->setHistoryFlags(I)Landroid/app/AppOpsManager$HistoricalOpsRequest$Builder;

    .line 94
    .line 95
    .line 96
    move-result-object v3

    .line 97
    invoke-virtual {v3}, Landroid/app/AppOpsManager$HistoricalOpsRequest$Builder;->build()Landroid/app/AppOpsManager$HistoricalOpsRequest;

    .line 98
    .line 99
    .line 100
    move-result-object v3

    .line 101
    new-instance v6, Ljava/util/concurrent/LinkedBlockingQueue;

    .line 102
    .line 103
    invoke-direct {v6, v4}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>(I)V

    .line 104
    .line 105
    .line 106
    iget-object v4, v0, Lcom/android/server/healthconnect/common/accesslog/AppOpLogsHelper;->mAppOpsManager:Landroid/app/AppOpsManager;

    .line 107
    .line 108
    new-instance v7, Lcom/android/server/healthconnect/common/accesslog/AppOpLogsHelper$$ExternalSyntheticLambda0;

    .line 109
    .line 110
    invoke-direct {v7}, Ljava/lang/Object;-><init>()V

    .line 111
    .line 112
    .line 113
    new-instance v8, Lcom/android/server/healthconnect/common/accesslog/AppOpLogsHelper$$ExternalSyntheticLambda1;

    .line 114
    .line 115
    invoke-direct {v8}, Ljava/lang/Object;-><init>()V

    .line 116
    .line 117
    .line 118
    iput-object v6, v8, Lcom/android/server/healthconnect/common/accesslog/AppOpLogsHelper$$ExternalSyntheticLambda1;->f$0:Ljava/util/concurrent/LinkedBlockingQueue;

    .line 119
    .line 120
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 121
    .line 122
    .line 123
    invoke-virtual {v4, v3, v7, v8}, Landroid/app/AppOpsManager;->getHistoricalOps(Landroid/app/AppOpsManager$HistoricalOpsRequest;Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V

    .line 124
    .line 125
    .line 126
    :try_start_7d
    sget-object v3, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    .line 127
    .line 128
    const-wide/16 v7, 0x1e

    .line 129
    .line 130
    invoke-virtual {v6, v7, v8, v3}, Ljava/util/concurrent/LinkedBlockingQueue;->poll(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    .line 131
    .line 132
    .line 133
    move-result-object v3

    .line 134
    check-cast v3, Landroid/app/AppOpsManager$HistoricalOps;

    .line 135
    .line 136
    if-nez v3, :cond_94

    .line 137
    .line 138
    const-string v0, "Historical ops query timed out"

    .line 139
    .line 140
    invoke-static {v2, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 141
    .line 142
    .line 143
    new-instance v0, Ljava/util/ArrayList;

    .line 144
    .line 145
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V
    :try_end_93
    .catch Ljava/lang/InterruptedException; {:try_start_7d .. :try_end_93} :catch_13f

    .line 146
    .line 147
    .line 148
    return-object v0

    .line 149
    :cond_94
    new-instance v2, Ljava/util/ArrayList;

    .line 150
    .line 151
    invoke-direct {v2, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 152
    .line 153
    .line 154
    const/4 v4, 0x0

    .line 155
    move v6, v4

    .line 156
    :goto_9b
    invoke-virtual {v3}, Landroid/app/AppOpsManager$HistoricalOps;->getUidCount()I

    .line 157
    .line 158
    .line 159
    move-result v7

    .line 160
    if-ge v6, v7, :cond_13e

    .line 161
    .line 162
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    .line 163
    .line 164
    .line 165
    move-result v7

    .line 166
    if-ge v7, v1, :cond_13e

    .line 167
    .line 168
    invoke-virtual {v3, v6}, Landroid/app/AppOpsManager$HistoricalOps;->getUidOpsAt(I)Landroid/app/AppOpsManager$HistoricalUidOps;

    .line 169
    .line 170
    .line 171
    move-result-object v7

    .line 172
    invoke-virtual {v7}, Landroid/app/AppOpsManager$HistoricalUidOps;->getUid()I

    .line 173
    .line 174
    .line 175
    move-result v8

    .line 176
    invoke-static {v8}, Landroid/os/UserHandle;->getUserHandleForUid(I)Landroid/os/UserHandle;

    .line 177
    .line 178
    .line 179
    move-result-object v8

    .line 180
    move-object/from16 v9, p2

    .line 181
    .line 182
    invoke-virtual {v8, v9}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 183
    .line 184
    .line 185
    move-result v8

    .line 186
    if-nez v8, :cond_bd

    .line 187
    .line 188
    goto/16 :goto_13a

    .line 189
    .line 190
    :cond_bd
    move v8, v4

    .line 191
    :goto_be
    invoke-virtual {v7}, Landroid/app/AppOpsManager$HistoricalUidOps;->getPackageCount()I

    .line 192
    .line 193
    .line 194
    move-result v10

    .line 195
    if-ge v8, v10, :cond_13a

    .line 196
    .line 197
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    .line 198
    .line 199
    .line 200
    move-result v10

    .line 201
    if-ge v10, v1, :cond_13a

    .line 202
    .line 203
    invoke-virtual {v7, v8}, Landroid/app/AppOpsManager$HistoricalUidOps;->getPackageOpsAt(I)Landroid/app/AppOpsManager$HistoricalPackageOps;

    .line 204
    .line 205
    .line 206
    move-result-object v10

    .line 207
    invoke-virtual {v10}, Landroid/app/AppOpsManager$HistoricalPackageOps;->getPackageName()Ljava/lang/String;

    .line 208
    .line 209
    .line 210
    move-result-object v12

    .line 211
    iget-object v11, v0, Lcom/android/server/healthconnect/common/accesslog/AppOpLogsHelper;->mGranularHealthAppOps:Ljava/util/Set;

    .line 212
    .line 213
    invoke-interface {v11}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 214
    .line 215
    .line 216
    move-result-object v17

    .line 217
    :cond_d8
    :goto_d8
    invoke-interface/range {v17 .. v17}, Ljava/util/Iterator;->hasNext()Z

    .line 218
    .line 219
    .line 220
    move-result v11

    .line 221
    if-eqz v11, :cond_137

    .line 222
    .line 223
    invoke-interface/range {v17 .. v17}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 224
    .line 225
    .line 226
    move-result-object v11

    .line 227
    check-cast v11, Ljava/lang/String;

    .line 228
    .line 229
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    .line 230
    .line 231
    .line 232
    move-result v13

    .line 233
    if-lt v13, v1, :cond_eb

    .line 234
    .line 235
    goto :goto_137

    .line 236
    :cond_eb
    invoke-virtual {v10, v11}, Landroid/app/AppOpsManager$HistoricalPackageOps;->getOp(Ljava/lang/String;)Landroid/app/AppOpsManager$HistoricalOp;

    .line 237
    .line 238
    .line 239
    move-result-object v13

    .line 240
    if-nez v13, :cond_f2

    .line 241
    .line 242
    goto :goto_d8

    .line 243
    :cond_f2
    invoke-static {v11}, Lcom/android/server/healthconnect/common/accesslog/AppOpLogsHelper;->opNameToRecordType(Ljava/lang/String;)I

    .line 244
    .line 245
    .line 246
    move-result v11

    .line 247
    if-nez v11, :cond_f9

    .line 248
    .line 249
    goto :goto_d8

    .line 250
    :cond_f9
    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 251
    .line 252
    .line 253
    move-result-object v11

    .line 254
    filled-new-array {v11}, [Ljava/lang/Integer;

    .line 255
    .line 256
    .line 257
    move-result-object v11

    .line 258
    invoke-static {v11}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 259
    .line 260
    .line 261
    move-result-object v11

    .line 262
    move v14, v4

    .line 263
    :goto_106
    invoke-virtual {v13}, Landroid/app/AppOpsManager$HistoricalOp;->getDiscreteAccessCount()I

    .line 264
    .line 265
    .line 266
    move-result v15

    .line 267
    if-ge v14, v15, :cond_d8

    .line 268
    .line 269
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    .line 270
    .line 271
    .line 272
    move-result v15

    .line 273
    if-ge v15, v1, :cond_d8

    .line 274
    .line 275
    invoke-virtual {v13, v14}, Landroid/app/AppOpsManager$HistoricalOp;->getDiscreteAccessAt(I)Landroid/app/AppOpsManager$AttributedOpEntry;

    .line 276
    .line 277
    .line 278
    move-result-object v15

    .line 279
    move-object/from16 v16, v13

    .line 280
    .line 281
    move-object v13, v11

    .line 282
    new-instance v11, Landroid/health/connect/accesslog/AccessLog;

    .line 283
    .line 284
    invoke-virtual {v15, v5}, Landroid/app/AppOpsManager$AttributedOpEntry;->getLastAccessTime(I)J

    .line 285
    .line 286
    .line 287
    move-result-wide v18

    .line 288
    move-object/from16 v15, v16

    .line 289
    .line 290
    const/16 v16, 0x2

    .line 291
    .line 292
    move-wide/from16 v20, v18

    .line 293
    .line 294
    move/from16 v19, v14

    .line 295
    .line 296
    move-object/from16 v18, v15

    .line 297
    .line 298
    move-wide/from16 v14, v20

    .line 299
    .line 300
    invoke-direct/range {v11 .. v16}, Landroid/health/connect/accesslog/AccessLog;-><init>(Ljava/lang/String;Ljava/util/List;JI)V

    .line 301
    .line 302
    .line 303
    invoke-interface {v2, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 304
    .line 305
    .line 306
    add-int/lit8 v14, v19, 0x1

    .line 307
    .line 308
    move-object v11, v13

    .line 309
    move-object/from16 v13, v18

    .line 310
    .line 311
    goto :goto_106

    .line 312
    :cond_137
    :goto_137
    add-int/lit8 v8, v8, 0x1

    .line 313
    .line 314
    goto :goto_be

    .line 315
    :cond_13a
    :goto_13a
    add-int/lit8 v6, v6, 0x1

    .line 316
    .line 317
    goto/16 :goto_9b

    .line 318
    .line 319
    :cond_13e
    return-object v2

    .line 320
    :catch_13f
    const-string v0, "Historical ops query interrupted"

    .line 321
    .line 322
    invoke-static {v2, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 323
    .line 324
    .line 325
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    .line 326
    .line 327
    .line 328
    move-result-object v0

    .line 329
    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    .line 330
    .line 331
    .line 332
    new-instance v0, Ljava/util/ArrayList;

    .line 333
    .line 334
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 335
    .line 336
    .line 337
    return-object v0
.end method

.method public getGranularRecordType(Ljava/lang/String;)I
    .registers 2

    .line 1
    iget-object p0, p0, Lcom/android/server/healthconnect/common/accesslog/AppOpLogsHelper;->mGranularHealthAppOps:Ljava/util/Set;

    .line 2
    .line 3
    invoke-interface {p0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    if-nez p0, :cond_a

    .line 8
    .line 9
    const/4 p0, 0x0

    .line 10
    return p0

    .line 11
    :cond_a
    invoke-static {p1}, Lcom/android/server/healthconnect/common/accesslog/AppOpLogsHelper;->opNameToRecordType(Ljava/lang/String;)I

    .line 12
    .line 13
    .line 14
    move-result p0

    .line 15
    return p0
.end method
