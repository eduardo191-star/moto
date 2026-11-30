.class public final Lcom/android/server/healthconnect/jarjar/protobuf/MapEntryLite;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# instance fields
.field public key:Ljava/lang/Object;

.field public metadata:Lcom/android/server/healthconnect/jarjar/protobuf/MapEntryLite$Metadata;


# direct methods
.method public static computeSerializedSize(Lcom/android/server/healthconnect/jarjar/protobuf/MapEntryLite$Metadata;Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 13

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/MapEntryLite$Metadata;->keyType:Lcom/android/server/healthconnect/jarjar/protobuf/WireFormat$FieldType;

    .line 2
    .line 3
    sget v1, Lcom/android/server/healthconnect/jarjar/protobuf/FieldSet;->$r8$clinit:I

    .line 4
    .line 5
    const/4 v1, 0x1

    .line 6
    invoke-static {v1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeTagSize(I)I

    .line 7
    .line 8
    .line 9
    move-result v2

    .line 10
    sget-object v3, Lcom/android/server/healthconnect/jarjar/protobuf/WireFormat$FieldType;->GROUP:Lcom/android/server/healthconnect/jarjar/protobuf/WireFormat$FieldType;

    .line 11
    .line 12
    if-ne v0, v3, :cond_f

    .line 13
    .line 14
    mul-int/lit8 v2, v2, 0x2

    .line 15
    .line 16
    :cond_f
    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    .line 17
    .line 18
    .line 19
    move-result v0

    .line 20
    const-string v4, "There is no way to get here, but the compiler thinks otherwise."

    .line 21
    .line 22
    const/16 v5, 0x8

    .line 23
    .line 24
    const/4 v6, 0x4

    .line 25
    const/4 v7, 0x0

    .line 26
    packed-switch v0, :pswitch_data_1f4

    .line 27
    .line 28
    .line 29
    new-instance p0, Ljava/lang/RuntimeException;

    .line 30
    .line 31
    invoke-direct {p0, v4}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .line 32
    .line 33
    .line 34
    throw p0

    .line 35
    :pswitch_22
    check-cast p1, Ljava/lang/Long;

    .line 36
    .line 37
    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    .line 38
    .line 39
    .line 40
    move-result-wide v8

    .line 41
    invoke-static {v8, v9}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeSInt64SizeNoTag(J)I

    .line 42
    .line 43
    .line 44
    move-result p1

    .line 45
    goto/16 :goto_fd

    .line 46
    .line 47
    :pswitch_2e
    check-cast p1, Ljava/lang/Integer;

    .line 48
    .line 49
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    .line 50
    .line 51
    .line 52
    move-result p1

    .line 53
    invoke-static {p1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeSInt32SizeNoTag(I)I

    .line 54
    .line 55
    .line 56
    move-result p1

    .line 57
    goto/16 :goto_fd

    .line 58
    .line 59
    :pswitch_3a
    check-cast p1, Ljava/lang/Long;

    .line 60
    .line 61
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 62
    .line 63
    .line 64
    :goto_3f
    move p1, v5

    .line 65
    goto/16 :goto_fd

    .line 66
    .line 67
    :pswitch_42
    check-cast p1, Ljava/lang/Integer;

    .line 68
    .line 69
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 70
    .line 71
    .line 72
    :goto_47
    move p1, v6

    .line 73
    goto/16 :goto_fd

    .line 74
    .line 75
    :pswitch_4a
    instance-of v0, p1, Lcom/android/server/healthconnect/jarjar/protobuf/Internal$EnumLite;

    .line 76
    .line 77
    if-eqz v0, :cond_5b

    .line 78
    .line 79
    check-cast p1, Lcom/android/server/healthconnect/jarjar/protobuf/Internal$EnumLite;

    .line 80
    .line 81
    invoke-interface {p1}, Lcom/android/server/healthconnect/jarjar/protobuf/Internal$EnumLite;->getNumber()I

    .line 82
    .line 83
    .line 84
    move-result p1

    .line 85
    int-to-long v8, p1

    .line 86
    invoke-static {v8, v9}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeUInt64SizeNoTag(J)I

    .line 87
    .line 88
    .line 89
    move-result p1

    .line 90
    goto/16 :goto_fd

    .line 91
    .line 92
    :cond_5b
    check-cast p1, Ljava/lang/Integer;

    .line 93
    .line 94
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    .line 95
    .line 96
    .line 97
    move-result p1

    .line 98
    int-to-long v8, p1

    .line 99
    invoke-static {v8, v9}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeUInt64SizeNoTag(J)I

    .line 100
    .line 101
    .line 102
    move-result p1

    .line 103
    goto/16 :goto_fd

    .line 104
    .line 105
    :pswitch_68
    check-cast p1, Ljava/lang/Integer;

    .line 106
    .line 107
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    .line 108
    .line 109
    .line 110
    move-result p1

    .line 111
    invoke-static {p1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeUInt32SizeNoTag(I)I

    .line 112
    .line 113
    .line 114
    move-result p1

    .line 115
    goto/16 :goto_fd

    .line 116
    .line 117
    :pswitch_74
    instance-of v0, p1, Lcom/android/server/healthconnect/jarjar/protobuf/ByteString;

    .line 118
    .line 119
    if-eqz v0, :cond_85

    .line 120
    .line 121
    check-cast p1, Lcom/android/server/healthconnect/jarjar/protobuf/ByteString;

    .line 122
    .line 123
    invoke-virtual {p1}, Lcom/android/server/healthconnect/jarjar/protobuf/ByteString;->size()I

    .line 124
    .line 125
    .line 126
    move-result p1

    .line 127
    invoke-static {p1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeUInt32SizeNoTag(I)I

    .line 128
    .line 129
    .line 130
    move-result v0

    .line 131
    :goto_82
    add-int/2addr p1, v0

    .line 132
    goto/16 :goto_fd

    .line 133
    .line 134
    :cond_85
    check-cast p1, [B

    .line 135
    .line 136
    array-length p1, p1

    .line 137
    invoke-static {p1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeUInt32SizeNoTag(I)I

    .line 138
    .line 139
    .line 140
    move-result v0

    .line 141
    goto :goto_82

    .line 142
    :pswitch_8d
    check-cast p1, Lcom/android/server/healthconnect/jarjar/protobuf/MessageLite;

    .line 143
    .line 144
    check-cast p1, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 145
    .line 146
    invoke-virtual {p1, v7}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;->getSerializedSize(Lcom/android/server/healthconnect/jarjar/protobuf/Schema;)I

    .line 147
    .line 148
    .line 149
    move-result p1

    .line 150
    invoke-static {p1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeUInt32SizeNoTag(I)I

    .line 151
    .line 152
    .line 153
    move-result v0

    .line 154
    goto :goto_82

    .line 155
    :pswitch_9a
    check-cast p1, Lcom/android/server/healthconnect/jarjar/protobuf/MessageLite;

    .line 156
    .line 157
    check-cast p1, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 158
    .line 159
    invoke-virtual {p1, v7}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;->getSerializedSize(Lcom/android/server/healthconnect/jarjar/protobuf/Schema;)I

    .line 160
    .line 161
    .line 162
    move-result p1

    .line 163
    goto :goto_fd

    .line 164
    :pswitch_a3
    instance-of v0, p1, Lcom/android/server/healthconnect/jarjar/protobuf/ByteString;

    .line 165
    .line 166
    if-eqz v0, :cond_b2

    .line 167
    .line 168
    check-cast p1, Lcom/android/server/healthconnect/jarjar/protobuf/ByteString;

    .line 169
    .line 170
    invoke-virtual {p1}, Lcom/android/server/healthconnect/jarjar/protobuf/ByteString;->size()I

    .line 171
    .line 172
    .line 173
    move-result p1

    .line 174
    invoke-static {p1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeUInt32SizeNoTag(I)I

    .line 175
    .line 176
    .line 177
    move-result v0

    .line 178
    goto :goto_82

    .line 179
    :cond_b2
    check-cast p1, Ljava/lang/String;

    .line 180
    .line 181
    invoke-static {p1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeStringSizeNoTag(Ljava/lang/String;)I

    .line 182
    .line 183
    .line 184
    move-result p1

    .line 185
    goto :goto_fd

    .line 186
    :pswitch_b9
    check-cast p1, Ljava/lang/Boolean;

    .line 187
    .line 188
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 189
    .line 190
    .line 191
    move p1, v1

    .line 192
    goto :goto_fd

    .line 193
    :pswitch_c0
    check-cast p1, Ljava/lang/Integer;

    .line 194
    .line 195
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 196
    .line 197
    .line 198
    goto :goto_47

    .line 199
    :pswitch_c6
    check-cast p1, Ljava/lang/Long;

    .line 200
    .line 201
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 202
    .line 203
    .line 204
    goto/16 :goto_3f

    .line 205
    .line 206
    :pswitch_cd
    check-cast p1, Ljava/lang/Integer;

    .line 207
    .line 208
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    .line 209
    .line 210
    .line 211
    move-result p1

    .line 212
    int-to-long v8, p1

    .line 213
    invoke-static {v8, v9}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeUInt64SizeNoTag(J)I

    .line 214
    .line 215
    .line 216
    move-result p1

    .line 217
    goto :goto_fd

    .line 218
    :pswitch_d9
    check-cast p1, Ljava/lang/Long;

    .line 219
    .line 220
    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    .line 221
    .line 222
    .line 223
    move-result-wide v8

    .line 224
    invoke-static {v8, v9}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeUInt64SizeNoTag(J)I

    .line 225
    .line 226
    .line 227
    move-result p1

    .line 228
    goto :goto_fd

    .line 229
    :pswitch_e4
    check-cast p1, Ljava/lang/Long;

    .line 230
    .line 231
    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    .line 232
    .line 233
    .line 234
    move-result-wide v8

    .line 235
    invoke-static {v8, v9}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeUInt64SizeNoTag(J)I

    .line 236
    .line 237
    .line 238
    move-result p1

    .line 239
    goto :goto_fd

    .line 240
    :pswitch_ef
    check-cast p1, Ljava/lang/Float;

    .line 241
    .line 242
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 243
    .line 244
    .line 245
    goto/16 :goto_47

    .line 246
    .line 247
    :pswitch_f6
    check-cast p1, Ljava/lang/Double;

    .line 248
    .line 249
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 250
    .line 251
    .line 252
    goto/16 :goto_3f

    .line 253
    .line 254
    :goto_fd
    add-int/2addr p1, v2

    .line 255
    iget-object p0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/MapEntryLite$Metadata;->valueType:Lcom/android/server/healthconnect/jarjar/protobuf/WireFormat$FieldType;

    .line 256
    .line 257
    const/4 v0, 0x2

    .line 258
    invoke-static {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeTagSize(I)I

    .line 259
    .line 260
    .line 261
    move-result v0

    .line 262
    if-ne p0, v3, :cond_109

    .line 263
    .line 264
    mul-int/lit8 v0, v0, 0x2

    .line 265
    .line 266
    :cond_109
    invoke-virtual {p0}, Ljava/lang/Enum;->ordinal()I

    .line 267
    .line 268
    .line 269
    move-result p0

    .line 270
    packed-switch p0, :pswitch_data_21c

    .line 271
    .line 272
    .line 273
    new-instance p0, Ljava/lang/RuntimeException;

    .line 274
    .line 275
    invoke-direct {p0, v4}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .line 276
    .line 277
    .line 278
    throw p0

    .line 279
    :pswitch_116
    check-cast p2, Ljava/lang/Long;

    .line 280
    .line 281
    invoke-virtual {p2}, Ljava/lang/Long;->longValue()J

    .line 282
    .line 283
    .line 284
    move-result-wide v1

    .line 285
    invoke-static {v1, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeSInt64SizeNoTag(J)I

    .line 286
    .line 287
    .line 288
    move-result v1

    .line 289
    goto/16 :goto_1f1

    .line 290
    .line 291
    :pswitch_122
    check-cast p2, Ljava/lang/Integer;

    .line 292
    .line 293
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    .line 294
    .line 295
    .line 296
    move-result p0

    .line 297
    invoke-static {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeSInt32SizeNoTag(I)I

    .line 298
    .line 299
    .line 300
    move-result v1

    .line 301
    goto/16 :goto_1f1

    .line 302
    .line 303
    :pswitch_12e
    check-cast p2, Ljava/lang/Long;

    .line 304
    .line 305
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 306
    .line 307
    .line 308
    :goto_133
    move v1, v5

    .line 309
    goto/16 :goto_1f1

    .line 310
    .line 311
    :pswitch_136
    check-cast p2, Ljava/lang/Integer;

    .line 312
    .line 313
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 314
    .line 315
    .line 316
    :goto_13b
    move v1, v6

    .line 317
    goto/16 :goto_1f1

    .line 318
    .line 319
    :pswitch_13e
    instance-of p0, p2, Lcom/android/server/healthconnect/jarjar/protobuf/Internal$EnumLite;

    .line 320
    .line 321
    if-eqz p0, :cond_14f

    .line 322
    .line 323
    check-cast p2, Lcom/android/server/healthconnect/jarjar/protobuf/Internal$EnumLite;

    .line 324
    .line 325
    invoke-interface {p2}, Lcom/android/server/healthconnect/jarjar/protobuf/Internal$EnumLite;->getNumber()I

    .line 326
    .line 327
    .line 328
    move-result p0

    .line 329
    int-to-long v1, p0

    .line 330
    invoke-static {v1, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeUInt64SizeNoTag(J)I

    .line 331
    .line 332
    .line 333
    move-result v1

    .line 334
    goto/16 :goto_1f1

    .line 335
    .line 336
    :cond_14f
    check-cast p2, Ljava/lang/Integer;

    .line 337
    .line 338
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    .line 339
    .line 340
    .line 341
    move-result p0

    .line 342
    int-to-long v1, p0

    .line 343
    invoke-static {v1, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeUInt64SizeNoTag(J)I

    .line 344
    .line 345
    .line 346
    move-result v1

    .line 347
    goto/16 :goto_1f1

    .line 348
    .line 349
    :pswitch_15c
    check-cast p2, Ljava/lang/Integer;

    .line 350
    .line 351
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    .line 352
    .line 353
    .line 354
    move-result p0

    .line 355
    invoke-static {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeUInt32SizeNoTag(I)I

    .line 356
    .line 357
    .line 358
    move-result v1

    .line 359
    goto/16 :goto_1f1

    .line 360
    .line 361
    :pswitch_168
    instance-of p0, p2, Lcom/android/server/healthconnect/jarjar/protobuf/ByteString;

    .line 362
    .line 363
    if-eqz p0, :cond_17a

    .line 364
    .line 365
    check-cast p2, Lcom/android/server/healthconnect/jarjar/protobuf/ByteString;

    .line 366
    .line 367
    invoke-virtual {p2}, Lcom/android/server/healthconnect/jarjar/protobuf/ByteString;->size()I

    .line 368
    .line 369
    .line 370
    move-result p0

    .line 371
    invoke-static {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeUInt32SizeNoTag(I)I

    .line 372
    .line 373
    .line 374
    move-result p2

    .line 375
    :goto_176
    add-int v1, p2, p0

    .line 376
    .line 377
    goto/16 :goto_1f1

    .line 378
    .line 379
    :cond_17a
    check-cast p2, [B

    .line 380
    .line 381
    array-length p0, p2

    .line 382
    invoke-static {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeUInt32SizeNoTag(I)I

    .line 383
    .line 384
    .line 385
    move-result p2

    .line 386
    goto :goto_176

    .line 387
    :pswitch_182
    check-cast p2, Lcom/android/server/healthconnect/jarjar/protobuf/MessageLite;

    .line 388
    .line 389
    check-cast p2, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 390
    .line 391
    invoke-virtual {p2, v7}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;->getSerializedSize(Lcom/android/server/healthconnect/jarjar/protobuf/Schema;)I

    .line 392
    .line 393
    .line 394
    move-result p0

    .line 395
    invoke-static {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeUInt32SizeNoTag(I)I

    .line 396
    .line 397
    .line 398
    move-result p2

    .line 399
    goto :goto_176

    .line 400
    :pswitch_18f
    check-cast p2, Lcom/android/server/healthconnect/jarjar/protobuf/MessageLite;

    .line 401
    .line 402
    check-cast p2, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 403
    .line 404
    invoke-virtual {p2, v7}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;->getSerializedSize(Lcom/android/server/healthconnect/jarjar/protobuf/Schema;)I

    .line 405
    .line 406
    .line 407
    move-result v1

    .line 408
    goto :goto_1f1

    .line 409
    :pswitch_198
    instance-of p0, p2, Lcom/android/server/healthconnect/jarjar/protobuf/ByteString;

    .line 410
    .line 411
    if-eqz p0, :cond_1a7

    .line 412
    .line 413
    check-cast p2, Lcom/android/server/healthconnect/jarjar/protobuf/ByteString;

    .line 414
    .line 415
    invoke-virtual {p2}, Lcom/android/server/healthconnect/jarjar/protobuf/ByteString;->size()I

    .line 416
    .line 417
    .line 418
    move-result p0

    .line 419
    invoke-static {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeUInt32SizeNoTag(I)I

    .line 420
    .line 421
    .line 422
    move-result p2

    .line 423
    goto :goto_176

    .line 424
    :cond_1a7
    check-cast p2, Ljava/lang/String;

    .line 425
    .line 426
    invoke-static {p2}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeStringSizeNoTag(Ljava/lang/String;)I

    .line 427
    .line 428
    .line 429
    move-result v1

    .line 430
    goto :goto_1f1

    .line 431
    :pswitch_1ae
    check-cast p2, Ljava/lang/Boolean;

    .line 432
    .line 433
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 434
    .line 435
    .line 436
    goto :goto_1f1

    .line 437
    :pswitch_1b4
    check-cast p2, Ljava/lang/Integer;

    .line 438
    .line 439
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 440
    .line 441
    .line 442
    goto :goto_13b

    .line 443
    :pswitch_1ba
    check-cast p2, Ljava/lang/Long;

    .line 444
    .line 445
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 446
    .line 447
    .line 448
    goto/16 :goto_133

    .line 449
    .line 450
    :pswitch_1c1
    check-cast p2, Ljava/lang/Integer;

    .line 451
    .line 452
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    .line 453
    .line 454
    .line 455
    move-result p0

    .line 456
    int-to-long v1, p0

    .line 457
    invoke-static {v1, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeUInt64SizeNoTag(J)I

    .line 458
    .line 459
    .line 460
    move-result v1

    .line 461
    goto :goto_1f1

    .line 462
    :pswitch_1cd
    check-cast p2, Ljava/lang/Long;

    .line 463
    .line 464
    invoke-virtual {p2}, Ljava/lang/Long;->longValue()J

    .line 465
    .line 466
    .line 467
    move-result-wide v1

    .line 468
    invoke-static {v1, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeUInt64SizeNoTag(J)I

    .line 469
    .line 470
    .line 471
    move-result v1

    .line 472
    goto :goto_1f1

    .line 473
    :pswitch_1d8
    check-cast p2, Ljava/lang/Long;

    .line 474
    .line 475
    invoke-virtual {p2}, Ljava/lang/Long;->longValue()J

    .line 476
    .line 477
    .line 478
    move-result-wide v1

    .line 479
    invoke-static {v1, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeUInt64SizeNoTag(J)I

    .line 480
    .line 481
    .line 482
    move-result v1

    .line 483
    goto :goto_1f1

    .line 484
    :pswitch_1e3
    check-cast p2, Ljava/lang/Float;

    .line 485
    .line 486
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 487
    .line 488
    .line 489
    goto/16 :goto_13b

    .line 490
    .line 491
    :pswitch_1ea
    check-cast p2, Ljava/lang/Double;

    .line 492
    .line 493
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 494
    .line 495
    .line 496
    goto/16 :goto_133

    .line 497
    .line 498
    :goto_1f1
    add-int/2addr v1, v0

    .line 499
    add-int/2addr v1, p1

    .line 500
    return v1

    .line 501
    :pswitch_data_1f4
    .packed-switch 0x0
        :pswitch_f6
        :pswitch_ef
        :pswitch_e4
        :pswitch_d9
        :pswitch_cd
        :pswitch_c6
        :pswitch_c0
        :pswitch_b9
        :pswitch_a3
        :pswitch_9a
        :pswitch_8d
        :pswitch_74
        :pswitch_68
        :pswitch_4a
        :pswitch_42
        :pswitch_3a
        :pswitch_2e
        :pswitch_22
    .end packed-switch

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
    .line 512
    .line 513
    .line 514
    .line 515
    .line 516
    .line 517
    .line 518
    .line 519
    .line 520
    .line 521
    .line 522
    .line 523
    .line 524
    .line 525
    .line 526
    .line 527
    .line 528
    .line 529
    .line 530
    .line 531
    .line 532
    .line 533
    .line 534
    .line 535
    .line 536
    .line 537
    .line 538
    .line 539
    .line 540
    .line 541
    :pswitch_data_21c
    .packed-switch 0x0
        :pswitch_1ea
        :pswitch_1e3
        :pswitch_1d8
        :pswitch_1cd
        :pswitch_1c1
        :pswitch_1ba
        :pswitch_1b4
        :pswitch_1ae
        :pswitch_198
        :pswitch_18f
        :pswitch_182
        :pswitch_168
        :pswitch_15c
        :pswitch_13e
        :pswitch_136
        :pswitch_12e
        :pswitch_122
        :pswitch_116
    .end packed-switch
.end method

.method public static newDefaultInstance(Lcom/android/server/healthconnect/jarjar/protobuf/WireFormat$FieldType;Ljava/lang/Object;Lcom/android/server/healthconnect/jarjar/protobuf/WireFormat$FieldType;Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;)Lcom/android/server/healthconnect/jarjar/protobuf/MapEntryLite;
    .registers 6

    .line 1
    new-instance v0, Lcom/android/server/healthconnect/jarjar/protobuf/MapEntryLite;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    new-instance v1, Lcom/android/server/healthconnect/jarjar/protobuf/MapEntryLite$Metadata;

    .line 7
    .line 8
    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    .line 9
    .line 10
    .line 11
    iput-object p0, v1, Lcom/android/server/healthconnect/jarjar/protobuf/MapEntryLite$Metadata;->keyType:Lcom/android/server/healthconnect/jarjar/protobuf/WireFormat$FieldType;

    .line 12
    .line 13
    iput-object p1, v1, Lcom/android/server/healthconnect/jarjar/protobuf/MapEntryLite$Metadata;->defaultKey:Ljava/lang/Object;

    .line 14
    .line 15
    iput-object p2, v1, Lcom/android/server/healthconnect/jarjar/protobuf/MapEntryLite$Metadata;->valueType:Lcom/android/server/healthconnect/jarjar/protobuf/WireFormat$FieldType;

    .line 16
    .line 17
    iput-object p3, v1, Lcom/android/server/healthconnect/jarjar/protobuf/MapEntryLite$Metadata;->defaultValue:Ljava/lang/Object;

    .line 18
    .line 19
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 20
    .line 21
    .line 22
    iput-object v1, v0, Lcom/android/server/healthconnect/jarjar/protobuf/MapEntryLite;->metadata:Lcom/android/server/healthconnect/jarjar/protobuf/MapEntryLite$Metadata;

    .line 23
    .line 24
    iput-object p1, v0, Lcom/android/server/healthconnect/jarjar/protobuf/MapEntryLite;->key:Ljava/lang/Object;

    .line 25
    .line 26
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 27
    .line 28
    .line 29
    return-object v0
.end method
