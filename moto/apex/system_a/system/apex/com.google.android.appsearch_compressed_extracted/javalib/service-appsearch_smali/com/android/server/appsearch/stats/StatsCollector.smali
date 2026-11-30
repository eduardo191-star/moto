.class public final Lcom/android/server/appsearch/stats/StatsCollector;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"

# interfaces
.implements Landroid/app/StatsManager$StatsPullAtomCallback;


# static fields
.field public static volatile sStatsCollector:Lcom/android/server/appsearch/stats/StatsCollector;


# direct methods
.method public static buildStatsEvent(ILcom/android/server/appsearch/icing/proto/StorageInfoProto;J)Landroid/util/StatsEvent;
    .registers 12

    .line 1
    invoke-virtual {p1}, Lcom/android/server/appsearch/icing/proto/StorageInfoProto;->getTotalStorageSize()J

    .line 2
    .line 3
    .line 4
    move-result-wide v0

    .line 5
    invoke-virtual {p1}, Lcom/android/server/appsearch/icing/proto/StorageInfoProto;->getDocumentStorageInfo()Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;

    .line 6
    .line 7
    .line 8
    move-result-object v2

    .line 9
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto$Builder;

    .line 10
    .line 11
    .line 12
    move-result-object v3

    .line 13
    invoke-virtual {v2}, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->getNumAliveDocuments()I

    .line 14
    .line 15
    .line 16
    move-result v4

    .line 17
    invoke-virtual {v3}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 18
    .line 19
    .line 20
    iget-object v5, v3, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 21
    .line 22
    check-cast v5, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;

    .line 23
    .line 24
    invoke-static {v5, v4}, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->-$$Nest$msetNumAliveDocuments(Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;I)V

    .line 25
    .line 26
    .line 27
    invoke-virtual {v2}, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->getNumDeletedDocuments()I

    .line 28
    .line 29
    .line 30
    move-result v4

    .line 31
    invoke-virtual {v3}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 32
    .line 33
    .line 34
    iget-object v5, v3, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 35
    .line 36
    check-cast v5, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;

    .line 37
    .line 38
    invoke-static {v5, v4}, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->-$$Nest$msetNumDeletedDocuments(Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;I)V

    .line 39
    .line 40
    .line 41
    invoke-virtual {v2}, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->getNumExpiredDocuments()I

    .line 42
    .line 43
    .line 44
    move-result v4

    .line 45
    invoke-virtual {v3}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 46
    .line 47
    .line 48
    iget-object v5, v3, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 49
    .line 50
    check-cast v5, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;

    .line 51
    .line 52
    invoke-static {v5, v4}, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->-$$Nest$msetNumExpiredDocuments(Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;I)V

    .line 53
    .line 54
    .line 55
    invoke-virtual {v2}, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->getDocumentStoreSize()J

    .line 56
    .line 57
    .line 58
    move-result-wide v4

    .line 59
    invoke-virtual {v3}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 60
    .line 61
    .line 62
    iget-object v6, v3, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 63
    .line 64
    check-cast v6, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;

    .line 65
    .line 66
    invoke-static {v6, v4, v5}, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->-$$Nest$msetDocumentStoreSize(Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;J)V

    .line 67
    .line 68
    .line 69
    invoke-virtual {v2}, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->getDocumentLogSize()J

    .line 70
    .line 71
    .line 72
    move-result-wide v4

    .line 73
    invoke-virtual {v3}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 74
    .line 75
    .line 76
    iget-object v6, v3, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 77
    .line 78
    check-cast v6, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;

    .line 79
    .line 80
    invoke-static {v6, v4, v5}, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->-$$Nest$msetDocumentLogSize(Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;J)V

    .line 81
    .line 82
    .line 83
    invoke-virtual {v2}, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->getKeyMapperSize()J

    .line 84
    .line 85
    .line 86
    move-result-wide v4

    .line 87
    invoke-virtual {v3}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 88
    .line 89
    .line 90
    iget-object v6, v3, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 91
    .line 92
    check-cast v6, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;

    .line 93
    .line 94
    invoke-static {v6, v4, v5}, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->-$$Nest$msetKeyMapperSize(Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;J)V

    .line 95
    .line 96
    .line 97
    invoke-virtual {v2}, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->getDocumentIdMapperSize()J

    .line 98
    .line 99
    .line 100
    move-result-wide v4

    .line 101
    invoke-virtual {v3}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 102
    .line 103
    .line 104
    iget-object v6, v3, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 105
    .line 106
    check-cast v6, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;

    .line 107
    .line 108
    invoke-static {v6, v4, v5}, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->-$$Nest$msetDocumentIdMapperSize(Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;J)V

    .line 109
    .line 110
    .line 111
    invoke-virtual {v2}, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->getScoreCacheSize()J

    .line 112
    .line 113
    .line 114
    move-result-wide v4

    .line 115
    invoke-virtual {v3}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 116
    .line 117
    .line 118
    iget-object v6, v3, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 119
    .line 120
    check-cast v6, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;

    .line 121
    .line 122
    invoke-static {v6, v4, v5}, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->-$$Nest$msetScoreCacheSize(Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;J)V

    .line 123
    .line 124
    .line 125
    invoke-virtual {v2}, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->getFilterCacheSize()J

    .line 126
    .line 127
    .line 128
    move-result-wide v4

    .line 129
    invoke-virtual {v3}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 130
    .line 131
    .line 132
    iget-object v6, v3, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 133
    .line 134
    check-cast v6, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;

    .line 135
    .line 136
    invoke-static {v6, v4, v5}, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->-$$Nest$msetFilterCacheSize(Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;J)V

    .line 137
    .line 138
    .line 139
    invoke-virtual {v2}, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->getCorpusMapperSize()J

    .line 140
    .line 141
    .line 142
    move-result-wide v4

    .line 143
    invoke-virtual {v3}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 144
    .line 145
    .line 146
    iget-object v6, v3, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 147
    .line 148
    check-cast v6, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;

    .line 149
    .line 150
    invoke-static {v6, v4, v5}, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->-$$Nest$msetCorpusMapperSize(Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;J)V

    .line 151
    .line 152
    .line 153
    invoke-virtual {v2}, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->getCorpusScoreCacheSize()J

    .line 154
    .line 155
    .line 156
    move-result-wide v4

    .line 157
    invoke-virtual {v3}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 158
    .line 159
    .line 160
    iget-object v6, v3, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 161
    .line 162
    check-cast v6, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;

    .line 163
    .line 164
    invoke-static {v6, v4, v5}, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->-$$Nest$msetCorpusScoreCacheSize(Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;J)V

    .line 165
    .line 166
    .line 167
    invoke-virtual {v2}, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->getNamespaceIdMapperSize()J

    .line 168
    .line 169
    .line 170
    move-result-wide v4

    .line 171
    invoke-virtual {v3}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 172
    .line 173
    .line 174
    iget-object v6, v3, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 175
    .line 176
    check-cast v6, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;

    .line 177
    .line 178
    invoke-static {v6, v4, v5}, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->-$$Nest$msetNamespaceIdMapperSize(Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;J)V

    .line 179
    .line 180
    .line 181
    invoke-virtual {v2}, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->getNumNamespaces()I

    .line 182
    .line 183
    .line 184
    move-result v2

    .line 185
    invoke-virtual {v3}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 186
    .line 187
    .line 188
    iget-object v4, v3, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 189
    .line 190
    check-cast v4, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;

    .line 191
    .line 192
    invoke-static {v4, v2}, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->-$$Nest$msetNumNamespaces(Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;I)V

    .line 193
    .line 194
    .line 195
    invoke-virtual {v3}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 196
    .line 197
    .line 198
    move-result-object v2

    .line 199
    check-cast v2, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;

    .line 200
    .line 201
    invoke-virtual {v2}, Lcom/android/server/appsearch/protobuf/AbstractMessageLite;->toByteArray()[B

    .line 202
    .line 203
    .line 204
    move-result-object v2

    .line 205
    invoke-virtual {p1}, Lcom/android/server/appsearch/icing/proto/StorageInfoProto;->getSchemaStoreStorageInfo()Lcom/android/server/appsearch/icing/proto/SchemaStoreStorageInfoProto;

    .line 206
    .line 207
    .line 208
    move-result-object v3

    .line 209
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/SchemaStoreStorageInfoProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/SchemaStoreStorageInfoProto$Builder;

    .line 210
    .line 211
    .line 212
    move-result-object v4

    .line 213
    invoke-virtual {v3}, Lcom/android/server/appsearch/icing/proto/SchemaStoreStorageInfoProto;->getSchemaStoreSize()J

    .line 214
    .line 215
    .line 216
    move-result-wide v5

    .line 217
    invoke-virtual {v4}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 218
    .line 219
    .line 220
    iget-object v7, v4, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 221
    .line 222
    check-cast v7, Lcom/android/server/appsearch/icing/proto/SchemaStoreStorageInfoProto;

    .line 223
    .line 224
    invoke-static {v7, v5, v6}, Lcom/android/server/appsearch/icing/proto/SchemaStoreStorageInfoProto;->-$$Nest$msetSchemaStoreSize(Lcom/android/server/appsearch/icing/proto/SchemaStoreStorageInfoProto;J)V

    .line 225
    .line 226
    .line 227
    invoke-virtual {v3}, Lcom/android/server/appsearch/icing/proto/SchemaStoreStorageInfoProto;->getNumSchemaTypes()I

    .line 228
    .line 229
    .line 230
    move-result v5

    .line 231
    invoke-virtual {v4}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 232
    .line 233
    .line 234
    iget-object v6, v4, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 235
    .line 236
    check-cast v6, Lcom/android/server/appsearch/icing/proto/SchemaStoreStorageInfoProto;

    .line 237
    .line 238
    invoke-static {v6, v5}, Lcom/android/server/appsearch/icing/proto/SchemaStoreStorageInfoProto;->-$$Nest$msetNumSchemaTypes(Lcom/android/server/appsearch/icing/proto/SchemaStoreStorageInfoProto;I)V

    .line 239
    .line 240
    .line 241
    invoke-virtual {v3}, Lcom/android/server/appsearch/icing/proto/SchemaStoreStorageInfoProto;->getNumTotalSections()I

    .line 242
    .line 243
    .line 244
    move-result v5

    .line 245
    invoke-virtual {v4}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 246
    .line 247
    .line 248
    iget-object v6, v4, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 249
    .line 250
    check-cast v6, Lcom/android/server/appsearch/icing/proto/SchemaStoreStorageInfoProto;

    .line 251
    .line 252
    invoke-static {v6, v5}, Lcom/android/server/appsearch/icing/proto/SchemaStoreStorageInfoProto;->-$$Nest$msetNumTotalSections(Lcom/android/server/appsearch/icing/proto/SchemaStoreStorageInfoProto;I)V

    .line 253
    .line 254
    .line 255
    invoke-virtual {v3}, Lcom/android/server/appsearch/icing/proto/SchemaStoreStorageInfoProto;->getNumSchemaTypesSectionsExhausted()I

    .line 256
    .line 257
    .line 258
    move-result v3

    .line 259
    invoke-virtual {v4}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 260
    .line 261
    .line 262
    iget-object v5, v4, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 263
    .line 264
    check-cast v5, Lcom/android/server/appsearch/icing/proto/SchemaStoreStorageInfoProto;

    .line 265
    .line 266
    invoke-static {v5, v3}, Lcom/android/server/appsearch/icing/proto/SchemaStoreStorageInfoProto;->-$$Nest$msetNumSchemaTypesSectionsExhausted(Lcom/android/server/appsearch/icing/proto/SchemaStoreStorageInfoProto;I)V

    .line 267
    .line 268
    .line 269
    invoke-virtual {v4}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 270
    .line 271
    .line 272
    move-result-object v3

    .line 273
    check-cast v3, Lcom/android/server/appsearch/icing/proto/SchemaStoreStorageInfoProto;

    .line 274
    .line 275
    invoke-virtual {v3}, Lcom/android/server/appsearch/protobuf/AbstractMessageLite;->toByteArray()[B

    .line 276
    .line 277
    .line 278
    move-result-object v3

    .line 279
    invoke-virtual {p1}, Lcom/android/server/appsearch/icing/proto/StorageInfoProto;->getIndexStorageInfo()Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;

    .line 280
    .line 281
    .line 282
    move-result-object p1

    .line 283
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto$Builder;

    .line 284
    .line 285
    .line 286
    move-result-object v4

    .line 287
    invoke-virtual {p1}, Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;->getIndexSize()J

    .line 288
    .line 289
    .line 290
    move-result-wide v5

    .line 291
    invoke-virtual {v4}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 292
    .line 293
    .line 294
    iget-object v7, v4, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 295
    .line 296
    check-cast v7, Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;

    .line 297
    .line 298
    invoke-static {v7, v5, v6}, Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;->-$$Nest$msetIndexSize(Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;J)V

    .line 299
    .line 300
    .line 301
    invoke-virtual {p1}, Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;->getLiteIndexLexiconSize()J

    .line 302
    .line 303
    .line 304
    move-result-wide v5

    .line 305
    invoke-virtual {v4}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 306
    .line 307
    .line 308
    iget-object v7, v4, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 309
    .line 310
    check-cast v7, Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;

    .line 311
    .line 312
    invoke-static {v7, v5, v6}, Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;->-$$Nest$msetLiteIndexLexiconSize(Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;J)V

    .line 313
    .line 314
    .line 315
    invoke-virtual {p1}, Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;->getLiteIndexHitBufferSize()J

    .line 316
    .line 317
    .line 318
    move-result-wide v5

    .line 319
    invoke-virtual {v4}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 320
    .line 321
    .line 322
    iget-object v7, v4, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 323
    .line 324
    check-cast v7, Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;

    .line 325
    .line 326
    invoke-static {v7, v5, v6}, Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;->-$$Nest$msetLiteIndexHitBufferSize(Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;J)V

    .line 327
    .line 328
    .line 329
    invoke-virtual {p1}, Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;->getMainIndexLexiconSize()J

    .line 330
    .line 331
    .line 332
    move-result-wide v5

    .line 333
    invoke-virtual {v4}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 334
    .line 335
    .line 336
    iget-object v7, v4, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 337
    .line 338
    check-cast v7, Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;

    .line 339
    .line 340
    invoke-static {v7, v5, v6}, Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;->-$$Nest$msetMainIndexLexiconSize(Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;J)V

    .line 341
    .line 342
    .line 343
    invoke-virtual {p1}, Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;->getMainIndexStorageSize()J

    .line 344
    .line 345
    .line 346
    move-result-wide v5

    .line 347
    invoke-virtual {v4}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 348
    .line 349
    .line 350
    iget-object v7, v4, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 351
    .line 352
    check-cast v7, Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;

    .line 353
    .line 354
    invoke-static {v7, v5, v6}, Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;->-$$Nest$msetMainIndexStorageSize(Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;J)V

    .line 355
    .line 356
    .line 357
    invoke-virtual {p1}, Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;->getMainIndexBlockSize()J

    .line 358
    .line 359
    .line 360
    move-result-wide v5

    .line 361
    invoke-virtual {v4}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 362
    .line 363
    .line 364
    iget-object v7, v4, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 365
    .line 366
    check-cast v7, Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;

    .line 367
    .line 368
    invoke-static {v7, v5, v6}, Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;->-$$Nest$msetMainIndexBlockSize(Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;J)V

    .line 369
    .line 370
    .line 371
    invoke-virtual {p1}, Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;->getNumBlocks()I

    .line 372
    .line 373
    .line 374
    move-result v5

    .line 375
    invoke-virtual {v4}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 376
    .line 377
    .line 378
    iget-object v6, v4, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 379
    .line 380
    check-cast v6, Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;

    .line 381
    .line 382
    invoke-static {v6, v5}, Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;->-$$Nest$msetNumBlocks(Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;I)V

    .line 383
    .line 384
    .line 385
    invoke-virtual {p1}, Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;->getMinFreeFraction()F

    .line 386
    .line 387
    .line 388
    move-result p1

    .line 389
    invoke-virtual {v4}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 390
    .line 391
    .line 392
    iget-object v5, v4, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 393
    .line 394
    check-cast v5, Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;

    .line 395
    .line 396
    invoke-static {v5, p1}, Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;->-$$Nest$msetMinFreeFraction(Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;F)V

    .line 397
    .line 398
    .line 399
    invoke-virtual {v4}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 400
    .line 401
    .line 402
    move-result-object p1

    .line 403
    check-cast p1, Lcom/android/server/appsearch/icing/proto/IndexStorageInfoProto;

    .line 404
    .line 405
    invoke-virtual {p1}, Lcom/android/server/appsearch/protobuf/AbstractMessageLite;->toByteArray()[B

    .line 406
    .line 407
    .line 408
    move-result-object p1

    .line 409
    invoke-static {}, Landroid/util/StatsEvent;->newBuilder()Landroid/util/StatsEvent$Builder;

    .line 410
    .line 411
    .line 412
    move-result-object v4

    .line 413
    const/16 v5, 0x2784

    .line 414
    .line 415
    invoke-virtual {v4, v5}, Landroid/util/StatsEvent$Builder;->setAtomId(I)Landroid/util/StatsEvent$Builder;

    .line 416
    .line 417
    .line 418
    invoke-virtual {v4, p0}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 419
    .line 420
    .line 421
    invoke-virtual {v4, v0, v1}, Landroid/util/StatsEvent$Builder;->writeLong(J)Landroid/util/StatsEvent$Builder;

    .line 422
    .line 423
    .line 424
    invoke-virtual {v4, v2}, Landroid/util/StatsEvent$Builder;->writeByteArray([B)Landroid/util/StatsEvent$Builder;

    .line 425
    .line 426
    .line 427
    invoke-virtual {v4, v3}, Landroid/util/StatsEvent$Builder;->writeByteArray([B)Landroid/util/StatsEvent$Builder;

    .line 428
    .line 429
    .line 430
    invoke-virtual {v4, p1}, Landroid/util/StatsEvent$Builder;->writeByteArray([B)Landroid/util/StatsEvent$Builder;

    .line 431
    .line 432
    .line 433
    invoke-virtual {v4, p2, p3}, Landroid/util/StatsEvent$Builder;->writeLong(J)Landroid/util/StatsEvent$Builder;

    .line 434
    .line 435
    .line 436
    invoke-virtual {v4}, Landroid/util/StatsEvent$Builder;->build()Landroid/util/StatsEvent;

    .line 437
    .line 438
    .line 439
    move-result-object p0

    .line 440
    return-object p0
.end method


# virtual methods
.method public final onPullAtom(ILjava/util/List;)I
    .registers 10

    .line 1
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    const/16 p0, 0x2784

    .line 5
    .line 6
    const-string v0, "AppSearchStatsCollector"

    .line 7
    .line 8
    if-eq p1, p0, :cond_1c

    .line 9
    .line 10
    new-instance p0, Ljava/lang/StringBuilder;

    .line 11
    .line 12
    const-string p2, "unexpected atom ID "

    .line 13
    .line 14
    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 15
    .line 16
    .line 17
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 18
    .line 19
    .line 20
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 21
    .line 22
    .line 23
    move-result-object p0

    .line 24
    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 25
    .line 26
    .line 27
    const/4 p0, 0x1

    .line 28
    return p0

    .line 29
    :cond_1c
    invoke-static {}, Lcom/android/server/appsearch/AppSearchUserInstanceManager;->getInstance()Lcom/android/server/appsearch/AppSearchUserInstanceManager;

    .line 30
    .line 31
    .line 32
    move-result-object p0

    .line 33
    iget-object p1, p0, Lcom/android/server/appsearch/AppSearchUserInstanceManager;->mFutureInstanceMapLock:Ljava/util/concurrent/locks/ReentrantLock;

    .line 34
    .line 35
    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 36
    .line 37
    .line 38
    :try_start_25
    new-instance p1, Ljava/util/ArrayList;

    .line 39
    .line 40
    iget-object v1, p0, Lcom/android/server/appsearch/AppSearchUserInstanceManager;->mFutureInstancesLocked:Ljava/util/Map;

    .line 41
    .line 42
    check-cast v1, Landroid/util/ArrayMap;

    .line 43
    .line 44
    invoke-virtual {v1}, Landroid/util/ArrayMap;->keySet()Ljava/util/Set;

    .line 45
    .line 46
    .line 47
    move-result-object v1

    .line 48
    invoke-direct {p1, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V
    :try_end_32
    .catchall {:try_start_25 .. :try_end_32} :catchall_91

    .line 49
    .line 50
    .line 51
    iget-object v1, p0, Lcom/android/server/appsearch/AppSearchUserInstanceManager;->mFutureInstanceMapLock:Ljava/util/concurrent/locks/ReentrantLock;

    .line 52
    .line 53
    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 54
    .line 55
    .line 56
    const/4 v1, 0x0

    .line 57
    :goto_38
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    .line 58
    .line 59
    .line 60
    move-result v2

    .line 61
    if-ge v1, v2, :cond_8c

    .line 62
    .line 63
    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 64
    .line 65
    .line 66
    move-result-object v2

    .line 67
    check-cast v2, Landroid/os/UserHandle;

    .line 68
    .line 69
    :try_start_44
    invoke-virtual {p0, v2}, Lcom/android/server/appsearch/AppSearchUserInstanceManager;->getUserInstance(Landroid/os/UserHandle;)Lcom/android/server/appsearch/AppSearchUserInstance;

    .line 70
    .line 71
    .line 72
    move-result-object v3

    .line 73
    new-instance v4, Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 74
    .line 75
    invoke-direct {v4}, Landroid/app/appsearch/stats/BaseStats$Builder;-><init>()V

    .line 76
    .line 77
    .line 78
    iget-object v5, v3, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 79
    .line 80
    iget-boolean v5, v5, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->mIsVMEnabled:Z

    .line 81
    .line 82
    invoke-virtual {v4, v5}, Landroid/app/appsearch/stats/BaseStats$Builder;->setLaunchVMEnabled(Z)Landroid/app/appsearch/stats/BaseStats$Builder;

    .line 83
    .line 84
    .line 85
    move-result-object v4

    .line 86
    invoke-virtual {v4}, Landroid/app/appsearch/stats/BaseStats$Builder;->build()Landroid/app/appsearch/stats/BaseStats;

    .line 87
    .line 88
    .line 89
    move-result-object v4

    .line 90
    invoke-virtual {v4}, Landroid/app/appsearch/stats/BaseStats;->getEnabledFeatures()J

    .line 91
    .line 92
    .line 93
    move-result-wide v4

    .line 94
    iget-object v3, v3, Lcom/android/server/appsearch/AppSearchUserInstance;->mAppSearchImpl:Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;

    .line 95
    .line 96
    const/4 v6, 0x0

    .line 97
    invoke-virtual {v3, v6}, Lcom/android/server/appsearch/external/localstorage/AppSearchImpl;->getRawStorageInfoProto(Lcom/android/server/appsearch/external/localstorage/stats/CallStats$Builder;)Lcom/android/server/appsearch/icing/proto/StorageInfoProto;

    .line 98
    .line 99
    .line 100
    move-result-object v3

    .line 101
    invoke-virtual {v2}, Landroid/os/UserHandle;->getIdentifier()I

    .line 102
    .line 103
    .line 104
    move-result v6

    .line 105
    invoke-static {v6, v3, v4, v5}, Lcom/android/server/appsearch/stats/StatsCollector;->buildStatsEvent(ILcom/android/server/appsearch/icing/proto/StorageInfoProto;J)Landroid/util/StatsEvent;

    .line 106
    .line 107
    .line 108
    move-result-object v3

    .line 109
    invoke-interface {p2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_6f
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_44 .. :try_end_6f} :catch_70
    .catch Ljava/lang/RuntimeException; {:try_start_44 .. :try_end_6f} :catch_70
    .catch Ljava/lang/InterruptedException; {:try_start_44 .. :try_end_6f} :catch_70
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_44 .. :try_end_6f} :catch_70

    .line 110
    .line 111
    .line 112
    goto :goto_89

    .line 113
    :catch_70
    move-exception v3

    .line 114
    new-instance v4, Ljava/lang/StringBuilder;

    .line 115
    .line 116
    const-string v5, "Failed to pull the storage info for user "

    .line 117
    .line 118
    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 119
    .line 120
    .line 121
    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 122
    .line 123
    .line 124
    move-result-object v2

    .line 125
    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 126
    .line 127
    .line 128
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 129
    .line 130
    .line 131
    move-result-object v2

    .line 132
    invoke-static {v0, v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 133
    .line 134
    .line 135
    invoke-static {v3}, Landroid/app/appsearch/util/ExceptionUtil;->handleException(Ljava/lang/Exception;)V

    .line 136
    .line 137
    .line 138
    :goto_89
    add-int/lit8 v1, v1, 0x1

    .line 139
    .line 140
    goto :goto_38

    .line 141
    :cond_8c
    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    .line 142
    .line 143
    .line 144
    move-result p0

    .line 145
    return p0

    .line 146
    :catchall_91
    move-exception p1

    .line 147
    iget-object p0, p0, Lcom/android/server/appsearch/AppSearchUserInstanceManager;->mFutureInstanceMapLock:Ljava/util/concurrent/locks/ReentrantLock;

    .line 148
    .line 149
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 150
    .line 151
    .line 152
    throw p1
.end method
