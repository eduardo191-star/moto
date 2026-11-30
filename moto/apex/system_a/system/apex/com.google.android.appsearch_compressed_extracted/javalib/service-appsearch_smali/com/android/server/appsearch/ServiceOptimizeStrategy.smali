.class public final Lcom/android/server/appsearch/ServiceOptimizeStrategy;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# instance fields
.field public final mAppSearchConfig:Lcom/android/server/appsearch/ServiceAppSearchConfig;

.field public final mIsVmEnabledForUser:Z


# direct methods
.method public constructor <init>(Lcom/android/server/appsearch/ServiceAppSearchConfig;Z)V
    .registers 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 5
    .line 6
    .line 7
    check-cast p1, Lcom/android/server/appsearch/ServiceAppSearchConfig;

    .line 8
    .line 9
    iput-object p1, p0, Lcom/android/server/appsearch/ServiceOptimizeStrategy;->mAppSearchConfig:Lcom/android/server/appsearch/ServiceAppSearchConfig;

    .line 10
    .line 11
    iput-boolean p2, p0, Lcom/android/server/appsearch/ServiceOptimizeStrategy;->mIsVmEnabledForUser:Z

    .line 12
    .line 13
    return-void
.end method


# virtual methods
.method public final shouldOptimize(Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;)Z
    .registers 13

    .line 1
    invoke-virtual {p1}, Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;->getNoPreviousOptimizeInfo()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    const/4 v1, 0x1

    .line 6
    const/4 v2, 0x0

    .line 7
    if-nez v0, :cond_1c

    .line 8
    .line 9
    invoke-virtual {p1}, Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;->getTimeSinceLastOptimizeMs()J

    .line 10
    .line 11
    .line 12
    move-result-wide v3

    .line 13
    iget-object v0, p0, Lcom/android/server/appsearch/ServiceOptimizeStrategy;->mAppSearchConfig:Lcom/android/server/appsearch/ServiceAppSearchConfig;

    .line 14
    .line 15
    check-cast v0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;

    .line 16
    .line 17
    invoke-virtual {v0}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->getCachedMinTimeOptimizeThresholdMs()I

    .line 18
    .line 19
    .line 20
    move-result v0

    .line 21
    int-to-long v5, v0

    .line 22
    cmp-long v0, v3, v5

    .line 23
    .line 24
    if-ltz v0, :cond_1a

    .line 25
    .line 26
    goto :goto_1c

    .line 27
    :cond_1a
    move v0, v2

    .line 28
    goto :goto_1d

    .line 29
    :cond_1c
    :goto_1c
    move v0, v1

    .line 30
    :goto_1d
    invoke-virtual {p1}, Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;->getTimeSinceLastOptimizeMs()J

    .line 31
    .line 32
    .line 33
    move-result-wide v3

    .line 34
    iget-object v5, p0, Lcom/android/server/appsearch/ServiceOptimizeStrategy;->mAppSearchConfig:Lcom/android/server/appsearch/ServiceAppSearchConfig;

    .line 35
    .line 36
    check-cast v5, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;

    .line 37
    .line 38
    invoke-virtual {v5}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->getCachedTimeOptimizeThresholdMs()I

    .line 39
    .line 40
    .line 41
    move-result v5

    .line 42
    iget-object v6, p0, Lcom/android/server/appsearch/ServiceOptimizeStrategy;->mAppSearchConfig:Lcom/android/server/appsearch/ServiceAppSearchConfig;

    .line 43
    .line 44
    check-cast v6, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;

    .line 45
    .line 46
    invoke-virtual {v6}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->getCachedMinTimeOptimizeThresholdMs()I

    .line 47
    .line 48
    .line 49
    move-result v6

    .line 50
    invoke-static {v5, v6}, Ljava/lang/Math;->max(II)I

    .line 51
    .line 52
    .line 53
    move-result v5

    .line 54
    int-to-long v5, v5

    .line 55
    cmp-long v3, v3, v5

    .line 56
    .line 57
    if-ltz v3, :cond_3c

    .line 58
    .line 59
    move v3, v1

    .line 60
    goto :goto_3d

    .line 61
    :cond_3c
    move v3, v2

    .line 62
    :goto_3d
    invoke-virtual {p1}, Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;->getNumActiveResultStates()I

    .line 63
    .line 64
    .line 65
    move-result v4

    .line 66
    if-nez v4, :cond_8a

    .line 67
    .line 68
    invoke-virtual {p1}, Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;->getOptimizableDocs()J

    .line 69
    .line 70
    .line 71
    move-result-wide v4

    .line 72
    iget-object v6, p0, Lcom/android/server/appsearch/ServiceOptimizeStrategy;->mAppSearchConfig:Lcom/android/server/appsearch/ServiceAppSearchConfig;

    .line 73
    .line 74
    check-cast v6, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;

    .line 75
    .line 76
    iget-object v7, v6, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mLock:Ljava/lang/Object;

    .line 77
    .line 78
    monitor-enter v7

    .line 79
    :try_start_4e
    invoke-virtual {v6}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->throwIfClosedLocked()V

    .line 80
    .line 81
    .line 82
    iget-object v6, v6, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mBundleLocked:Landroid/os/Bundle;

    .line 83
    .line 84
    const-string v8, "doc_count_optimize_threshold"

    .line 85
    .line 86
    const/16 v9, 0x2710

    .line 87
    .line 88
    invoke-virtual {v6, v8, v9}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    .line 89
    .line 90
    .line 91
    move-result v6

    .line 92
    monitor-exit v7
    :try_end_5c
    .catchall {:try_start_4e .. :try_end_5c} :catchall_86

    .line 93
    int-to-long v6, v6

    .line 94
    cmp-long v4, v4, v6

    .line 95
    .line 96
    if-gez v4, :cond_84

    .line 97
    .line 98
    invoke-virtual {p1}, Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;->getEstimatedOptimizableBytes()J

    .line 99
    .line 100
    .line 101
    move-result-wide v4

    .line 102
    iget-object v6, p0, Lcom/android/server/appsearch/ServiceOptimizeStrategy;->mAppSearchConfig:Lcom/android/server/appsearch/ServiceAppSearchConfig;

    .line 103
    .line 104
    check-cast v6, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;

    .line 105
    .line 106
    iget-object v7, v6, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mLock:Ljava/lang/Object;

    .line 107
    .line 108
    monitor-enter v7

    .line 109
    :try_start_6c
    invoke-virtual {v6}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->throwIfClosedLocked()V

    .line 110
    .line 111
    .line 112
    iget-object v6, v6, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mBundleLocked:Landroid/os/Bundle;

    .line 113
    .line 114
    const-string v8, "bytes_optimize_threshold"

    .line 115
    .line 116
    const/high16 v9, 0xa00000

    .line 117
    .line 118
    invoke-virtual {v6, v8, v9}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    .line 119
    .line 120
    .line 121
    move-result v6

    .line 122
    monitor-exit v7

    .line 123
    int-to-long v6, v6

    .line 124
    cmp-long v4, v4, v6

    .line 125
    .line 126
    if-ltz v4, :cond_8a

    .line 127
    .line 128
    goto :goto_84

    .line 129
    :catchall_80
    move-exception v0

    .line 130
    move-object p0, v0

    .line 131
    monitor-exit v7
    :try_end_83
    .catchall {:try_start_6c .. :try_end_83} :catchall_80

    .line 132
    throw p0

    .line 133
    :cond_84
    :goto_84
    move v4, v1

    .line 134
    goto :goto_8b

    .line 135
    :catchall_86
    move-exception v0

    .line 136
    move-object p0, v0

    .line 137
    :try_start_88
    monitor-exit v7
    :try_end_89
    .catchall {:try_start_88 .. :try_end_89} :catchall_86

    .line 138
    throw p0

    .line 139
    :cond_8a
    move v4, v2

    .line 140
    :goto_8b
    iget-boolean v5, p0, Lcom/android/server/appsearch/ServiceOptimizeStrategy;->mIsVmEnabledForUser:Z

    .line 141
    .line 142
    if-eqz v5, :cond_b4

    .line 143
    .line 144
    invoke-virtual {p1}, Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;->getOptimizableDocs()J

    .line 145
    .line 146
    .line 147
    move-result-wide v5

    .line 148
    iget-object v7, p0, Lcom/android/server/appsearch/ServiceOptimizeStrategy;->mAppSearchConfig:Lcom/android/server/appsearch/ServiceAppSearchConfig;

    .line 149
    .line 150
    check-cast v7, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;

    .line 151
    .line 152
    invoke-virtual {v7}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->getCachedMaxDocCountOptimizeThreshold()J

    .line 153
    .line 154
    .line 155
    move-result-wide v7

    .line 156
    cmp-long v5, v5, v7

    .line 157
    .line 158
    if-gez v5, :cond_b2

    .line 159
    .line 160
    invoke-virtual {p1}, Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;->getEstimatedOptimizableBytes()J

    .line 161
    .line 162
    .line 163
    move-result-wide v5

    .line 164
    iget-object v7, p0, Lcom/android/server/appsearch/ServiceOptimizeStrategy;->mAppSearchConfig:Lcom/android/server/appsearch/ServiceAppSearchConfig;

    .line 165
    .line 166
    check-cast v7, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;

    .line 167
    .line 168
    invoke-virtual {v7}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->getCachedMaxBytesOptimizeThreshold()J

    .line 169
    .line 170
    .line 171
    move-result-wide v7

    .line 172
    cmp-long v5, v5, v7

    .line 173
    .line 174
    if-ltz v5, :cond_b0

    .line 175
    .line 176
    goto :goto_b2

    .line 177
    :cond_b0
    move v5, v2

    .line 178
    goto :goto_b3

    .line 179
    :cond_b2
    :goto_b2
    move v5, v1

    .line 180
    :goto_b3
    or-int/2addr v3, v5

    .line 181
    :cond_b4
    if-eqz v3, :cond_10e

    .line 182
    .line 183
    const-string v0, "AppSearchOptimize"

    .line 184
    .line 185
    const-string v2, "Forcing optimize:\n  Time since last optimize: %d ms (threshold: %d ms)\n  Optimizable docs: %d (threshold: %d)\n  Estimated optimizable bytes: %d (threshold: %d)"

    .line 186
    .line 187
    invoke-virtual {p1}, Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;->getTimeSinceLastOptimizeMs()J

    .line 188
    .line 189
    .line 190
    move-result-wide v3

    .line 191
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 192
    .line 193
    .line 194
    move-result-object v5

    .line 195
    iget-object v3, p0, Lcom/android/server/appsearch/ServiceOptimizeStrategy;->mAppSearchConfig:Lcom/android/server/appsearch/ServiceAppSearchConfig;

    .line 196
    .line 197
    check-cast v3, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;

    .line 198
    .line 199
    invoke-virtual {v3}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->getCachedTimeOptimizeThresholdMs()I

    .line 200
    .line 201
    .line 202
    move-result v3

    .line 203
    iget-object v4, p0, Lcom/android/server/appsearch/ServiceOptimizeStrategy;->mAppSearchConfig:Lcom/android/server/appsearch/ServiceAppSearchConfig;

    .line 204
    .line 205
    check-cast v4, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;

    .line 206
    .line 207
    invoke-virtual {v4}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->getCachedMinTimeOptimizeThresholdMs()I

    .line 208
    .line 209
    .line 210
    move-result v4

    .line 211
    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    .line 212
    .line 213
    .line 214
    move-result v3

    .line 215
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 216
    .line 217
    .line 218
    move-result-object v6

    .line 219
    invoke-virtual {p1}, Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;->getOptimizableDocs()J

    .line 220
    .line 221
    .line 222
    move-result-wide v3

    .line 223
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 224
    .line 225
    .line 226
    move-result-object v7

    .line 227
    iget-object v3, p0, Lcom/android/server/appsearch/ServiceOptimizeStrategy;->mAppSearchConfig:Lcom/android/server/appsearch/ServiceAppSearchConfig;

    .line 228
    .line 229
    check-cast v3, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;

    .line 230
    .line 231
    invoke-virtual {v3}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->getCachedMaxDocCountOptimizeThreshold()J

    .line 232
    .line 233
    .line 234
    move-result-wide v3

    .line 235
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 236
    .line 237
    .line 238
    move-result-object v8

    .line 239
    invoke-virtual {p1}, Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;->getEstimatedOptimizableBytes()J

    .line 240
    .line 241
    .line 242
    move-result-wide v3

    .line 243
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 244
    .line 245
    .line 246
    move-result-object v9

    .line 247
    iget-object p0, p0, Lcom/android/server/appsearch/ServiceOptimizeStrategy;->mAppSearchConfig:Lcom/android/server/appsearch/ServiceAppSearchConfig;

    .line 248
    .line 249
    check-cast p0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;

    .line 250
    .line 251
    invoke-virtual {p0}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->getCachedMaxBytesOptimizeThreshold()J

    .line 252
    .line 253
    .line 254
    move-result-wide p0

    .line 255
    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 256
    .line 257
    .line 258
    move-result-object v10

    .line 259
    filled-new-array/range {v5 .. v10}, [Ljava/lang/Object;

    .line 260
    .line 261
    .line 262
    move-result-object p0

    .line 263
    invoke-static {v2, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 264
    .line 265
    .line 266
    move-result-object p0

    .line 267
    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 268
    .line 269
    .line 270
    return v1

    .line 271
    :cond_10e
    if-eqz v4, :cond_143

    .line 272
    .line 273
    if-nez v0, :cond_143

    .line 274
    .line 275
    sget-boolean v0, Landroid/app/appsearch/util/LogUtil;->INFO:Z

    .line 276
    .line 277
    if-eqz v0, :cond_142

    .line 278
    .line 279
    const-string v0, "AppSearchOptimize"

    .line 280
    .line 281
    new-instance v1, Ljava/lang/StringBuilder;

    .line 282
    .line 283
    const-string v3, "Skipping optimization because time since last optimize ["

    .line 284
    .line 285
    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 286
    .line 287
    .line 288
    invoke-virtual {p1}, Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;->getTimeSinceLastOptimizeMs()J

    .line 289
    .line 290
    .line 291
    move-result-wide v3

    .line 292
    invoke-virtual {v1, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 293
    .line 294
    .line 295
    const-string p1, " ms] is lesser than the threshold for minimum time between optimizations ["

    .line 296
    .line 297
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 298
    .line 299
    .line 300
    iget-object p0, p0, Lcom/android/server/appsearch/ServiceOptimizeStrategy;->mAppSearchConfig:Lcom/android/server/appsearch/ServiceAppSearchConfig;

    .line 301
    .line 302
    check-cast p0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;

    .line 303
    .line 304
    invoke-virtual {p0}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->getCachedMinTimeOptimizeThresholdMs()I

    .line 305
    .line 306
    .line 307
    move-result p0

    .line 308
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 309
    .line 310
    .line 311
    const-string p0, " ms]"

    .line 312
    .line 313
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 314
    .line 315
    .line 316
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 317
    .line 318
    .line 319
    move-result-object p0

    .line 320
    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 321
    .line 322
    .line 323
    :cond_142
    return v2

    .line 324
    :cond_143
    return v4
.end method
