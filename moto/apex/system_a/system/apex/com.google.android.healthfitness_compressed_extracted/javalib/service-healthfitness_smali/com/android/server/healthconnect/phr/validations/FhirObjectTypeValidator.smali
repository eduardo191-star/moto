.class public final Lcom/android/server/healthconnect/phr/validations/FhirObjectTypeValidator;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# instance fields
.field public mFhirSpec:Lcom/android/server/healthconnect/phr/validations/FhirSpecProvider;


# direct methods
.method public static fieldIsPresent(Lorg/json/JSONObject;Ljava/lang/String;Z)Z
    .registers 4

    .line 1
    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-eqz p2, :cond_21

    .line 6
    .line 7
    if-nez v0, :cond_1f

    .line 8
    .line 9
    new-instance p2, Ljava/lang/StringBuilder;

    .line 10
    .line 11
    const-string v0, "_"

    .line 12
    .line 13
    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 14
    .line 15
    .line 16
    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 17
    .line 18
    .line 19
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 20
    .line 21
    .line 22
    move-result-object p1

    .line 23
    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    .line 24
    .line 25
    .line 26
    move-result p0

    .line 27
    if-eqz p0, :cond_1d

    .line 28
    .line 29
    goto :goto_1f

    .line 30
    :cond_1d
    const/4 p0, 0x0

    .line 31
    return p0

    .line 32
    :cond_1f
    :goto_1f
    const/4 p0, 0x1

    .line 33
    return p0

    .line 34
    :cond_21
    return v0
.end method

.method public static joinFieldPathAndFieldName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 1
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-eqz v0, :cond_7

    .line 6
    .line 7
    return-object p1

    .line 8
    :cond_7
    const-string v0, "."

    .line 9
    .line 10
    invoke-static {p0, p1}, Ljava/util/List;->of(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;

    .line 11
    .line 12
    .line 13
    move-result-object p0

    .line 14
    invoke-static {v0, p0}, Ljava/lang/String;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    .line 15
    .line 16
    .line 17
    move-result-object p0

    .line 18
    return-object p0
.end method


# virtual methods
.method public final validateTopLevelFieldsAndGetNestedObjects(Lorg/json/JSONObject;Lcom/android/server/healthconnect/proto/FhirComplexTypeConfig;Ljava/lang/String;I)Ljava/util/List;
    .registers 23

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    move-object/from16 v2, p3

    .line 6
    .line 7
    invoke-virtual/range {p2 .. p2}, Lcom/android/server/healthconnect/proto/FhirComplexTypeConfig;->getAllowedFieldNamesToConfigMap()Ljava/util/Map;

    .line 8
    .line 9
    .line 10
    move-result-object v3

    .line 11
    invoke-virtual/range {p2 .. p2}, Lcom/android/server/healthconnect/proto/FhirComplexTypeConfig;->getRequiredFieldsList()Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;

    .line 12
    .line 13
    .line 14
    move-result-object v4

    .line 15
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 16
    .line 17
    .line 18
    move-result-object v4

    .line 19
    :goto_12
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    .line 20
    .line 21
    .line 22
    move-result v5

    .line 23
    const/4 v6, 0x0

    .line 24
    if-eqz v5, :cond_4e

    .line 25
    .line 26
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 27
    .line 28
    .line 29
    move-result-object v5

    .line 30
    check-cast v5, Ljava/lang/String;

    .line 31
    .line 32
    invoke-interface {v3, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 33
    .line 34
    .line 35
    move-result-object v7

    .line 36
    check-cast v7, Lcom/android/server/healthconnect/proto/FhirFieldConfig;

    .line 37
    .line 38
    if-eqz v7, :cond_44

    .line 39
    .line 40
    iget-object v8, v0, Lcom/android/server/healthconnect/phr/validations/FhirObjectTypeValidator;->mFhirSpec:Lcom/android/server/healthconnect/phr/validations/FhirSpecProvider;

    .line 41
    .line 42
    invoke-virtual {v7}, Lcom/android/server/healthconnect/proto/FhirFieldConfig;->getR4Type()Lcom/android/server/healthconnect/proto/R4FhirType;

    .line 43
    .line 44
    .line 45
    move-result-object v7

    .line 46
    iget-object v8, v8, Lcom/android/server/healthconnect/phr/validations/FhirSpecProvider;->mPrimitiveTypes:Ljava/util/Set;

    .line 47
    .line 48
    invoke-interface {v8, v7}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 49
    .line 50
    .line 51
    move-result v7

    .line 52
    invoke-static {v1, v5, v7}, Lcom/android/server/healthconnect/phr/validations/FhirObjectTypeValidator;->fieldIsPresent(Lorg/json/JSONObject;Ljava/lang/String;Z)Z

    .line 53
    .line 54
    .line 55
    move-result v7

    .line 56
    if-eqz v7, :cond_3a

    .line 57
    .line 58
    goto :goto_12

    .line 59
    :cond_3a
    const-string v0, "Missing required field "

    .line 60
    .line 61
    invoke-static {v2, v5}, Lcom/android/server/healthconnect/phr/validations/FhirObjectTypeValidator;->joinFieldPathAndFieldName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 62
    .line 63
    .line 64
    move-result-object v1

    .line 65
    invoke-static {v1, v0}, Lcom/android/server/healthconnect/phr/validations/FhirSpecProvider$$ExternalSyntheticBUOutline0;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 66
    .line 67
    .line 68
    return-object v6

    .line 69
    :cond_44
    const-string v0, "Could not find field config for required field "

    .line 70
    .line 71
    invoke-static {v0, v5}, Lcom/android/server/healthconnect/device/DeviceDataProviderManager$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 72
    .line 73
    .line 74
    move-result-object v0

    .line 75
    invoke-static {v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    .line 76
    .line 77
    .line 78
    return-object v6

    .line 79
    :cond_4e
    invoke-virtual/range {p2 .. p2}, Lcom/android/server/healthconnect/proto/FhirComplexTypeConfig;->getMultiTypeFieldsList()Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;

    .line 80
    .line 81
    .line 82
    move-result-object v4

    .line 83
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 84
    .line 85
    .line 86
    move-result-object v4

    .line 87
    :goto_56
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    .line 88
    .line 89
    .line 90
    move-result v5

    .line 91
    const/4 v8, 0x1

    .line 92
    if-eqz v5, :cond_d5

    .line 93
    .line 94
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 95
    .line 96
    .line 97
    move-result-object v5

    .line 98
    check-cast v5, Lcom/android/server/healthconnect/proto/MultiTypeFieldConfig;

    .line 99
    .line 100
    invoke-virtual {v5}, Lcom/android/server/healthconnect/proto/MultiTypeFieldConfig;->getTypedFieldNamesList()Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;

    .line 101
    .line 102
    .line 103
    move-result-object v9

    .line 104
    invoke-interface {v9}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 105
    .line 106
    .line 107
    move-result-object v9

    .line 108
    const/4 v7, 0x0

    .line 109
    :cond_6c
    :goto_6c
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    .line 110
    .line 111
    .line 112
    move-result v10

    .line 113
    if-eqz v10, :cond_ad

    .line 114
    .line 115
    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 116
    .line 117
    .line 118
    move-result-object v10

    .line 119
    check-cast v10, Ljava/lang/String;

    .line 120
    .line 121
    invoke-interface {v3, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 122
    .line 123
    .line 124
    move-result-object v11

    .line 125
    check-cast v11, Lcom/android/server/healthconnect/proto/FhirFieldConfig;

    .line 126
    .line 127
    if-eqz v11, :cond_95

    .line 128
    .line 129
    iget-object v12, v0, Lcom/android/server/healthconnect/phr/validations/FhirObjectTypeValidator;->mFhirSpec:Lcom/android/server/healthconnect/phr/validations/FhirSpecProvider;

    .line 130
    .line 131
    invoke-virtual {v11}, Lcom/android/server/healthconnect/proto/FhirFieldConfig;->getR4Type()Lcom/android/server/healthconnect/proto/R4FhirType;

    .line 132
    .line 133
    .line 134
    move-result-object v11

    .line 135
    iget-object v12, v12, Lcom/android/server/healthconnect/phr/validations/FhirSpecProvider;->mPrimitiveTypes:Ljava/util/Set;

    .line 136
    .line 137
    invoke-interface {v12, v11}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 138
    .line 139
    .line 140
    move-result v11

    .line 141
    invoke-static {v1, v10, v11}, Lcom/android/server/healthconnect/phr/validations/FhirObjectTypeValidator;->fieldIsPresent(Lorg/json/JSONObject;Ljava/lang/String;Z)Z

    .line 142
    .line 143
    .line 144
    move-result v10

    .line 145
    if-eqz v10, :cond_6c

    .line 146
    .line 147
    add-int/lit8 v7, v7, 0x1

    .line 148
    .line 149
    goto :goto_6c

    .line 150
    :cond_95
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 151
    .line 152
    const-string v1, "Could not find field config for field "

    .line 153
    .line 154
    invoke-static {v2, v10}, Lcom/android/server/healthconnect/phr/validations/FhirObjectTypeValidator;->joinFieldPathAndFieldName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 155
    .line 156
    .line 157
    move-result-object v2

    .line 158
    new-instance v3, Ljava/lang/StringBuilder;

    .line 159
    .line 160
    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 161
    .line 162
    .line 163
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 164
    .line 165
    .line 166
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 167
    .line 168
    .line 169
    move-result-object v1

    .line 170
    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 171
    .line 172
    .line 173
    throw v0

    .line 174
    :cond_ad
    invoke-virtual {v5}, Lcom/android/server/healthconnect/proto/MultiTypeFieldConfig;->getIsRequired()Z

    .line 175
    .line 176
    .line 177
    move-result v9

    .line 178
    if-eqz v9, :cond_c4

    .line 179
    .line 180
    if-eqz v7, :cond_b6

    .line 181
    .line 182
    goto :goto_c4

    .line 183
    :cond_b6
    const-string v0, "Missing required field "

    .line 184
    .line 185
    invoke-virtual {v5}, Lcom/android/server/healthconnect/proto/MultiTypeFieldConfig;->getName()Ljava/lang/String;

    .line 186
    .line 187
    .line 188
    move-result-object v1

    .line 189
    invoke-static {v2, v1}, Lcom/android/server/healthconnect/phr/validations/FhirObjectTypeValidator;->joinFieldPathAndFieldName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 190
    .line 191
    .line 192
    move-result-object v1

    .line 193
    invoke-static {v1, v0}, Lcom/android/server/healthconnect/phr/validations/FhirSpecProvider$$ExternalSyntheticBUOutline0;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 194
    .line 195
    .line 196
    return-object v6

    .line 197
    :cond_c4
    :goto_c4
    if-gt v7, v8, :cond_c7

    .line 198
    .line 199
    goto :goto_56

    .line 200
    :cond_c7
    const-string v0, "Only one type should be set for field "

    .line 201
    .line 202
    invoke-virtual {v5}, Lcom/android/server/healthconnect/proto/MultiTypeFieldConfig;->getName()Ljava/lang/String;

    .line 203
    .line 204
    .line 205
    move-result-object v1

    .line 206
    invoke-static {v2, v1}, Lcom/android/server/healthconnect/phr/validations/FhirObjectTypeValidator;->joinFieldPathAndFieldName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 207
    .line 208
    .line 209
    move-result-object v1

    .line 210
    invoke-static {v1, v0}, Lcom/android/server/healthconnect/phr/validations/FhirSpecProvider$$ExternalSyntheticBUOutline0;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 211
    .line 212
    .line 213
    return-object v6

    .line 214
    :cond_d5
    new-instance v4, Ljava/util/ArrayList;

    .line 215
    .line 216
    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 217
    .line 218
    .line 219
    invoke-virtual {v1}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    .line 220
    .line 221
    .line 222
    move-result-object v5

    .line 223
    :goto_de
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    .line 224
    .line 225
    .line 226
    move-result v9

    .line 227
    if-eqz v9, :cond_383

    .line 228
    .line 229
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 230
    .line 231
    .line 232
    move-result-object v9

    .line 233
    check-cast v9, Ljava/lang/String;

    .line 234
    .line 235
    invoke-static {v2, v9}, Lcom/android/server/healthconnect/phr/validations/FhirObjectTypeValidator;->joinFieldPathAndFieldName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 236
    .line 237
    .line 238
    move-result-object v10

    .line 239
    const-string v11, "_"

    .line 240
    .line 241
    invoke-virtual {v9, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 242
    .line 243
    .line 244
    move-result v11

    .line 245
    if-eqz v11, :cond_fb

    .line 246
    .line 247
    invoke-virtual {v9, v8}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 248
    .line 249
    .line 250
    move-result-object v12

    .line 251
    goto :goto_fc

    .line 252
    :cond_fb
    move-object v12, v9

    .line 253
    :goto_fc
    invoke-interface {v3, v12}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 254
    .line 255
    .line 256
    move-result-object v12

    .line 257
    check-cast v12, Lcom/android/server/healthconnect/proto/FhirFieldConfig;

    .line 258
    .line 259
    if-eqz v12, :cond_377

    .line 260
    .line 261
    invoke-virtual {v12}, Lcom/android/server/healthconnect/proto/FhirFieldConfig;->getR4Type()Lcom/android/server/healthconnect/proto/R4FhirType;

    .line 262
    .line 263
    .line 264
    move-result-object v13

    .line 265
    iget-object v14, v0, Lcom/android/server/healthconnect/phr/validations/FhirObjectTypeValidator;->mFhirSpec:Lcom/android/server/healthconnect/phr/validations/FhirSpecProvider;

    .line 266
    .line 267
    iget-object v14, v14, Lcom/android/server/healthconnect/phr/validations/FhirSpecProvider;->mPrimitiveTypes:Ljava/util/Set;

    .line 268
    .line 269
    invoke-interface {v14, v13}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 270
    .line 271
    .line 272
    move-result v14

    .line 273
    if-eqz v11, :cond_11f

    .line 274
    .line 275
    if-eqz v14, :cond_115

    .line 276
    .line 277
    goto :goto_11f

    .line 278
    :cond_115
    const-string v0, "Found unexpected field "

    .line 279
    .line 280
    invoke-static {v0, v10}, Lcom/android/server/healthconnect/device/DeviceDataProviderManager$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 281
    .line 282
    .line 283
    move-result-object v0

    .line 284
    invoke-static {v0}, Lcom/android/server/healthconnect/proto/Kind$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    .line 285
    .line 286
    .line 287
    return-object v6

    .line 288
    :cond_11f
    :goto_11f
    :try_start_11f
    invoke-virtual {v1, v9}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    .line 289
    .line 290
    .line 291
    move-result-object v9
    :try_end_123
    .catch Lorg/json/JSONException; {:try_start_11f .. :try_end_123} :catch_36b

    .line 292
    invoke-virtual {v12}, Lcom/android/server/healthconnect/proto/FhirFieldConfig;->getIsArray()Z

    .line 293
    .line 294
    .line 295
    move-result v15

    .line 296
    if-eqz v15, :cond_183

    .line 297
    .line 298
    instance-of v15, v9, Lorg/json/JSONArray;

    .line 299
    .line 300
    if-eqz v15, :cond_177

    .line 301
    .line 302
    check-cast v9, Lorg/json/JSONArray;

    .line 303
    .line 304
    invoke-virtual {v9}, Lorg/json/JSONArray;->length()I

    .line 305
    .line 306
    .line 307
    move-result v15

    .line 308
    if-eqz v15, :cond_16b

    .line 309
    .line 310
    new-instance v15, Ljava/util/ArrayList;

    .line 311
    .line 312
    invoke-direct {v15}, Ljava/util/ArrayList;-><init>()V

    .line 313
    .line 314
    .line 315
    move-object/from16 v16, v6

    .line 316
    .line 317
    const/16 p2, 0x0

    .line 318
    .line 319
    const/4 v6, 0x0

    .line 320
    :goto_13f
    invoke-virtual {v9}, Lorg/json/JSONArray;->length()I

    .line 321
    .line 322
    .line 323
    move-result v7

    .line 324
    if-ge v6, v7, :cond_18b

    .line 325
    .line 326
    :try_start_145
    invoke-virtual {v9, v6}, Lorg/json/JSONArray;->get(I)Ljava/lang/Object;

    .line 327
    .line 328
    .line 329
    move-result-object v7
    :try_end_149
    .catch Lorg/json/JSONException; {:try_start_145 .. :try_end_149} :catch_14f

    .line 330
    invoke-interface {v15, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 331
    .line 332
    .line 333
    add-int/lit8 v6, v6, 0x1

    .line 334
    .line 335
    goto :goto_13f

    .line 336
    :catch_14f
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 337
    .line 338
    new-instance v1, Ljava/lang/StringBuilder;

    .line 339
    .line 340
    const-string v2, "Expected item to be present in json array at index "

    .line 341
    .line 342
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 343
    .line 344
    .line 345
    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 346
    .line 347
    .line 348
    const-string v2, " for field "

    .line 349
    .line 350
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 351
    .line 352
    .line 353
    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 354
    .line 355
    .line 356
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 357
    .line 358
    .line 359
    move-result-object v1

    .line 360
    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 361
    .line 362
    .line 363
    throw v0

    .line 364
    :cond_16b
    move-object/from16 v16, v6

    .line 365
    .line 366
    const-string v0, "Found empty array in field: "

    .line 367
    .line 368
    invoke-static {v0, v10}, Lcom/android/server/healthconnect/device/DeviceDataProviderManager$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 369
    .line 370
    .line 371
    move-result-object v0

    .line 372
    invoke-static {v0}, Lcom/android/server/healthconnect/proto/Kind$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    .line 373
    .line 374
    .line 375
    return-object v16

    .line 376
    :cond_177
    move-object/from16 v16, v6

    .line 377
    .line 378
    const-string v0, "Invalid resource structure. Expected array for field: "

    .line 379
    .line 380
    invoke-static {v0, v10}, Lcom/android/server/healthconnect/device/DeviceDataProviderManager$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 381
    .line 382
    .line 383
    move-result-object v0

    .line 384
    invoke-static {v0}, Lcom/android/server/healthconnect/proto/Kind$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    .line 385
    .line 386
    .line 387
    return-object v16

    .line 388
    :cond_183
    move-object/from16 v16, v6

    .line 389
    .line 390
    const/16 p2, 0x0

    .line 391
    .line 392
    invoke-static {v9}, Ljava/util/List;->of(Ljava/lang/Object;)Ljava/util/List;

    .line 393
    .line 394
    .line 395
    move-result-object v15

    .line 396
    :cond_18b
    if-eqz v14, :cond_191

    .line 397
    .line 398
    if-eqz v11, :cond_191

    .line 399
    .line 400
    move v6, v8

    .line 401
    goto :goto_193

    .line 402
    :cond_191
    move/from16 v6, p2

    .line 403
    .line 404
    :goto_193
    if-eqz v14, :cond_19d

    .line 405
    .line 406
    invoke-virtual {v12}, Lcom/android/server/healthconnect/proto/FhirFieldConfig;->getIsArray()Z

    .line 407
    .line 408
    .line 409
    move-result v7

    .line 410
    if-eqz v7, :cond_19d

    .line 411
    .line 412
    move v7, v8

    .line 413
    goto :goto_19f

    .line 414
    :cond_19d
    move/from16 v7, p2

    .line 415
    .line 416
    :goto_19f
    invoke-interface {v15}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 417
    .line 418
    .line 419
    move-result-object v9

    .line 420
    :goto_1a3
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    .line 421
    .line 422
    .line 423
    move-result v11

    .line 424
    if-eqz v11, :cond_365

    .line 425
    .line 426
    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 427
    .line 428
    .line 429
    move-result-object v11

    .line 430
    sget-object v12, Lorg/json/JSONObject;->NULL:Ljava/lang/Object;

    .line 431
    .line 432
    invoke-virtual {v11, v12}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 433
    .line 434
    .line 435
    move-result v15

    .line 436
    if-eqz v15, :cond_1b8

    .line 437
    .line 438
    if-eqz v7, :cond_1b8

    .line 439
    .line 440
    goto :goto_1a3

    .line 441
    :cond_1b8
    if-eqz v14, :cond_310

    .line 442
    .line 443
    if-nez v6, :cond_310

    .line 444
    .line 445
    invoke-virtual {v11, v12}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 446
    .line 447
    .line 448
    move-result v12

    .line 449
    if-nez v12, :cond_306

    .line 450
    .line 451
    instance-of v12, v11, Lorg/json/JSONObject;

    .line 452
    .line 453
    if-nez v12, :cond_2fc

    .line 454
    .line 455
    instance-of v12, v11, Lorg/json/JSONArray;

    .line 456
    .line 457
    if-nez v12, :cond_2f2

    .line 458
    .line 459
    sget-object v12, Lcom/android/server/healthconnect/phr/validations/FhirPrimitiveTypeValidator;->sR4PrimitiveIntegerTypeToMinValueMap:Ljava/util/Map;

    .line 460
    .line 461
    const-class v12, Lcom/android/server/healthconnect/phr/validations/FhirPrimitiveTypeValidator;

    .line 462
    .line 463
    monitor-enter v12

    .line 464
    :try_start_1cf
    sget-object v15, Lcom/android/server/healthconnect/phr/validations/FhirPrimitiveTypeValidator;->sR4PrimitiveIntegerTypeToMinValueMap:Ljava/util/Map;

    .line 465
    .line 466
    invoke-interface {v15}, Ljava/util/Map;->isEmpty()Z

    .line 467
    .line 468
    .line 469
    move-result v17
    :try_end_1d5
    .catchall {:try_start_1cf .. :try_end_1d5} :catchall_2ef

    .line 470
    if-nez v17, :cond_1db

    .line 471
    .line 472
    monitor-exit v12

    .line 473
    move/from16 v17, v8

    .line 474
    .line 475
    goto :goto_1f0

    .line 476
    :cond_1db
    move/from16 v17, v8

    .line 477
    .line 478
    :try_start_1dd
    sget-object v8, Lcom/android/server/healthconnect/proto/R4FhirType;->R4_FHIR_TYPE_POSITIVE_INT:Lcom/android/server/healthconnect/proto/R4FhirType;

    .line 479
    .line 480
    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 481
    .line 482
    .line 483
    move-result-object v0

    .line 484
    invoke-interface {v15, v8, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 485
    .line 486
    .line 487
    sget-object v0, Lcom/android/server/healthconnect/proto/R4FhirType;->R4_FHIR_TYPE_UNSIGNED_INT:Lcom/android/server/healthconnect/proto/R4FhirType;

    .line 488
    .line 489
    invoke-static/range {p2 .. p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 490
    .line 491
    .line 492
    move-result-object v8

    .line 493
    invoke-interface {v15, v0, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1ef
    .catchall {:try_start_1dd .. :try_end_1ef} :catchall_2ef

    .line 494
    .line 495
    .line 496
    monitor-exit v12

    .line 497
    :goto_1f0
    invoke-static {}, Lcom/android/server/healthconnect/phr/validations/FhirPrimitiveTypeValidator;->populateR4PrimitiveStringTypeToPatternMap()V

    .line 498
    .line 499
    .line 500
    invoke-virtual {v13}, Ljava/lang/Enum;->ordinal()I

    .line 501
    .line 502
    .line 503
    move-result v0

    .line 504
    const/16 v8, 0x2c

    .line 505
    .line 506
    if-eq v0, v8, :cond_2a4

    .line 507
    .line 508
    const/16 v8, 0x36

    .line 509
    .line 510
    if-eq v0, v8, :cond_2a4

    .line 511
    .line 512
    const/16 v8, 0x41

    .line 513
    .line 514
    if-eq v0, v8, :cond_2a4

    .line 515
    .line 516
    const/16 v8, 0x48

    .line 517
    .line 518
    if-eq v0, v8, :cond_278

    .line 519
    .line 520
    const/16 v8, 0x32

    .line 521
    .line 522
    if-eq v0, v8, :cond_2a4

    .line 523
    .line 524
    const/16 v8, 0x33

    .line 525
    .line 526
    if-eq v0, v8, :cond_278

    .line 527
    .line 528
    const/16 v8, 0x56

    .line 529
    .line 530
    if-eq v0, v8, :cond_2a4

    .line 531
    .line 532
    const/16 v8, 0x57

    .line 533
    .line 534
    if-eq v0, v8, :cond_2a4

    .line 535
    .line 536
    const/16 v8, 0x5f

    .line 537
    .line 538
    if-eq v0, v8, :cond_2a4

    .line 539
    .line 540
    const/16 v8, 0x60

    .line 541
    .line 542
    if-eq v0, v8, :cond_268

    .line 543
    .line 544
    packed-switch v0, :pswitch_data_384

    .line 545
    .line 546
    .line 547
    packed-switch v0, :pswitch_data_390

    .line 548
    .line 549
    .line 550
    packed-switch v0, :pswitch_data_39a

    .line 551
    .line 552
    .line 553
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 554
    .line 555
    const-string v1, "Type is not supported. Found unexpected type "

    .line 556
    .line 557
    invoke-virtual {v13}, Ljava/lang/Enum;->name()Ljava/lang/String;

    .line 558
    .line 559
    .line 560
    move-result-object v2

    .line 561
    new-instance v3, Ljava/lang/StringBuilder;

    .line 562
    .line 563
    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 564
    .line 565
    .line 566
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 567
    .line 568
    .line 569
    const-string v1, " in primitive kind field: "

    .line 570
    .line 571
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 572
    .line 573
    .line 574
    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 575
    .line 576
    .line 577
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 578
    .line 579
    .line 580
    move-result-object v1

    .line 581
    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 582
    .line 583
    .line 584
    throw v0

    .line 585
    :pswitch_248
    instance-of v0, v11, Ljava/lang/Number;

    .line 586
    .line 587
    if-eqz v0, :cond_24e

    .line 588
    .line 589
    goto/16 :goto_341

    .line 590
    .line 591
    :cond_24e
    const-string v0, "Invalid resource structure. Found non decimal object in field: "

    .line 592
    .line 593
    invoke-static {v0, v10}, Lcom/android/server/healthconnect/device/DeviceDataProviderManager$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 594
    .line 595
    .line 596
    move-result-object v0

    .line 597
    invoke-static {v0}, Lcom/android/server/healthconnect/proto/Kind$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    .line 598
    .line 599
    .line 600
    return-object v16

    .line 601
    :pswitch_258
    instance-of v0, v11, Ljava/lang/Boolean;

    .line 602
    .line 603
    if-eqz v0, :cond_25e

    .line 604
    .line 605
    goto/16 :goto_341

    .line 606
    .line 607
    :cond_25e
    const-string v0, "Invalid resource structure. Found non boolean object in field: "

    .line 608
    .line 609
    invoke-static {v0, v10}, Lcom/android/server/healthconnect/device/DeviceDataProviderManager$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 610
    .line 611
    .line 612
    move-result-object v0

    .line 613
    invoke-static {v0}, Lcom/android/server/healthconnect/proto/Kind$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    .line 614
    .line 615
    .line 616
    return-object v16

    .line 617
    :cond_268
    instance-of v0, v11, Ljava/lang/String;

    .line 618
    .line 619
    if-eqz v0, :cond_26e

    .line 620
    .line 621
    goto/16 :goto_341

    .line 622
    .line 623
    :cond_26e
    const-string v0, "Invalid resource structure. Found non string object in field: "

    .line 624
    .line 625
    invoke-static {v0, v10}, Lcom/android/server/healthconnect/device/DeviceDataProviderManager$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 626
    .line 627
    .line 628
    move-result-object v0

    .line 629
    invoke-static {v0}, Lcom/android/server/healthconnect/proto/Kind$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    .line 630
    .line 631
    .line 632
    return-object v16

    .line 633
    :cond_278
    :pswitch_278
    instance-of v0, v11, Ljava/lang/Integer;

    .line 634
    .line 635
    if-eqz v0, :cond_29a

    .line 636
    .line 637
    check-cast v11, Ljava/lang/Integer;

    .line 638
    .line 639
    invoke-interface {v15, v13}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 640
    .line 641
    .line 642
    move-result-object v0

    .line 643
    check-cast v0, Ljava/lang/Integer;

    .line 644
    .line 645
    if-eqz v0, :cond_341

    .line 646
    .line 647
    invoke-virtual {v11}, Ljava/lang/Integer;->intValue()I

    .line 648
    .line 649
    .line 650
    move-result v8

    .line 651
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    .line 652
    .line 653
    .line 654
    move-result v0

    .line 655
    if-lt v8, v0, :cond_292

    .line 656
    .line 657
    goto/16 :goto_341

    .line 658
    .line 659
    :cond_292
    const-string v0, "Found invalid field value in primitive field: "

    .line 660
    .line 661
    const-string v1, ". The value found is: "

    .line 662
    .line 663
    invoke-static {v0, v10, v1, v11}, Lcom/android/server/healthconnect/phr/validations/FhirSpecProvider$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 664
    .line 665
    .line 666
    return-object v16

    .line 667
    :cond_29a
    const-string v0, "Invalid resource structure. Found non integer object in field: "

    .line 668
    .line 669
    invoke-static {v0, v10}, Lcom/android/server/healthconnect/device/DeviceDataProviderManager$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 670
    .line 671
    .line 672
    move-result-object v0

    .line 673
    invoke-static {v0}, Lcom/android/server/healthconnect/proto/Kind$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    .line 674
    .line 675
    .line 676
    return-object v16

    .line 677
    :cond_2a4
    :pswitch_2a4
    instance-of v0, v11, Ljava/lang/String;

    .line 678
    .line 679
    if-eqz v0, :cond_2e5

    .line 680
    .line 681
    invoke-virtual {v11}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 682
    .line 683
    .line 684
    move-result-object v0

    .line 685
    invoke-static {}, Lcom/android/server/healthconnect/phr/validations/FhirPrimitiveTypeValidator;->populateR4PrimitiveStringTypeToPatternMap()V

    .line 686
    .line 687
    .line 688
    sget-object v8, Lcom/android/server/healthconnect/phr/validations/FhirPrimitiveTypeValidator;->sR4PrimitiveStringTypeToPatternMap:Ljava/util/Map;

    .line 689
    .line 690
    invoke-interface {v8, v13}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 691
    .line 692
    .line 693
    move-result-object v8

    .line 694
    check-cast v8, Ljava/util/regex/Pattern;

    .line 695
    .line 696
    if-eqz v8, :cond_2cd

    .line 697
    .line 698
    invoke-virtual {v8, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    .line 699
    .line 700
    .line 701
    move-result-object v8

    .line 702
    invoke-virtual {v8}, Ljava/util/regex/Matcher;->matches()Z

    .line 703
    .line 704
    .line 705
    move-result v8

    .line 706
    if-eqz v8, :cond_2c5

    .line 707
    .line 708
    goto/16 :goto_341

    .line 709
    .line 710
    :cond_2c5
    const-string v1, "Found invalid field value in primitive field: "

    .line 711
    .line 712
    const-string v2, ". The value found is: "

    .line 713
    .line 714
    invoke-static {v1, v10, v2, v0}, Lcom/android/server/healthconnect/phr/validations/FhirSpecProvider$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 715
    .line 716
    .line 717
    return-object v16

    .line 718
    :cond_2cd
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 719
    .line 720
    const-string v1, "Could not find the regex pattern for primitive string type "

    .line 721
    .line 722
    invoke-virtual {v13}, Ljava/lang/Enum;->name()Ljava/lang/String;

    .line 723
    .line 724
    .line 725
    move-result-object v2

    .line 726
    new-instance v3, Ljava/lang/StringBuilder;

    .line 727
    .line 728
    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 729
    .line 730
    .line 731
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 732
    .line 733
    .line 734
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 735
    .line 736
    .line 737
    move-result-object v1

    .line 738
    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 739
    .line 740
    .line 741
    throw v0

    .line 742
    :cond_2e5
    const-string v0, "Invalid resource structure. Found non string object in field: "

    .line 743
    .line 744
    invoke-static {v0, v10}, Lcom/android/server/healthconnect/device/DeviceDataProviderManager$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 745
    .line 746
    .line 747
    move-result-object v0

    .line 748
    invoke-static {v0}, Lcom/android/server/healthconnect/proto/Kind$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    .line 749
    .line 750
    .line 751
    return-object v16

    .line 752
    :catchall_2ef
    move-exception v0

    .line 753
    :try_start_2f0
    monitor-exit v12
    :try_end_2f1
    .catchall {:try_start_2f0 .. :try_end_2f1} :catchall_2ef

    .line 754
    throw v0

    .line 755
    :cond_2f2
    const-string v0, "Invalid resource structure. Found json array but expected primitive type in field: "

    .line 756
    .line 757
    invoke-static {v0, v10}, Lcom/android/server/healthconnect/device/DeviceDataProviderManager$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 758
    .line 759
    .line 760
    move-result-object v0

    .line 761
    invoke-static {v0}, Lcom/android/server/healthconnect/proto/Kind$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    .line 762
    .line 763
    .line 764
    return-object v16

    .line 765
    :cond_2fc
    const-string v0, "Invalid resource structure. Found json object but expected primitive type in field: "

    .line 766
    .line 767
    invoke-static {v0, v10}, Lcom/android/server/healthconnect/device/DeviceDataProviderManager$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 768
    .line 769
    .line 770
    move-result-object v0

    .line 771
    invoke-static {v0}, Lcom/android/server/healthconnect/proto/Kind$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    .line 772
    .line 773
    .line 774
    return-object v16

    .line 775
    :cond_306
    const-string v0, "Found null value in field: "

    .line 776
    .line 777
    invoke-static {v0, v10}, Lcom/android/server/healthconnect/device/DeviceDataProviderManager$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 778
    .line 779
    .line 780
    move-result-object v0

    .line 781
    invoke-static {v0}, Lcom/android/server/healthconnect/proto/Kind$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    .line 782
    .line 783
    .line 784
    return-object v16

    .line 785
    :cond_310
    move/from16 v17, v8

    .line 786
    .line 787
    invoke-virtual {v11, v12}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 788
    .line 789
    .line 790
    move-result v0

    .line 791
    if-nez v0, :cond_35b

    .line 792
    .line 793
    instance-of v0, v11, Lorg/json/JSONObject;

    .line 794
    .line 795
    if-eqz v0, :cond_351

    .line 796
    .line 797
    check-cast v11, Lorg/json/JSONObject;

    .line 798
    .line 799
    invoke-virtual {v11}, Lorg/json/JSONObject;->length()I

    .line 800
    .line 801
    .line 802
    move-result v0

    .line 803
    if-eqz v0, :cond_347

    .line 804
    .line 805
    new-instance v0, Lcom/android/server/healthconnect/phr/validations/FhirObjectTypeValidator$FhirComplexTypeJsonObject;

    .line 806
    .line 807
    add-int/lit8 v8, p4, 0x1

    .line 808
    .line 809
    if-eqz v6, :cond_32f

    .line 810
    .line 811
    sget-object v12, Lcom/android/server/healthconnect/phr/validations/FhirSpecProvider;->FHIR_VERSION_R4B:Landroid/health/connect/datatypes/FhirVersion;

    .line 812
    .line 813
    sget-object v12, Lcom/android/server/healthconnect/proto/R4FhirType;->R4_FHIR_TYPE_ELEMENT:Lcom/android/server/healthconnect/proto/R4FhirType;

    .line 814
    .line 815
    goto :goto_330

    .line 816
    :cond_32f
    move-object v12, v13

    .line 817
    :goto_330
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 818
    .line 819
    .line 820
    iput-object v10, v0, Lcom/android/server/healthconnect/phr/validations/FhirObjectTypeValidator$FhirComplexTypeJsonObject;->mObjectPath:Ljava/lang/String;

    .line 821
    .line 822
    iput v8, v0, Lcom/android/server/healthconnect/phr/validations/FhirObjectTypeValidator$FhirComplexTypeJsonObject;->mNestingLevel:I

    .line 823
    .line 824
    iput-object v12, v0, Lcom/android/server/healthconnect/phr/validations/FhirObjectTypeValidator$FhirComplexTypeJsonObject;->mR4FhirType:Lcom/android/server/healthconnect/proto/R4FhirType;

    .line 825
    .line 826
    iput-object v11, v0, Lcom/android/server/healthconnect/phr/validations/FhirObjectTypeValidator$FhirComplexTypeJsonObject;->mJsonObject:Lorg/json/JSONObject;

    .line 827
    .line 828
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 829
    .line 830
    .line 831
    invoke-interface {v4, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 832
    .line 833
    .line 834
    :cond_341
    :goto_341
    move-object/from16 v0, p0

    .line 835
    .line 836
    move/from16 v8, v17

    .line 837
    .line 838
    goto/16 :goto_1a3

    .line 839
    .line 840
    :cond_347
    const-string v0, "Found empty object in field: "

    .line 841
    .line 842
    invoke-static {v0, v10}, Lcom/android/server/healthconnect/device/DeviceDataProviderManager$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 843
    .line 844
    .line 845
    move-result-object v0

    .line 846
    invoke-static {v0}, Lcom/android/server/healthconnect/proto/Kind$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    .line 847
    .line 848
    .line 849
    return-object v16

    .line 850
    :cond_351
    const-string v0, "Invalid resource structure. Expected object in field: "

    .line 851
    .line 852
    invoke-static {v0, v10}, Lcom/android/server/healthconnect/device/DeviceDataProviderManager$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 853
    .line 854
    .line 855
    move-result-object v0

    .line 856
    invoke-static {v0}, Lcom/android/server/healthconnect/proto/Kind$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    .line 857
    .line 858
    .line 859
    return-object v16

    .line 860
    :cond_35b
    const-string v0, "Found null value in field: "

    .line 861
    .line 862
    invoke-static {v0, v10}, Lcom/android/server/healthconnect/device/DeviceDataProviderManager$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 863
    .line 864
    .line 865
    move-result-object v0

    .line 866
    invoke-static {v0}, Lcom/android/server/healthconnect/proto/Kind$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    .line 867
    .line 868
    .line 869
    return-object v16

    .line 870
    :cond_365
    move-object/from16 v0, p0

    .line 871
    .line 872
    move-object/from16 v6, v16

    .line 873
    .line 874
    goto/16 :goto_de

    .line 875
    .line 876
    :catch_36b
    move-object/from16 v16, v6

    .line 877
    .line 878
    const-string v0, "Expected field to be present in json object: "

    .line 879
    .line 880
    invoke-static {v0, v10}, Lcom/android/server/healthconnect/device/DeviceDataProviderManager$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 881
    .line 882
    .line 883
    move-result-object v0

    .line 884
    invoke-static {v0}, Lcom/android/server/healthconnect/HealthConnectServiceImpl$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    .line 885
    .line 886
    .line 887
    return-object v16

    .line 888
    :cond_377
    move-object/from16 v16, v6

    .line 889
    .line 890
    const-string v0, "Found unexpected field "

    .line 891
    .line 892
    invoke-static {v0, v10}, Lcom/android/server/healthconnect/device/DeviceDataProviderManager$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 893
    .line 894
    .line 895
    move-result-object v0

    .line 896
    invoke-static {v0}, Lcom/android/server/healthconnect/proto/Kind$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    .line 897
    .line 898
    .line 899
    return-object v16

    .line 900
    :cond_383
    return-object v4

    :pswitch_data_384
    .packed-switch 0x6
        :pswitch_2a4
        :pswitch_258
        :pswitch_2a4
        :pswitch_2a4
    .end packed-switch

    :pswitch_data_390
    .packed-switch 0x16
        :pswitch_2a4
        :pswitch_2a4
        :pswitch_248
    .end packed-switch

    :pswitch_data_39a
    .packed-switch 0x5b
        :pswitch_278
        :pswitch_2a4
        :pswitch_2a4
    .end packed-switch
.end method
