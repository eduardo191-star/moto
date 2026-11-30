.class public final Lcom/android/server/appsearch/appsindexer/AppFunctionDocumentParserImpl;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# instance fields
.field public mIndexerPackageName:Ljava/lang/String;

.field public mMaxAppFunctions:I


# direct methods
.method public static addPrimitiveProperty(Landroid/app/appsearch/GenericDocument$Builder;Landroid/app/appsearch/AppSearchSchema$PropertyConfig;Ljava/util/List;)V
    .registers 8

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 5
    .line 6
    .line 7
    invoke-virtual {p1}, Landroid/app/appsearch/AppSearchSchema$PropertyConfig;->getDataType()I

    .line 8
    .line 9
    .line 10
    move-result v0

    .line 11
    const/4 v1, 0x1

    .line 12
    const/4 v2, 0x0

    .line 13
    if-eq v0, v1, :cond_5b

    .line 14
    .line 15
    const/4 v1, 0x2

    .line 16
    if-eq v0, v1, :cond_38

    .line 17
    .line 18
    const/4 v1, 0x4

    .line 19
    if-eq v0, v1, :cond_15

    .line 20
    .line 21
    return-void

    .line 22
    :cond_15
    invoke-interface {p2}, Ljava/util/List;->size()I

    .line 23
    .line 24
    .line 25
    move-result v0

    .line 26
    new-array v0, v0, [Z

    .line 27
    .line 28
    :goto_1b
    invoke-interface {p2}, Ljava/util/List;->size()I

    .line 29
    .line 30
    .line 31
    move-result v1

    .line 32
    if-ge v2, v1, :cond_30

    .line 33
    .line 34
    invoke-interface {p2, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 35
    .line 36
    .line 37
    move-result-object v1

    .line 38
    check-cast v1, Ljava/lang/String;

    .line 39
    .line 40
    invoke-static {v1}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    .line 41
    .line 42
    .line 43
    move-result v1

    .line 44
    aput-boolean v1, v0, v2

    .line 45
    .line 46
    add-int/lit8 v2, v2, 0x1

    .line 47
    .line 48
    goto :goto_1b

    .line 49
    :cond_30
    invoke-virtual {p1}, Landroid/app/appsearch/AppSearchSchema$PropertyConfig;->getName()Ljava/lang/String;

    .line 50
    .line 51
    .line 52
    move-result-object p1

    .line 53
    invoke-virtual {p0, p1, v0}, Landroid/app/appsearch/GenericDocument$Builder;->setPropertyBoolean(Ljava/lang/String;[Z)Landroid/app/appsearch/GenericDocument$Builder;

    .line 54
    .line 55
    .line 56
    return-void

    .line 57
    :cond_38
    invoke-interface {p2}, Ljava/util/List;->size()I

    .line 58
    .line 59
    .line 60
    move-result v0

    .line 61
    new-array v0, v0, [J

    .line 62
    .line 63
    :goto_3e
    invoke-interface {p2}, Ljava/util/List;->size()I

    .line 64
    .line 65
    .line 66
    move-result v1

    .line 67
    if-ge v2, v1, :cond_53

    .line 68
    .line 69
    invoke-interface {p2, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 70
    .line 71
    .line 72
    move-result-object v1

    .line 73
    check-cast v1, Ljava/lang/String;

    .line 74
    .line 75
    invoke-static {v1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    .line 76
    .line 77
    .line 78
    move-result-wide v3

    .line 79
    aput-wide v3, v0, v2

    .line 80
    .line 81
    add-int/lit8 v2, v2, 0x1

    .line 82
    .line 83
    goto :goto_3e

    .line 84
    :cond_53
    invoke-virtual {p1}, Landroid/app/appsearch/AppSearchSchema$PropertyConfig;->getName()Ljava/lang/String;

    .line 85
    .line 86
    .line 87
    move-result-object p1

    .line 88
    invoke-virtual {p0, p1, v0}, Landroid/app/appsearch/GenericDocument$Builder;->setPropertyLong(Ljava/lang/String;[J)Landroid/app/appsearch/GenericDocument$Builder;

    .line 89
    .line 90
    .line 91
    return-void

    .line 92
    :cond_5b
    invoke-virtual {p1}, Landroid/app/appsearch/AppSearchSchema$PropertyConfig;->getName()Ljava/lang/String;

    .line 93
    .line 94
    .line 95
    move-result-object p1

    .line 96
    new-array v0, v2, [Ljava/lang/String;

    .line 97
    .line 98
    invoke-interface {p2, v0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 99
    .line 100
    .line 101
    move-result-object p2

    .line 102
    check-cast p2, [Ljava/lang/String;

    .line 103
    .line 104
    invoke-virtual {p0, p1, p2}, Landroid/app/appsearch/GenericDocument$Builder;->setPropertyString(Ljava/lang/String;[Ljava/lang/String;)Landroid/app/appsearch/GenericDocument$Builder;

    .line 105
    .line 106
    .line 107
    return-void
.end method

.method public static buildGenericDocumentFromXmlElement(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Landroid/app/appsearch/GenericDocument$Builder;)V
    .registers 22

    .line 1
    move-object/from16 v0, p1

    .line 2
    .line 3
    move-object/from16 v1, p2

    .line 4
    .line 5
    move-object/from16 v2, p3

    .line 6
    .line 7
    move-object/from16 v3, p4

    .line 8
    .line 9
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 10
    .line 11
    .line 12
    new-instance v4, Landroid/util/ArrayMap;

    .line 13
    .line 14
    invoke-direct {v4}, Landroid/util/ArrayMap;-><init>()V

    .line 15
    .line 16
    .line 17
    new-instance v5, Landroid/util/ArrayMap;

    .line 18
    .line 19
    invoke-direct {v5}, Landroid/util/ArrayMap;-><init>()V

    .line 20
    .line 21
    .line 22
    invoke-interface/range {p0 .. p0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    .line 23
    .line 24
    .line 25
    move-result-object v6

    .line 26
    invoke-interface/range {p0 .. p0}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    .line 27
    .line 28
    .line 29
    const/4 v7, 0x0

    .line 30
    move v8, v7

    .line 31
    :goto_1e
    invoke-interface/range {p0 .. p0}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    .line 32
    .line 33
    .line 34
    move-result v9

    .line 35
    const/4 v10, 0x1

    .line 36
    if-eq v9, v10, :cond_1c6

    .line 37
    .line 38
    invoke-interface/range {p0 .. p0}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    .line 39
    .line 40
    .line 41
    move-result v9

    .line 42
    const/4 v11, 0x2

    .line 43
    if-eq v9, v11, :cond_b6

    .line 44
    .line 45
    const/4 v10, 0x3

    .line 46
    if-eq v9, v10, :cond_33

    .line 47
    .line 48
    :cond_2f
    move-object/from16 v11, p0

    .line 49
    .line 50
    goto/16 :goto_19b

    .line 51
    .line 52
    :cond_33
    invoke-interface/range {p0 .. p0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    .line 53
    .line 54
    .line 55
    move-result-object v9

    .line 56
    invoke-virtual {v6, v9}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 57
    .line 58
    .line 59
    move-result v9

    .line 60
    if-eqz v9, :cond_2f

    .line 61
    .line 62
    invoke-virtual {v4}, Landroid/util/ArrayMap;->entrySet()Ljava/util/Set;

    .line 63
    .line 64
    .line 65
    move-result-object v0

    .line 66
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 67
    .line 68
    .line 69
    move-result-object v0

    .line 70
    :goto_45
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 71
    .line 72
    .line 73
    move-result v4

    .line 74
    if-eqz v4, :cond_68

    .line 75
    .line 76
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 77
    .line 78
    .line 79
    move-result-object v4

    .line 80
    check-cast v4, Ljava/util/Map$Entry;

    .line 81
    .line 82
    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 83
    .line 84
    .line 85
    move-result-object v6

    .line 86
    move-object v9, v2

    .line 87
    check-cast v9, Landroid/util/ArrayMap;

    .line 88
    .line 89
    invoke-virtual {v9, v6}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 90
    .line 91
    .line 92
    move-result-object v6

    .line 93
    check-cast v6, Landroid/app/appsearch/AppSearchSchema$PropertyConfig;

    .line 94
    .line 95
    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 96
    .line 97
    .line 98
    move-result-object v4

    .line 99
    check-cast v4, Ljava/util/List;

    .line 100
    .line 101
    invoke-static {v3, v6, v4}, Lcom/android/server/appsearch/appsindexer/AppFunctionDocumentParserImpl;->addPrimitiveProperty(Landroid/app/appsearch/GenericDocument$Builder;Landroid/app/appsearch/AppSearchSchema$PropertyConfig;Ljava/util/List;)V

    .line 102
    .line 103
    .line 104
    goto :goto_45

    .line 105
    :cond_68
    invoke-virtual {v5}, Landroid/util/ArrayMap;->entrySet()Ljava/util/Set;

    .line 106
    .line 107
    .line 108
    move-result-object v0

    .line 109
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 110
    .line 111
    .line 112
    move-result-object v0

    .line 113
    :goto_70
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 114
    .line 115
    .line 116
    move-result v4

    .line 117
    if-eqz v4, :cond_9f

    .line 118
    .line 119
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 120
    .line 121
    .line 122
    move-result-object v4

    .line 123
    check-cast v4, Ljava/util/Map$Entry;

    .line 124
    .line 125
    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 126
    .line 127
    .line 128
    move-result-object v5

    .line 129
    move-object v6, v2

    .line 130
    check-cast v6, Landroid/util/ArrayMap;

    .line 131
    .line 132
    invoke-virtual {v6, v5}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 133
    .line 134
    .line 135
    move-result-object v5

    .line 136
    check-cast v5, Landroid/app/appsearch/AppSearchSchema$PropertyConfig;

    .line 137
    .line 138
    invoke-virtual {v5}, Landroid/app/appsearch/AppSearchSchema$PropertyConfig;->getName()Ljava/lang/String;

    .line 139
    .line 140
    .line 141
    move-result-object v5

    .line 142
    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 143
    .line 144
    .line 145
    move-result-object v4

    .line 146
    check-cast v4, Ljava/util/List;

    .line 147
    .line 148
    new-array v6, v7, [Landroid/app/appsearch/GenericDocument;

    .line 149
    .line 150
    invoke-interface {v4, v6}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 151
    .line 152
    .line 153
    move-result-object v4

    .line 154
    check-cast v4, [Landroid/app/appsearch/GenericDocument;

    .line 155
    .line 156
    invoke-virtual {v3, v5, v4}, Landroid/app/appsearch/GenericDocument$Builder;->setPropertyDocument(Ljava/lang/String;[Landroid/app/appsearch/GenericDocument;)Landroid/app/appsearch/GenericDocument$Builder;

    .line 157
    .line 158
    .line 159
    goto :goto_70

    .line 160
    :cond_9f
    if-eqz v8, :cond_a2

    .line 161
    .line 162
    return-void

    .line 163
    :cond_a2
    new-instance v0, Lorg/xmlpull/v1/XmlPullParserException;

    .line 164
    .line 165
    new-instance v2, Ljava/lang/StringBuilder;

    .line 166
    .line 167
    const-string v3, "No id found for document of type: "

    .line 168
    .line 169
    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 170
    .line 171
    .line 172
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 173
    .line 174
    .line 175
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 176
    .line 177
    .line 178
    move-result-object v1

    .line 179
    invoke-direct {v0, v1}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;)V

    .line 180
    .line 181
    .line 182
    throw v0

    .line 183
    :cond_b6
    invoke-interface/range {p0 .. p0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    .line 184
    .line 185
    .line 186
    move-result-object v9

    .line 187
    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    .line 188
    .line 189
    .line 190
    move-result v11

    .line 191
    const-string v12, ""

    .line 192
    .line 193
    if-eqz v11, :cond_c4

    .line 194
    .line 195
    move-object v9, v12

    .line 196
    goto :goto_103

    .line 197
    :cond_c4
    const-string v11, "_"

    .line 198
    .line 199
    invoke-virtual {v9, v11}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    .line 200
    .line 201
    .line 202
    move-result v13

    .line 203
    if-nez v13, :cond_cd

    .line 204
    .line 205
    goto :goto_103

    .line 206
    :cond_cd
    new-instance v13, Ljava/lang/StringBuilder;

    .line 207
    .line 208
    invoke-virtual {v9}, Ljava/lang/String;->length()I

    .line 209
    .line 210
    .line 211
    move-result v14

    .line 212
    invoke-direct {v13, v14}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 213
    .line 214
    .line 215
    move v14, v7

    .line 216
    move v15, v14

    .line 217
    :goto_d8
    invoke-virtual {v9}, Ljava/lang/String;->length()I

    .line 218
    .line 219
    .line 220
    move-result v7

    .line 221
    if-ge v14, v7, :cond_ff

    .line 222
    .line 223
    invoke-virtual {v9, v14}, Ljava/lang/String;->charAt(I)C

    .line 224
    .line 225
    .line 226
    move-result v7

    .line 227
    invoke-virtual {v9, v11, v14}, Ljava/lang/String;->startsWith(Ljava/lang/String;I)Z

    .line 228
    .line 229
    .line 230
    move-result v16

    .line 231
    if-eqz v16, :cond_ea

    .line 232
    .line 233
    move v15, v10

    .line 234
    goto :goto_fc

    .line 235
    :cond_ea
    if-eqz v15, :cond_f5

    .line 236
    .line 237
    invoke-static {v7}, Ljava/lang/Character;->toUpperCase(C)C

    .line 238
    .line 239
    .line 240
    move-result v7

    .line 241
    invoke-virtual {v13, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 242
    .line 243
    .line 244
    const/4 v15, 0x0

    .line 245
    goto :goto_fc

    .line 246
    :cond_f5
    invoke-static {v7}, Ljava/lang/Character;->toLowerCase(C)C

    .line 247
    .line 248
    .line 249
    move-result v7

    .line 250
    invoke-virtual {v13, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 251
    .line 252
    .line 253
    :goto_fc
    add-int/lit8 v14, v14, 0x1

    .line 254
    .line 255
    goto :goto_d8

    .line 256
    :cond_ff
    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 257
    .line 258
    .line 259
    move-result-object v9

    .line 260
    :goto_103
    new-instance v7, Ljava/lang/StringBuilder;

    .line 261
    .line 262
    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    .line 263
    .line 264
    .line 265
    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 266
    .line 267
    .line 268
    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 269
    .line 270
    .line 271
    const-string v11, "#"

    .line 272
    .line 273
    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 274
    .line 275
    .line 276
    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 277
    .line 278
    .line 279
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 280
    .line 281
    .line 282
    move-result-object v7

    .line 283
    move-object v9, v2

    .line 284
    check-cast v9, Landroid/util/ArrayMap;

    .line 285
    .line 286
    invoke-virtual {v9, v7}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 287
    .line 288
    .line 289
    move-result-object v9

    .line 290
    check-cast v9, Landroid/app/appsearch/AppSearchSchema$PropertyConfig;

    .line 291
    .line 292
    instance-of v11, v9, Landroid/app/appsearch/AppSearchSchema$DocumentPropertyConfig;

    .line 293
    .line 294
    if-eqz v11, :cond_14d

    .line 295
    .line 296
    check-cast v9, Landroid/app/appsearch/AppSearchSchema$DocumentPropertyConfig;

    .line 297
    .line 298
    invoke-virtual {v9}, Landroid/app/appsearch/AppSearchSchema$DocumentPropertyConfig;->getSchemaType()Ljava/lang/String;

    .line 299
    .line 300
    .line 301
    move-result-object v9

    .line 302
    new-instance v10, Landroid/app/appsearch/GenericDocument$Builder;

    .line 303
    .line 304
    const-string v11, "app_functions"

    .line 305
    .line 306
    invoke-direct {v10, v11, v12, v9}, Landroid/app/appsearch/GenericDocument$Builder;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 307
    .line 308
    .line 309
    move-object/from16 v11, p0

    .line 310
    .line 311
    invoke-static {v11, v0, v9, v2, v10}, Lcom/android/server/appsearch/appsindexer/AppFunctionDocumentParserImpl;->buildGenericDocumentFromXmlElement(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Landroid/app/appsearch/GenericDocument$Builder;)V

    .line 312
    .line 313
    .line 314
    new-instance v9, Lcom/android/server/appsearch/appsindexer/AppFunctionDocumentParserImpl$$ExternalSyntheticLambda0;

    .line 315
    .line 316
    const/4 v12, 0x0

    .line 317
    invoke-direct {v9, v12}, Lcom/android/server/appsearch/appsindexer/AppFunctionDocumentParserImpl$$ExternalSyntheticLambda0;-><init>(I)V

    .line 318
    .line 319
    .line 320
    invoke-interface {v5, v7, v9}, Ljava/util/Map;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    .line 321
    .line 322
    .line 323
    move-result-object v7

    .line 324
    check-cast v7, Ljava/util/List;

    .line 325
    .line 326
    invoke-virtual {v10}, Landroid/app/appsearch/GenericDocument$Builder;->build()Landroid/app/appsearch/GenericDocument;

    .line 327
    .line 328
    .line 329
    move-result-object v9

    .line 330
    invoke-interface {v7, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 331
    .line 332
    .line 333
    goto :goto_19b

    .line 334
    :cond_14d
    move-object/from16 v11, p0

    .line 335
    .line 336
    if-eqz v9, :cond_169

    .line 337
    .line 338
    new-instance v9, Lcom/android/server/appsearch/appsindexer/AppFunctionDocumentParserImpl$$ExternalSyntheticLambda0;

    .line 339
    .line 340
    const/4 v10, 0x1

    .line 341
    invoke-direct {v9, v10}, Lcom/android/server/appsearch/appsindexer/AppFunctionDocumentParserImpl$$ExternalSyntheticLambda0;-><init>(I)V

    .line 342
    .line 343
    .line 344
    invoke-interface {v4, v7, v9}, Ljava/util/Map;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    .line 345
    .line 346
    .line 347
    move-result-object v7

    .line 348
    check-cast v7, Ljava/util/List;

    .line 349
    .line 350
    invoke-interface {v11}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    .line 351
    .line 352
    .line 353
    move-result-object v9

    .line 354
    invoke-virtual {v9}, Ljava/lang/String;->trim()Ljava/lang/String;

    .line 355
    .line 356
    .line 357
    move-result-object v9

    .line 358
    invoke-interface {v7, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 359
    .line 360
    .line 361
    goto :goto_19b

    .line 362
    :cond_169
    invoke-interface {v11}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    .line 363
    .line 364
    .line 365
    move-result-object v7

    .line 366
    const-string v9, "id"

    .line 367
    .line 368
    invoke-virtual {v7, v9}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 369
    .line 370
    .line 371
    move-result v7

    .line 372
    if-eqz v7, :cond_1a1

    .line 373
    .line 374
    invoke-interface {v11}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    .line 375
    .line 376
    .line 377
    move-result-object v7

    .line 378
    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    .line 379
    .line 380
    .line 381
    move-result-object v7

    .line 382
    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    .line 383
    .line 384
    .line 385
    move-result v9

    .line 386
    if-nez v9, :cond_19b

    .line 387
    .line 388
    new-instance v8, Ljava/lang/StringBuilder;

    .line 389
    .line 390
    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    .line 391
    .line 392
    .line 393
    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 394
    .line 395
    .line 396
    const-string v9, "/"

    .line 397
    .line 398
    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 399
    .line 400
    .line 401
    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 402
    .line 403
    .line 404
    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 405
    .line 406
    .line 407
    move-result-object v7

    .line 408
    invoke-virtual {v3, v7}, Landroid/app/appsearch/GenericDocument$Builder;->setId(Ljava/lang/String;)Landroid/app/appsearch/GenericDocument$Builder;

    .line 409
    .line 410
    .line 411
    move v8, v10

    .line 412
    :cond_19b
    :goto_19b
    invoke-interface {v11}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    .line 413
    .line 414
    .line 415
    const/4 v7, 0x0

    .line 416
    goto/16 :goto_1e

    .line 417
    .line 418
    :cond_1a1
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 419
    .line 420
    invoke-interface {v11}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    .line 421
    .line 422
    .line 423
    move-result-object v2

    .line 424
    new-instance v3, Ljava/lang/StringBuilder;

    .line 425
    .line 426
    const-string v4, "Found a start tag not defined by schema "

    .line 427
    .line 428
    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 429
    .line 430
    .line 431
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 432
    .line 433
    .line 434
    const-string v1, ": "

    .line 435
    .line 436
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 437
    .line 438
    .line 439
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 440
    .line 441
    .line 442
    const-string v1, ". Check the corresponding schema file specified by android.app.appfunctions.schema."

    .line 443
    .line 444
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 445
    .line 446
    .line 447
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 448
    .line 449
    .line 450
    move-result-object v1

    .line 451
    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 452
    .line 453
    .line 454
    throw v0

    .line 455
    :cond_1c6
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 456
    .line 457
    const-string v1, "Code should never reach here."

    .line 458
    .line 459
    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 460
    .line 461
    .line 462
    throw v0
.end method


# virtual methods
.method public final parseAppFunctionsIntoMap(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;
    .registers 21

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p2

    .line 4
    .line 5
    new-instance v2, Landroid/util/ArrayMap;

    .line 6
    .line 7
    invoke-direct {v2}, Landroid/util/ArrayMap;-><init>()V

    .line 8
    .line 9
    .line 10
    invoke-interface/range {p1 .. p1}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    .line 11
    .line 12
    .line 13
    move-result v3

    .line 14
    :goto_d
    const/4 v4, 0x1

    .line 15
    if-eq v3, v4, :cond_1b3

    .line 16
    .line 17
    invoke-interface/range {p1 .. p1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    .line 18
    .line 19
    .line 20
    move-result-object v5

    .line 21
    const/4 v6, 0x2

    .line 22
    if-ne v3, v6, :cond_1ad

    .line 23
    .line 24
    const-string v3, "appfunction"

    .line 25
    .line 26
    invoke-virtual {v3, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 27
    .line 28
    .line 29
    move-result v5

    .line 30
    if-eqz v5, :cond_1ad

    .line 31
    .line 32
    invoke-interface/range {p1 .. p1}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    .line 33
    .line 34
    .line 35
    move-result v5

    .line 36
    const/4 v7, 0x0

    .line 37
    move-object v8, v7

    .line 38
    move-object v9, v8

    .line 39
    move-object v10, v9

    .line 40
    move-object v11, v10

    .line 41
    move-object v12, v11

    .line 42
    move-object v13, v12

    .line 43
    :goto_2a
    const/4 v14, 0x3

    .line 44
    const/4 v15, 0x0

    .line 45
    if-ne v5, v14, :cond_d2

    .line 46
    .line 47
    invoke-interface/range {p1 .. p1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    .line 48
    .line 49
    .line 50
    move-result-object v14

    .line 51
    invoke-virtual {v3, v14}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 52
    .line 53
    .line 54
    move-result v14

    .line 55
    if-nez v14, :cond_3a

    .line 56
    .line 57
    goto/16 :goto_d2

    .line 58
    .line 59
    :cond_3a
    if-eqz v7, :cond_ca

    .line 60
    .line 61
    new-instance v3, Lcom/android/server/appsearch/appsindexer/appsearchtypes/AppFunctionStaticMetadata$Builder;

    .line 62
    .line 63
    iget-object v5, v0, Lcom/android/server/appsearch/appsindexer/AppFunctionDocumentParserImpl;->mIndexerPackageName:Ljava/lang/String;

    .line 64
    .line 65
    invoke-direct {v3, v1, v7, v5}, Lcom/android/server/appsearch/appsindexer/appsearchtypes/AppFunctionStaticMetadata$Builder;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 66
    .line 67
    .line 68
    if-eqz v8, :cond_4e

    .line 69
    .line 70
    const-string v5, "schemaName"

    .line 71
    .line 72
    filled-new-array {v8}, [Ljava/lang/String;

    .line 73
    .line 74
    .line 75
    move-result-object v6

    .line 76
    invoke-virtual {v3, v5, v6}, Landroid/app/appsearch/GenericDocument$Builder;->setPropertyString(Ljava/lang/String;[Ljava/lang/String;)Landroid/app/appsearch/GenericDocument$Builder;

    .line 77
    .line 78
    .line 79
    :cond_4e
    if-eqz v9, :cond_5d

    .line 80
    .line 81
    invoke-virtual {v9}, Ljava/lang/Long;->longValue()J

    .line 82
    .line 83
    .line 84
    move-result-wide v5

    .line 85
    new-array v7, v4, [J

    .line 86
    .line 87
    aput-wide v5, v7, v15

    .line 88
    .line 89
    const-string v5, "schemaVersion"

    .line 90
    .line 91
    invoke-virtual {v3, v5, v7}, Landroid/app/appsearch/GenericDocument$Builder;->setPropertyLong(Ljava/lang/String;[J)Landroid/app/appsearch/GenericDocument$Builder;

    .line 92
    .line 93
    .line 94
    :cond_5d
    if-eqz v10, :cond_68

    .line 95
    .line 96
    const-string v5, "schemaCategory"

    .line 97
    .line 98
    filled-new-array {v10}, [Ljava/lang/String;

    .line 99
    .line 100
    .line 101
    move-result-object v6

    .line 102
    invoke-virtual {v3, v5, v6}, Landroid/app/appsearch/GenericDocument$Builder;->setPropertyString(Ljava/lang/String;[Ljava/lang/String;)Landroid/app/appsearch/GenericDocument$Builder;

    .line 103
    .line 104
    .line 105
    :cond_68
    if-eqz v11, :cond_77

    .line 106
    .line 107
    invoke-virtual {v11}, Ljava/lang/Boolean;->booleanValue()Z

    .line 108
    .line 109
    .line 110
    move-result v5

    .line 111
    new-array v6, v4, [Z

    .line 112
    .line 113
    aput-boolean v5, v6, v15

    .line 114
    .line 115
    const-string v5, "enabledByDefault"

    .line 116
    .line 117
    invoke-virtual {v3, v5, v6}, Landroid/app/appsearch/GenericDocument$Builder;->setPropertyBoolean(Ljava/lang/String;[Z)Landroid/app/appsearch/GenericDocument$Builder;

    .line 118
    .line 119
    .line 120
    :cond_77
    if-eqz v12, :cond_86

    .line 121
    .line 122
    invoke-virtual {v12}, Ljava/lang/Boolean;->booleanValue()Z

    .line 123
    .line 124
    .line 125
    move-result v5

    .line 126
    new-array v6, v4, [Z

    .line 127
    .line 128
    aput-boolean v5, v6, v15

    .line 129
    .line 130
    const-string v5, "restrictCallersWithExecuteAppFunctions"

    .line 131
    .line 132
    invoke-virtual {v3, v5, v6}, Landroid/app/appsearch/GenericDocument$Builder;->setPropertyBoolean(Ljava/lang/String;[Z)Landroid/app/appsearch/GenericDocument$Builder;

    .line 133
    .line 134
    .line 135
    :cond_86
    if-eqz v13, :cond_96

    .line 136
    .line 137
    invoke-virtual {v13}, Ljava/lang/Integer;->intValue()I

    .line 138
    .line 139
    .line 140
    move-result v5

    .line 141
    int-to-long v5, v5

    .line 142
    new-array v4, v4, [J

    .line 143
    .line 144
    aput-wide v5, v4, v15

    .line 145
    .line 146
    const-string v5, "displayNameStringRes"

    .line 147
    .line 148
    invoke-virtual {v3, v5, v4}, Landroid/app/appsearch/GenericDocument$Builder;->setPropertyLong(Ljava/lang/String;[J)Landroid/app/appsearch/GenericDocument$Builder;

    .line 149
    .line 150
    .line 151
    :cond_96
    invoke-static {}, Lcom/android/server/appsearch/appsindexer/AppFunctionsIndexerUtil;->isAppLevelAppFunctionsEnabled()Z

    .line 152
    .line 153
    .line 154
    move-result v4

    .line 155
    if-eqz v4, :cond_ab

    .line 156
    .line 157
    invoke-virtual/range {p3 .. p3}, Ljava/lang/String;->isEmpty()Z

    .line 158
    .line 159
    .line 160
    move-result v4

    .line 161
    if-nez v4, :cond_ab

    .line 162
    .line 163
    const-string v4, "serviceName"

    .line 164
    .line 165
    filled-new-array/range {p3 .. p3}, [Ljava/lang/String;

    .line 166
    .line 167
    .line 168
    move-result-object v5

    .line 169
    invoke-virtual {v3, v4, v5}, Landroid/app/appsearch/GenericDocument$Builder;->setPropertyString(Ljava/lang/String;[Ljava/lang/String;)Landroid/app/appsearch/GenericDocument$Builder;

    .line 170
    .line 171
    .line 172
    :cond_ab
    invoke-virtual {v3}, Lcom/android/server/appsearch/appsindexer/appsearchtypes/AppFunctionStaticMetadata$Builder;->build()Lcom/android/server/appsearch/appsindexer/appsearchtypes/AppFunctionStaticMetadata;

    .line 173
    .line 174
    .line 175
    move-result-object v3

    .line 176
    invoke-virtual {v3}, Landroid/app/appsearch/GenericDocument;->getId()Ljava/lang/String;

    .line 177
    .line 178
    .line 179
    move-result-object v4

    .line 180
    invoke-virtual {v2, v4, v3}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 181
    .line 182
    .line 183
    invoke-virtual {v2}, Landroid/util/ArrayMap;->size()I

    .line 184
    .line 185
    .line 186
    move-result v3

    .line 187
    iget v4, v0, Lcom/android/server/appsearch/appsindexer/AppFunctionDocumentParserImpl;->mMaxAppFunctions:I

    .line 188
    .line 189
    if-lt v3, v4, :cond_1ad

    .line 190
    .line 191
    const-string v0, "Exceeding the max number of app functions: "

    .line 192
    .line 193
    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 194
    .line 195
    .line 196
    move-result-object v0

    .line 197
    const-string v1, "AppSearchMetadataParser"

    .line 198
    .line 199
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 200
    .line 201
    .line 202
    return-object v2

    .line 203
    :cond_ca
    new-instance v0, Lorg/xmlpull/v1/XmlPullParserException;

    .line 204
    .line 205
    const-string v1, "parseAppFunction: Missing functionId in the xml."

    .line 206
    .line 207
    invoke-direct {v0, v1}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;)V

    .line 208
    .line 209
    .line 210
    throw v0

    .line 211
    :cond_d2
    :goto_d2
    if-ne v5, v6, :cond_1a7

    .line 212
    .line 213
    invoke-interface/range {p1 .. p1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    .line 214
    .line 215
    .line 216
    move-result-object v5

    .line 217
    invoke-virtual {v3, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 218
    .line 219
    .line 220
    move-result v5

    .line 221
    if-nez v5, :cond_1a7

    .line 222
    .line 223
    invoke-interface/range {p1 .. p1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    .line 224
    .line 225
    .line 226
    move-result-object v5

    .line 227
    invoke-virtual {v5}, Ljava/lang/Object;->hashCode()I

    .line 228
    .line 229
    .line 230
    invoke-virtual {v5}, Ljava/lang/String;->hashCode()I

    .line 231
    .line 232
    .line 233
    move-result v14

    .line 234
    const/16 v16, -0x1

    .line 235
    .line 236
    sparse-switch v14, :sswitch_data_1b4

    .line 237
    .line 238
    .line 239
    :goto_ee
    move/from16 v14, v16

    .line 240
    .line 241
    goto :goto_13d

    .line 242
    :sswitch_f1
    const-string v14, "schema_version"

    .line 243
    .line 244
    invoke-virtual {v5, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 245
    .line 246
    .line 247
    move-result v5

    .line 248
    if-nez v5, :cond_fa

    .line 249
    .line 250
    goto :goto_ee

    .line 251
    :cond_fa
    const/4 v14, 0x6

    .line 252
    goto :goto_13d

    .line 253
    :sswitch_fc
    const-string v14, "enabled_by_default"

    .line 254
    .line 255
    invoke-virtual {v5, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 256
    .line 257
    .line 258
    move-result v5

    .line 259
    if-nez v5, :cond_105

    .line 260
    .line 261
    goto :goto_ee

    .line 262
    :cond_105
    const/4 v14, 0x5

    .line 263
    goto :goto_13d

    .line 264
    :sswitch_107
    const-string v14, "restrict_callers_with_execute_app_functions"

    .line 265
    .line 266
    invoke-virtual {v5, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 267
    .line 268
    .line 269
    move-result v5

    .line 270
    if-nez v5, :cond_110

    .line 271
    .line 272
    goto :goto_ee

    .line 273
    :cond_110
    const/4 v14, 0x4

    .line 274
    goto :goto_13d

    .line 275
    :sswitch_112
    const-string v14, "display_name_string_res"

    .line 276
    .line 277
    invoke-virtual {v5, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 278
    .line 279
    .line 280
    move-result v5

    .line 281
    if-nez v5, :cond_11b

    .line 282
    .line 283
    goto :goto_ee

    .line 284
    :cond_11b
    const/4 v14, 0x3

    .line 285
    goto :goto_13d

    .line 286
    :sswitch_11d
    const-string v14, "schema_name"

    .line 287
    .line 288
    invoke-virtual {v5, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 289
    .line 290
    .line 291
    move-result v5

    .line 292
    if-nez v5, :cond_126

    .line 293
    .line 294
    goto :goto_ee

    .line 295
    :cond_126
    move v14, v6

    .line 296
    goto :goto_13d

    .line 297
    :sswitch_128
    const-string v14, "schema_category"

    .line 298
    .line 299
    invoke-virtual {v5, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 300
    .line 301
    .line 302
    move-result v5

    .line 303
    if-nez v5, :cond_131

    .line 304
    .line 305
    goto :goto_ee

    .line 306
    :cond_131
    move v14, v4

    .line 307
    goto :goto_13d

    .line 308
    :sswitch_133
    const-string v14, "function_id"

    .line 309
    .line 310
    invoke-virtual {v5, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 311
    .line 312
    .line 313
    move-result v5

    .line 314
    if-nez v5, :cond_13c

    .line 315
    .line 316
    goto :goto_ee

    .line 317
    :cond_13c
    move v14, v15

    .line 318
    :goto_13d
    packed-switch v14, :pswitch_data_1d2

    .line 319
    .line 320
    .line 321
    goto/16 :goto_1a7

    .line 322
    .line 323
    :pswitch_142
    invoke-interface/range {p1 .. p1}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    .line 324
    .line 325
    .line 326
    move-result-object v5

    .line 327
    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    .line 328
    .line 329
    .line 330
    move-result-object v5

    .line 331
    invoke-static {v5}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    .line 332
    .line 333
    .line 334
    move-result-wide v14

    .line 335
    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 336
    .line 337
    .line 338
    move-result-object v5

    .line 339
    move-object v9, v5

    .line 340
    goto :goto_1a7

    .line 341
    :pswitch_154
    invoke-interface/range {p1 .. p1}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    .line 342
    .line 343
    .line 344
    move-result-object v5

    .line 345
    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    .line 346
    .line 347
    .line 348
    move-result-object v5

    .line 349
    invoke-static {v5}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    .line 350
    .line 351
    .line 352
    move-result v5

    .line 353
    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 354
    .line 355
    .line 356
    move-result-object v5

    .line 357
    move-object v11, v5

    .line 358
    goto :goto_1a7

    .line 359
    :pswitch_166
    invoke-interface/range {p1 .. p1}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    .line 360
    .line 361
    .line 362
    move-result-object v5

    .line 363
    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    .line 364
    .line 365
    .line 366
    move-result-object v5

    .line 367
    invoke-static {v5}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    .line 368
    .line 369
    .line 370
    move-result v5

    .line 371
    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 372
    .line 373
    .line 374
    move-result-object v5

    .line 375
    move-object v12, v5

    .line 376
    goto :goto_1a7

    .line 377
    :pswitch_178
    invoke-interface/range {p1 .. p1}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    .line 378
    .line 379
    .line 380
    move-result-object v5

    .line 381
    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    .line 382
    .line 383
    .line 384
    move-result-object v5

    .line 385
    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 386
    .line 387
    .line 388
    move-result v5

    .line 389
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 390
    .line 391
    .line 392
    move-result-object v5

    .line 393
    move-object v13, v5

    .line 394
    goto :goto_1a7

    .line 395
    :pswitch_18a
    invoke-interface/range {p1 .. p1}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    .line 396
    .line 397
    .line 398
    move-result-object v5

    .line 399
    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    .line 400
    .line 401
    .line 402
    move-result-object v5

    .line 403
    move-object v8, v5

    .line 404
    goto :goto_1a7

    .line 405
    :pswitch_194
    invoke-interface/range {p1 .. p1}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    .line 406
    .line 407
    .line 408
    move-result-object v5

    .line 409
    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    .line 410
    .line 411
    .line 412
    move-result-object v5

    .line 413
    move-object v10, v5

    .line 414
    goto :goto_1a7

    .line 415
    :pswitch_19e
    invoke-interface/range {p1 .. p1}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    .line 416
    .line 417
    .line 418
    move-result-object v5

    .line 419
    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    .line 420
    .line 421
    .line 422
    move-result-object v5

    .line 423
    move-object v7, v5

    .line 424
    :cond_1a7
    :goto_1a7
    invoke-interface/range {p1 .. p1}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    .line 425
    .line 426
    .line 427
    move-result v5

    .line 428
    goto/16 :goto_2a

    .line 429
    .line 430
    :cond_1ad
    invoke-interface/range {p1 .. p1}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    .line 431
    .line 432
    .line 433
    move-result v3

    .line 434
    goto/16 :goto_d

    .line 435
    .line 436
    :cond_1b3
    return-object v2

    .line 437
    :sswitch_data_1b4
    .sparse-switch
        -0x7404b11e -> :sswitch_133
        -0x5dbd8224 -> :sswitch_128
        -0x3c3da597 -> :sswitch_11d
        -0x185e17d7 -> :sswitch_112
        0x1d35adb4 -> :sswitch_107
        0x3b6e2a17 -> :sswitch_fc
        0x646ac83a -> :sswitch_f1
    .end sparse-switch

    .line 438
    .line 439
    .line 440
    .line 441
    .line 442
    .line 443
    .line 444
    .line 445
    .line 446
    .line 447
    .line 448
    .line 449
    .line 450
    .line 451
    .line 452
    .line 453
    .line 454
    .line 455
    .line 456
    .line 457
    .line 458
    .line 459
    .line 460
    .line 461
    .line 462
    .line 463
    .line 464
    .line 465
    .line 466
    .line 467
    :pswitch_data_1d2
    .packed-switch 0x0
        :pswitch_19e
        :pswitch_194
        :pswitch_18a
        :pswitch_178
        :pswitch_166
        :pswitch_154
        :pswitch_142
    .end packed-switch
.end method

.method public final parseAppFunctionsIntoMapForGivenSchemas(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Lorg/xmlpull/v1/XmlPullParser;)Ljava/util/Map;
    .registers 15

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 5
    .line 6
    .line 7
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 8
    .line 9
    .line 10
    new-instance v0, Landroid/util/ArrayMap;

    .line 11
    .line 12
    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    .line 13
    .line 14
    .line 15
    new-instance v1, Landroid/util/ArrayMap;

    .line 16
    .line 17
    invoke-direct {v1}, Landroid/util/ArrayMap;-><init>()V

    .line 18
    .line 19
    .line 20
    invoke-interface {p3}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    .line 21
    .line 22
    .line 23
    move-result-object v2

    .line 24
    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 25
    .line 26
    .line 27
    move-result-object v2

    .line 28
    :cond_1b
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 29
    .line 30
    .line 31
    move-result v3

    .line 32
    if-eqz v3, :cond_68

    .line 33
    .line 34
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 35
    .line 36
    .line 37
    move-result-object v3

    .line 38
    check-cast v3, Ljava/util/Map$Entry;

    .line 39
    .line 40
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 41
    .line 42
    .line 43
    move-result-object v4

    .line 44
    check-cast v4, Ljava/lang/String;

    .line 45
    .line 46
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 47
    .line 48
    .line 49
    move-result-object v3

    .line 50
    check-cast v3, Landroid/app/appsearch/AppSearchSchema;

    .line 51
    .line 52
    invoke-virtual {v3}, Landroid/app/appsearch/AppSearchSchema;->getProperties()Ljava/util/List;

    .line 53
    .line 54
    .line 55
    move-result-object v3

    .line 56
    const/4 v5, 0x0

    .line 57
    :goto_38
    invoke-interface {v3}, Ljava/util/List;->size()I

    .line 58
    .line 59
    .line 60
    move-result v6

    .line 61
    if-ge v5, v6, :cond_1b

    .line 62
    .line 63
    invoke-interface {v3, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 64
    .line 65
    .line 66
    move-result-object v6

    .line 67
    check-cast v6, Landroid/app/appsearch/AppSearchSchema$PropertyConfig;

    .line 68
    .line 69
    invoke-virtual {v6}, Landroid/app/appsearch/AppSearchSchema$PropertyConfig;->getName()Ljava/lang/String;

    .line 70
    .line 71
    .line 72
    move-result-object v7

    .line 73
    new-instance v8, Ljava/lang/StringBuilder;

    .line 74
    .line 75
    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    .line 76
    .line 77
    .line 78
    invoke-static {v4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 79
    .line 80
    .line 81
    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 82
    .line 83
    .line 84
    const-string v9, "#"

    .line 85
    .line 86
    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 87
    .line 88
    .line 89
    invoke-static {v7}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 90
    .line 91
    .line 92
    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 93
    .line 94
    .line 95
    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 96
    .line 97
    .line 98
    move-result-object v7

    .line 99
    invoke-virtual {v1, v7, v6}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 100
    .line 101
    .line 102
    add-int/lit8 v5, v5, 0x1

    .line 103
    .line 104
    goto :goto_38

    .line 105
    :cond_68
    invoke-interface {p4}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    .line 106
    .line 107
    .line 108
    move-result v2

    .line 109
    :goto_6c
    const/4 v3, 0x1

    .line 110
    if-eq v2, v3, :cond_e1

    .line 111
    .line 112
    invoke-interface {p4}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    .line 113
    .line 114
    .line 115
    move-result-object v3

    .line 116
    const-string v4, "appfunction"

    .line 117
    .line 118
    invoke-virtual {v4, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 119
    .line 120
    .line 121
    move-result v4

    .line 122
    const-string v5, "AppFunctionStaticMetadata"

    .line 123
    .line 124
    if-eqz v4, :cond_7e

    .line 125
    .line 126
    move-object v3, v5

    .line 127
    :cond_7e
    invoke-static {p1, v3}, Lcom/android/server/appsearch/appsindexer/appsearchtypes/AppFunctionDocument;->getSchemaNameForPackage(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 128
    .line 129
    .line 130
    move-result-object v4

    .line 131
    const/4 v6, 0x2

    .line 132
    if-ne v2, v6, :cond_dc

    .line 133
    .line 134
    invoke-interface {p3, v4}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    .line 135
    .line 136
    .line 137
    move-result v2

    .line 138
    if-eqz v2, :cond_dc

    .line 139
    .line 140
    iget-object v2, p0, Lcom/android/server/appsearch/appsindexer/AppFunctionDocumentParserImpl;->mIndexerPackageName:Ljava/lang/String;

    .line 141
    .line 142
    invoke-static {}, Lcom/android/server/appsearch/appsindexer/AppFunctionsIndexerUtil;->isAppLevelAppFunctionsEnabled()Z

    .line 143
    .line 144
    .line 145
    move-result v6

    .line 146
    const-string v7, ""

    .line 147
    .line 148
    if-eqz v6, :cond_b0

    .line 149
    .line 150
    invoke-virtual {v3, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 151
    .line 152
    .line 153
    move-result v5

    .line 154
    if-eqz v5, :cond_b0

    .line 155
    .line 156
    new-instance v3, Lcom/android/server/appsearch/appsindexer/appsearchtypes/AppFunctionStaticMetadata$Builder;

    .line 157
    .line 158
    invoke-direct {v3, p1, v7, v2}, Lcom/android/server/appsearch/appsindexer/appsearchtypes/AppFunctionStaticMetadata$Builder;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 159
    .line 160
    .line 161
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    .line 162
    .line 163
    .line 164
    move-result v2

    .line 165
    if-nez v2, :cond_b6

    .line 166
    .line 167
    const-string v2, "serviceName"

    .line 168
    .line 169
    filled-new-array {p2}, [Ljava/lang/String;

    .line 170
    .line 171
    .line 172
    move-result-object v5

    .line 173
    invoke-virtual {v3, v2, v5}, Landroid/app/appsearch/GenericDocument$Builder;->setPropertyString(Ljava/lang/String;[Ljava/lang/String;)Landroid/app/appsearch/GenericDocument$Builder;

    .line 174
    .line 175
    .line 176
    goto :goto_b6

    .line 177
    :cond_b0
    new-instance v5, Lcom/android/server/appsearch/appsindexer/appsearchtypes/AppFunctionDocument$Builder;

    .line 178
    .line 179
    invoke-direct {v5, p1, v7, v2, v3}, Lcom/android/server/appsearch/appsindexer/appsearchtypes/AppFunctionDocument$Builder;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 180
    .line 181
    .line 182
    move-object v3, v5

    .line 183
    :cond_b6
    :goto_b6
    invoke-static {p4, p1, v4, v1, v3}, Lcom/android/server/appsearch/appsindexer/AppFunctionDocumentParserImpl;->buildGenericDocumentFromXmlElement(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Landroid/app/appsearch/GenericDocument$Builder;)V

    .line 184
    .line 185
    .line 186
    invoke-virtual {v3}, Lcom/android/server/appsearch/appsindexer/appsearchtypes/AppFunctionDocument$Builder;->build()Lcom/android/server/appsearch/appsindexer/appsearchtypes/AppFunctionDocument;

    .line 187
    .line 188
    .line 189
    move-result-object v2

    .line 190
    invoke-virtual {v2}, Landroid/app/appsearch/GenericDocument;->getId()Ljava/lang/String;

    .line 191
    .line 192
    .line 193
    move-result-object v3

    .line 194
    invoke-virtual {v0, v3, v2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 195
    .line 196
    .line 197
    invoke-virtual {v0}, Landroid/util/ArrayMap;->size()I

    .line 198
    .line 199
    .line 200
    move-result v2

    .line 201
    iget v3, p0, Lcom/android/server/appsearch/appsindexer/AppFunctionDocumentParserImpl;->mMaxAppFunctions:I

    .line 202
    .line 203
    if-lt v2, v3, :cond_dc

    .line 204
    .line 205
    sget-boolean p0, Landroid/app/appsearch/util/LogUtil;->DEBUG:Z

    .line 206
    .line 207
    if-eqz p0, :cond_e1

    .line 208
    .line 209
    const-string p0, "Exceeding the max number of app functions: "

    .line 210
    .line 211
    invoke-virtual {p0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 212
    .line 213
    .line 214
    move-result-object p0

    .line 215
    const-string p1, "AppSearchMetadataParser"

    .line 216
    .line 217
    invoke-static {p1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 218
    .line 219
    .line 220
    return-object v0

    .line 221
    :cond_dc
    invoke-interface {p4}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    .line 222
    .line 223
    .line 224
    move-result v2

    .line 225
    goto :goto_6c

    .line 226
    :cond_e1
    return-object v0
.end method

.method public final parseIntoMapForGivenSchemas(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Lorg/xmlpull/v1/XmlPullParser;)Ljava/util/Map;
    .registers 5

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 5
    .line 6
    .line 7
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 8
    .line 9
    .line 10
    :try_start_9
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/android/server/appsearch/appsindexer/AppFunctionDocumentParserImpl;->parseAppFunctionsIntoMapForGivenSchemas(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Lorg/xmlpull/v1/XmlPullParser;)Ljava/util/Map;

    .line 11
    .line 12
    .line 13
    move-result-object p0
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_d} :catch_e

    .line 14
    return-object p0

    .line 15
    :catch_e
    move-exception p0

    .line 16
    new-instance p2, Ljava/lang/StringBuilder;

    .line 17
    .line 18
    const-string p3, "Failed to parse XML from package \'"

    .line 19
    .line 20
    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 21
    .line 22
    .line 23
    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 24
    .line 25
    .line 26
    const-string p1, "\'"

    .line 27
    .line 28
    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 29
    .line 30
    .line 31
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 32
    .line 33
    .line 34
    move-result-object p1

    .line 35
    const-string p2, "AppSearchMetadataParser"

    .line 36
    .line 37
    invoke-static {p2, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 38
    .line 39
    .line 40
    sget-object p0, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    .line 41
    .line 42
    return-object p0
.end method
