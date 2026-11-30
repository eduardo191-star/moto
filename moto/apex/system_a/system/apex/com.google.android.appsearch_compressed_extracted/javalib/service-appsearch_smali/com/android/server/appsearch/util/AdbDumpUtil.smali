.class public abstract Lcom/android/server/appsearch/util/AdbDumpUtil;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# static fields
.field public static final HEX_ARRAY:[C


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 1
    const-string v0, "0123456789ABCDEF"

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/lang/String;->toCharArray()[C

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    sput-object v0, Lcom/android/server/appsearch/util/AdbDumpUtil;->HEX_ARRAY:[C

    .line 8
    .line 9
    return-void
.end method

.method public static desensitizeDebugInfo(Lcom/android/server/appsearch/icing/proto/DebugInfoProto;)Lcom/android/server/appsearch/icing/proto/DebugInfoProto;
    .registers 10

    .line 1
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->toBuilder()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;

    .line 5
    .line 6
    .line 7
    move-result-object p0

    .line 8
    check-cast p0, Lcom/android/server/appsearch/icing/proto/DebugInfoProto$Builder;

    .line 9
    .line 10
    iget-object v0, p0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 11
    .line 12
    check-cast v0, Lcom/android/server/appsearch/icing/proto/DebugInfoProto;

    .line 13
    .line 14
    invoke-virtual {v0}, Lcom/android/server/appsearch/icing/proto/DebugInfoProto;->getDocumentInfo()Lcom/android/server/appsearch/icing/proto/DocumentDebugInfoProto;

    .line 15
    .line 16
    .line 17
    move-result-object v0

    .line 18
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->toBuilder()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;

    .line 19
    .line 20
    .line 21
    move-result-object v0

    .line 22
    check-cast v0, Lcom/android/server/appsearch/icing/proto/DocumentDebugInfoProto$Builder;

    .line 23
    .line 24
    const/4 v1, 0x0

    .line 25
    move v2, v1

    .line 26
    :goto_19
    iget-object v3, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 27
    .line 28
    check-cast v3, Lcom/android/server/appsearch/icing/proto/DocumentDebugInfoProto;

    .line 29
    .line 30
    invoke-virtual {v3}, Lcom/android/server/appsearch/icing/proto/DocumentDebugInfoProto;->getCorpusInfoCount()I

    .line 31
    .line 32
    .line 33
    move-result v3

    .line 34
    iget-object v4, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 35
    .line 36
    if-ge v2, v3, :cond_70

    .line 37
    .line 38
    check-cast v4, Lcom/android/server/appsearch/icing/proto/DocumentDebugInfoProto;

    .line 39
    .line 40
    invoke-virtual {v4, v2}, Lcom/android/server/appsearch/icing/proto/DocumentDebugInfoProto;->getCorpusInfo(I)Lcom/android/server/appsearch/icing/proto/DocumentDebugInfoProto$CorpusInfo;

    .line 41
    .line 42
    .line 43
    move-result-object v3

    .line 44
    invoke-virtual {v3}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->toBuilder()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;

    .line 45
    .line 46
    .line 47
    move-result-object v3

    .line 48
    check-cast v3, Lcom/android/server/appsearch/icing/proto/DocumentDebugInfoProto$CorpusInfo$Builder;

    .line 49
    .line 50
    iget-object v4, v3, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 51
    .line 52
    check-cast v4, Lcom/android/server/appsearch/icing/proto/DocumentDebugInfoProto$CorpusInfo;

    .line 53
    .line 54
    invoke-virtual {v4}, Lcom/android/server/appsearch/icing/proto/DocumentDebugInfoProto$CorpusInfo;->getNamespace()Ljava/lang/String;

    .line 55
    .line 56
    .line 57
    move-result-object v4

    .line 58
    invoke-static {v4}, Lcom/android/server/appsearch/util/AdbDumpUtil;->generateFingerprintMd5(Ljava/lang/String;)Ljava/lang/String;

    .line 59
    .line 60
    .line 61
    move-result-object v4

    .line 62
    invoke-virtual {v3}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 63
    .line 64
    .line 65
    iget-object v5, v3, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 66
    .line 67
    check-cast v5, Lcom/android/server/appsearch/icing/proto/DocumentDebugInfoProto$CorpusInfo;

    .line 68
    .line 69
    invoke-static {v5, v4}, Lcom/android/server/appsearch/icing/proto/DocumentDebugInfoProto$CorpusInfo;->-$$Nest$msetNamespace(Lcom/android/server/appsearch/icing/proto/DocumentDebugInfoProto$CorpusInfo;Ljava/lang/String;)V

    .line 70
    .line 71
    .line 72
    iget-object v4, v3, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 73
    .line 74
    check-cast v4, Lcom/android/server/appsearch/icing/proto/DocumentDebugInfoProto$CorpusInfo;

    .line 75
    .line 76
    invoke-virtual {v4}, Lcom/android/server/appsearch/icing/proto/DocumentDebugInfoProto$CorpusInfo;->getSchema()Ljava/lang/String;

    .line 77
    .line 78
    .line 79
    move-result-object v4

    .line 80
    invoke-static {v4}, Lcom/android/server/appsearch/util/AdbDumpUtil;->generateFingerprintMd5(Ljava/lang/String;)Ljava/lang/String;

    .line 81
    .line 82
    .line 83
    move-result-object v4

    .line 84
    invoke-virtual {v3}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 85
    .line 86
    .line 87
    iget-object v5, v3, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 88
    .line 89
    check-cast v5, Lcom/android/server/appsearch/icing/proto/DocumentDebugInfoProto$CorpusInfo;

    .line 90
    .line 91
    invoke-static {v5, v4}, Lcom/android/server/appsearch/icing/proto/DocumentDebugInfoProto$CorpusInfo;->-$$Nest$msetSchema(Lcom/android/server/appsearch/icing/proto/DocumentDebugInfoProto$CorpusInfo;Ljava/lang/String;)V

    .line 92
    .line 93
    .line 94
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 95
    .line 96
    .line 97
    iget-object v4, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 98
    .line 99
    check-cast v4, Lcom/android/server/appsearch/icing/proto/DocumentDebugInfoProto;

    .line 100
    .line 101
    invoke-virtual {v3}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 102
    .line 103
    .line 104
    move-result-object v3

    .line 105
    check-cast v3, Lcom/android/server/appsearch/icing/proto/DocumentDebugInfoProto$CorpusInfo;

    .line 106
    .line 107
    invoke-static {v4, v2, v3}, Lcom/android/server/appsearch/icing/proto/DocumentDebugInfoProto;->-$$Nest$msetCorpusInfo(Lcom/android/server/appsearch/icing/proto/DocumentDebugInfoProto;ILcom/android/server/appsearch/icing/proto/DocumentDebugInfoProto$CorpusInfo;)V

    .line 108
    .line 109
    .line 110
    add-int/lit8 v2, v2, 0x1

    .line 111
    .line 112
    goto :goto_19

    .line 113
    :cond_70
    check-cast v4, Lcom/android/server/appsearch/icing/proto/DocumentDebugInfoProto;

    .line 114
    .line 115
    invoke-virtual {v4}, Lcom/android/server/appsearch/icing/proto/DocumentDebugInfoProto;->getDocumentStorageInfo()Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;

    .line 116
    .line 117
    .line 118
    move-result-object v2

    .line 119
    invoke-virtual {v2}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->toBuilder()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;

    .line 120
    .line 121
    .line 122
    move-result-object v2

    .line 123
    check-cast v2, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto$Builder;

    .line 124
    .line 125
    move v3, v1

    .line 126
    :goto_7d
    iget-object v4, v2, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 127
    .line 128
    check-cast v4, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;

    .line 129
    .line 130
    invoke-virtual {v4}, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->getNamespaceStorageInfoCount()I

    .line 131
    .line 132
    .line 133
    move-result v4

    .line 134
    if-ge v3, v4, :cond_be

    .line 135
    .line 136
    iget-object v4, v2, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 137
    .line 138
    check-cast v4, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;

    .line 139
    .line 140
    invoke-virtual {v4, v3}, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->getNamespaceStorageInfo(I)Lcom/android/server/appsearch/icing/proto/NamespaceStorageInfoProto;

    .line 141
    .line 142
    .line 143
    move-result-object v4

    .line 144
    invoke-virtual {v4}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->toBuilder()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;

    .line 145
    .line 146
    .line 147
    move-result-object v4

    .line 148
    check-cast v4, Lcom/android/server/appsearch/icing/proto/NamespaceStorageInfoProto$Builder;

    .line 149
    .line 150
    iget-object v5, v4, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 151
    .line 152
    check-cast v5, Lcom/android/server/appsearch/icing/proto/NamespaceStorageInfoProto;

    .line 153
    .line 154
    invoke-virtual {v5}, Lcom/android/server/appsearch/icing/proto/NamespaceStorageInfoProto;->getNamespace()Ljava/lang/String;

    .line 155
    .line 156
    .line 157
    move-result-object v5

    .line 158
    invoke-static {v5}, Lcom/android/server/appsearch/util/AdbDumpUtil;->generateFingerprintMd5(Ljava/lang/String;)Ljava/lang/String;

    .line 159
    .line 160
    .line 161
    move-result-object v5

    .line 162
    invoke-virtual {v4}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 163
    .line 164
    .line 165
    iget-object v6, v4, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 166
    .line 167
    check-cast v6, Lcom/android/server/appsearch/icing/proto/NamespaceStorageInfoProto;

    .line 168
    .line 169
    invoke-static {v6, v5}, Lcom/android/server/appsearch/icing/proto/NamespaceStorageInfoProto;->-$$Nest$msetNamespace(Lcom/android/server/appsearch/icing/proto/NamespaceStorageInfoProto;Ljava/lang/String;)V

    .line 170
    .line 171
    .line 172
    invoke-virtual {v2}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 173
    .line 174
    .line 175
    iget-object v5, v2, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 176
    .line 177
    check-cast v5, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;

    .line 178
    .line 179
    invoke-virtual {v4}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 180
    .line 181
    .line 182
    move-result-object v4

    .line 183
    check-cast v4, Lcom/android/server/appsearch/icing/proto/NamespaceStorageInfoProto;

    .line 184
    .line 185
    invoke-static {v5, v3, v4}, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;->-$$Nest$msetNamespaceStorageInfo(Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;ILcom/android/server/appsearch/icing/proto/NamespaceStorageInfoProto;)V

    .line 186
    .line 187
    .line 188
    add-int/lit8 v3, v3, 0x1

    .line 189
    .line 190
    goto :goto_7d

    .line 191
    :cond_be
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 192
    .line 193
    .line 194
    iget-object v3, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 195
    .line 196
    check-cast v3, Lcom/android/server/appsearch/icing/proto/DocumentDebugInfoProto;

    .line 197
    .line 198
    invoke-virtual {v2}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 199
    .line 200
    .line 201
    move-result-object v2

    .line 202
    check-cast v2, Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;

    .line 203
    .line 204
    invoke-static {v3, v2}, Lcom/android/server/appsearch/icing/proto/DocumentDebugInfoProto;->-$$Nest$msetDocumentStorageInfo(Lcom/android/server/appsearch/icing/proto/DocumentDebugInfoProto;Lcom/android/server/appsearch/icing/proto/DocumentStorageInfoProto;)V

    .line 205
    .line 206
    .line 207
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 208
    .line 209
    .line 210
    iget-object v2, p0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 211
    .line 212
    check-cast v2, Lcom/android/server/appsearch/icing/proto/DebugInfoProto;

    .line 213
    .line 214
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 215
    .line 216
    .line 217
    move-result-object v0

    .line 218
    check-cast v0, Lcom/android/server/appsearch/icing/proto/DocumentDebugInfoProto;

    .line 219
    .line 220
    invoke-static {v2, v0}, Lcom/android/server/appsearch/icing/proto/DebugInfoProto;->-$$Nest$msetDocumentInfo(Lcom/android/server/appsearch/icing/proto/DebugInfoProto;Lcom/android/server/appsearch/icing/proto/DocumentDebugInfoProto;)V

    .line 221
    .line 222
    .line 223
    iget-object v0, p0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 224
    .line 225
    check-cast v0, Lcom/android/server/appsearch/icing/proto/DebugInfoProto;

    .line 226
    .line 227
    invoke-virtual {v0}, Lcom/android/server/appsearch/icing/proto/DebugInfoProto;->getSchemaInfo()Lcom/android/server/appsearch/icing/proto/SchemaDebugInfoProto;

    .line 228
    .line 229
    .line 230
    move-result-object v0

    .line 231
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->toBuilder()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;

    .line 232
    .line 233
    .line 234
    move-result-object v0

    .line 235
    check-cast v0, Lcom/android/server/appsearch/icing/proto/SchemaDebugInfoProto$Builder;

    .line 236
    .line 237
    iget-object v2, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 238
    .line 239
    check-cast v2, Lcom/android/server/appsearch/icing/proto/SchemaDebugInfoProto;

    .line 240
    .line 241
    invoke-virtual {v2}, Lcom/android/server/appsearch/icing/proto/SchemaDebugInfoProto;->getSchema()Lcom/android/server/appsearch/icing/proto/SchemaProto;

    .line 242
    .line 243
    .line 244
    move-result-object v2

    .line 245
    invoke-virtual {v2}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->toBuilder()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;

    .line 246
    .line 247
    .line 248
    move-result-object v2

    .line 249
    check-cast v2, Lcom/android/server/appsearch/icing/proto/SchemaProto$Builder;

    .line 250
    .line 251
    move v3, v1

    .line 252
    :goto_fb
    iget-object v4, v2, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 253
    .line 254
    check-cast v4, Lcom/android/server/appsearch/icing/proto/SchemaProto;

    .line 255
    .line 256
    invoke-virtual {v4}, Lcom/android/server/appsearch/icing/proto/SchemaProto;->getTypesCount()I

    .line 257
    .line 258
    .line 259
    move-result v4

    .line 260
    if-ge v3, v4, :cond_1cb

    .line 261
    .line 262
    iget-object v4, v2, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 263
    .line 264
    check-cast v4, Lcom/android/server/appsearch/icing/proto/SchemaProto;

    .line 265
    .line 266
    invoke-virtual {v4, v3}, Lcom/android/server/appsearch/icing/proto/SchemaProto;->getTypes(I)Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;

    .line 267
    .line 268
    .line 269
    move-result-object v4

    .line 270
    invoke-virtual {v4}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->toBuilder()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;

    .line 271
    .line 272
    .line 273
    move-result-object v4

    .line 274
    check-cast v4, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto$Builder;

    .line 275
    .line 276
    invoke-virtual {v4}, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto$Builder;->getSchemaType()Ljava/lang/String;

    .line 277
    .line 278
    .line 279
    move-result-object v5

    .line 280
    invoke-static {v5}, Lcom/android/server/appsearch/util/AdbDumpUtil;->generateFingerprintMd5(Ljava/lang/String;)Ljava/lang/String;

    .line 281
    .line 282
    .line 283
    move-result-object v5

    .line 284
    invoke-virtual {v4}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 285
    .line 286
    .line 287
    iget-object v6, v4, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 288
    .line 289
    check-cast v6, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;

    .line 290
    .line 291
    invoke-static {v6, v5}, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;->-$$Nest$msetSchemaType(Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;Ljava/lang/String;)V

    .line 292
    .line 293
    .line 294
    iget-object v5, v4, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 295
    .line 296
    check-cast v5, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;

    .line 297
    .line 298
    invoke-virtual {v5}, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;->getDatabase()Ljava/lang/String;

    .line 299
    .line 300
    .line 301
    move-result-object v5

    .line 302
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    .line 303
    .line 304
    .line 305
    move-result v5

    .line 306
    if-nez v5, :cond_149

    .line 307
    .line 308
    iget-object v5, v4, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 309
    .line 310
    check-cast v5, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;

    .line 311
    .line 312
    invoke-virtual {v5}, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;->getDatabase()Ljava/lang/String;

    .line 313
    .line 314
    .line 315
    move-result-object v5

    .line 316
    invoke-static {v5}, Lcom/android/server/appsearch/util/AdbDumpUtil;->generateFingerprintMd5(Ljava/lang/String;)Ljava/lang/String;

    .line 317
    .line 318
    .line 319
    move-result-object v5

    .line 320
    invoke-virtual {v4}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 321
    .line 322
    .line 323
    iget-object v6, v4, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 324
    .line 325
    check-cast v6, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;

    .line 326
    .line 327
    invoke-static {v6, v5}, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;->-$$Nest$msetDatabase(Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;Ljava/lang/String;)V

    .line 328
    .line 329
    .line 330
    :cond_149
    move v5, v1

    .line 331
    :goto_14a
    iget-object v6, v4, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 332
    .line 333
    check-cast v6, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;

    .line 334
    .line 335
    invoke-virtual {v6}, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;->getPropertiesCount()I

    .line 336
    .line 337
    .line 338
    move-result v6

    .line 339
    if-ge v5, v6, :cond_1b7

    .line 340
    .line 341
    iget-object v6, v4, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 342
    .line 343
    check-cast v6, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;

    .line 344
    .line 345
    invoke-virtual {v6, v5}, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;->getProperties(I)Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;

    .line 346
    .line 347
    .line 348
    move-result-object v6

    .line 349
    invoke-virtual {v6}, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->getDataType()Lcom/android/server/appsearch/icing/proto/PropertyConfigProto$DataType$Code;

    .line 350
    .line 351
    .line 352
    move-result-object v7

    .line 353
    sget-object v8, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto$DataType$Code;->DOCUMENT:Lcom/android/server/appsearch/icing/proto/PropertyConfigProto$DataType$Code;

    .line 354
    .line 355
    if-ne v7, v8, :cond_1b4

    .line 356
    .line 357
    invoke-virtual {v6}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->toBuilder()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;

    .line 358
    .line 359
    .line 360
    move-result-object v6

    .line 361
    check-cast v6, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto$Builder;

    .line 362
    .line 363
    iget-object v7, v6, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 364
    .line 365
    check-cast v7, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;

    .line 366
    .line 367
    invoke-virtual {v7}, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->getSchemaType()Ljava/lang/String;

    .line 368
    .line 369
    .line 370
    move-result-object v7

    .line 371
    invoke-static {v7}, Lcom/android/server/appsearch/util/AdbDumpUtil;->generateFingerprintMd5(Ljava/lang/String;)Ljava/lang/String;

    .line 372
    .line 373
    .line 374
    move-result-object v7

    .line 375
    invoke-virtual {v6}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 376
    .line 377
    .line 378
    iget-object v8, v6, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 379
    .line 380
    check-cast v8, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;

    .line 381
    .line 382
    invoke-static {v8, v7}, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->-$$Nest$msetSchemaType(Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;Ljava/lang/String;)V

    .line 383
    .line 384
    .line 385
    iget-object v7, v4, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 386
    .line 387
    check-cast v7, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;

    .line 388
    .line 389
    invoke-virtual {v7}, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;->getDatabase()Ljava/lang/String;

    .line 390
    .line 391
    .line 392
    move-result-object v7

    .line 393
    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    .line 394
    .line 395
    .line 396
    move-result v7

    .line 397
    if-nez v7, :cond_1a4

    .line 398
    .line 399
    iget-object v7, v4, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 400
    .line 401
    check-cast v7, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;

    .line 402
    .line 403
    invoke-virtual {v7}, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;->getDatabase()Ljava/lang/String;

    .line 404
    .line 405
    .line 406
    move-result-object v7

    .line 407
    invoke-static {v7}, Lcom/android/server/appsearch/util/AdbDumpUtil;->generateFingerprintMd5(Ljava/lang/String;)Ljava/lang/String;

    .line 408
    .line 409
    .line 410
    move-result-object v7

    .line 411
    invoke-virtual {v4}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 412
    .line 413
    .line 414
    iget-object v8, v4, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 415
    .line 416
    check-cast v8, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;

    .line 417
    .line 418
    invoke-static {v8, v7}, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;->-$$Nest$msetDatabase(Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;Ljava/lang/String;)V

    .line 419
    .line 420
    .line 421
    :cond_1a4
    invoke-virtual {v4}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 422
    .line 423
    .line 424
    iget-object v7, v4, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 425
    .line 426
    check-cast v7, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;

    .line 427
    .line 428
    invoke-virtual {v6}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 429
    .line 430
    .line 431
    move-result-object v6

    .line 432
    check-cast v6, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;

    .line 433
    .line 434
    invoke-static {v7, v5, v6}, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;->-$$Nest$msetProperties(Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;ILcom/android/server/appsearch/icing/proto/PropertyConfigProto;)V

    .line 435
    .line 436
    .line 437
    :cond_1b4
    add-int/lit8 v5, v5, 0x1

    .line 438
    .line 439
    goto :goto_14a

    .line 440
    :cond_1b7
    invoke-virtual {v2}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 441
    .line 442
    .line 443
    iget-object v5, v2, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 444
    .line 445
    check-cast v5, Lcom/android/server/appsearch/icing/proto/SchemaProto;

    .line 446
    .line 447
    invoke-virtual {v4}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 448
    .line 449
    .line 450
    move-result-object v4

    .line 451
    check-cast v4, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;

    .line 452
    .line 453
    invoke-static {v5, v3, v4}, Lcom/android/server/appsearch/icing/proto/SchemaProto;->-$$Nest$msetTypes(Lcom/android/server/appsearch/icing/proto/SchemaProto;ILcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;)V

    .line 454
    .line 455
    .line 456
    add-int/lit8 v3, v3, 0x1

    .line 457
    .line 458
    goto/16 :goto_fb

    .line 459
    .line 460
    :cond_1cb
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 461
    .line 462
    .line 463
    iget-object v1, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 464
    .line 465
    check-cast v1, Lcom/android/server/appsearch/icing/proto/SchemaDebugInfoProto;

    .line 466
    .line 467
    invoke-virtual {v2}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 468
    .line 469
    .line 470
    move-result-object v2

    .line 471
    check-cast v2, Lcom/android/server/appsearch/icing/proto/SchemaProto;

    .line 472
    .line 473
    invoke-static {v1, v2}, Lcom/android/server/appsearch/icing/proto/SchemaDebugInfoProto;->-$$Nest$msetSchema(Lcom/android/server/appsearch/icing/proto/SchemaDebugInfoProto;Lcom/android/server/appsearch/icing/proto/SchemaProto;)V

    .line 474
    .line 475
    .line 476
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 477
    .line 478
    .line 479
    iget-object v1, p0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 480
    .line 481
    check-cast v1, Lcom/android/server/appsearch/icing/proto/DebugInfoProto;

    .line 482
    .line 483
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 484
    .line 485
    .line 486
    move-result-object v0

    .line 487
    check-cast v0, Lcom/android/server/appsearch/icing/proto/SchemaDebugInfoProto;

    .line 488
    .line 489
    invoke-static {v1, v0}, Lcom/android/server/appsearch/icing/proto/DebugInfoProto;->-$$Nest$msetSchemaInfo(Lcom/android/server/appsearch/icing/proto/DebugInfoProto;Lcom/android/server/appsearch/icing/proto/SchemaDebugInfoProto;)V

    .line 490
    .line 491
    .line 492
    invoke-virtual {p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 493
    .line 494
    .line 495
    move-result-object p0

    .line 496
    check-cast p0, Lcom/android/server/appsearch/icing/proto/DebugInfoProto;

    .line 497
    .line 498
    return-object p0
.end method

.method public static generateFingerprintMd5(Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    .line 1
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    :try_start_3
    const-string v0, "MD5"

    .line 5
    .line 6
    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    .line 7
    .line 8
    .line 9
    move-result-object v0

    .line 10
    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 11
    .line 12
    invoke-virtual {p0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    invoke-virtual {v0, p0}, Ljava/security/MessageDigest;->update([B)V

    .line 17
    .line 18
    .line 19
    invoke-virtual {v0}, Ljava/security/MessageDigest;->digest()[B

    .line 20
    .line 21
    .line 22
    move-result-object p0

    .line 23
    array-length v0, p0

    .line 24
    mul-int/lit8 v0, v0, 0x2

    .line 25
    .line 26
    new-array v0, v0, [C

    .line 27
    .line 28
    const/4 v1, 0x0

    .line 29
    :goto_1c
    array-length v2, p0

    .line 30
    if-ge v1, v2, :cond_38

    .line 31
    .line 32
    aget-byte v2, p0, v1

    .line 33
    .line 34
    and-int/lit16 v3, v2, 0xff

    .line 35
    .line 36
    mul-int/lit8 v4, v1, 0x2

    .line 37
    .line 38
    sget-object v5, Lcom/android/server/appsearch/util/AdbDumpUtil;->HEX_ARRAY:[C

    .line 39
    .line 40
    ushr-int/lit8 v3, v3, 0x4

    .line 41
    .line 42
    aget-char v3, v5, v3

    .line 43
    .line 44
    aput-char v3, v0, v4

    .line 45
    .line 46
    add-int/lit8 v4, v4, 0x1

    .line 47
    .line 48
    and-int/lit8 v2, v2, 0xf

    .line 49
    .line 50
    aget-char v2, v5, v2

    .line 51
    .line 52
    aput-char v2, v0, v4

    .line 53
    .line 54
    add-int/lit8 v1, v1, 0x1

    .line 55
    .line 56
    goto :goto_1c

    .line 57
    :cond_38
    new-instance p0, Ljava/lang/String;

    .line 58
    .line 59
    invoke-direct {p0, v0}, Ljava/lang/String;-><init>([C)V
    :try_end_3d
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_3 .. :try_end_3d} :catch_3e

    .line 60
    .line 61
    .line 62
    return-object p0

    .line 63
    :catch_3e
    const-string p0, "AppSearchAdbDumpUtil"

    .line 64
    .line 65
    const-string v0, "Failed to generate fingerprint"

    .line 66
    .line 67
    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 68
    .line 69
    .line 70
    const-string p0, ""

    .line 71
    .line 72
    return-object p0
.end method
