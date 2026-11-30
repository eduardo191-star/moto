.class public interface abstract Lcom/android/server/appsearch/ServiceAppSearchConfig;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"

# interfaces
.implements Ljava/lang/AutoCloseable;


# virtual methods
.method public toIcingSearchEngineOptions(Ljava/lang/String;)Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;
    .registers 7

    .line 1
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->newBuilder()Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions$Builder;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 6
    .line 7
    .line 8
    iget-object v1, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 9
    .line 10
    check-cast v1, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;

    .line 11
    .line 12
    invoke-static {v1, p1}, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->-$$Nest$msetBaseDir(Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;Ljava/lang/String;)V

    .line 13
    .line 14
    .line 15
    check-cast p0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;

    .line 16
    .line 17
    iget-object p1, p0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mLock:Ljava/lang/Object;

    .line 18
    .line 19
    monitor-enter p1

    .line 20
    :try_start_13
    invoke-virtual {p0}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->throwIfClosedLocked()V

    .line 21
    .line 22
    .line 23
    iget-object v1, p0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mBundleLocked:Landroid/os/Bundle;

    .line 24
    .line 25
    const-string v2, "icing_max_token_length"

    .line 26
    .line 27
    const/16 v3, 0x1e

    .line 28
    .line 29
    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    .line 30
    .line 31
    .line 32
    move-result v1

    .line 33
    monitor-exit p1
    :try_end_21
    .catchall {:try_start_13 .. :try_end_21} :catchall_247

    .line 34
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 35
    .line 36
    .line 37
    iget-object p1, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 38
    .line 39
    check-cast p1, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;

    .line 40
    .line 41
    invoke-static {p1, v1}, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->-$$Nest$msetMaxTokenLength(Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;I)V

    .line 42
    .line 43
    .line 44
    iget-object v1, p0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mLock:Ljava/lang/Object;

    .line 45
    .line 46
    monitor-enter v1

    .line 47
    :try_start_2e
    invoke-virtual {p0}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->throwIfClosedLocked()V

    .line 48
    .line 49
    .line 50
    iget-object p1, p0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mBundleLocked:Landroid/os/Bundle;

    .line 51
    .line 52
    const-string v2, "icing_index_merge_size"

    .line 53
    .line 54
    const/high16 v3, 0x100000

    .line 55
    .line 56
    invoke-virtual {p1, v2, v3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    .line 57
    .line 58
    .line 59
    move-result p1

    .line 60
    monitor-exit v1
    :try_end_3c
    .catchall {:try_start_2e .. :try_end_3c} :catchall_244

    .line 61
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 62
    .line 63
    .line 64
    iget-object v1, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 65
    .line 66
    check-cast v1, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;

    .line 67
    .line 68
    invoke-static {v1, p1}, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->-$$Nest$msetIndexMergeSize(Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;I)V

    .line 69
    .line 70
    .line 71
    iget-object p1, p0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mLock:Ljava/lang/Object;

    .line 72
    .line 73
    monitor-enter p1

    .line 74
    :try_start_49
    invoke-virtual {p0}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->throwIfClosedLocked()V

    .line 75
    .line 76
    .line 77
    iget-object v1, p0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mBundleLocked:Landroid/os/Bundle;

    .line 78
    .line 79
    const-string v2, "icing_document_store_namespace_id_fingerprint"

    .line 80
    .line 81
    const/4 v3, 0x0

    .line 82
    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    .line 83
    .line 84
    .line 85
    move-result v1

    .line 86
    monitor-exit p1
    :try_end_56
    .catchall {:try_start_49 .. :try_end_56} :catchall_241

    .line 87
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 88
    .line 89
    .line 90
    iget-object p1, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 91
    .line 92
    check-cast p1, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;

    .line 93
    .line 94
    invoke-static {p1, v1}, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->-$$Nest$msetDocumentStoreNamespaceIdFingerprint(Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;Z)V

    .line 95
    .line 96
    .line 97
    iget-object v1, p0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mLock:Ljava/lang/Object;

    .line 98
    .line 99
    monitor-enter v1

    .line 100
    :try_start_63
    invoke-virtual {p0}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->throwIfClosedLocked()V

    .line 101
    .line 102
    .line 103
    iget-object p1, p0, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->mBundleLocked:Landroid/os/Bundle;

    .line 104
    .line 105
    const-string v2, "icing_optimize_rebuild_index_threshold"

    .line 106
    .line 107
    const v4, 0x3f666666    # 0.9f

    .line 108
    .line 109
    .line 110
    invoke-virtual {p1, v2, v4}, Landroid/os/Bundle;->getFloat(Ljava/lang/String;F)F

    .line 111
    .line 112
    .line 113
    move-result p1

    .line 114
    monitor-exit v1
    :try_end_72
    .catchall {:try_start_63 .. :try_end_72} :catchall_23e

    .line 115
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 116
    .line 117
    .line 118
    iget-object v1, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 119
    .line 120
    check-cast v1, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;

    .line 121
    .line 122
    invoke-static {v1, p1}, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->-$$Nest$msetOptimizeRebuildIndexThreshold(Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;F)V

    .line 123
    .line 124
    .line 125
    invoke-virtual {p0}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->getCompressionLevel()I

    .line 126
    .line 127
    .line 128
    move-result p1

    .line 129
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 130
    .line 131
    .line 132
    iget-object v1, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 133
    .line 134
    check-cast v1, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;

    .line 135
    .line 136
    invoke-static {v1, p1}, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->-$$Nest$msetCompressionLevel(Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;I)V

    .line 137
    .line 138
    .line 139
    invoke-virtual {p0}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->getAllowCircularSchemaDefinitions()Z

    .line 140
    .line 141
    .line 142
    move-result p1

    .line 143
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 144
    .line 145
    .line 146
    iget-object v1, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 147
    .line 148
    check-cast v1, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;

    .line 149
    .line 150
    invoke-static {v1, p1}, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->-$$Nest$msetAllowCircularSchemaDefinitions(Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;Z)V

    .line 151
    .line 152
    .line 153
    invoke-virtual {p0}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->getUsePreMappingWithFileBackedVector()Z

    .line 154
    .line 155
    .line 156
    move-result p1

    .line 157
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 158
    .line 159
    .line 160
    iget-object v1, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 161
    .line 162
    check-cast v1, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;

    .line 163
    .line 164
    invoke-static {v1, p1}, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->-$$Nest$msetPreMappingFbv(Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;Z)V

    .line 165
    .line 166
    .line 167
    invoke-virtual {p0}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->getUsePersistentHashMap()Z

    .line 168
    .line 169
    .line 170
    move-result p1

    .line 171
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 172
    .line 173
    .line 174
    iget-object v1, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 175
    .line 176
    check-cast v1, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;

    .line 177
    .line 178
    invoke-static {v1, p1}, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->-$$Nest$msetUsePersistentHashMap(Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;Z)V

    .line 179
    .line 180
    .line 181
    invoke-virtual {p0}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->getIntegerIndexBucketSplitThreshold()I

    .line 182
    .line 183
    .line 184
    move-result p1

    .line 185
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 186
    .line 187
    .line 188
    iget-object v1, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 189
    .line 190
    check-cast v1, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;

    .line 191
    .line 192
    invoke-static {v1, p1}, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->-$$Nest$msetIntegerIndexBucketSplitThreshold(Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;I)V

    .line 193
    .line 194
    .line 195
    invoke-virtual {p0}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->getLiteIndexSortAtIndexing()Z

    .line 196
    .line 197
    .line 198
    move-result p1

    .line 199
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 200
    .line 201
    .line 202
    iget-object v1, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 203
    .line 204
    check-cast v1, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;

    .line 205
    .line 206
    invoke-static {v1, p1}, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->-$$Nest$msetLiteIndexSortAtIndexing(Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;Z)V

    .line 207
    .line 208
    .line 209
    invoke-virtual {p0}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->getLiteIndexSortSize()I

    .line 210
    .line 211
    .line 212
    move-result p1

    .line 213
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 214
    .line 215
    .line 216
    iget-object v1, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 217
    .line 218
    check-cast v1, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;

    .line 219
    .line 220
    invoke-static {v1, p1}, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->-$$Nest$msetLiteIndexSortSize(Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;I)V

    .line 221
    .line 222
    .line 223
    invoke-virtual {p0}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->getUseNewQualifiedIdJoinIndex()Z

    .line 224
    .line 225
    .line 226
    move-result p1

    .line 227
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 228
    .line 229
    .line 230
    iget-object v1, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 231
    .line 232
    check-cast v1, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;

    .line 233
    .line 234
    invoke-static {v1, p1}, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->-$$Nest$msetUseNewQualifiedIdJoinIndex(Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;Z)V

    .line 235
    .line 236
    .line 237
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 238
    .line 239
    .line 240
    iget-object p1, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 241
    .line 242
    check-cast p1, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;

    .line 243
    .line 244
    invoke-static {p1}, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->-$$Nest$msetBuildPropertyExistenceMetadataHits(Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;)V

    .line 245
    .line 246
    .line 247
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 248
    .line 249
    .line 250
    iget-object p1, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 251
    .line 252
    check-cast p1, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;

    .line 253
    .line 254
    invoke-static {p1}, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->-$$Nest$msetEnableBlobStore(Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;)V

    .line 255
    .line 256
    .line 257
    invoke-virtual {p0}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->getOrphanBlobTimeToLiveMs()J

    .line 258
    .line 259
    .line 260
    move-result-wide v1

    .line 261
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 262
    .line 263
    .line 264
    iget-object p1, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 265
    .line 266
    check-cast p1, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;

    .line 267
    .line 268
    invoke-static {p1, v1, v2}, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->-$$Nest$msetOrphanBlobTimeToLiveMs(Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;J)V

    .line 269
    .line 270
    .line 271
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 272
    .line 273
    .line 274
    iget-object p1, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 275
    .line 276
    check-cast p1, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;

    .line 277
    .line 278
    invoke-static {p1}, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->-$$Nest$msetEnableEmbeddingIndex(Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;)V

    .line 279
    .line 280
    .line 281
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 282
    .line 283
    .line 284
    iget-object p1, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 285
    .line 286
    check-cast p1, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;

    .line 287
    .line 288
    invoke-static {p1}, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->-$$Nest$msetEnableEmbeddingQuantization(Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;)V

    .line 289
    .line 290
    .line 291
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 292
    .line 293
    .line 294
    iget-object p1, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 295
    .line 296
    check-cast p1, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;

    .line 297
    .line 298
    invoke-static {p1}, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->-$$Nest$msetEnableScorableProperties(Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;)V

    .line 299
    .line 300
    .line 301
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 302
    .line 303
    .line 304
    iget-object p1, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 305
    .line 306
    check-cast p1, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;

    .line 307
    .line 308
    invoke-static {p1}, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->-$$Nest$msetIcuDataFileAbsolutePath(Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;)V

    .line 309
    .line 310
    .line 311
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 312
    .line 313
    .line 314
    iget-object p1, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 315
    .line 316
    check-cast p1, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;

    .line 317
    .line 318
    invoke-static {p1}, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->-$$Nest$msetManageBlobFiles(Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;)V

    .line 319
    .line 320
    .line 321
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 322
    .line 323
    .line 324
    iget-object p1, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 325
    .line 326
    check-cast p1, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;

    .line 327
    .line 328
    invoke-static {p1}, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->-$$Nest$msetEnableDeletePropagationFrom(Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;)V

    .line 329
    .line 330
    .line 331
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 332
    .line 333
    .line 334
    iget-object p1, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 335
    .line 336
    check-cast p1, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;

    .line 337
    .line 338
    invoke-static {p1}, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->-$$Nest$msetCalculateTimeSinceLastAttemptedOptimize(Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;)V

    .line 339
    .line 340
    .line 341
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 342
    .line 343
    .line 344
    iget-object p1, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 345
    .line 346
    check-cast p1, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;

    .line 347
    .line 348
    invoke-static {p1}, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->-$$Nest$msetEnableQualifiedIdJoinIndexV3(Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;)V

    .line 349
    .line 350
    .line 351
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 352
    .line 353
    .line 354
    iget-object p1, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 355
    .line 356
    check-cast p1, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;

    .line 357
    .line 358
    invoke-static {p1}, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->-$$Nest$msetEnableSoftIndexRestoration(Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;)V

    .line 359
    .line 360
    .line 361
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 362
    .line 363
    .line 364
    iget-object p1, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 365
    .line 366
    check-cast p1, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;

    .line 367
    .line 368
    invoke-static {p1}, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->-$$Nest$msetEnableMarkerFileForOptimize(Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;)V

    .line 369
    .line 370
    .line 371
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 372
    .line 373
    .line 374
    iget-object p1, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 375
    .line 376
    check-cast p1, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;

    .line 377
    .line 378
    invoke-static {p1}, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->-$$Nest$msetReleaseBackupSchemaFileIfOverlayPresent(Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;)V

    .line 379
    .line 380
    .line 381
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 382
    .line 383
    .line 384
    iget-object p1, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 385
    .line 386
    check-cast p1, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;

    .line 387
    .line 388
    invoke-static {p1}, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->-$$Nest$msetEnableStrictPageByteSizeLimit(Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;)V

    .line 389
    .line 390
    .line 391
    invoke-virtual {p0}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->getCompressionThresholdBytes()I

    .line 392
    .line 393
    .line 394
    move-result p1

    .line 395
    invoke-static {v3, p1}, Ljava/lang/Math;->max(II)I

    .line 396
    .line 397
    .line 398
    move-result p1

    .line 399
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 400
    .line 401
    .line 402
    iget-object v1, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 403
    .line 404
    check-cast v1, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;

    .line 405
    .line 406
    invoke-static {v1, p1}, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->-$$Nest$msetCompressionThresholdBytes(Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;I)V

    .line 407
    .line 408
    .line 409
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 410
    .line 411
    .line 412
    iget-object p1, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 413
    .line 414
    check-cast p1, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;

    .line 415
    .line 416
    invoke-static {p1}, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->-$$Nest$msetCompressionMemLevel(Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;)V

    .line 417
    .line 418
    .line 419
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 420
    .line 421
    .line 422
    iget-object p1, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 423
    .line 424
    check-cast p1, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;

    .line 425
    .line 426
    invoke-static {p1}, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->-$$Nest$msetEnableSchemaDatabase(Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;)V

    .line 427
    .line 428
    .line 429
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 430
    .line 431
    .line 432
    iget-object p1, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 433
    .line 434
    check-cast p1, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;

    .line 435
    .line 436
    invoke-static {p1}, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->-$$Nest$msetEnableSmallerDecompressionBufferSize(Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;)V

    .line 437
    .line 438
    .line 439
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 440
    .line 441
    .line 442
    iget-object p1, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 443
    .line 444
    check-cast p1, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;

    .line 445
    .line 446
    invoke-static {p1}, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->-$$Nest$msetEnableEigenEmbeddingScoring(Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;)V

    .line 447
    .line 448
    .line 449
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 450
    .line 451
    .line 452
    iget-object p1, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 453
    .line 454
    check-cast p1, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;

    .line 455
    .line 456
    invoke-static {p1}, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->-$$Nest$msetEnablePassingFilterToChildren(Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;)V

    .line 457
    .line 458
    .line 459
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 460
    .line 461
    .line 462
    iget-object p1, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 463
    .line 464
    check-cast p1, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;

    .line 465
    .line 466
    invoke-static {p1}, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->-$$Nest$msetEnableProtoLogNewHeaderFormat(Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;)V

    .line 467
    .line 468
    .line 469
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 470
    .line 471
    .line 472
    iget-object p1, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 473
    .line 474
    check-cast p1, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;

    .line 475
    .line 476
    invoke-static {p1}, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->-$$Nest$msetEnableEmbeddingIteratorV2(Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;)V

    .line 477
    .line 478
    .line 479
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 480
    .line 481
    .line 482
    iget-object p1, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 483
    .line 484
    check-cast p1, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;

    .line 485
    .line 486
    invoke-static {p1}, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->-$$Nest$msetEnableReusableDecompressionBuffer(Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;)V

    .line 487
    .line 488
    .line 489
    invoke-virtual {p0}, Lcom/android/server/appsearch/FrameworkServiceAppSearchConfig;->getEmbeddingIndexNumShards()I

    .line 490
    .line 491
    .line 492
    move-result p0

    .line 493
    const/4 p1, 0x1

    .line 494
    invoke-static {p1, p0}, Ljava/lang/Math;->max(II)I

    .line 495
    .line 496
    .line 497
    move-result p0

    .line 498
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 499
    .line 500
    .line 501
    iget-object p1, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 502
    .line 503
    check-cast p1, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;

    .line 504
    .line 505
    invoke-static {p1, p0}, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->-$$Nest$msetEmbeddingIndexNumShards(Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;I)V

    .line 506
    .line 507
    .line 508
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 509
    .line 510
    .line 511
    iget-object p0, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 512
    .line 513
    check-cast p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;

    .line 514
    .line 515
    invoke-static {p0}, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->-$$Nest$msetEnableSchemaTypeIdOptimization(Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;)V

    .line 516
    .line 517
    .line 518
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 519
    .line 520
    .line 521
    iget-object p0, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 522
    .line 523
    check-cast p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;

    .line 524
    .line 525
    invoke-static {p0}, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->-$$Nest$msetEnableOptimizeImprovements(Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;)V

    .line 526
    .line 527
    .line 528
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 529
    .line 530
    .line 531
    iget-object p0, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 532
    .line 533
    check-cast p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;

    .line 534
    .line 535
    invoke-static {p0}, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->-$$Nest$msetEnableRepeatedFieldJoins(Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;)V

    .line 536
    .line 537
    .line 538
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 539
    .line 540
    .line 541
    iget-object p0, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 542
    .line 543
    check-cast p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;

    .line 544
    .line 545
    invoke-static {p0}, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->-$$Nest$msetEnableNonExistentQualifiedIdJoin(Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;)V

    .line 546
    .line 547
    .line 548
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 549
    .line 550
    .line 551
    iget-object p0, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 552
    .line 553
    check-cast p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;

    .line 554
    .line 555
    invoke-static {p0}, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->-$$Nest$msetEnableSkipSetSchemaTypeEqualityCheck(Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;)V

    .line 556
    .line 557
    .line 558
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 559
    .line 560
    .line 561
    iget-object p0, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 562
    .line 563
    check-cast p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;

    .line 564
    .line 565
    invoke-static {p0}, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;->-$$Nest$msetEnableEmbedQueryOptimization(Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;)V

    .line 566
    .line 567
    .line 568
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 569
    .line 570
    .line 571
    move-result-object p0

    .line 572
    check-cast p0, Lcom/android/server/appsearch/icing/proto/IcingSearchEngineOptions;

    .line 573
    .line 574
    return-object p0

    .line 575
    :catchall_23e
    move-exception p0

    .line 576
    :try_start_23f
    monitor-exit v1
    :try_end_240
    .catchall {:try_start_23f .. :try_end_240} :catchall_23e

    .line 577
    throw p0

    .line 578
    :catchall_241
    move-exception p0

    .line 579
    :try_start_242
    monitor-exit p1
    :try_end_243
    .catchall {:try_start_242 .. :try_end_243} :catchall_241

    .line 580
    throw p0

    .line 581
    :catchall_244
    move-exception p0

    .line 582
    :try_start_245
    monitor-exit v1
    :try_end_246
    .catchall {:try_start_245 .. :try_end_246} :catchall_244

    .line 583
    throw p0

    .line 584
    :catchall_247
    move-exception p0

    .line 585
    :try_start_248
    monitor-exit p1
    :try_end_249
    .catchall {:try_start_248 .. :try_end_249} :catchall_247

    .line 586
    throw p0
.end method
