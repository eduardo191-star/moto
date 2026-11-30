.class public final Lcom/android/server/appsearch/appsindexer/AppFunctionSchemaParser;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# instance fields
.field public mMaxAllowedDocumentType:I


# direct methods
.method public static getValidatedSchemas(Ljava/util/Map;Ljava/lang/String;Ljava/util/Set;)V
    .registers 5

    .line 1
    const-string v0, "AppFunctionStaticMetadata"

    .line 2
    .line 3
    invoke-static {p1, v0}, Lcom/android/server/appsearch/appsindexer/appsearchtypes/AppFunctionDocument;->getSchemaNameForPackage(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast p0, Landroid/util/ArrayMap;

    .line 8
    .line 9
    invoke-virtual {p0, v0}, Landroid/util/ArrayMap;->containsKey(Ljava/lang/Object;)Z

    .line 10
    .line 11
    .line 12
    move-result v0

    .line 13
    if-eqz v0, :cond_3d

    .line 14
    .line 15
    new-instance v0, Landroid/util/ArraySet;

    .line 16
    .line 17
    invoke-direct {v0, p2}, Landroid/util/ArraySet;-><init>(Ljava/util/Collection;)V

    .line 18
    .line 19
    .line 20
    invoke-virtual {p0}, Landroid/util/ArrayMap;->keySet()Ljava/util/Set;

    .line 21
    .line 22
    .line 23
    move-result-object p0

    .line 24
    invoke-virtual {v0, p0}, Landroid/util/ArraySet;->removeAll(Ljava/util/Collection;)Z

    .line 25
    .line 26
    .line 27
    invoke-virtual {v0}, Landroid/util/ArraySet;->isEmpty()Z

    .line 28
    .line 29
    .line 30
    move-result p0

    .line 31
    if-eqz p0, :cond_21

    .line 32
    .line 33
    return-void

    .line 34
    :cond_21
    new-instance p0, Lcom/android/server/appsearch/appsindexer/AppFunctionSchemaParser$InvalidAppFunctionSchemaException;

    .line 35
    .line 36
    new-instance p2, Ljava/lang/StringBuilder;

    .line 37
    .line 38
    const-string v1, "In package: "

    .line 39
    .line 40
    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 41
    .line 42
    .line 43
    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 44
    .line 45
    .line 46
    const-string p1, ", missing schema definitions for following nested schema types: "

    .line 47
    .line 48
    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 49
    .line 50
    .line 51
    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 52
    .line 53
    .line 54
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 55
    .line 56
    .line 57
    move-result-object p1

    .line 58
    invoke-direct {p0, p1}, Lcom/android/server/appsearch/appsindexer/AppFunctionSchemaParser$InvalidAppFunctionSchemaException;-><init>(Ljava/lang/String;)V

    .line 59
    .line 60
    .line 61
    throw p0

    .line 62
    :cond_3d
    new-instance p0, Lcom/android/server/appsearch/appsindexer/AppFunctionSchemaParser$InvalidAppFunctionSchemaException;

    .line 63
    .line 64
    const-string p2, "Missing schema definition for AppFunctionStaticMetadata in package: "

    .line 65
    .line 66
    invoke-virtual {p2, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 67
    .line 68
    .line 69
    move-result-object p1

    .line 70
    invoke-direct {p0, p1}, Lcom/android/server/appsearch/appsindexer/AppFunctionSchemaParser$InvalidAppFunctionSchemaException;-><init>(Ljava/lang/String;)V

    .line 71
    .line 72
    .line 73
    throw p0
.end method


# virtual methods
.method public final parseDocumentTypeAndCreateSchemas(Ljava/lang/String;Ljava/io/InputStream;Ljava/util/Set;)Ljava/util/Map;
    .registers 16

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/appsindexer/AppFunctionSchemaParser;->mMaxAllowedDocumentType:I

    .line 2
    .line 3
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    new-instance v0, Landroid/util/ArrayMap;

    .line 7
    .line 8
    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    .line 9
    .line 10
    .line 11
    invoke-static {}, Lorg/xmlpull/v1/XmlPullParserFactory;->newInstance()Lorg/xmlpull/v1/XmlPullParserFactory;

    .line 12
    .line 13
    .line 14
    move-result-object v1

    .line 15
    invoke-virtual {v1}, Lorg/xmlpull/v1/XmlPullParserFactory;->newPullParser()Lorg/xmlpull/v1/XmlPullParser;

    .line 16
    .line 17
    .line 18
    move-result-object v1

    .line 19
    const/4 v2, 0x0

    .line 20
    invoke-interface {v1, p2, v2}, Lorg/xmlpull/v1/XmlPullParser;->setInput(Ljava/io/InputStream;Ljava/lang/String;)V

    .line 21
    .line 22
    .line 23
    move-object p2, v2

    .line 24
    :goto_17
    invoke-interface {v1}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    .line 25
    .line 26
    .line 27
    move-result v3

    .line 28
    const/4 v4, 0x1

    .line 29
    if-eq v3, v4, :cond_1ea

    .line 30
    .line 31
    invoke-interface {v1}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    .line 32
    .line 33
    .line 34
    move-result v3

    .line 35
    const/4 v5, 0x3

    .line 36
    const-string v6, "xs:documentType"

    .line 37
    .line 38
    const/4 v7, 0x2

    .line 39
    if-eq v3, v7, :cond_46

    .line 40
    .line 41
    if-eq v3, v5, :cond_2c

    .line 42
    .line 43
    goto/16 :goto_1e5

    .line 44
    .line 45
    :cond_2c
    invoke-interface {v1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    .line 46
    .line 47
    .line 48
    move-result-object v3

    .line 49
    invoke-virtual {v6, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 50
    .line 51
    .line 52
    move-result v3

    .line 53
    if-eqz v3, :cond_1e5

    .line 54
    .line 55
    if-eqz p2, :cond_1e5

    .line 56
    .line 57
    invoke-virtual {p2}, Landroid/app/appsearch/AppSearchSchema$Builder;->build()Landroid/app/appsearch/AppSearchSchema;

    .line 58
    .line 59
    .line 60
    move-result-object p2

    .line 61
    invoke-virtual {p2}, Landroid/app/appsearch/AppSearchSchema;->getSchemaType()Ljava/lang/String;

    .line 62
    .line 63
    .line 64
    move-result-object v3

    .line 65
    invoke-virtual {v0, v3, p2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 66
    .line 67
    .line 68
    move-object p2, v2

    .line 69
    goto/16 :goto_1e5

    .line 70
    .line 71
    :cond_46
    invoke-interface {v1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    .line 72
    .line 73
    .line 74
    move-result-object v3

    .line 75
    invoke-virtual {v6, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 76
    .line 77
    .line 78
    move-result v3

    .line 79
    const-string v6, "name"

    .line 80
    .line 81
    if-eqz v3, :cond_93

    .line 82
    .line 83
    invoke-virtual {v0}, Landroid/util/ArrayMap;->size()I

    .line 84
    .line 85
    .line 86
    move-result v3

    .line 87
    if-ge v3, p0, :cond_87

    .line 88
    .line 89
    invoke-interface {v1, v2, v6}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 90
    .line 91
    .line 92
    move-result-object v3

    .line 93
    if-eqz v3, :cond_1e5

    .line 94
    .line 95
    new-instance p2, Landroid/app/appsearch/AppSearchSchema$Builder;

    .line 96
    .line 97
    invoke-static {p1, v3}, Lcom/android/server/appsearch/appsindexer/appsearchtypes/AppFunctionDocument;->getSchemaNameForPackage(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 98
    .line 99
    .line 100
    move-result-object v4

    .line 101
    invoke-direct {p2, v4}, Landroid/app/appsearch/AppSearchSchema$Builder;-><init>(Ljava/lang/String;)V

    .line 102
    .line 103
    .line 104
    const-string v4, "AppFunctionStaticMetadata"

    .line 105
    .line 106
    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 107
    .line 108
    .line 109
    move-result v3

    .line 110
    if-eqz v3, :cond_1e5

    .line 111
    .line 112
    sget-object v3, Lcom/android/server/appsearch/appsindexer/appsearchtypes/AppFunctionStaticMetadata;->SERVICE_PROPERTY_CONFIG:Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig;

    .line 113
    .line 114
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 115
    .line 116
    const/16 v5, 0x22

    .line 117
    .line 118
    if-lt v3, v5, :cond_7a

    .line 119
    .line 120
    invoke-virtual {p2, v4}, Landroid/app/appsearch/AppSearchSchema$Builder;->addParentType(Ljava/lang/String;)Landroid/app/appsearch/AppSearchSchema$Builder;

    .line 121
    .line 122
    .line 123
    :cond_7a
    invoke-static {}, Lcom/android/server/appsearch/appsindexer/AppFunctionsIndexerUtil;->isAppLevelAppFunctionsEnabled()Z

    .line 124
    .line 125
    .line 126
    move-result v3

    .line 127
    if-eqz v3, :cond_1e5

    .line 128
    .line 129
    sget-object v3, Lcom/android/server/appsearch/appsindexer/appsearchtypes/AppFunctionStaticMetadata;->SERVICE_PROPERTY_CONFIG:Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig;

    .line 130
    .line 131
    invoke-virtual {p2, v3}, Landroid/app/appsearch/AppSearchSchema$Builder;->addProperty(Landroid/app/appsearch/AppSearchSchema$PropertyConfig;)Landroid/app/appsearch/AppSearchSchema$Builder;

    .line 132
    .line 133
    .line 134
    goto/16 :goto_1e5

    .line 135
    .line 136
    :cond_87
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 137
    .line 138
    const-string p2, "Exceeded max allowed document types: "

    .line 139
    .line 140
    invoke-static {p2, p0}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticOutline0;->m(Ljava/lang/String;I)Ljava/lang/String;

    .line 141
    .line 142
    .line 143
    move-result-object p0

    .line 144
    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 145
    .line 146
    .line 147
    throw p1

    .line 148
    :cond_93
    const-string v3, "xs:element"

    .line 149
    .line 150
    invoke-interface {v1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    .line 151
    .line 152
    .line 153
    move-result-object v8

    .line 154
    invoke-virtual {v3, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 155
    .line 156
    .line 157
    move-result v3

    .line 158
    if-eqz v3, :cond_1e5

    .line 159
    .line 160
    if-eqz p2, :cond_1e5

    .line 161
    .line 162
    invoke-interface {v1, v2, v6}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 163
    .line 164
    .line 165
    move-result-object v3

    .line 166
    invoke-static {v3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 167
    .line 168
    .line 169
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    .line 170
    .line 171
    .line 172
    move-result v6

    .line 173
    if-nez v6, :cond_1dd

    .line 174
    .line 175
    const/4 v6, 0x0

    .line 176
    move v8, v6

    .line 177
    :goto_b0
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    .line 178
    .line 179
    .line 180
    move-result v9

    .line 181
    if-ge v8, v9, :cond_cf

    .line 182
    .line 183
    invoke-virtual {v3, v8}, Ljava/lang/String;->charAt(I)C

    .line 184
    .line 185
    .line 186
    move-result v9

    .line 187
    invoke-static {v9}, Ljava/lang/Character;->isLetterOrDigit(C)Z

    .line 188
    .line 189
    .line 190
    move-result v9

    .line 191
    if-eqz v9, :cond_c3

    .line 192
    .line 193
    add-int/lit8 v8, v8, 0x1

    .line 194
    .line 195
    goto :goto_b0

    .line 196
    :cond_c3
    new-instance p0, Lcom/android/server/appsearch/appsindexer/AppFunctionSchemaParser$InvalidAppFunctionSchemaException;

    .line 197
    .line 198
    const-string p1, "Property name must contain only alphanumeric characters: "

    .line 199
    .line 200
    invoke-virtual {p1, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 201
    .line 202
    .line 203
    move-result-object p1

    .line 204
    invoke-direct {p0, p1}, Lcom/android/server/appsearch/appsindexer/AppFunctionSchemaParser$InvalidAppFunctionSchemaException;-><init>(Ljava/lang/String;)V

    .line 205
    .line 206
    .line 207
    throw p0

    .line 208
    :cond_cf
    const-string v8, "type"

    .line 209
    .line 210
    invoke-interface {v1, v2, v8}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 211
    .line 212
    .line 213
    move-result-object v8

    .line 214
    if-nez v8, :cond_da

    .line 215
    .line 216
    move-object v3, v2

    .line 217
    goto/16 :goto_1d7

    .line 218
    .line 219
    :cond_da
    const-string v9, "cardinality"

    .line 220
    .line 221
    invoke-interface {v1, v2, v9}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 222
    .line 223
    .line 224
    move-result-object v9

    .line 225
    if-nez v9, :cond_e4

    .line 226
    .line 227
    move v9, v7

    .line 228
    goto :goto_e8

    .line 229
    :cond_e4
    invoke-static {v9}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 230
    .line 231
    .line 232
    move-result v9

    .line 233
    :goto_e8
    invoke-virtual {v8}, Ljava/lang/Object;->hashCode()I

    .line 234
    .line 235
    .line 236
    invoke-virtual {v8}, Ljava/lang/String;->hashCode()I

    .line 237
    .line 238
    .line 239
    move-result v10

    .line 240
    const/4 v11, -0x1

    .line 241
    sparse-switch v10, :sswitch_data_1ec

    .line 242
    .line 243
    .line 244
    :goto_f3
    move v5, v11

    .line 245
    goto :goto_11e

    .line 246
    :sswitch_f5
    const-string v7, "xs:string"

    .line 247
    .line 248
    invoke-virtual {v8, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 249
    .line 250
    .line 251
    move-result v7

    .line 252
    if-nez v7, :cond_11e

    .line 253
    .line 254
    goto :goto_f3

    .line 255
    :sswitch_fe
    const-string v5, "xs:int"

    .line 256
    .line 257
    invoke-virtual {v8, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 258
    .line 259
    .line 260
    move-result v5

    .line 261
    if-nez v5, :cond_107

    .line 262
    .line 263
    goto :goto_f3

    .line 264
    :cond_107
    move v5, v7

    .line 265
    goto :goto_11e

    .line 266
    :sswitch_109
    const-string v5, "xs:boolean"

    .line 267
    .line 268
    invoke-virtual {v8, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 269
    .line 270
    .line 271
    move-result v5

    .line 272
    if-nez v5, :cond_112

    .line 273
    .line 274
    goto :goto_f3

    .line 275
    :cond_112
    move v5, v4

    .line 276
    goto :goto_11e

    .line 277
    :sswitch_114
    const-string v5, "xs:long"

    .line 278
    .line 279
    invoke-virtual {v8, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 280
    .line 281
    .line 282
    move-result v5

    .line 283
    if-nez v5, :cond_11d

    .line 284
    .line 285
    goto :goto_f3

    .line 286
    :cond_11d
    move v5, v6

    .line 287
    :cond_11e
    :goto_11e
    const-string v7, "indexingType"

    .line 288
    .line 289
    packed-switch v5, :pswitch_data_1fe

    .line 290
    .line 291
    .line 292
    const-string v5, "appfn:"

    .line 293
    .line 294
    invoke-virtual {v8, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    .line 295
    .line 296
    .line 297
    move-result v5

    .line 298
    if-eqz v5, :cond_160

    .line 299
    .line 300
    const/16 v5, 0x3a

    .line 301
    .line 302
    invoke-virtual {v8, v5}, Ljava/lang/String;->indexOf(I)I

    .line 303
    .line 304
    .line 305
    move-result v5

    .line 306
    add-int/2addr v5, v4

    .line 307
    invoke-virtual {v8, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 308
    .line 309
    .line 310
    move-result-object v4

    .line 311
    invoke-static {p1, v4}, Lcom/android/server/appsearch/appsindexer/appsearchtypes/AppFunctionDocument;->getSchemaNameForPackage(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 312
    .line 313
    .line 314
    move-result-object v4

    .line 315
    move-object v5, p3

    .line 316
    check-cast v5, Landroid/util/ArraySet;

    .line 317
    .line 318
    invoke-virtual {v5, v4}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 319
    .line 320
    .line 321
    new-instance v5, Landroid/app/appsearch/AppSearchSchema$DocumentPropertyConfig$Builder;

    .line 322
    .line 323
    invoke-direct {v5, v3, v4}, Landroid/app/appsearch/AppSearchSchema$DocumentPropertyConfig$Builder;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 324
    .line 325
    .line 326
    invoke-virtual {v5, v9}, Landroid/app/appsearch/AppSearchSchema$DocumentPropertyConfig$Builder;->setCardinality(I)Landroid/app/appsearch/AppSearchSchema$DocumentPropertyConfig$Builder;

    .line 327
    .line 328
    .line 329
    move-result-object v3

    .line 330
    const-string v4, "shouldIndexNestedProperties"

    .line 331
    .line 332
    invoke-interface {v1, v2, v4}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 333
    .line 334
    .line 335
    move-result-object v4

    .line 336
    if-nez v4, :cond_152

    .line 337
    .line 338
    goto :goto_156

    .line 339
    :cond_152
    invoke-static {v4}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    .line 340
    .line 341
    .line 342
    move-result v6

    .line 343
    :goto_156
    invoke-virtual {v3, v6}, Landroid/app/appsearch/AppSearchSchema$DocumentPropertyConfig$Builder;->setShouldIndexNestedProperties(Z)Landroid/app/appsearch/AppSearchSchema$DocumentPropertyConfig$Builder;

    .line 344
    .line 345
    .line 346
    move-result-object v3

    .line 347
    invoke-virtual {v3}, Landroid/app/appsearch/AppSearchSchema$DocumentPropertyConfig$Builder;->build()Landroid/app/appsearch/AppSearchSchema$DocumentPropertyConfig;

    .line 348
    .line 349
    .line 350
    move-result-object v3

    .line 351
    goto/16 :goto_1d7

    .line 352
    .line 353
    :cond_160
    new-instance p0, Ljava/lang/IllegalArgumentException;

    .line 354
    .line 355
    const-string p1, "Unsupported type: "

    .line 356
    .line 357
    invoke-virtual {p1, v8}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 358
    .line 359
    .line 360
    move-result-object p1

    .line 361
    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 362
    .line 363
    .line 364
    throw p0

    .line 365
    :pswitch_16c
    new-instance v4, Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig$Builder;

    .line 366
    .line 367
    invoke-direct {v4, v3}, Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig$Builder;-><init>(Ljava/lang/String;)V

    .line 368
    .line 369
    .line 370
    invoke-virtual {v4, v9}, Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig$Builder;->setCardinality(I)Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig$Builder;

    .line 371
    .line 372
    .line 373
    move-result-object v3

    .line 374
    invoke-interface {v1, v2, v7}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 375
    .line 376
    .line 377
    move-result-object v4

    .line 378
    if-nez v4, :cond_17d

    .line 379
    .line 380
    move v4, v6

    .line 381
    goto :goto_181

    .line 382
    :cond_17d
    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 383
    .line 384
    .line 385
    move-result v4

    .line 386
    :goto_181
    invoke-virtual {v3, v4}, Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig$Builder;->setIndexingType(I)Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig$Builder;

    .line 387
    .line 388
    .line 389
    move-result-object v3

    .line 390
    const-string v4, "tokenizerType"

    .line 391
    .line 392
    invoke-interface {v1, v2, v4}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 393
    .line 394
    .line 395
    move-result-object v4

    .line 396
    if-nez v4, :cond_18f

    .line 397
    .line 398
    move v4, v6

    .line 399
    goto :goto_193

    .line 400
    :cond_18f
    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 401
    .line 402
    .line 403
    move-result v4

    .line 404
    :goto_193
    invoke-virtual {v3, v4}, Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig$Builder;->setTokenizerType(I)Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig$Builder;

    .line 405
    .line 406
    .line 407
    move-result-object v3

    .line 408
    const-string v4, "joinableValueType"

    .line 409
    .line 410
    invoke-interface {v1, v2, v4}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 411
    .line 412
    .line 413
    move-result-object v4

    .line 414
    if-nez v4, :cond_1a0

    .line 415
    .line 416
    goto :goto_1a4

    .line 417
    :cond_1a0
    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 418
    .line 419
    .line 420
    move-result v6

    .line 421
    :goto_1a4
    invoke-virtual {v3, v6}, Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig$Builder;->setJoinableValueType(I)Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig$Builder;

    .line 422
    .line 423
    .line 424
    move-result-object v3

    .line 425
    invoke-virtual {v3}, Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig$Builder;->build()Landroid/app/appsearch/AppSearchSchema$StringPropertyConfig;

    .line 426
    .line 427
    .line 428
    move-result-object v3

    .line 429
    goto :goto_1d7

    .line 430
    :pswitch_1ad
    new-instance v4, Landroid/app/appsearch/AppSearchSchema$BooleanPropertyConfig$Builder;

    .line 431
    .line 432
    invoke-direct {v4, v3}, Landroid/app/appsearch/AppSearchSchema$BooleanPropertyConfig$Builder;-><init>(Ljava/lang/String;)V

    .line 433
    .line 434
    .line 435
    invoke-virtual {v4, v9}, Landroid/app/appsearch/AppSearchSchema$BooleanPropertyConfig$Builder;->setCardinality(I)Landroid/app/appsearch/AppSearchSchema$BooleanPropertyConfig$Builder;

    .line 436
    .line 437
    .line 438
    move-result-object v3

    .line 439
    invoke-virtual {v3}, Landroid/app/appsearch/AppSearchSchema$BooleanPropertyConfig$Builder;->build()Landroid/app/appsearch/AppSearchSchema$BooleanPropertyConfig;

    .line 440
    .line 441
    .line 442
    move-result-object v3

    .line 443
    goto :goto_1d7

    .line 444
    :pswitch_1bb
    new-instance v4, Landroid/app/appsearch/AppSearchSchema$LongPropertyConfig$Builder;

    .line 445
    .line 446
    invoke-direct {v4, v3}, Landroid/app/appsearch/AppSearchSchema$LongPropertyConfig$Builder;-><init>(Ljava/lang/String;)V

    .line 447
    .line 448
    .line 449
    invoke-virtual {v4, v9}, Landroid/app/appsearch/AppSearchSchema$LongPropertyConfig$Builder;->setCardinality(I)Landroid/app/appsearch/AppSearchSchema$LongPropertyConfig$Builder;

    .line 450
    .line 451
    .line 452
    move-result-object v3

    .line 453
    invoke-interface {v1, v2, v7}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 454
    .line 455
    .line 456
    move-result-object v4

    .line 457
    if-nez v4, :cond_1cb

    .line 458
    .line 459
    goto :goto_1cf

    .line 460
    :cond_1cb
    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 461
    .line 462
    .line 463
    move-result v6

    .line 464
    :goto_1cf
    invoke-virtual {v3, v6}, Landroid/app/appsearch/AppSearchSchema$LongPropertyConfig$Builder;->setIndexingType(I)Landroid/app/appsearch/AppSearchSchema$LongPropertyConfig$Builder;

    .line 465
    .line 466
    .line 467
    move-result-object v3

    .line 468
    invoke-virtual {v3}, Landroid/app/appsearch/AppSearchSchema$LongPropertyConfig$Builder;->build()Landroid/app/appsearch/AppSearchSchema$LongPropertyConfig;

    .line 469
    .line 470
    .line 471
    move-result-object v3

    .line 472
    :goto_1d7
    if-eqz v3, :cond_1e5

    .line 473
    .line 474
    invoke-virtual {p2, v3}, Landroid/app/appsearch/AppSearchSchema$Builder;->addProperty(Landroid/app/appsearch/AppSearchSchema$PropertyConfig;)Landroid/app/appsearch/AppSearchSchema$Builder;

    .line 475
    .line 476
    .line 477
    goto :goto_1e5

    .line 478
    :cond_1dd
    new-instance p0, Lcom/android/server/appsearch/appsindexer/AppFunctionSchemaParser$InvalidAppFunctionSchemaException;

    .line 479
    .line 480
    const-string p1, "Property name in the schema cannot be null or empty."

    .line 481
    .line 482
    invoke-direct {p0, p1}, Lcom/android/server/appsearch/appsindexer/AppFunctionSchemaParser$InvalidAppFunctionSchemaException;-><init>(Ljava/lang/String;)V

    .line 483
    .line 484
    .line 485
    throw p0

    .line 486
    :cond_1e5
    :goto_1e5
    invoke-interface {v1}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    .line 487
    .line 488
    .line 489
    goto/16 :goto_17

    .line 490
    .line 491
    :cond_1ea
    return-object v0

    .line 492
    nop

    .line 493
    :sswitch_data_1ec
    .sparse-switch
        -0x6c72d065 -> :sswitch_114
        -0x55f58557 -> :sswitch_109
        -0x2cc9f110 -> :sswitch_fe
        -0xec60290 -> :sswitch_f5
    .end sparse-switch

    .line 494
    .line 495
    .line 496
    .line 497
    .line 498
    .line 499
    .line 500
    .line 501
    .line 502
    .line 503
    .line 504
    .line 505
    .line 506
    .line 507
    .line 508
    .line 509
    .line 510
    .line 511
    :pswitch_data_1fe
    .packed-switch 0x0
        :pswitch_1bb
        :pswitch_1ad
        :pswitch_1bb
        :pswitch_16c
    .end packed-switch
.end method
