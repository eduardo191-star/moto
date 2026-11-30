.class public final Lcom/android/server/appsearch/external/localstorage/converter/SearchSuggestionSpecToProtoConverter;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# instance fields
.field public final mPrefixes:Ljava/util/Set;

.field public final mSearchSuggestionSpec:Landroid/app/appsearch/SearchSuggestionSpec;

.field public final mSuggestionQueryExpression:Ljava/lang/String;

.field public final mTargetPrefixedNamespaceFilters:Ljava/util/Set;

.field public final mTargetPrefixedSchemaFilters:Ljava/util/Set;


# direct methods
.method public constructor <init>(Ljava/lang/String;Landroid/app/appsearch/SearchSuggestionSpec;Ljava/util/Set;Lcom/android/server/appsearch/external/localstorage/NamespaceCache;Lcom/android/server/appsearch/external/localstorage/SchemaCache;)V
    .registers 6

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 5
    .line 6
    .line 7
    iput-object p1, p0, Lcom/android/server/appsearch/external/localstorage/converter/SearchSuggestionSpecToProtoConverter;->mSuggestionQueryExpression:Ljava/lang/String;

    .line 8
    .line 9
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 10
    .line 11
    .line 12
    move-object p1, p2

    .line 13
    check-cast p1, Landroid/app/appsearch/SearchSuggestionSpec;

    .line 14
    .line 15
    iput-object p2, p0, Lcom/android/server/appsearch/external/localstorage/converter/SearchSuggestionSpecToProtoConverter;->mSearchSuggestionSpec:Landroid/app/appsearch/SearchSuggestionSpec;

    .line 16
    .line 17
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 18
    .line 19
    .line 20
    move-object p1, p3

    .line 21
    check-cast p1, Ljava/util/Set;

    .line 22
    .line 23
    iput-object p1, p0, Lcom/android/server/appsearch/external/localstorage/converter/SearchSuggestionSpecToProtoConverter;->mPrefixes:Ljava/util/Set;

    .line 24
    .line 25
    invoke-static {p4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 26
    .line 27
    .line 28
    invoke-virtual {p2}, Landroid/app/appsearch/SearchSuggestionSpec;->getFilterNamespaces()Ljava/util/List;

    .line 29
    .line 30
    .line 31
    move-result-object p1

    .line 32
    invoke-static {p3, p4, p1}, Lcom/android/server/appsearch/external/localstorage/converter/SearchSpecToProtoConverterUtil;->generateTargetNamespaceFilters(Ljava/util/Set;Lcom/android/server/appsearch/external/localstorage/NamespaceCache;Ljava/util/List;)Ljava/util/Set;

    .line 33
    .line 34
    .line 35
    move-result-object p1

    .line 36
    iput-object p1, p0, Lcom/android/server/appsearch/external/localstorage/converter/SearchSuggestionSpecToProtoConverter;->mTargetPrefixedNamespaceFilters:Ljava/util/Set;

    .line 37
    .line 38
    invoke-virtual {p2}, Landroid/app/appsearch/SearchSuggestionSpec;->getFilterSchemas()Ljava/util/List;

    .line 39
    .line 40
    .line 41
    move-result-object p1

    .line 42
    invoke-static {p3, p5, p1}, Lcom/android/server/appsearch/external/localstorage/converter/SearchSpecToProtoConverterUtil;->generateTargetSchemaFilters(Ljava/util/Set;Lcom/android/server/appsearch/external/localstorage/SchemaCache;Ljava/util/List;)Ljava/util/Set;

    .line 43
    .line 44
    .line 45
    move-result-object p1

    .line 46
    iput-object p1, p0, Lcom/android/server/appsearch/external/localstorage/converter/SearchSuggestionSpecToProtoConverter;->mTargetPrefixedSchemaFilters:Ljava/util/Set;

    .line 47
    .line 48
    return-void
.end method


# virtual methods
.method public final toSearchSuggestionSpecProto()Lcom/android/server/appsearch/icing/proto/SuggestionSpecProto;
    .registers 8

    .line 1
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/SuggestionSpecProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/SuggestionSpecProto$Builder;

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
    check-cast v1, Lcom/android/server/appsearch/icing/proto/SuggestionSpecProto;

    .line 11
    .line 12
    iget-object v2, p0, Lcom/android/server/appsearch/external/localstorage/converter/SearchSuggestionSpecToProtoConverter;->mSuggestionQueryExpression:Ljava/lang/String;

    .line 13
    .line 14
    invoke-static {v1, v2}, Lcom/android/server/appsearch/icing/proto/SuggestionSpecProto;->-$$Nest$msetPrefix(Lcom/android/server/appsearch/icing/proto/SuggestionSpecProto;Ljava/lang/String;)V

    .line 15
    .line 16
    .line 17
    iget-object v1, p0, Lcom/android/server/appsearch/external/localstorage/converter/SearchSuggestionSpecToProtoConverter;->mTargetPrefixedNamespaceFilters:Ljava/util/Set;

    .line 18
    .line 19
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 20
    .line 21
    .line 22
    iget-object v2, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 23
    .line 24
    check-cast v2, Lcom/android/server/appsearch/icing/proto/SuggestionSpecProto;

    .line 25
    .line 26
    invoke-static {v2, v1}, Lcom/android/server/appsearch/icing/proto/SuggestionSpecProto;->-$$Nest$maddAllNamespaceFilters(Lcom/android/server/appsearch/icing/proto/SuggestionSpecProto;Ljava/lang/Iterable;)V

    .line 27
    .line 28
    .line 29
    iget-object v1, p0, Lcom/android/server/appsearch/external/localstorage/converter/SearchSuggestionSpecToProtoConverter;->mTargetPrefixedSchemaFilters:Ljava/util/Set;

    .line 30
    .line 31
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 32
    .line 33
    .line 34
    iget-object v2, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 35
    .line 36
    check-cast v2, Lcom/android/server/appsearch/icing/proto/SuggestionSpecProto;

    .line 37
    .line 38
    invoke-static {v2, v1}, Lcom/android/server/appsearch/icing/proto/SuggestionSpecProto;->-$$Nest$maddAllSchemaTypeFilters(Lcom/android/server/appsearch/icing/proto/SuggestionSpecProto;Ljava/lang/Iterable;)V

    .line 39
    .line 40
    .line 41
    iget-object v1, p0, Lcom/android/server/appsearch/external/localstorage/converter/SearchSuggestionSpecToProtoConverter;->mSearchSuggestionSpec:Landroid/app/appsearch/SearchSuggestionSpec;

    .line 42
    .line 43
    invoke-virtual {v1}, Landroid/app/appsearch/SearchSuggestionSpec;->getMaximumResultCount()I

    .line 44
    .line 45
    .line 46
    move-result v1

    .line 47
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 48
    .line 49
    .line 50
    iget-object v2, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 51
    .line 52
    check-cast v2, Lcom/android/server/appsearch/icing/proto/SuggestionSpecProto;

    .line 53
    .line 54
    invoke-static {v2, v1}, Lcom/android/server/appsearch/icing/proto/SuggestionSpecProto;->-$$Nest$msetNumToReturn(Lcom/android/server/appsearch/icing/proto/SuggestionSpecProto;I)V

    .line 55
    .line 56
    .line 57
    iget-object v1, p0, Lcom/android/server/appsearch/external/localstorage/converter/SearchSuggestionSpecToProtoConverter;->mSearchSuggestionSpec:Landroid/app/appsearch/SearchSuggestionSpec;

    .line 58
    .line 59
    invoke-virtual {v1}, Landroid/app/appsearch/SearchSuggestionSpec;->getSearchStringParameters()Ljava/util/List;

    .line 60
    .line 61
    .line 62
    move-result-object v1

    .line 63
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    .line 64
    .line 65
    .line 66
    move-result v1

    .line 67
    if-nez v1, :cond_5e

    .line 68
    .line 69
    iget-object v1, p0, Lcom/android/server/appsearch/external/localstorage/converter/SearchSuggestionSpecToProtoConverter;->mSearchSuggestionSpec:Landroid/app/appsearch/SearchSuggestionSpec;

    .line 70
    .line 71
    invoke-virtual {v1}, Landroid/app/appsearch/SearchSuggestionSpec;->getSearchStringParameters()Ljava/util/List;

    .line 72
    .line 73
    .line 74
    move-result-object v1

    .line 75
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 76
    .line 77
    .line 78
    iget-object v2, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 79
    .line 80
    check-cast v2, Lcom/android/server/appsearch/icing/proto/SuggestionSpecProto;

    .line 81
    .line 82
    invoke-static {v2, v1}, Lcom/android/server/appsearch/icing/proto/SuggestionSpecProto;->-$$Nest$maddAllQueryParameterStrings(Lcom/android/server/appsearch/icing/proto/SuggestionSpecProto;Ljava/lang/Iterable;)V

    .line 83
    .line 84
    .line 85
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 86
    .line 87
    .line 88
    iget-object v1, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 89
    .line 90
    check-cast v1, Lcom/android/server/appsearch/icing/proto/SuggestionSpecProto;

    .line 91
    .line 92
    invoke-static {v1}, Lcom/android/server/appsearch/icing/proto/SuggestionSpecProto;->-$$Nest$maddEnabledFeatures(Lcom/android/server/appsearch/icing/proto/SuggestionSpecProto;)V

    .line 93
    .line 94
    .line 95
    :cond_5e
    iget-object v1, p0, Lcom/android/server/appsearch/external/localstorage/converter/SearchSuggestionSpecToProtoConverter;->mSearchSuggestionSpec:Landroid/app/appsearch/SearchSuggestionSpec;

    .line 96
    .line 97
    invoke-virtual {v1}, Landroid/app/appsearch/SearchSuggestionSpec;->getFilterProperties()Ljava/util/Map;

    .line 98
    .line 99
    .line 100
    move-result-object v1

    .line 101
    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    .line 102
    .line 103
    .line 104
    move-result-object v1

    .line 105
    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 106
    .line 107
    .line 108
    move-result-object v1

    .line 109
    :cond_6c
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 110
    .line 111
    .line 112
    move-result v2

    .line 113
    if-eqz v2, :cond_d1

    .line 114
    .line 115
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 116
    .line 117
    .line 118
    move-result-object v2

    .line 119
    check-cast v2, Ljava/util/Map$Entry;

    .line 120
    .line 121
    iget-object v3, p0, Lcom/android/server/appsearch/external/localstorage/converter/SearchSuggestionSpecToProtoConverter;->mPrefixes:Ljava/util/Set;

    .line 122
    .line 123
    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 124
    .line 125
    .line 126
    move-result-object v3

    .line 127
    :cond_7e
    :goto_7e
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    .line 128
    .line 129
    .line 130
    move-result v4

    .line 131
    if-eqz v4, :cond_6c

    .line 132
    .line 133
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 134
    .line 135
    .line 136
    move-result-object v4

    .line 137
    check-cast v4, Ljava/lang/String;

    .line 138
    .line 139
    new-instance v5, Ljava/lang/StringBuilder;

    .line 140
    .line 141
    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    .line 142
    .line 143
    .line 144
    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 145
    .line 146
    .line 147
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 148
    .line 149
    .line 150
    move-result-object v4

    .line 151
    check-cast v4, Ljava/lang/String;

    .line 152
    .line 153
    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 154
    .line 155
    .line 156
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 157
    .line 158
    .line 159
    move-result-object v4

    .line 160
    iget-object v5, p0, Lcom/android/server/appsearch/external/localstorage/converter/SearchSuggestionSpecToProtoConverter;->mTargetPrefixedSchemaFilters:Ljava/util/Set;

    .line 161
    .line 162
    check-cast v5, Landroid/util/ArraySet;

    .line 163
    .line 164
    invoke-virtual {v5, v4}, Landroid/util/ArraySet;->contains(Ljava/lang/Object;)Z

    .line 165
    .line 166
    .line 167
    move-result v5

    .line 168
    if-eqz v5, :cond_7e

    .line 169
    .line 170
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/TypePropertyMask;->newBuilder()Lcom/android/server/appsearch/icing/proto/TypePropertyMask$Builder;

    .line 171
    .line 172
    .line 173
    move-result-object v5

    .line 174
    invoke-virtual {v5, v4}, Lcom/android/server/appsearch/icing/proto/TypePropertyMask$Builder;->setSchemaType$3(Ljava/lang/String;)V

    .line 175
    .line 176
    .line 177
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 178
    .line 179
    .line 180
    move-result-object v4

    .line 181
    check-cast v4, Ljava/lang/Iterable;

    .line 182
    .line 183
    invoke-virtual {v5}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 184
    .line 185
    .line 186
    iget-object v6, v5, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 187
    .line 188
    check-cast v6, Lcom/android/server/appsearch/icing/proto/TypePropertyMask;

    .line 189
    .line 190
    invoke-static {v6, v4}, Lcom/android/server/appsearch/icing/proto/TypePropertyMask;->-$$Nest$maddAllPaths(Lcom/android/server/appsearch/icing/proto/TypePropertyMask;Ljava/lang/Iterable;)V

    .line 191
    .line 192
    .line 193
    invoke-virtual {v5}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 194
    .line 195
    .line 196
    move-result-object v4

    .line 197
    check-cast v4, Lcom/android/server/appsearch/icing/proto/TypePropertyMask;

    .line 198
    .line 199
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 200
    .line 201
    .line 202
    iget-object v5, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 203
    .line 204
    check-cast v5, Lcom/android/server/appsearch/icing/proto/SuggestionSpecProto;

    .line 205
    .line 206
    invoke-static {v5, v4}, Lcom/android/server/appsearch/icing/proto/SuggestionSpecProto;->-$$Nest$maddTypePropertyFilters(Lcom/android/server/appsearch/icing/proto/SuggestionSpecProto;Lcom/android/server/appsearch/icing/proto/TypePropertyMask;)V

    .line 207
    .line 208
    .line 209
    goto :goto_7e

    .line 210
    :cond_d1
    iget-object v1, p0, Lcom/android/server/appsearch/external/localstorage/converter/SearchSuggestionSpecToProtoConverter;->mSearchSuggestionSpec:Landroid/app/appsearch/SearchSuggestionSpec;

    .line 211
    .line 212
    invoke-virtual {v1}, Landroid/app/appsearch/SearchSuggestionSpec;->getFilterDocumentIds()Ljava/util/Map;

    .line 213
    .line 214
    .line 215
    move-result-object v1

    .line 216
    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    .line 217
    .line 218
    .line 219
    move-result-object v1

    .line 220
    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 221
    .line 222
    .line 223
    move-result-object v1

    .line 224
    :cond_df
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 225
    .line 226
    .line 227
    move-result v2

    .line 228
    if-eqz v2, :cond_14b

    .line 229
    .line 230
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 231
    .line 232
    .line 233
    move-result-object v2

    .line 234
    check-cast v2, Ljava/util/Map$Entry;

    .line 235
    .line 236
    iget-object v3, p0, Lcom/android/server/appsearch/external/localstorage/converter/SearchSuggestionSpecToProtoConverter;->mPrefixes:Ljava/util/Set;

    .line 237
    .line 238
    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 239
    .line 240
    .line 241
    move-result-object v3

    .line 242
    :cond_f1
    :goto_f1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    .line 243
    .line 244
    .line 245
    move-result v4

    .line 246
    if-eqz v4, :cond_df

    .line 247
    .line 248
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 249
    .line 250
    .line 251
    move-result-object v4

    .line 252
    check-cast v4, Ljava/lang/String;

    .line 253
    .line 254
    new-instance v5, Ljava/lang/StringBuilder;

    .line 255
    .line 256
    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    .line 257
    .line 258
    .line 259
    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 260
    .line 261
    .line 262
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 263
    .line 264
    .line 265
    move-result-object v4

    .line 266
    check-cast v4, Ljava/lang/String;

    .line 267
    .line 268
    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 269
    .line 270
    .line 271
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 272
    .line 273
    .line 274
    move-result-object v4

    .line 275
    iget-object v5, p0, Lcom/android/server/appsearch/external/localstorage/converter/SearchSuggestionSpecToProtoConverter;->mTargetPrefixedNamespaceFilters:Ljava/util/Set;

    .line 276
    .line 277
    check-cast v5, Landroid/util/ArraySet;

    .line 278
    .line 279
    invoke-virtual {v5, v4}, Landroid/util/ArraySet;->contains(Ljava/lang/Object;)Z

    .line 280
    .line 281
    .line 282
    move-result v5

    .line 283
    if-eqz v5, :cond_f1

    .line 284
    .line 285
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/NamespaceDocumentUriGroup;->newBuilder()Lcom/android/server/appsearch/icing/proto/NamespaceDocumentUriGroup$Builder;

    .line 286
    .line 287
    .line 288
    move-result-object v5

    .line 289
    invoke-virtual {v5}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 290
    .line 291
    .line 292
    iget-object v6, v5, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 293
    .line 294
    check-cast v6, Lcom/android/server/appsearch/icing/proto/NamespaceDocumentUriGroup;

    .line 295
    .line 296
    invoke-static {v6, v4}, Lcom/android/server/appsearch/icing/proto/NamespaceDocumentUriGroup;->-$$Nest$msetNamespace(Lcom/android/server/appsearch/icing/proto/NamespaceDocumentUriGroup;Ljava/lang/String;)V

    .line 297
    .line 298
    .line 299
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 300
    .line 301
    .line 302
    move-result-object v4

    .line 303
    check-cast v4, Ljava/lang/Iterable;

    .line 304
    .line 305
    invoke-virtual {v5}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 306
    .line 307
    .line 308
    iget-object v6, v5, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 309
    .line 310
    check-cast v6, Lcom/android/server/appsearch/icing/proto/NamespaceDocumentUriGroup;

    .line 311
    .line 312
    invoke-static {v6, v4}, Lcom/android/server/appsearch/icing/proto/NamespaceDocumentUriGroup;->-$$Nest$maddAllDocumentUris(Lcom/android/server/appsearch/icing/proto/NamespaceDocumentUriGroup;Ljava/lang/Iterable;)V

    .line 313
    .line 314
    .line 315
    invoke-virtual {v5}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 316
    .line 317
    .line 318
    move-result-object v4

    .line 319
    check-cast v4, Lcom/android/server/appsearch/icing/proto/NamespaceDocumentUriGroup;

    .line 320
    .line 321
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 322
    .line 323
    .line 324
    iget-object v5, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 325
    .line 326
    check-cast v5, Lcom/android/server/appsearch/icing/proto/SuggestionSpecProto;

    .line 327
    .line 328
    invoke-static {v5, v4}, Lcom/android/server/appsearch/icing/proto/SuggestionSpecProto;->-$$Nest$maddDocumentUriFilters(Lcom/android/server/appsearch/icing/proto/SuggestionSpecProto;Lcom/android/server/appsearch/icing/proto/NamespaceDocumentUriGroup;)V

    .line 329
    .line 330
    .line 331
    goto :goto_f1

    .line 332
    :cond_14b
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/SuggestionScoringSpecProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/SuggestionScoringSpecProto$Builder;

    .line 333
    .line 334
    .line 335
    move-result-object v1

    .line 336
    invoke-virtual {v1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 337
    .line 338
    .line 339
    iget-object v2, v1, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 340
    .line 341
    check-cast v2, Lcom/android/server/appsearch/icing/proto/SuggestionScoringSpecProto;

    .line 342
    .line 343
    invoke-static {v2}, Lcom/android/server/appsearch/icing/proto/SuggestionScoringSpecProto;->-$$Nest$msetScoringMatchType(Lcom/android/server/appsearch/icing/proto/SuggestionScoringSpecProto;)V

    .line 344
    .line 345
    .line 346
    iget-object p0, p0, Lcom/android/server/appsearch/external/localstorage/converter/SearchSuggestionSpecToProtoConverter;->mSearchSuggestionSpec:Landroid/app/appsearch/SearchSuggestionSpec;

    .line 347
    .line 348
    invoke-virtual {p0}, Landroid/app/appsearch/SearchSuggestionSpec;->getRankingStrategy()I

    .line 349
    .line 350
    .line 351
    move-result p0

    .line 352
    if-eqz p0, :cond_179

    .line 353
    .line 354
    const/4 v2, 0x1

    .line 355
    if-eq p0, v2, :cond_176

    .line 356
    .line 357
    const/4 v2, 0x2

    .line 358
    if-ne p0, v2, :cond_16a

    .line 359
    .line 360
    sget-object p0, Lcom/android/server/appsearch/icing/proto/SuggestionScoringSpecProto$SuggestionRankingStrategy$Code;->NONE:Lcom/android/server/appsearch/icing/proto/SuggestionScoringSpecProto$SuggestionRankingStrategy$Code;

    .line 361
    .line 362
    goto :goto_17b

    .line 363
    :cond_16a
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 364
    .line 365
    const-string v1, "Invalid suggestion ranking strategy: "

    .line 366
    .line 367
    invoke-static {v1, p0}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticOutline0;->m(Ljava/lang/String;I)Ljava/lang/String;

    .line 368
    .line 369
    .line 370
    move-result-object p0

    .line 371
    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 372
    .line 373
    .line 374
    throw v0

    .line 375
    :cond_176
    sget-object p0, Lcom/android/server/appsearch/icing/proto/SuggestionScoringSpecProto$SuggestionRankingStrategy$Code;->TERM_FREQUENCY:Lcom/android/server/appsearch/icing/proto/SuggestionScoringSpecProto$SuggestionRankingStrategy$Code;

    .line 376
    .line 377
    goto :goto_17b

    .line 378
    :cond_179
    sget-object p0, Lcom/android/server/appsearch/icing/proto/SuggestionScoringSpecProto$SuggestionRankingStrategy$Code;->DOCUMENT_COUNT:Lcom/android/server/appsearch/icing/proto/SuggestionScoringSpecProto$SuggestionRankingStrategy$Code;

    .line 379
    .line 380
    :goto_17b
    invoke-virtual {v1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 381
    .line 382
    .line 383
    iget-object v2, v1, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 384
    .line 385
    check-cast v2, Lcom/android/server/appsearch/icing/proto/SuggestionScoringSpecProto;

    .line 386
    .line 387
    invoke-static {v2, p0}, Lcom/android/server/appsearch/icing/proto/SuggestionScoringSpecProto;->-$$Nest$msetRankBy(Lcom/android/server/appsearch/icing/proto/SuggestionScoringSpecProto;Lcom/android/server/appsearch/icing/proto/SuggestionScoringSpecProto$SuggestionRankingStrategy$Code;)V

    .line 388
    .line 389
    .line 390
    invoke-virtual {v1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 391
    .line 392
    .line 393
    move-result-object p0

    .line 394
    check-cast p0, Lcom/android/server/appsearch/icing/proto/SuggestionScoringSpecProto;

    .line 395
    .line 396
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 397
    .line 398
    .line 399
    iget-object v1, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 400
    .line 401
    check-cast v1, Lcom/android/server/appsearch/icing/proto/SuggestionSpecProto;

    .line 402
    .line 403
    invoke-static {v1, p0}, Lcom/android/server/appsearch/icing/proto/SuggestionSpecProto;->-$$Nest$msetScoringSpec(Lcom/android/server/appsearch/icing/proto/SuggestionSpecProto;Lcom/android/server/appsearch/icing/proto/SuggestionScoringSpecProto;)V

    .line 404
    .line 405
    .line 406
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 407
    .line 408
    .line 409
    move-result-object p0

    .line 410
    check-cast p0, Lcom/android/server/appsearch/icing/proto/SuggestionSpecProto;

    .line 411
    .line 412
    return-object p0
.end method
