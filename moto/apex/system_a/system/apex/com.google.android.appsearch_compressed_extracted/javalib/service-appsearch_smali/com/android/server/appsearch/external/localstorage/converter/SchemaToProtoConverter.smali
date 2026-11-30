.class public abstract Lcom/android/server/appsearch/external/localstorage/converter/SchemaToProtoConverter;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# direct methods
.method public static toAppSearchSchema(Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto$Builder;)Landroid/app/appsearch/AppSearchSchema;
    .registers 13

    .line 1
    new-instance v0, Landroid/app/appsearch/AppSearchSchema$Builder;

    .line 2
    .line 3
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto$Builder;->getSchemaType()Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object v1

    .line 7
    invoke-direct {v0, v1}, Landroid/app/appsearch/AppSearchSchema$Builder;-><init>(Ljava/lang/String;)V

    .line 8
    .line 9
    .line 10
    iget-object v1, p0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 11
    .line 12
    check-cast v1, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;

    .line 13
    .line 14
    invoke-virtual {v1}, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;->getDescription()Ljava/lang/String;

    .line 15
    .line 16
    .line 17
    move-result-object v1

    .line 18
    invoke-virtual {v0, v1}, Landroid/app/appsearch/AppSearchSchema$Builder;->setDescription(Ljava/lang/String;)Landroid/app/appsearch/AppSearchSchema$Builder;

    .line 19
    .line 20
    .line 21
    iget-object v1, p0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 22
    .line 23
    check-cast v1, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;

    .line 24
    .line 25
    invoke-virtual {v1}, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;->getPropertiesList()Ljava/util/List;

    .line 26
    .line 27
    .line 28
    move-result-object v1

    .line 29
    invoke-static {v1}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    .line 30
    .line 31
    .line 32
    move-result-object v1

    .line 33
    const/4 v2, 0x0

    .line 34
    move v3, v2

    .line 35
    :goto_22
    invoke-interface {v1}, Ljava/util/List;->size()I

    .line 36
    .line 37
    .line 38
    move-result v4

    .line 39
    if-ge v3, v4, :cond_2cb

    .line 40
    .line 41
    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 42
    .line 43
    .line 44
    move-result-object v4

    .line 45
    check-cast v4, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;

    .line 46
    .line 47
    invoke-static {v4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 48
    .line 49
    .line 50
    invoke-virtual {v4}, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->getDataType()Lcom/android/server/appsearch/icing/proto/PropertyConfigProto$DataType$Code;

    .line 51
    .line 52
    .line 53
    move-result-object v5

    .line 54
    invoke-virtual {v5}, Ljava/lang/Enum;->ordinal()I

    .line 55
    .line 56
    .line 57
    move-result v5

    .line 58
    const/4 v6, 0x1

    .line 59
    sget-object v7, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto$ScorableType$Code;->ENABLED:Lcom/android/server/appsearch/icing/proto/PropertyConfigProto$ScorableType$Code;

    .line 60
    .line 61
    const-string v8, "Invalid indexingType: "

    .line 62
    .line 63
    const-string v9, "AppSearchSchemaToProtoC"

    .line 64
    .line 65
    packed-switch v5, :pswitch_data_2ee

    .line 66
    .line 67
    .line 68
    new-instance p0, Ljava/lang/IllegalArgumentException;

    .line 69
    .line 70
    invoke-virtual {v4}, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->getDataType()Lcom/android/server/appsearch/icing/proto/PropertyConfigProto$DataType$Code;

    .line 71
    .line 72
    .line 73
    move-result-object v0

    .line 74
    invoke-virtual {v0}, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto$DataType$Code;->getNumber()I

    .line 75
    .line 76
    .line 77
    move-result v0

    .line 78
    new-instance v1, Ljava/lang/StringBuilder;

    .line 79
    .line 80
    const-string v2, "Invalid dataType code: "

    .line 81
    .line 82
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 83
    .line 84
    .line 85
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 86
    .line 87
    .line 88
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 89
    .line 90
    .line 91
    move-result-object v0

    .line 92
    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 93
    .line 94
    .line 95
    throw p0

    .line 96
    :pswitch_5f
    new-instance v5, Landroid/app/appsearch/AppSearchSchema$BlobHandlePropertyConfig$Builder;

    .line 97
    .line 98
    invoke-virtual {v4}, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->getPropertyName()Ljava/lang/String;

    .line 99
    .line 100
    .line 101
    move-result-object v6

    .line 102
    invoke-direct {v5, v6}, Landroid/app/appsearch/AppSearchSchema$BlobHandlePropertyConfig$Builder;-><init>(Ljava/lang/String;)V

    .line 103
    .line 104
    .line 105
    invoke-virtual {v4}, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->getDescription()Ljava/lang/String;

    .line 106
    .line 107
    .line 108
    move-result-object v6

    .line 109
    invoke-virtual {v5, v6}, Landroid/app/appsearch/AppSearchSchema$BlobHandlePropertyConfig$Builder;->setDescription(Ljava/lang/String;)Landroid/app/appsearch/AppSearchSchema$BlobHandlePropertyConfig$Builder;

    .line 110
    .line 111
    .line 112
    move-result-object v5

    .line 113
    invoke-virtual {v4}, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->getCardinality()Lcom/android/server/appsearch/icing/proto/PropertyConfigProto$Cardinality$Code;

    .line 114
    .line 115
    .line 116
    move-result-object v4

    .line 117
    invoke-virtual {v4}, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto$Cardinality$Code;->getNumber()I

    .line 118
    .line 119
    .line 120
    move-result v4

    .line 121
    invoke-virtual {v5, v4}, Landroid/app/appsearch/AppSearchSchema$BlobHandlePropertyConfig$Builder;->setCardinality(I)Landroid/app/appsearch/AppSearchSchema$BlobHandlePropertyConfig$Builder;

    .line 122
    .line 123
    .line 124
    move-result-object v4

    .line 125
    invoke-virtual {v4}, Landroid/app/appsearch/AppSearchSchema$BlobHandlePropertyConfig$Builder;->build()Landroid/app/appsearch/AppSearchSchema$BlobHandlePropertyConfig;

    .line 126
    .line 127
    .line 128
    move-result-object v4

    .line 129
    goto/16 :goto_2c4

    .line 130
    .line 131
    :pswitch_82
    new-instance v5, Landroid/app/appsearch/AppSearchSchema$EmbeddingPropertyConfig$Builder;

    .line 132
    .line 133
    invoke-virtual {v4}, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->getPropertyName()Ljava/lang/String;

    .line 134
    .line 135
    .line 136
    move-result-object v7

    .line 137
    invoke-direct {v5, v7}, Landroid/app/appsearch/AppSearchSchema$EmbeddingPropertyConfig$Builder;-><init>(Ljava/lang/String;)V

    .line 138
    .line 139
    .line 140
    invoke-virtual {v4}, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->getDescription()Ljava/lang/String;

    .line 141
    .line 142
    .line 143
    move-result-object v7

    .line 144
    invoke-virtual {v5, v7}, Landroid/app/appsearch/AppSearchSchema$EmbeddingPropertyConfig$Builder;->setDescription(Ljava/lang/String;)Landroid/app/appsearch/AppSearchSchema$EmbeddingPropertyConfig$Builder;

    .line 145
    .line 146
    .line 147
    move-result-object v5

    .line 148
    invoke-virtual {v4}, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->getCardinality()Lcom/android/server/appsearch/icing/proto/PropertyConfigProto$Cardinality$Code;

    .line 149
    .line 150
    .line 151
    move-result-object v7

    .line 152
    invoke-virtual {v7}, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto$Cardinality$Code;->getNumber()I

    .line 153
    .line 154
    .line 155
    move-result v7

    .line 156
    invoke-virtual {v5, v7}, Landroid/app/appsearch/AppSearchSchema$EmbeddingPropertyConfig$Builder;->setCardinality(I)Landroid/app/appsearch/AppSearchSchema$EmbeddingPropertyConfig$Builder;

    .line 157
    .line 158
    .line 159
    move-result-object v5

    .line 160
    invoke-virtual {v4}, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->getEmbeddingIndexingConfig()Lcom/android/server/appsearch/icing/proto/EmbeddingIndexingConfig;

    .line 161
    .line 162
    .line 163
    move-result-object v7

    .line 164
    invoke-virtual {v7}, Lcom/android/server/appsearch/icing/proto/EmbeddingIndexingConfig;->getEmbeddingIndexingType()Lcom/android/server/appsearch/icing/proto/EmbeddingIndexingConfig$EmbeddingIndexingType$Code;

    .line 165
    .line 166
    .line 167
    move-result-object v7

    .line 168
    invoke-virtual {v7}, Ljava/lang/Enum;->ordinal()I

    .line 169
    .line 170
    .line 171
    move-result v10

    .line 172
    if-eqz v10, :cond_c2

    .line 173
    .line 174
    if-eq v10, v6, :cond_c4

    .line 175
    .line 176
    new-instance v10, Ljava/lang/StringBuilder;

    .line 177
    .line 178
    invoke-direct {v10, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 179
    .line 180
    .line 181
    invoke-virtual {v7}, Lcom/android/server/appsearch/icing/proto/EmbeddingIndexingConfig$EmbeddingIndexingType$Code;->getNumber()I

    .line 182
    .line 183
    .line 184
    move-result v8

    .line 185
    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 186
    .line 187
    .line 188
    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 189
    .line 190
    .line 191
    move-result-object v8

    .line 192
    invoke-static {v9, v8}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 193
    .line 194
    .line 195
    :cond_c2
    move v8, v2

    .line 196
    goto :goto_c5

    .line 197
    :cond_c4
    move v8, v6

    .line 198
    :goto_c5
    invoke-virtual {v5, v8}, Landroid/app/appsearch/AppSearchSchema$EmbeddingPropertyConfig$Builder;->setIndexingType(I)Landroid/app/appsearch/AppSearchSchema$EmbeddingPropertyConfig$Builder;

    .line 199
    .line 200
    .line 201
    sget-object v8, Lcom/android/server/appsearch/icing/proto/EmbeddingIndexingConfig$EmbeddingIndexingType$Code;->UNKNOWN:Lcom/android/server/appsearch/icing/proto/EmbeddingIndexingConfig$EmbeddingIndexingType$Code;

    .line 202
    .line 203
    if-eq v7, v8, :cond_f5

    .line 204
    .line 205
    invoke-virtual {v4}, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->getEmbeddingIndexingConfig()Lcom/android/server/appsearch/icing/proto/EmbeddingIndexingConfig;

    .line 206
    .line 207
    .line 208
    move-result-object v4

    .line 209
    invoke-virtual {v4}, Lcom/android/server/appsearch/icing/proto/EmbeddingIndexingConfig;->getQuantizationType()Lcom/android/server/appsearch/icing/proto/EmbeddingIndexingConfig$QuantizationType$Code;

    .line 210
    .line 211
    .line 212
    move-result-object v4

    .line 213
    invoke-virtual {v4}, Ljava/lang/Enum;->ordinal()I

    .line 214
    .line 215
    .line 216
    move-result v7

    .line 217
    if-eqz v7, :cond_f1

    .line 218
    .line 219
    if-eq v7, v6, :cond_f2

    .line 220
    .line 221
    new-instance v6, Ljava/lang/StringBuilder;

    .line 222
    .line 223
    const-string v7, "Invalid quantizationType: "

    .line 224
    .line 225
    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 226
    .line 227
    .line 228
    invoke-virtual {v4}, Lcom/android/server/appsearch/icing/proto/EmbeddingIndexingConfig$QuantizationType$Code;->getNumber()I

    .line 229
    .line 230
    .line 231
    move-result v4

    .line 232
    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 233
    .line 234
    .line 235
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 236
    .line 237
    .line 238
    move-result-object v4

    .line 239
    invoke-static {v9, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 240
    .line 241
    .line 242
    :cond_f1
    move v6, v2

    .line 243
    :cond_f2
    invoke-virtual {v5, v6}, Landroid/app/appsearch/AppSearchSchema$EmbeddingPropertyConfig$Builder;->setQuantizationType(I)Landroid/app/appsearch/AppSearchSchema$EmbeddingPropertyConfig$Builder;

    .line 244
    .line 245
    .line 246
    :cond_f5
    invoke-virtual {v5}, Landroid/app/appsearch/AppSearchSchema$EmbeddingPropertyConfig$Builder;->build()Landroid/app/appsearch/AppSearchSchema$EmbeddingPropertyConfig;

    .line 247
    .line 248
    .line 249
    move-result-object v4

    .line 250
    goto/16 :goto_2c4

    .line 251
    .line 252
    :pswitch_fb
    new-instance v5, Landroid/app/appsearch/AppSearchSchema$DocumentPropertyConfig$Builder;

    .line 253
    .line 254
    invoke-virtual {v4}, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->getPropertyName()Ljava/lang/String;

    .line 255
    .line 256
    .line 257
    move-result-object v6

    .line 258
    invoke-virtual {v4}, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->getSchemaType()Ljava/lang/String;

    .line 259
    .line 260
    .line 261
    move-result-object v7

    .line 262
    invoke-direct {v5, v6, v7}, Landroid/app/appsearch/AppSearchSchema$DocumentPropertyConfig$Builder;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 263
    .line 264
    .line 265
    invoke-virtual {v4}, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->getDescription()Ljava/lang/String;

    .line 266
    .line 267
    .line 268
    move-result-object v6

    .line 269
    invoke-virtual {v5, v6}, Landroid/app/appsearch/AppSearchSchema$DocumentPropertyConfig$Builder;->setDescription(Ljava/lang/String;)Landroid/app/appsearch/AppSearchSchema$DocumentPropertyConfig$Builder;

    .line 270
    .line 271
    .line 272
    move-result-object v5

    .line 273
    invoke-virtual {v4}, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->getCardinality()Lcom/android/server/appsearch/icing/proto/PropertyConfigProto$Cardinality$Code;

    .line 274
    .line 275
    .line 276
    move-result-object v6

    .line 277
    invoke-virtual {v6}, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto$Cardinality$Code;->getNumber()I

    .line 278
    .line 279
    .line 280
    move-result v6

    .line 281
    invoke-virtual {v5, v6}, Landroid/app/appsearch/AppSearchSchema$DocumentPropertyConfig$Builder;->setCardinality(I)Landroid/app/appsearch/AppSearchSchema$DocumentPropertyConfig$Builder;

    .line 282
    .line 283
    .line 284
    move-result-object v5

    .line 285
    invoke-virtual {v4}, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->getDocumentIndexingConfig()Lcom/android/server/appsearch/icing/proto/DocumentIndexingConfig;

    .line 286
    .line 287
    .line 288
    move-result-object v6

    .line 289
    invoke-virtual {v6}, Lcom/android/server/appsearch/icing/proto/DocumentIndexingConfig;->getIndexNestedProperties()Z

    .line 290
    .line 291
    .line 292
    move-result v6

    .line 293
    invoke-virtual {v5, v6}, Landroid/app/appsearch/AppSearchSchema$DocumentPropertyConfig$Builder;->setShouldIndexNestedProperties(Z)Landroid/app/appsearch/AppSearchSchema$DocumentPropertyConfig$Builder;

    .line 294
    .line 295
    .line 296
    move-result-object v5

    .line 297
    invoke-virtual {v4}, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->getDocumentIndexingConfig()Lcom/android/server/appsearch/icing/proto/DocumentIndexingConfig;

    .line 298
    .line 299
    .line 300
    move-result-object v4

    .line 301
    invoke-virtual {v4}, Lcom/android/server/appsearch/icing/proto/DocumentIndexingConfig;->getIndexableNestedPropertiesListList()Ljava/util/List;

    .line 302
    .line 303
    .line 304
    move-result-object v4

    .line 305
    invoke-virtual {v5, v4}, Landroid/app/appsearch/AppSearchSchema$DocumentPropertyConfig$Builder;->addIndexableNestedProperties(Ljava/util/Collection;)Landroid/app/appsearch/AppSearchSchema$DocumentPropertyConfig$Builder;

    .line 306
    .line 307
    .line 308
    invoke-virtual {v5}, Landroid/app/appsearch/AppSearchSchema$DocumentPropertyConfig$Builder;->build()Landroid/app/appsearch/AppSearchSchema$DocumentPropertyConfig;

    .line 309
    .line 310
    .line 311
    move-result-object v4

    .line 312
    goto/16 :goto_2c4

    .line 313
    .line 314
    :pswitch_139
    new-instance v5, Landroid/app/appsearch/AppSearchSchema$BytesPropertyConfig$Builder;

    .line 315
    .line 316
    invoke-virtual {v4}, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->getPropertyName()Ljava/lang/String;

    .line 317
    .line 318
    .line 319
    move-result-object v6

    .line 320
    invoke-direct {v5, v6}, Landroid/app/appsearch/AppSearchSchema$BytesPropertyConfig$Builder;-><init>(Ljava/lang/String;)V

    .line 321
    .line 322
    .line 323
    invoke-virtual {v4}, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->getDescription()Ljava/lang/String;

    .line 324
    .line 325
    .line 326
    move-result-object v6

    .line 327
    invoke-virtual {v5, v6}, Landroid/app/appsearch/AppSearchSchema$BytesPropertyConfig$Builder;->setDescription(Ljava/lang/String;)Landroid/app/appsearch/AppSearchSchema$BytesPropertyConfig$Builder;

    .line 328
    .line 329
    .line 330
    move-result-object v5

    .line 331
    invoke-virtual {v4}, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->getCardinality()Lcom/android/server/appsearch/icing/proto/PropertyConfigProto$Cardinality$Code;

    .line 332
    .line 333
    .line 334
    move-result-object v4

    .line 335
    invoke-virtual {v4}, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto$Cardinality$Code;->getNumber()I

    .line 336
    .line 337
    .line 338
    move-result v4

    .line 339
    invoke-virtual {v5, v4}, Landroid/app/appsearch/AppSearchSchema$BytesPropertyConfig$Builder;->setCardinality(I)Landroid/app/appsearch/AppSearchSchema$BytesPropertyConfig$Builder;

    .line 340
    .line 341
    .line 342
    move-result-object v4

    .line 343
    invoke-virtual {v4}, Landroid/app/appsearch/AppSearchSchema$BytesPropertyConfig$Builder;->build()Landroid/app/appsearch/AppSearchSchema$BytesPropertyConfig;

    .line 344
    .line 345
    .line 346
    move-result-object v4

    .line 347
    goto/16 :goto_2c4

    .line 348
    .line 349
    :pswitch_15c
    new-instance v5, Landroid/app/appsearch/AppSearchSchema$BooleanPropertyConfig$Builder;

    .line 350
    .line 351
    invoke-virtual {v4}, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->getPropertyName()Ljava/lang/String;

    .line 352
    .line 353
    .line 354
    move-result-object v8

    .line 355
    invoke-direct {v5, v8}, Landroid/app/appsearch/AppSearchSchema$BooleanPropertyConfig$Builder;-><init>(Ljava/lang/String;)V

    .line 356
    .line 357
    .line 358
    invoke-virtual {v4}, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->getDescription()Ljava/lang/String;

    .line 359
    .line 360
    .line 361
    move-result-object v8

    .line 362
    invoke-virtual {v5, v8}, Landroid/app/appsearch/AppSearchSchema$BooleanPropertyConfig$Builder;->setDescription(Ljava/lang/String;)Landroid/app/appsearch/AppSearchSchema$BooleanPropertyConfig$Builder;

    .line 363
    .line 364
    .line 365
    move-result-object v5

    .line 366
    invoke-virtual {v4}, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->getCardinality()Lcom/android/server/appsearch/icing/proto/PropertyConfigProto$Cardinality$Code;

    .line 367
    .line 368
    .line 369
    move-result-object v8

    .line 370
    invoke-virtual {v8}, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto$Cardinality$Code;->getNumber()I

    .line 371
    .line 372
    .line 373
    move-result v8

    .line 374
    invoke-virtual {v5, v8}, Landroid/app/appsearch/AppSearchSchema$BooleanPropertyConfig$Builder;->setCardinality(I)Landroid/app/appsearch/AppSearchSchema$BooleanPropertyConfig$Builder;

    .line 375
    .line 376
    .line 377
    move-result-object v5

    .line 378
    invoke-virtual {v4}, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->getScorableType()Lcom/android/server/appsearch/icing/proto/PropertyConfigProto$ScorableType$Code;

    .line 379
    .line 380
    .line 381
    move-result-object v4

    .line 382
    if-ne v4, v7, :cond_180

    .line 383
    .line 384
    goto :goto_181

    .line 385
    :cond_180
    move v6, v2

    .line 386
    :goto_181
    invoke-virtual {v5, v6}, Landroid/app/appsearch/AppSearchSchema$BooleanPropertyConfig$Builder;->setScoringEnabled(Z)Landroid/app/appsearch/AppSearchSchema$BooleanPropertyConfig$Builder;

    .line 387
    .line 388
    .line 389
    move-result-object v4

    .line 390
    invoke-virtual {v4}, Landroid/app/appsearch/AppSearchSchema$BooleanPropertyConfig$Builder;->build()Landroid/app/appsearch/AppSearchSchema$BooleanPropertyConfig;

    .line 391
    .line 392
    .line 393
    move-result-object v4

    .line 394
    goto/16 :goto_2c4

    .line 395
    .line 396
    :pswitch_18b
    new-instance v5, Landroid/app/appsearch/AppSearchSchema$DoublePropertyConfig$Builder;

    .line 397
    .line 398
    invoke-virtual {v4}, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->getPropertyName()Ljava/lang/String;

    .line 399
    .line 400
    .line 401
    move-result-object v8

    .line 402
    invoke-direct {v5, v8}, Landroid/app/appsearch/AppSearchSchema$DoublePropertyConfig$Builder;-><init>(Ljava/lang/String;)V

    .line 403
    .line 404
    .line 405
    invoke-virtual {v4}, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->getDescription()Ljava/lang/String;

    .line 406
    .line 407
    .line 408
    move-result-object v8

    .line 409
    invoke-virtual {v5, v8}, Landroid/app/appsearch/AppSearchSchema$DoublePropertyConfig$Builder;->setDescription(Ljava/lang/String;)Landroid/app/appsearch/AppSearchSchema$DoublePropertyConfig$Builder;

    .line 410
    .line 411
    .line 412
    move-result-object v5

    .line 413
    invoke-virtual {v4}, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->getCardinality()Lcom/android/server/appsearch/icing/proto/PropertyConfigProto$Cardinality$Code;

    .line 414
    .line 415
    .line 416
    move-result-object v8

    .line 417
    invoke-virtual {v8}, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto$Cardinality$Code;->getNumber()I

    .line 418
    .line 419
    .line 420
    move-result v8

    .line 421
    invoke-virtual {v5, v8}, Landroid/app/appsearch/AppSearchSchema$DoublePropertyConfig$Builder;->setCardinality(I)Landroid/app/appsearch/AppSearchSchema$DoublePropertyConfig$Builder;

    .line 422
    .line 423
    .line 424
    move-result-object v5

    .line 425
    invoke-virtual {v4}, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->getScorableType()Lcom/android/server/appsearch/icing/proto/PropertyConfigProto$ScorableType$Code;

    .line 426
    .line 427
    .line 428
    move-result-object v4

    .line 429
    if-ne v4, v7, :cond_1af

    .line 430
    .line 431
    goto :goto_1b0

    .line 432
    :cond_1af
    move v6, v2

    .line 433
    :goto_1b0
    invoke-virtual {v5, v6}, Landroid/app/appsearch/AppSearchSchema$DoublePropertyConfig$Builder;->setScoringEnabled(Z)Landroid/app/appsearch/AppSearchSchema$DoublePropertyConfig$Builder;

    .line 434
    .line 435
    .line 436
    move-result-object v4

    .line 437
    invoke-virtual {v4}, Landroid/app/appsearch/AppSearchSchema$DoublePropertyConfig$Builder;->build()Landroid/app/appsearch/AppSearchSchema$DoublePropertyConfig;

    .line 438
    .line 439
    .line 440
    move-result-object v4

    .line 441
    goto/16 :goto_2c4

    .line 442
    .line 443
    :pswitch_1ba
    new-instance v5, Landroid/app/appsearch/AppSearchSchema$LongPropertyConfig$Builder;

    .line 444
    .line 445
    invoke-virtual {v4}, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->getPropertyName()Ljava/lang/String;

    .line 446
    .line 447
    .line 448
    move-result-object v10

    .line 449
    invoke-direct {v5, v10}, Landroid/app/appsearch/AppSearchSchema$LongPropertyConfig$Builder;-><init>(Ljava/lang/String;)V

    .line 450
    .line 451
    .line 452
    invoke-virtual {v4}, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->getDescription()Ljava/lang/String;

    .line 453
    .line 454
    .line 455
    move-result-object v10

    .line 456
    invoke-virtual {v5, v10}, Landroid/app/appsearch/AppSearchSchema$LongPropertyConfig$Builder;->setDescription(Ljava/lang/String;)Landroid/app/appsearch/AppSearchSchema$LongPropertyConfig$Builder;

    .line 457
    .line 458
    .line 459
    move-result-object v5

    .line 460
    invoke-virtual {v4}, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->getCardinality()Lcom/android/server/appsearch/icing/proto/PropertyConfigProto$Cardinality$Code;

    .line 461
    .line 462
    .line 463
    move-result-object v10

    .line 464
    invoke-virtual {v10}, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto$Cardinality$Code;->getNumber()I

    .line 465
    .line 466
    .line 467
    move-result v10

    .line 468
    invoke-virtual {v5, v10}, Landroid/app/appsearch/AppSearchSchema$LongPropertyConfig$Builder;->setCardinality(I)Landroid/app/appsearch/AppSearchSchema$LongPropertyConfig$Builder;

    .line 469
    .line 470
    .line 471
    move-result-object v5

    .line 472
    invoke-virtual {v4}, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->getScorableType()Lcom/android/server/appsearch/icing/proto/PropertyConfigProto$ScorableType$Code;

    .line 473
    .line 474
    .line 475
    move-result-object v10

    .line 476
    if-ne v10, v7, :cond_1df

    .line 477
    .line 478
    move v7, v6

    .line 479
    goto :goto_1e0

    .line 480
    :cond_1df
    move v7, v2

    .line 481
    :goto_1e0
    invoke-virtual {v5, v7}, Landroid/app/appsearch/AppSearchSchema$LongPropertyConfig$Builder;->setScoringEnabled(Z)Landroid/app/appsearch/AppSearchSchema$LongPropertyConfig$Builder;

    .line 482
    .line 483
    .line 484
    move-result-object v5

    .line 485
    invoke-virtual {v4}, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->getIntegerIndexingConfig()Lcom/android/server/appsearch/icing/proto/IntegerIndexingConfig;

    .line 486
    .line 487
    .line 488
    move-result-object v4

    .line 489
    invoke-virtual {v4}, Lcom/android/server/appsearch/icing/proto/IntegerIndexingConfig;->getNumericMatchType()Lcom/android/server/appsearch/icing/proto/IntegerIndexingConfig$NumericMatchType$Code;

    .line 490
    .line 491
    .line 492
    move-result-object v4

    .line 493
    invoke-virtual {v4}, Ljava/lang/Enum;->ordinal()I

    .line 494
    .line 495
    .line 496
    move-result v7

    .line 497
    if-eqz v7, :cond_207

    .line 498
    .line 499
    if-eq v7, v6, :cond_208

    .line 500
    .line 501
    new-instance v6, Ljava/lang/StringBuilder;

    .line 502
    .line 503
    invoke-direct {v6, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 504
    .line 505
    .line 506
    invoke-virtual {v4}, Lcom/android/server/appsearch/icing/proto/IntegerIndexingConfig$NumericMatchType$Code;->getNumber()I

    .line 507
    .line 508
    .line 509
    move-result v4

    .line 510
    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 511
    .line 512
    .line 513
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 514
    .line 515
    .line 516
    move-result-object v4

    .line 517
    invoke-static {v9, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 518
    .line 519
    .line 520
    :cond_207
    move v6, v2

    .line 521
    :cond_208
    invoke-virtual {v5, v6}, Landroid/app/appsearch/AppSearchSchema$LongPropertyConfig$Builder;->setIndexingType(I)Landroid/app/appsearch/AppSearchSchema$LongPropertyConfig$Builder;

    .line 522
    .line 523
    .line 524
    invoke-virtual {v5}, Landroid/app/appsearch/AppSearchSchema$LongPropertyConfig$Builder;->build()Landroid/app/appsearch/AppSearchSchema$LongPropertyConfig;

    .line 525
    .line 526
    .line 527
    move-result-object v4

    .line 528
    goto/16 :goto_2c4

    .line 529
    .line 530
    :pswitch_211
    new-instance v5, Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig$Builder;

    .line 531
    .line 532
    invoke-virtual {v4}, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->getPropertyName()Ljava/lang/String;

    .line 533
    .line 534
    .line 535
    move-result-object v7

    .line 536
    invoke-direct {v5, v7}, Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig$Builder;-><init>(Ljava/lang/String;)V

    .line 537
    .line 538
    .line 539
    invoke-virtual {v4}, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->getDescription()Ljava/lang/String;

    .line 540
    .line 541
    .line 542
    move-result-object v7

    .line 543
    invoke-virtual {v5, v7}, Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig$Builder;->setDescription(Ljava/lang/String;)Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig$Builder;

    .line 544
    .line 545
    .line 546
    move-result-object v5

    .line 547
    invoke-virtual {v4}, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->getCardinality()Lcom/android/server/appsearch/icing/proto/PropertyConfigProto$Cardinality$Code;

    .line 548
    .line 549
    .line 550
    move-result-object v7

    .line 551
    invoke-virtual {v7}, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto$Cardinality$Code;->getNumber()I

    .line 552
    .line 553
    .line 554
    move-result v7

    .line 555
    invoke-virtual {v5, v7}, Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig$Builder;->setCardinality(I)Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig$Builder;

    .line 556
    .line 557
    .line 558
    move-result-object v5

    .line 559
    invoke-virtual {v4}, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->getJoinableConfig()Lcom/android/server/appsearch/icing/proto/JoinableConfig;

    .line 560
    .line 561
    .line 562
    move-result-object v7

    .line 563
    invoke-virtual {v7}, Lcom/android/server/appsearch/icing/proto/JoinableConfig;->getValueType()Lcom/android/server/appsearch/icing/proto/JoinableConfig$ValueType$Code;

    .line 564
    .line 565
    .line 566
    move-result-object v7

    .line 567
    invoke-virtual {v7}, Ljava/lang/Enum;->ordinal()I

    .line 568
    .line 569
    .line 570
    move-result v10

    .line 571
    if-eqz v10, :cond_253

    .line 572
    .line 573
    if-eq v10, v6, :cond_255

    .line 574
    .line 575
    new-instance v10, Ljava/lang/StringBuilder;

    .line 576
    .line 577
    const-string v11, "Invalid joinableValueType: "

    .line 578
    .line 579
    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 580
    .line 581
    .line 582
    invoke-virtual {v7}, Lcom/android/server/appsearch/icing/proto/JoinableConfig$ValueType$Code;->getNumber()I

    .line 583
    .line 584
    .line 585
    move-result v7

    .line 586
    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 587
    .line 588
    .line 589
    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 590
    .line 591
    .line 592
    move-result-object v7

    .line 593
    invoke-static {v9, v7}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 594
    .line 595
    .line 596
    :cond_253
    move v7, v2

    .line 597
    goto :goto_256

    .line 598
    :cond_255
    move v7, v6

    .line 599
    :goto_256
    invoke-virtual {v5, v7}, Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig$Builder;->setJoinableValueType(I)Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig$Builder;

    .line 600
    .line 601
    .line 602
    move-result-object v5

    .line 603
    invoke-virtual {v4}, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->getJoinableConfig()Lcom/android/server/appsearch/icing/proto/JoinableConfig;

    .line 604
    .line 605
    .line 606
    move-result-object v7

    .line 607
    invoke-virtual {v7}, Lcom/android/server/appsearch/icing/proto/JoinableConfig;->getDeletePropagationType()Lcom/android/server/appsearch/icing/proto/JoinableConfig$DeletePropagationType$Code;

    .line 608
    .line 609
    .line 610
    move-result-object v7

    .line 611
    invoke-virtual {v7}, Ljava/lang/Enum;->ordinal()I

    .line 612
    .line 613
    .line 614
    move-result v10

    .line 615
    if-eqz v10, :cond_27f

    .line 616
    .line 617
    if-eq v10, v6, :cond_281

    .line 618
    .line 619
    new-instance v10, Ljava/lang/StringBuilder;

    .line 620
    .line 621
    const-string v11, "Invalid deletePropagationType: "

    .line 622
    .line 623
    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 624
    .line 625
    .line 626
    invoke-virtual {v7}, Lcom/android/server/appsearch/icing/proto/JoinableConfig$DeletePropagationType$Code;->getNumber()I

    .line 627
    .line 628
    .line 629
    move-result v7

    .line 630
    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 631
    .line 632
    .line 633
    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 634
    .line 635
    .line 636
    move-result-object v7

    .line 637
    invoke-static {v9, v7}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 638
    .line 639
    .line 640
    :cond_27f
    move v7, v2

    .line 641
    goto :goto_282

    .line 642
    :cond_281
    move v7, v6

    .line 643
    :goto_282
    invoke-virtual {v5, v7}, Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig$Builder;->setDeletePropagationType(I)Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig$Builder;

    .line 644
    .line 645
    .line 646
    move-result-object v5

    .line 647
    invoke-virtual {v4}, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->getStringIndexingConfig()Lcom/android/server/appsearch/icing/proto/StringIndexingConfig;

    .line 648
    .line 649
    .line 650
    move-result-object v7

    .line 651
    invoke-virtual {v7}, Lcom/android/server/appsearch/icing/proto/StringIndexingConfig;->getTokenizerType()Lcom/android/server/appsearch/icing/proto/StringIndexingConfig$TokenizerType$Code;

    .line 652
    .line 653
    .line 654
    move-result-object v7

    .line 655
    invoke-virtual {v7}, Lcom/android/server/appsearch/icing/proto/StringIndexingConfig$TokenizerType$Code;->getNumber()I

    .line 656
    .line 657
    .line 658
    move-result v7

    .line 659
    invoke-virtual {v5, v7}, Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig$Builder;->setTokenizerType(I)Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig$Builder;

    .line 660
    .line 661
    .line 662
    move-result-object v5

    .line 663
    invoke-virtual {v4}, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->getStringIndexingConfig()Lcom/android/server/appsearch/icing/proto/StringIndexingConfig;

    .line 664
    .line 665
    .line 666
    move-result-object v4

    .line 667
    invoke-virtual {v4}, Lcom/android/server/appsearch/icing/proto/StringIndexingConfig;->getTermMatchType()Lcom/android/server/appsearch/icing/proto/TermMatchType$Code;

    .line 668
    .line 669
    .line 670
    move-result-object v4

    .line 671
    invoke-virtual {v4}, Ljava/lang/Enum;->ordinal()I

    .line 672
    .line 673
    .line 674
    move-result v7

    .line 675
    if-eqz v7, :cond_2bc

    .line 676
    .line 677
    if-eq v7, v6, :cond_2bd

    .line 678
    .line 679
    const/4 v6, 0x2

    .line 680
    if-eq v7, v6, :cond_2bd

    .line 681
    .line 682
    new-instance v6, Ljava/lang/StringBuilder;

    .line 683
    .line 684
    invoke-direct {v6, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 685
    .line 686
    .line 687
    invoke-virtual {v4}, Lcom/android/server/appsearch/icing/proto/TermMatchType$Code;->getNumber()I

    .line 688
    .line 689
    .line 690
    move-result v4

    .line 691
    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 692
    .line 693
    .line 694
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 695
    .line 696
    .line 697
    move-result-object v4

    .line 698
    invoke-static {v9, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 699
    .line 700
    .line 701
    :cond_2bc
    move v6, v2

    .line 702
    :cond_2bd
    invoke-virtual {v5, v6}, Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig$Builder;->setIndexingType(I)Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig$Builder;

    .line 703
    .line 704
    .line 705
    invoke-virtual {v5}, Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig$Builder;->build()Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig;

    .line 706
    .line 707
    .line 708
    move-result-object v4

    .line 709
    :goto_2c4
    invoke-virtual {v0, v4}, Landroid/app/appsearch/AppSearchSchema$Builder;->addProperty(Landroid/app/appsearch/AppSearchSchema$PropertyConfig;)Landroid/app/appsearch/AppSearchSchema$Builder;

    .line 710
    .line 711
    .line 712
    add-int/lit8 v3, v3, 0x1

    .line 713
    .line 714
    goto/16 :goto_22

    .line 715
    .line 716
    :cond_2cb
    iget-object p0, p0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 717
    .line 718
    check-cast p0, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;

    .line 719
    .line 720
    invoke-virtual {p0}, Lcom/android/server/appsearch/icing/proto/SchemaTypeConfigProto;->getParentTypesList()Ljava/util/List;

    .line 721
    .line 722
    .line 723
    move-result-object p0

    .line 724
    invoke-static {p0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    .line 725
    .line 726
    .line 727
    move-result-object p0

    .line 728
    :goto_2d7
    invoke-interface {p0}, Ljava/util/List;->size()I

    .line 729
    .line 730
    .line 731
    move-result v1

    .line 732
    if-ge v2, v1, :cond_2e9

    .line 733
    .line 734
    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 735
    .line 736
    .line 737
    move-result-object v1

    .line 738
    check-cast v1, Ljava/lang/String;

    .line 739
    .line 740
    invoke-virtual {v0, v1}, Landroid/app/appsearch/AppSearchSchema$Builder;->addParentType(Ljava/lang/String;)Landroid/app/appsearch/AppSearchSchema$Builder;

    .line 741
    .line 742
    .line 743
    add-int/lit8 v2, v2, 0x1

    .line 744
    .line 745
    goto :goto_2d7

    .line 746
    :cond_2e9
    invoke-virtual {v0}, Landroid/app/appsearch/AppSearchSchema$Builder;->build()Landroid/app/appsearch/AppSearchSchema;

    .line 747
    .line 748
    .line 749
    move-result-object p0

    .line 750
    return-object p0

    .line 751
    :pswitch_data_2ee
    .packed-switch 0x1
        :pswitch_211
        :pswitch_1ba
        :pswitch_18b
        :pswitch_15c
        :pswitch_139
        :pswitch_fb
        :pswitch_82
        :pswitch_5f
    .end packed-switch
.end method

.method public static toPropertyConfigProto(Landroid/app/appsearch/AppSearchSchema$PropertyConfig;)Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;
    .registers 8

    .line 1
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/PropertyConfigProto$Builder;

    .line 5
    .line 6
    .line 7
    move-result-object v0

    .line 8
    invoke-virtual {p0}, Landroid/app/appsearch/AppSearchSchema$PropertyConfig;->getName()Ljava/lang/String;

    .line 9
    .line 10
    .line 11
    move-result-object v1

    .line 12
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 13
    .line 14
    .line 15
    iget-object v2, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 16
    .line 17
    check-cast v2, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;

    .line 18
    .line 19
    invoke-static {v2, v1}, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->-$$Nest$msetPropertyName(Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;Ljava/lang/String;)V

    .line 20
    .line 21
    .line 22
    invoke-virtual {p0}, Landroid/app/appsearch/AppSearchSchema$PropertyConfig;->getDescription()Ljava/lang/String;

    .line 23
    .line 24
    .line 25
    move-result-object v1

    .line 26
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 27
    .line 28
    .line 29
    iget-object v2, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 30
    .line 31
    check-cast v2, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;

    .line 32
    .line 33
    invoke-static {v2, v1}, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->-$$Nest$msetDescription(Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;Ljava/lang/String;)V

    .line 34
    .line 35
    .line 36
    invoke-virtual {p0}, Landroid/app/appsearch/AppSearchSchema$PropertyConfig;->getDataType()I

    .line 37
    .line 38
    .line 39
    move-result v1

    .line 40
    invoke-static {v1}, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto$DataType$Code;->forNumber(I)Lcom/android/server/appsearch/icing/proto/PropertyConfigProto$DataType$Code;

    .line 41
    .line 42
    .line 43
    move-result-object v2

    .line 44
    if-eqz v2, :cond_256

    .line 45
    .line 46
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 47
    .line 48
    .line 49
    iget-object v3, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 50
    .line 51
    check-cast v3, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;

    .line 52
    .line 53
    invoke-static {v3, v2}, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->-$$Nest$msetDataType(Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;Lcom/android/server/appsearch/icing/proto/PropertyConfigProto$DataType$Code;)V

    .line 54
    .line 55
    .line 56
    invoke-virtual {p0}, Landroid/app/appsearch/AppSearchSchema$PropertyConfig;->getCardinality()I

    .line 57
    .line 58
    .line 59
    move-result v2

    .line 60
    invoke-static {v2}, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto$Cardinality$Code;->forNumber(I)Lcom/android/server/appsearch/icing/proto/PropertyConfigProto$Cardinality$Code;

    .line 61
    .line 62
    .line 63
    move-result-object v2

    .line 64
    if-eqz v2, :cond_24a

    .line 65
    .line 66
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 67
    .line 68
    .line 69
    iget-object v1, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 70
    .line 71
    check-cast v1, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;

    .line 72
    .line 73
    invoke-static {v1, v2}, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->-$$Nest$msetCardinality(Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;Lcom/android/server/appsearch/icing/proto/PropertyConfigProto$Cardinality$Code;)V

    .line 74
    .line 75
    .line 76
    instance-of v1, p0, Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig;

    .line 77
    .line 78
    const-string v2, "Invalid indexingType: "

    .line 79
    .line 80
    const/4 v3, 0x1

    .line 81
    if-eqz v1, :cond_111

    .line 82
    .line 83
    check-cast p0, Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig;

    .line 84
    .line 85
    invoke-virtual {p0}, Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig;->getJoinableValueType()I

    .line 86
    .line 87
    .line 88
    move-result v1

    .line 89
    if-eqz v1, :cond_b4

    .line 90
    .line 91
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/JoinableConfig;->newBuilder()Lcom/android/server/appsearch/icing/proto/JoinableConfig$Builder;

    .line 92
    .line 93
    .line 94
    move-result-object v1

    .line 95
    invoke-virtual {p0}, Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig;->getJoinableValueType()I

    .line 96
    .line 97
    .line 98
    move-result v4

    .line 99
    if-eqz v4, :cond_75

    .line 100
    .line 101
    if-ne v4, v3, :cond_69

    .line 102
    .line 103
    sget-object v4, Lcom/android/server/appsearch/icing/proto/JoinableConfig$ValueType$Code;->QUALIFIED_ID:Lcom/android/server/appsearch/icing/proto/JoinableConfig$ValueType$Code;

    .line 104
    .line 105
    goto :goto_77

    .line 106
    :cond_69
    new-instance p0, Ljava/lang/IllegalArgumentException;

    .line 107
    .line 108
    const-string v0, "Invalid joinableValueType: "

    .line 109
    .line 110
    invoke-static {v0, v4}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticOutline0;->m(Ljava/lang/String;I)Ljava/lang/String;

    .line 111
    .line 112
    .line 113
    move-result-object v0

    .line 114
    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 115
    .line 116
    .line 117
    throw p0

    .line 118
    :cond_75
    sget-object v4, Lcom/android/server/appsearch/icing/proto/JoinableConfig$ValueType$Code;->NONE:Lcom/android/server/appsearch/icing/proto/JoinableConfig$ValueType$Code;

    .line 119
    .line 120
    :goto_77
    invoke-virtual {v1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 121
    .line 122
    .line 123
    iget-object v5, v1, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 124
    .line 125
    check-cast v5, Lcom/android/server/appsearch/icing/proto/JoinableConfig;

    .line 126
    .line 127
    invoke-static {v5, v4}, Lcom/android/server/appsearch/icing/proto/JoinableConfig;->-$$Nest$msetValueType(Lcom/android/server/appsearch/icing/proto/JoinableConfig;Lcom/android/server/appsearch/icing/proto/JoinableConfig$ValueType$Code;)V

    .line 128
    .line 129
    .line 130
    invoke-virtual {p0}, Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig;->getDeletePropagationType()I

    .line 131
    .line 132
    .line 133
    move-result v4

    .line 134
    if-eqz v4, :cond_98

    .line 135
    .line 136
    if-ne v4, v3, :cond_8c

    .line 137
    .line 138
    sget-object v4, Lcom/android/server/appsearch/icing/proto/JoinableConfig$DeletePropagationType$Code;->PROPAGATE_FROM:Lcom/android/server/appsearch/icing/proto/JoinableConfig$DeletePropagationType$Code;

    .line 139
    .line 140
    goto :goto_9a

    .line 141
    :cond_8c
    new-instance p0, Ljava/lang/IllegalArgumentException;

    .line 142
    .line 143
    const-string v0, "Invalid deletePropagationType: "

    .line 144
    .line 145
    invoke-static {v0, v4}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticOutline0;->m(Ljava/lang/String;I)Ljava/lang/String;

    .line 146
    .line 147
    .line 148
    move-result-object v0

    .line 149
    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 150
    .line 151
    .line 152
    throw p0

    .line 153
    :cond_98
    sget-object v4, Lcom/android/server/appsearch/icing/proto/JoinableConfig$DeletePropagationType$Code;->NONE:Lcom/android/server/appsearch/icing/proto/JoinableConfig$DeletePropagationType$Code;

    .line 154
    .line 155
    :goto_9a
    invoke-virtual {v1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 156
    .line 157
    .line 158
    iget-object v5, v1, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 159
    .line 160
    check-cast v5, Lcom/android/server/appsearch/icing/proto/JoinableConfig;

    .line 161
    .line 162
    invoke-static {v5, v4}, Lcom/android/server/appsearch/icing/proto/JoinableConfig;->-$$Nest$msetDeletePropagationType(Lcom/android/server/appsearch/icing/proto/JoinableConfig;Lcom/android/server/appsearch/icing/proto/JoinableConfig$DeletePropagationType$Code;)V

    .line 163
    .line 164
    .line 165
    invoke-virtual {v1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 166
    .line 167
    .line 168
    move-result-object v1

    .line 169
    check-cast v1, Lcom/android/server/appsearch/icing/proto/JoinableConfig;

    .line 170
    .line 171
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 172
    .line 173
    .line 174
    iget-object v4, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 175
    .line 176
    check-cast v4, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;

    .line 177
    .line 178
    invoke-static {v4, v1}, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->-$$Nest$msetJoinableConfig(Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;Lcom/android/server/appsearch/icing/proto/JoinableConfig;)V

    .line 179
    .line 180
    .line 181
    :cond_b4
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/StringIndexingConfig;->newBuilder()Lcom/android/server/appsearch/icing/proto/StringIndexingConfig$Builder;

    .line 182
    .line 183
    .line 184
    move-result-object v1

    .line 185
    invoke-virtual {p0}, Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig;->getIndexingType()I

    .line 186
    .line 187
    .line 188
    move-result v4

    .line 189
    if-eqz v4, :cond_d3

    .line 190
    .line 191
    if-eq v4, v3, :cond_d0

    .line 192
    .line 193
    const/4 v3, 0x2

    .line 194
    if-ne v4, v3, :cond_c6

    .line 195
    .line 196
    sget-object v2, Lcom/android/server/appsearch/icing/proto/TermMatchType$Code;->PREFIX:Lcom/android/server/appsearch/icing/proto/TermMatchType$Code;

    .line 197
    .line 198
    goto :goto_d5

    .line 199
    :cond_c6
    new-instance p0, Ljava/lang/IllegalArgumentException;

    .line 200
    .line 201
    invoke-static {v2, v4}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticOutline0;->m(Ljava/lang/String;I)Ljava/lang/String;

    .line 202
    .line 203
    .line 204
    move-result-object v0

    .line 205
    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 206
    .line 207
    .line 208
    throw p0

    .line 209
    :cond_d0
    sget-object v2, Lcom/android/server/appsearch/icing/proto/TermMatchType$Code;->EXACT_ONLY:Lcom/android/server/appsearch/icing/proto/TermMatchType$Code;

    .line 210
    .line 211
    goto :goto_d5

    .line 212
    :cond_d3
    sget-object v2, Lcom/android/server/appsearch/icing/proto/TermMatchType$Code;->UNKNOWN:Lcom/android/server/appsearch/icing/proto/TermMatchType$Code;

    .line 213
    .line 214
    :goto_d5
    invoke-virtual {v1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 215
    .line 216
    .line 217
    iget-object v3, v1, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 218
    .line 219
    check-cast v3, Lcom/android/server/appsearch/icing/proto/StringIndexingConfig;

    .line 220
    .line 221
    invoke-static {v3, v2}, Lcom/android/server/appsearch/icing/proto/StringIndexingConfig;->-$$Nest$msetTermMatchType(Lcom/android/server/appsearch/icing/proto/StringIndexingConfig;Lcom/android/server/appsearch/icing/proto/TermMatchType$Code;)V

    .line 222
    .line 223
    .line 224
    invoke-virtual {p0}, Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig;->getTokenizerType()I

    .line 225
    .line 226
    .line 227
    move-result p0

    .line 228
    invoke-static {p0}, Lcom/android/server/appsearch/icing/proto/StringIndexingConfig$TokenizerType$Code;->forNumber(I)Lcom/android/server/appsearch/icing/proto/StringIndexingConfig$TokenizerType$Code;

    .line 229
    .line 230
    .line 231
    move-result-object v2

    .line 232
    if-eqz v2, :cond_105

    .line 233
    .line 234
    invoke-virtual {v1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 235
    .line 236
    .line 237
    iget-object p0, v1, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 238
    .line 239
    check-cast p0, Lcom/android/server/appsearch/icing/proto/StringIndexingConfig;

    .line 240
    .line 241
    invoke-static {p0, v2}, Lcom/android/server/appsearch/icing/proto/StringIndexingConfig;->-$$Nest$msetTokenizerType(Lcom/android/server/appsearch/icing/proto/StringIndexingConfig;Lcom/android/server/appsearch/icing/proto/StringIndexingConfig$TokenizerType$Code;)V

    .line 242
    .line 243
    .line 244
    invoke-virtual {v1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 245
    .line 246
    .line 247
    move-result-object p0

    .line 248
    check-cast p0, Lcom/android/server/appsearch/icing/proto/StringIndexingConfig;

    .line 249
    .line 250
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 251
    .line 252
    .line 253
    iget-object v1, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 254
    .line 255
    check-cast v1, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;

    .line 256
    .line 257
    invoke-static {v1, p0}, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->-$$Nest$msetStringIndexingConfig(Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;Lcom/android/server/appsearch/icing/proto/StringIndexingConfig;)V

    .line 258
    .line 259
    .line 260
    goto/16 :goto_243

    .line 261
    .line 262
    :cond_105
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 263
    .line 264
    const-string v1, "Invalid tokenizerType: "

    .line 265
    .line 266
    invoke-static {v1, p0}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticOutline0;->m(Ljava/lang/String;I)Ljava/lang/String;

    .line 267
    .line 268
    .line 269
    move-result-object p0

    .line 270
    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 271
    .line 272
    .line 273
    throw v0

    .line 274
    :cond_111
    instance-of v1, p0, Landroid/app/appsearch/AppSearchSchema$DocumentPropertyConfig;

    .line 275
    .line 276
    if-eqz v1, :cond_157

    .line 277
    .line 278
    check-cast p0, Landroid/app/appsearch/AppSearchSchema$DocumentPropertyConfig;

    .line 279
    .line 280
    invoke-virtual {p0}, Landroid/app/appsearch/AppSearchSchema$DocumentPropertyConfig;->getSchemaType()Ljava/lang/String;

    .line 281
    .line 282
    .line 283
    move-result-object v1

    .line 284
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 285
    .line 286
    .line 287
    iget-object v2, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 288
    .line 289
    check-cast v2, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;

    .line 290
    .line 291
    invoke-static {v2, v1}, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->-$$Nest$msetSchemaType(Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;Ljava/lang/String;)V

    .line 292
    .line 293
    .line 294
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/DocumentIndexingConfig;->newBuilder()Lcom/android/server/appsearch/icing/proto/DocumentIndexingConfig$Builder;

    .line 295
    .line 296
    .line 297
    move-result-object v1

    .line 298
    invoke-virtual {p0}, Landroid/app/appsearch/AppSearchSchema$DocumentPropertyConfig;->shouldIndexNestedProperties()Z

    .line 299
    .line 300
    .line 301
    move-result v2

    .line 302
    invoke-virtual {v1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 303
    .line 304
    .line 305
    iget-object v3, v1, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 306
    .line 307
    check-cast v3, Lcom/android/server/appsearch/icing/proto/DocumentIndexingConfig;

    .line 308
    .line 309
    invoke-static {v3, v2}, Lcom/android/server/appsearch/icing/proto/DocumentIndexingConfig;->-$$Nest$msetIndexNestedProperties(Lcom/android/server/appsearch/icing/proto/DocumentIndexingConfig;Z)V

    .line 310
    .line 311
    .line 312
    invoke-virtual {p0}, Landroid/app/appsearch/AppSearchSchema$DocumentPropertyConfig;->getIndexableNestedProperties()Ljava/util/List;

    .line 313
    .line 314
    .line 315
    move-result-object p0

    .line 316
    invoke-virtual {v1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 317
    .line 318
    .line 319
    iget-object v2, v1, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 320
    .line 321
    check-cast v2, Lcom/android/server/appsearch/icing/proto/DocumentIndexingConfig;

    .line 322
    .line 323
    invoke-static {v2, p0}, Lcom/android/server/appsearch/icing/proto/DocumentIndexingConfig;->-$$Nest$maddAllIndexableNestedPropertiesList(Lcom/android/server/appsearch/icing/proto/DocumentIndexingConfig;Ljava/lang/Iterable;)V

    .line 324
    .line 325
    .line 326
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 327
    .line 328
    .line 329
    iget-object p0, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 330
    .line 331
    check-cast p0, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;

    .line 332
    .line 333
    invoke-virtual {v1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 334
    .line 335
    .line 336
    move-result-object v1

    .line 337
    check-cast v1, Lcom/android/server/appsearch/icing/proto/DocumentIndexingConfig;

    .line 338
    .line 339
    invoke-static {p0, v1}, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->-$$Nest$msetDocumentIndexingConfig(Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;Lcom/android/server/appsearch/icing/proto/DocumentIndexingConfig;)V

    .line 340
    .line 341
    .line 342
    goto/16 :goto_243

    .line 343
    .line 344
    :cond_157
    instance-of v1, p0, Landroid/app/appsearch/AppSearchSchema$LongPropertyConfig;

    .line 345
    .line 346
    sget-object v4, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto$ScorableType$Code;->DISABLED:Lcom/android/server/appsearch/icing/proto/PropertyConfigProto$ScorableType$Code;

    .line 347
    .line 348
    sget-object v5, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto$ScorableType$Code;->ENABLED:Lcom/android/server/appsearch/icing/proto/PropertyConfigProto$ScorableType$Code;

    .line 349
    .line 350
    if-eqz v1, :cond_1af

    .line 351
    .line 352
    check-cast p0, Landroid/app/appsearch/AppSearchSchema$LongPropertyConfig;

    .line 353
    .line 354
    invoke-virtual {p0}, Landroid/app/appsearch/AppSearchSchema$LongPropertyConfig;->getIndexingType()I

    .line 355
    .line 356
    .line 357
    move-result v1

    .line 358
    if-eqz v1, :cond_19c

    .line 359
    .line 360
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/IntegerIndexingConfig;->newBuilder()Lcom/android/server/appsearch/icing/proto/IntegerIndexingConfig$Builder;

    .line 361
    .line 362
    .line 363
    move-result-object v1

    .line 364
    invoke-virtual {p0}, Landroid/app/appsearch/AppSearchSchema$LongPropertyConfig;->getIndexingType()I

    .line 365
    .line 366
    .line 367
    move-result v6

    .line 368
    if-eqz v6, :cond_180

    .line 369
    .line 370
    if-ne v6, v3, :cond_176

    .line 371
    .line 372
    sget-object v2, Lcom/android/server/appsearch/icing/proto/IntegerIndexingConfig$NumericMatchType$Code;->RANGE:Lcom/android/server/appsearch/icing/proto/IntegerIndexingConfig$NumericMatchType$Code;

    .line 373
    .line 374
    goto :goto_182

    .line 375
    :cond_176
    new-instance p0, Ljava/lang/IllegalArgumentException;

    .line 376
    .line 377
    invoke-static {v2, v6}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticOutline0;->m(Ljava/lang/String;I)Ljava/lang/String;

    .line 378
    .line 379
    .line 380
    move-result-object v0

    .line 381
    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 382
    .line 383
    .line 384
    throw p0

    .line 385
    :cond_180
    sget-object v2, Lcom/android/server/appsearch/icing/proto/IntegerIndexingConfig$NumericMatchType$Code;->UNKNOWN:Lcom/android/server/appsearch/icing/proto/IntegerIndexingConfig$NumericMatchType$Code;

    .line 386
    .line 387
    :goto_182
    invoke-virtual {v1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 388
    .line 389
    .line 390
    iget-object v3, v1, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 391
    .line 392
    check-cast v3, Lcom/android/server/appsearch/icing/proto/IntegerIndexingConfig;

    .line 393
    .line 394
    invoke-static {v3, v2}, Lcom/android/server/appsearch/icing/proto/IntegerIndexingConfig;->-$$Nest$msetNumericMatchType(Lcom/android/server/appsearch/icing/proto/IntegerIndexingConfig;Lcom/android/server/appsearch/icing/proto/IntegerIndexingConfig$NumericMatchType$Code;)V

    .line 395
    .line 396
    .line 397
    invoke-virtual {v1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 398
    .line 399
    .line 400
    move-result-object v1

    .line 401
    check-cast v1, Lcom/android/server/appsearch/icing/proto/IntegerIndexingConfig;

    .line 402
    .line 403
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 404
    .line 405
    .line 406
    iget-object v2, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 407
    .line 408
    check-cast v2, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;

    .line 409
    .line 410
    invoke-static {v2, v1}, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->-$$Nest$msetIntegerIndexingConfig(Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;Lcom/android/server/appsearch/icing/proto/IntegerIndexingConfig;)V

    .line 411
    .line 412
    .line 413
    :cond_19c
    invoke-virtual {p0}, Landroid/app/appsearch/AppSearchSchema$LongPropertyConfig;->isScoringEnabled()Z

    .line 414
    .line 415
    .line 416
    move-result p0

    .line 417
    if-eqz p0, :cond_1a3

    .line 418
    .line 419
    move-object v4, v5

    .line 420
    :cond_1a3
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 421
    .line 422
    .line 423
    iget-object p0, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 424
    .line 425
    check-cast p0, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;

    .line 426
    .line 427
    invoke-static {p0, v4}, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->-$$Nest$msetScorableType(Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;Lcom/android/server/appsearch/icing/proto/PropertyConfigProto$ScorableType$Code;)V

    .line 428
    .line 429
    .line 430
    goto/16 :goto_243

    .line 431
    .line 432
    :cond_1af
    instance-of v1, p0, Landroid/app/appsearch/AppSearchSchema$EmbeddingPropertyConfig;

    .line 433
    .line 434
    if-eqz v1, :cond_214

    .line 435
    .line 436
    check-cast p0, Landroid/app/appsearch/AppSearchSchema$EmbeddingPropertyConfig;

    .line 437
    .line 438
    invoke-virtual {p0}, Landroid/app/appsearch/AppSearchSchema$EmbeddingPropertyConfig;->getIndexingType()I

    .line 439
    .line 440
    .line 441
    move-result v1

    .line 442
    if-eqz v1, :cond_243

    .line 443
    .line 444
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/EmbeddingIndexingConfig;->newBuilder()Lcom/android/server/appsearch/icing/proto/EmbeddingIndexingConfig$Builder;

    .line 445
    .line 446
    .line 447
    move-result-object v1

    .line 448
    invoke-virtual {p0}, Landroid/app/appsearch/AppSearchSchema$EmbeddingPropertyConfig;->getIndexingType()I

    .line 449
    .line 450
    .line 451
    move-result v4

    .line 452
    if-eqz v4, :cond_1d4

    .line 453
    .line 454
    if-ne v4, v3, :cond_1ca

    .line 455
    .line 456
    sget-object v2, Lcom/android/server/appsearch/icing/proto/EmbeddingIndexingConfig$EmbeddingIndexingType$Code;->LINEAR_SEARCH:Lcom/android/server/appsearch/icing/proto/EmbeddingIndexingConfig$EmbeddingIndexingType$Code;

    .line 457
    .line 458
    goto :goto_1d6

    .line 459
    :cond_1ca
    new-instance p0, Ljava/lang/IllegalArgumentException;

    .line 460
    .line 461
    invoke-static {v2, v4}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticOutline0;->m(Ljava/lang/String;I)Ljava/lang/String;

    .line 462
    .line 463
    .line 464
    move-result-object v0

    .line 465
    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 466
    .line 467
    .line 468
    throw p0

    .line 469
    :cond_1d4
    sget-object v2, Lcom/android/server/appsearch/icing/proto/EmbeddingIndexingConfig$EmbeddingIndexingType$Code;->UNKNOWN:Lcom/android/server/appsearch/icing/proto/EmbeddingIndexingConfig$EmbeddingIndexingType$Code;

    .line 470
    .line 471
    :goto_1d6
    invoke-virtual {v1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 472
    .line 473
    .line 474
    iget-object v4, v1, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 475
    .line 476
    check-cast v4, Lcom/android/server/appsearch/icing/proto/EmbeddingIndexingConfig;

    .line 477
    .line 478
    invoke-static {v4, v2}, Lcom/android/server/appsearch/icing/proto/EmbeddingIndexingConfig;->-$$Nest$msetEmbeddingIndexingType(Lcom/android/server/appsearch/icing/proto/EmbeddingIndexingConfig;Lcom/android/server/appsearch/icing/proto/EmbeddingIndexingConfig$EmbeddingIndexingType$Code;)V

    .line 479
    .line 480
    .line 481
    invoke-virtual {p0}, Landroid/app/appsearch/AppSearchSchema$EmbeddingPropertyConfig;->getQuantizationType()I

    .line 482
    .line 483
    .line 484
    move-result p0

    .line 485
    if-eqz p0, :cond_1f7

    .line 486
    .line 487
    if-ne p0, v3, :cond_1eb

    .line 488
    .line 489
    sget-object p0, Lcom/android/server/appsearch/icing/proto/EmbeddingIndexingConfig$QuantizationType$Code;->QUANTIZE_8_BIT:Lcom/android/server/appsearch/icing/proto/EmbeddingIndexingConfig$QuantizationType$Code;

    .line 490
    .line 491
    goto :goto_1f9

    .line 492
    :cond_1eb
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 493
    .line 494
    const-string v1, "Invalid quantizationType: "

    .line 495
    .line 496
    invoke-static {v1, p0}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticOutline0;->m(Ljava/lang/String;I)Ljava/lang/String;

    .line 497
    .line 498
    .line 499
    move-result-object p0

    .line 500
    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 501
    .line 502
    .line 503
    throw v0

    .line 504
    :cond_1f7
    sget-object p0, Lcom/android/server/appsearch/icing/proto/EmbeddingIndexingConfig$QuantizationType$Code;->NONE:Lcom/android/server/appsearch/icing/proto/EmbeddingIndexingConfig$QuantizationType$Code;

    .line 505
    .line 506
    :goto_1f9
    invoke-virtual {v1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 507
    .line 508
    .line 509
    iget-object v2, v1, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 510
    .line 511
    check-cast v2, Lcom/android/server/appsearch/icing/proto/EmbeddingIndexingConfig;

    .line 512
    .line 513
    invoke-static {v2, p0}, Lcom/android/server/appsearch/icing/proto/EmbeddingIndexingConfig;->-$$Nest$msetQuantizationType(Lcom/android/server/appsearch/icing/proto/EmbeddingIndexingConfig;Lcom/android/server/appsearch/icing/proto/EmbeddingIndexingConfig$QuantizationType$Code;)V

    .line 514
    .line 515
    .line 516
    invoke-virtual {v1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 517
    .line 518
    .line 519
    move-result-object p0

    .line 520
    check-cast p0, Lcom/android/server/appsearch/icing/proto/EmbeddingIndexingConfig;

    .line 521
    .line 522
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 523
    .line 524
    .line 525
    iget-object v1, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 526
    .line 527
    check-cast v1, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;

    .line 528
    .line 529
    invoke-static {v1, p0}, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->-$$Nest$msetEmbeddingIndexingConfig(Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;Lcom/android/server/appsearch/icing/proto/EmbeddingIndexingConfig;)V

    .line 530
    .line 531
    .line 532
    goto :goto_243

    .line 533
    :cond_214
    instance-of v1, p0, Landroid/app/appsearch/AppSearchSchema$DoublePropertyConfig;

    .line 534
    .line 535
    if-eqz v1, :cond_22c

    .line 536
    .line 537
    check-cast p0, Landroid/app/appsearch/AppSearchSchema$DoublePropertyConfig;

    .line 538
    .line 539
    invoke-virtual {p0}, Landroid/app/appsearch/AppSearchSchema$DoublePropertyConfig;->isScoringEnabled()Z

    .line 540
    .line 541
    .line 542
    move-result p0

    .line 543
    if-eqz p0, :cond_221

    .line 544
    .line 545
    move-object v4, v5

    .line 546
    :cond_221
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 547
    .line 548
    .line 549
    iget-object p0, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 550
    .line 551
    check-cast p0, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;

    .line 552
    .line 553
    invoke-static {p0, v4}, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->-$$Nest$msetScorableType(Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;Lcom/android/server/appsearch/icing/proto/PropertyConfigProto$ScorableType$Code;)V

    .line 554
    .line 555
    .line 556
    goto :goto_243

    .line 557
    :cond_22c
    instance-of v1, p0, Landroid/app/appsearch/AppSearchSchema$BooleanPropertyConfig;

    .line 558
    .line 559
    if-eqz v1, :cond_243

    .line 560
    .line 561
    check-cast p0, Landroid/app/appsearch/AppSearchSchema$BooleanPropertyConfig;

    .line 562
    .line 563
    invoke-virtual {p0}, Landroid/app/appsearch/AppSearchSchema$BooleanPropertyConfig;->isScoringEnabled()Z

    .line 564
    .line 565
    .line 566
    move-result p0

    .line 567
    if-eqz p0, :cond_239

    .line 568
    .line 569
    move-object v4, v5

    .line 570
    :cond_239
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 571
    .line 572
    .line 573
    iget-object p0, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 574
    .line 575
    check-cast p0, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;

    .line 576
    .line 577
    invoke-static {p0, v4}, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;->-$$Nest$msetScorableType(Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;Lcom/android/server/appsearch/icing/proto/PropertyConfigProto$ScorableType$Code;)V

    .line 578
    .line 579
    .line 580
    :cond_243
    :goto_243
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 581
    .line 582
    .line 583
    move-result-object p0

    .line 584
    check-cast p0, Lcom/android/server/appsearch/icing/proto/PropertyConfigProto;

    .line 585
    .line 586
    return-object p0

    .line 587
    :cond_24a
    new-instance p0, Ljava/lang/IllegalArgumentException;

    .line 588
    .line 589
    const-string v0, "Invalid cardinality: "

    .line 590
    .line 591
    invoke-static {v0, v1}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticOutline0;->m(Ljava/lang/String;I)Ljava/lang/String;

    .line 592
    .line 593
    .line 594
    move-result-object v0

    .line 595
    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 596
    .line 597
    .line 598
    throw p0

    .line 599
    :cond_256
    new-instance p0, Ljava/lang/IllegalArgumentException;

    .line 600
    .line 601
    const-string v0, "Invalid dataType: "

    .line 602
    .line 603
    invoke-static {v0, v1}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticOutline0;->m(Ljava/lang/String;I)Ljava/lang/String;

    .line 604
    .line 605
    .line 606
    move-result-object v0

    .line 607
    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 608
    .line 609
    .line 610
    throw p0
.end method
