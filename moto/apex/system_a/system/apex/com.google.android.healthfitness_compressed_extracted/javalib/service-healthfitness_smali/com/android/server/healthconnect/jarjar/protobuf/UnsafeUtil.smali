.class public abstract Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# static fields
.field public static final BYTE_ARRAY_BASE_OFFSET:J

.field public static final HAS_UNSAFE_ARRAY_OPERATIONS:Z

.field public static final HAS_UNSAFE_BYTEBUFFER_OPERATIONS:Z

.field public static final IS_BIG_ENDIAN:Z

.field public static final MEMORY_ACCESSOR:Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil$JvmMemoryAccessor;

.field public static final MEMORY_CLASS:Ljava/lang/Class;

.field public static final UNSAFE:Lsun/misc/Unsafe;


# direct methods
.method static constructor <clinit>()V
    .registers 13

    .line 1
    const/4 v0, 0x0

    .line 2
    :try_start_1
    new-instance v1, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil$1;

    .line 3
    .line 4
    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    .line 5
    .line 6
    .line 7
    invoke-static {v1}, Ljava/security/AccessController;->doPrivileged(Ljava/security/PrivilegedExceptionAction;)Ljava/lang/Object;

    .line 8
    .line 9
    .line 10
    move-result-object v1

    .line 11
    check-cast v1, Lsun/misc/Unsafe;
    :try_end_c
    .catchall {:try_start_1 .. :try_end_c} :catchall_d

    .line 12
    .line 13
    goto :goto_e

    .line 14
    :catchall_d
    move-object v1, v0

    .line 15
    :goto_e
    sput-object v1, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    .line 16
    .line 17
    sget-object v2, Lcom/android/server/healthconnect/jarjar/protobuf/Android;->MEMORY_CLASS:Ljava/lang/Class;

    .line 18
    .line 19
    sput-object v2, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->MEMORY_CLASS:Ljava/lang/Class;

    .line 20
    .line 21
    sget-object v2, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    .line 22
    .line 23
    invoke-static {v2}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->determineAndroidSupportByAddressSize(Ljava/lang/Class;)Z

    .line 24
    .line 25
    .line 26
    move-result v2

    .line 27
    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    .line 28
    .line 29
    invoke-static {v3}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->determineAndroidSupportByAddressSize(Ljava/lang/Class;)Z

    .line 30
    .line 31
    .line 32
    move-result v3

    .line 33
    if-nez v1, :cond_23

    .line 34
    .line 35
    goto :goto_41

    .line 36
    :cond_23
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/protobuf/Android;->isOnAndroidDevice()Z

    .line 37
    .line 38
    .line 39
    move-result v4

    .line 40
    if-eqz v4, :cond_3b

    .line 41
    .line 42
    if-eqz v2, :cond_32

    .line 43
    .line 44
    new-instance v0, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil$JvmMemoryAccessor;

    .line 45
    .line 46
    const/4 v2, 0x2

    .line 47
    invoke-direct {v0, v1, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil$JvmMemoryAccessor;-><init>(Lsun/misc/Unsafe;I)V

    .line 48
    .line 49
    .line 50
    goto :goto_41

    .line 51
    :cond_32
    if-eqz v3, :cond_41

    .line 52
    .line 53
    new-instance v0, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil$JvmMemoryAccessor;

    .line 54
    .line 55
    const/4 v2, 0x1

    .line 56
    invoke-direct {v0, v1, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil$JvmMemoryAccessor;-><init>(Lsun/misc/Unsafe;I)V

    .line 57
    .line 58
    .line 59
    goto :goto_41

    .line 60
    :cond_3b
    new-instance v0, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil$JvmMemoryAccessor;

    .line 61
    .line 62
    const/4 v2, 0x0

    .line 63
    invoke-direct {v0, v1, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil$JvmMemoryAccessor;-><init>(Lsun/misc/Unsafe;I)V

    .line 64
    .line 65
    .line 66
    :cond_41
    :goto_41
    sput-object v0, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->MEMORY_ACCESSOR:Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil$JvmMemoryAccessor;

    .line 67
    .line 68
    const/4 v1, 0x0

    .line 69
    if-nez v0, :cond_49

    .line 70
    .line 71
    move v2, v1

    .line 72
    goto/16 :goto_ef

    .line 73
    .line 74
    :cond_49
    iget v2, v0, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil$JvmMemoryAccessor;->$r8$classId:I

    .line 75
    .line 76
    packed-switch v2, :pswitch_data_1dc

    .line 77
    .line 78
    .line 79
    :pswitch_4e
    const/4 v2, 0x0

    .line 80
    goto/16 :goto_ef

    .line 81
    .line 82
    :pswitch_51
    const-string v2, "copyMemory"

    .line 83
    .line 84
    const-string v3, "getLong"

    .line 85
    .line 86
    const-class v4, Ljava/lang/Object;

    .line 87
    .line 88
    iget-object v5, v0, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil$JvmMemoryAccessor;->unsafe:Lsun/misc/Unsafe;

    .line 89
    .line 90
    const/4 v6, 0x0

    .line 91
    if-nez v5, :cond_5e

    .line 92
    .line 93
    goto/16 :goto_e8

    .line 94
    .line 95
    :cond_5e
    :try_start_5e
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 96
    .line 97
    .line 98
    move-result-object v5

    .line 99
    const-string v7, "objectFieldOffset"

    .line 100
    .line 101
    const/4 v8, 0x1

    .line 102
    new-array v9, v8, [Ljava/lang/Class;

    .line 103
    .line 104
    const-class v10, Ljava/lang/reflect/Field;

    .line 105
    .line 106
    aput-object v10, v9, v6

    .line 107
    .line 108
    invoke-virtual {v5, v7, v9}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    .line 109
    .line 110
    .line 111
    const/4 v7, 0x2

    .line 112
    new-array v9, v7, [Ljava/lang/Class;

    .line 113
    .line 114
    aput-object v4, v9, v6

    .line 115
    .line 116
    sget-object v10, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    .line 117
    .line 118
    aput-object v10, v9, v8

    .line 119
    .line 120
    invoke-virtual {v5, v3, v9}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    .line 121
    .line 122
    .line 123
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->bufferAddressField()Ljava/lang/reflect/Field;

    .line 124
    .line 125
    .line 126
    move-result-object v5
    :try_end_7e
    .catchall {:try_start_5e .. :try_end_7e} :catchall_ea

    .line 127
    if-nez v5, :cond_81

    .line 128
    .line 129
    goto :goto_e8

    .line 130
    :cond_81
    :try_start_81
    iget-object v5, v0, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil$JvmMemoryAccessor;->unsafe:Lsun/misc/Unsafe;

    .line 131
    .line 132
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 133
    .line 134
    .line 135
    move-result-object v5

    .line 136
    const-string v9, "getByte"

    .line 137
    .line 138
    new-array v11, v8, [Ljava/lang/Class;

    .line 139
    .line 140
    aput-object v10, v11, v6

    .line 141
    .line 142
    invoke-virtual {v5, v9, v11}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    .line 143
    .line 144
    .line 145
    const-string v9, "putByte"

    .line 146
    .line 147
    new-array v11, v7, [Ljava/lang/Class;

    .line 148
    .line 149
    aput-object v10, v11, v6

    .line 150
    .line 151
    sget-object v12, Ljava/lang/Byte;->TYPE:Ljava/lang/Class;

    .line 152
    .line 153
    aput-object v12, v11, v8

    .line 154
    .line 155
    invoke-virtual {v5, v9, v11}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    .line 156
    .line 157
    .line 158
    const-string v9, "getInt"

    .line 159
    .line 160
    new-array v11, v8, [Ljava/lang/Class;

    .line 161
    .line 162
    aput-object v10, v11, v6

    .line 163
    .line 164
    invoke-virtual {v5, v9, v11}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    .line 165
    .line 166
    .line 167
    const-string v9, "putInt"

    .line 168
    .line 169
    new-array v11, v7, [Ljava/lang/Class;

    .line 170
    .line 171
    aput-object v10, v11, v6

    .line 172
    .line 173
    sget-object v12, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    .line 174
    .line 175
    aput-object v12, v11, v8

    .line 176
    .line 177
    invoke-virtual {v5, v9, v11}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    .line 178
    .line 179
    .line 180
    new-array v9, v8, [Ljava/lang/Class;

    .line 181
    .line 182
    aput-object v10, v9, v6

    .line 183
    .line 184
    invoke-virtual {v5, v3, v9}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    .line 185
    .line 186
    .line 187
    const-string v3, "putLong"

    .line 188
    .line 189
    new-array v9, v7, [Ljava/lang/Class;

    .line 190
    .line 191
    aput-object v10, v9, v6

    .line 192
    .line 193
    aput-object v10, v9, v8

    .line 194
    .line 195
    invoke-virtual {v5, v3, v9}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    .line 196
    .line 197
    .line 198
    const/4 v3, 0x3

    .line 199
    new-array v9, v3, [Ljava/lang/Class;

    .line 200
    .line 201
    aput-object v10, v9, v6

    .line 202
    .line 203
    aput-object v10, v9, v8

    .line 204
    .line 205
    aput-object v10, v9, v7

    .line 206
    .line 207
    invoke-virtual {v5, v2, v9}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    .line 208
    .line 209
    .line 210
    const/4 v9, 0x5

    .line 211
    new-array v9, v9, [Ljava/lang/Class;

    .line 212
    .line 213
    aput-object v4, v9, v6

    .line 214
    .line 215
    aput-object v10, v9, v8

    .line 216
    .line 217
    aput-object v4, v9, v7

    .line 218
    .line 219
    aput-object v10, v9, v3

    .line 220
    .line 221
    const/4 v3, 0x4

    .line 222
    aput-object v10, v9, v3

    .line 223
    .line 224
    invoke-virtual {v5, v2, v9}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    :try_end_e2
    .catchall {:try_start_81 .. :try_end_e2} :catchall_e4

    .line 225
    .line 226
    .line 227
    move v2, v8

    .line 228
    goto :goto_ef

    .line 229
    :catchall_e4
    move-exception v2

    .line 230
    invoke-static {v2}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->access$000(Ljava/lang/Throwable;)V

    .line 231
    .line 232
    .line 233
    :goto_e8
    move v2, v6

    .line 234
    goto :goto_ef

    .line 235
    :catchall_ea
    move-exception v2

    .line 236
    invoke-static {v2}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->access$000(Ljava/lang/Throwable;)V

    .line 237
    .line 238
    .line 239
    goto :goto_e8

    .line 240
    :goto_ef
    sput-boolean v2, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->HAS_UNSAFE_BYTEBUFFER_OPERATIONS:Z

    .line 241
    .line 242
    if-nez v0, :cond_f6

    .line 243
    .line 244
    move v2, v1

    .line 245
    goto/16 :goto_187

    .line 246
    .line 247
    :cond_f6
    iget v2, v0, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil$JvmMemoryAccessor;->$r8$classId:I

    .line 248
    .line 249
    packed-switch v2, :pswitch_data_1e4

    .line 250
    .line 251
    .line 252
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil$JvmMemoryAccessor;->supportsUnsafeArrayOperations$com$android$server$healthconnect$jarjar$protobuf$UnsafeUtil$MemoryAccessor()Z

    .line 253
    .line 254
    .line 255
    move-result v2

    .line 256
    goto/16 :goto_187

    .line 257
    .line 258
    :pswitch_101
    const-class v2, Ljava/lang/Object;

    .line 259
    .line 260
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil$JvmMemoryAccessor;->supportsUnsafeArrayOperations$com$android$server$healthconnect$jarjar$protobuf$UnsafeUtil$MemoryAccessor()Z

    .line 261
    .line 262
    .line 263
    move-result v3

    .line 264
    const/4 v4, 0x0

    .line 265
    if-nez v3, :cond_10d

    .line 266
    .line 267
    :goto_10a
    move v2, v4

    .line 268
    goto/16 :goto_187

    .line 269
    .line 270
    :cond_10d
    :try_start_10d
    iget-object v3, v0, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil$JvmMemoryAccessor;->unsafe:Lsun/misc/Unsafe;

    .line 271
    .line 272
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 273
    .line 274
    .line 275
    move-result-object v3

    .line 276
    const-string v5, "getByte"

    .line 277
    .line 278
    const/4 v6, 0x2

    .line 279
    new-array v7, v6, [Ljava/lang/Class;

    .line 280
    .line 281
    aput-object v2, v7, v4

    .line 282
    .line 283
    sget-object v8, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    .line 284
    .line 285
    const/4 v9, 0x1

    .line 286
    aput-object v8, v7, v9

    .line 287
    .line 288
    invoke-virtual {v3, v5, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    .line 289
    .line 290
    .line 291
    const-string v5, "putByte"

    .line 292
    .line 293
    const/4 v7, 0x3

    .line 294
    new-array v10, v7, [Ljava/lang/Class;

    .line 295
    .line 296
    aput-object v2, v10, v4

    .line 297
    .line 298
    aput-object v8, v10, v9

    .line 299
    .line 300
    sget-object v11, Ljava/lang/Byte;->TYPE:Ljava/lang/Class;

    .line 301
    .line 302
    aput-object v11, v10, v6

    .line 303
    .line 304
    invoke-virtual {v3, v5, v10}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    .line 305
    .line 306
    .line 307
    const-string v5, "getBoolean"

    .line 308
    .line 309
    new-array v10, v6, [Ljava/lang/Class;

    .line 310
    .line 311
    aput-object v2, v10, v4

    .line 312
    .line 313
    aput-object v8, v10, v9

    .line 314
    .line 315
    invoke-virtual {v3, v5, v10}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    .line 316
    .line 317
    .line 318
    const-string v5, "putBoolean"

    .line 319
    .line 320
    new-array v10, v7, [Ljava/lang/Class;

    .line 321
    .line 322
    aput-object v2, v10, v4

    .line 323
    .line 324
    aput-object v8, v10, v9

    .line 325
    .line 326
    sget-object v11, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    .line 327
    .line 328
    aput-object v11, v10, v6

    .line 329
    .line 330
    invoke-virtual {v3, v5, v10}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    .line 331
    .line 332
    .line 333
    const-string v5, "getFloat"

    .line 334
    .line 335
    new-array v10, v6, [Ljava/lang/Class;

    .line 336
    .line 337
    aput-object v2, v10, v4

    .line 338
    .line 339
    aput-object v8, v10, v9

    .line 340
    .line 341
    invoke-virtual {v3, v5, v10}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    .line 342
    .line 343
    .line 344
    const-string v5, "putFloat"

    .line 345
    .line 346
    new-array v10, v7, [Ljava/lang/Class;

    .line 347
    .line 348
    aput-object v2, v10, v4

    .line 349
    .line 350
    aput-object v8, v10, v9

    .line 351
    .line 352
    sget-object v11, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    .line 353
    .line 354
    aput-object v11, v10, v6

    .line 355
    .line 356
    invoke-virtual {v3, v5, v10}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    .line 357
    .line 358
    .line 359
    const-string v5, "getDouble"

    .line 360
    .line 361
    new-array v10, v6, [Ljava/lang/Class;

    .line 362
    .line 363
    aput-object v2, v10, v4

    .line 364
    .line 365
    aput-object v8, v10, v9

    .line 366
    .line 367
    invoke-virtual {v3, v5, v10}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    .line 368
    .line 369
    .line 370
    const-string v5, "putDouble"

    .line 371
    .line 372
    new-array v7, v7, [Ljava/lang/Class;

    .line 373
    .line 374
    aput-object v2, v7, v4

    .line 375
    .line 376
    aput-object v8, v7, v9

    .line 377
    .line 378
    sget-object v2, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    .line 379
    .line 380
    aput-object v2, v7, v6

    .line 381
    .line 382
    invoke-virtual {v3, v5, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    :try_end_180
    .catchall {:try_start_10d .. :try_end_180} :catchall_182

    .line 383
    .line 384
    .line 385
    move v2, v9

    .line 386
    goto :goto_187

    .line 387
    :catchall_182
    move-exception v2

    .line 388
    invoke-static {v2}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->access$000(Ljava/lang/Throwable;)V

    .line 389
    .line 390
    .line 391
    goto :goto_10a

    .line 392
    :goto_187
    sput-boolean v2, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->HAS_UNSAFE_ARRAY_OPERATIONS:Z

    .line 393
    .line 394
    const-class v2, [B

    .line 395
    .line 396
    invoke-static {v2}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->arrayBaseOffset(Ljava/lang/Class;)I

    .line 397
    .line 398
    .line 399
    move-result v2

    .line 400
    int-to-long v2, v2

    .line 401
    sput-wide v2, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->BYTE_ARRAY_BASE_OFFSET:J

    .line 402
    .line 403
    const-class v2, [Z

    .line 404
    .line 405
    invoke-static {v2}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->arrayBaseOffset(Ljava/lang/Class;)I

    .line 406
    .line 407
    .line 408
    invoke-static {v2}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->arrayIndexScale(Ljava/lang/Class;)V

    .line 409
    .line 410
    .line 411
    const-class v2, [I

    .line 412
    .line 413
    invoke-static {v2}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->arrayBaseOffset(Ljava/lang/Class;)I

    .line 414
    .line 415
    .line 416
    invoke-static {v2}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->arrayIndexScale(Ljava/lang/Class;)V

    .line 417
    .line 418
    .line 419
    const-class v2, [J

    .line 420
    .line 421
    invoke-static {v2}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->arrayBaseOffset(Ljava/lang/Class;)I

    .line 422
    .line 423
    .line 424
    invoke-static {v2}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->arrayIndexScale(Ljava/lang/Class;)V

    .line 425
    .line 426
    .line 427
    const-class v2, [F

    .line 428
    .line 429
    invoke-static {v2}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->arrayBaseOffset(Ljava/lang/Class;)I

    .line 430
    .line 431
    .line 432
    invoke-static {v2}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->arrayIndexScale(Ljava/lang/Class;)V

    .line 433
    .line 434
    .line 435
    const-class v2, [D

    .line 436
    .line 437
    invoke-static {v2}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->arrayBaseOffset(Ljava/lang/Class;)I

    .line 438
    .line 439
    .line 440
    invoke-static {v2}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->arrayIndexScale(Ljava/lang/Class;)V

    .line 441
    .line 442
    .line 443
    const-class v2, [Ljava/lang/Object;

    .line 444
    .line 445
    invoke-static {v2}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->arrayBaseOffset(Ljava/lang/Class;)I

    .line 446
    .line 447
    .line 448
    invoke-static {v2}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->arrayIndexScale(Ljava/lang/Class;)V

    .line 449
    .line 450
    .line 451
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->bufferAddressField()Ljava/lang/reflect/Field;

    .line 452
    .line 453
    .line 454
    move-result-object v2

    .line 455
    if-eqz v2, :cond_1d0

    .line 456
    .line 457
    if-nez v0, :cond_1cb

    .line 458
    .line 459
    goto :goto_1d0

    .line 460
    :cond_1cb
    iget-object v0, v0, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil$JvmMemoryAccessor;->unsafe:Lsun/misc/Unsafe;

    .line 461
    .line 462
    invoke-virtual {v0, v2}, Lsun/misc/Unsafe;->objectFieldOffset(Ljava/lang/reflect/Field;)J

    .line 463
    .line 464
    .line 465
    :cond_1d0
    :goto_1d0
    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    .line 466
    .line 467
    .line 468
    move-result-object v0

    .line 469
    sget-object v2, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    .line 470
    .line 471
    if-ne v0, v2, :cond_1d9

    .line 472
    .line 473
    const/4 v1, 0x1

    .line 474
    :cond_1d9
    sput-boolean v1, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->IS_BIG_ENDIAN:Z

    .line 475
    .line 476
    return-void

    .line 477
    :pswitch_data_1dc
    .packed-switch 0x0
        :pswitch_51
        :pswitch_4e
    .end packed-switch

    .line 478
    .line 479
    .line 480
    .line 481
    .line 482
    .line 483
    .line 484
    .line 485
    :pswitch_data_1e4
    .packed-switch 0x0
        :pswitch_101
    .end packed-switch
.end method

.method public static access$000(Ljava/lang/Throwable;)V
    .registers 5

    .line 1
    const-class v0, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    invoke-static {v0}, Ljava/util/logging/Logger;->getLogger(Ljava/lang/String;)Ljava/util/logging/Logger;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    sget-object v1, Ljava/util/logging/Level;->WARNING:Ljava/util/logging/Level;

    .line 12
    .line 13
    new-instance v2, Ljava/lang/StringBuilder;

    .line 14
    .line 15
    const-string v3, "platform method missing - proto runtime falling back to safer methods: "

    .line 16
    .line 17
    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 18
    .line 19
    .line 20
    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 21
    .line 22
    .line 23
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 24
    .line 25
    .line 26
    move-result-object p0

    .line 27
    invoke-virtual {v0, v1, p0}, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;)V

    .line 28
    .line 29
    .line 30
    return-void
.end method

.method public static allocateInstance(Ljava/lang/Class;)Ljava/lang/Object;
    .registers 2

    .line 1
    :try_start_0
    sget-object v0, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->UNSAFE:Lsun/misc/Unsafe;

    .line 2
    .line 3
    invoke-virtual {v0, p0}, Lsun/misc/Unsafe;->allocateInstance(Ljava/lang/Class;)Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object p0
    :try_end_6
    .catch Ljava/lang/InstantiationException; {:try_start_0 .. :try_end_6} :catch_7

    .line 7
    return-object p0

    .line 8
    :catch_7
    move-exception p0

    .line 9
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 10
    .line 11
    invoke-direct {v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    .line 12
    .line 13
    .line 14
    throw v0
.end method

.method public static arrayBaseOffset(Ljava/lang/Class;)I
    .registers 2

    .line 1
    sget-boolean v0, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->HAS_UNSAFE_ARRAY_OPERATIONS:Z

    .line 2
    .line 3
    if-eqz v0, :cond_d

    .line 4
    .line 5
    sget-object v0, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->MEMORY_ACCESSOR:Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil$JvmMemoryAccessor;

    .line 6
    .line 7
    iget-object v0, v0, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil$JvmMemoryAccessor;->unsafe:Lsun/misc/Unsafe;

    .line 8
    .line 9
    invoke-virtual {v0, p0}, Lsun/misc/Unsafe;->arrayBaseOffset(Ljava/lang/Class;)I

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0

    .line 14
    :cond_d
    const/4 p0, -0x1

    .line 15
    return p0
.end method

.method public static arrayIndexScale(Ljava/lang/Class;)V
    .registers 2

    .line 1
    sget-boolean v0, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->HAS_UNSAFE_ARRAY_OPERATIONS:Z

    .line 2
    .line 3
    if-eqz v0, :cond_b

    .line 4
    .line 5
    sget-object v0, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->MEMORY_ACCESSOR:Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil$JvmMemoryAccessor;

    .line 6
    .line 7
    iget-object v0, v0, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil$JvmMemoryAccessor;->unsafe:Lsun/misc/Unsafe;

    .line 8
    .line 9
    invoke-virtual {v0, p0}, Lsun/misc/Unsafe;->arrayIndexScale(Ljava/lang/Class;)I

    .line 10
    .line 11
    .line 12
    :cond_b
    return-void
.end method

.method public static bufferAddressField()Ljava/lang/reflect/Field;
    .registers 4

    .line 1
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/protobuf/Android;->isOnAndroidDevice()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    const/4 v1, 0x0

    .line 6
    if-eqz v0, :cond_14

    .line 7
    .line 8
    const-class v0, Ljava/nio/Buffer;

    .line 9
    .line 10
    const-string v2, "effectiveDirectAddress"

    .line 11
    .line 12
    :try_start_b
    invoke-virtual {v0, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    .line 13
    .line 14
    .line 15
    move-result-object v0
    :try_end_f
    .catchall {:try_start_b .. :try_end_f} :catchall_10

    .line 16
    goto :goto_11

    .line 17
    :catchall_10
    move-object v0, v1

    .line 18
    :goto_11
    if-eqz v0, :cond_14

    .line 19
    .line 20
    return-object v0

    .line 21
    :cond_14
    const-class v0, Ljava/nio/Buffer;

    .line 22
    .line 23
    const-string v2, "address"

    .line 24
    .line 25
    :try_start_18
    invoke-virtual {v0, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    .line 26
    .line 27
    .line 28
    move-result-object v0
    :try_end_1c
    .catchall {:try_start_18 .. :try_end_1c} :catchall_1d

    .line 29
    goto :goto_1e

    .line 30
    :catchall_1d
    move-object v0, v1

    .line 31
    :goto_1e
    if-eqz v0, :cond_29

    .line 32
    .line 33
    invoke-virtual {v0}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    .line 34
    .line 35
    .line 36
    move-result-object v2

    .line 37
    sget-object v3, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    .line 38
    .line 39
    if-ne v2, v3, :cond_29

    .line 40
    .line 41
    move-object v1, v0

    .line 42
    :cond_29
    return-object v1
.end method

.method public static determineAndroidSupportByAddressSize(Ljava/lang/Class;)Z
    .registers 11

    .line 1
    const-class v0, [B

    .line 2
    .line 3
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/protobuf/Android;->isOnAndroidDevice()Z

    .line 4
    .line 5
    .line 6
    move-result v1

    .line 7
    const/4 v2, 0x0

    .line 8
    if-nez v1, :cond_a

    .line 9
    .line 10
    return v2

    .line 11
    :cond_a
    :try_start_a
    sget-object v1, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->MEMORY_CLASS:Ljava/lang/Class;

    .line 12
    .line 13
    const-string v3, "peekLong"

    .line 14
    .line 15
    const/4 v4, 0x2

    .line 16
    new-array v5, v4, [Ljava/lang/Class;

    .line 17
    .line 18
    aput-object p0, v5, v2

    .line 19
    .line 20
    sget-object v6, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    .line 21
    .line 22
    const/4 v7, 0x1

    .line 23
    aput-object v6, v5, v7

    .line 24
    .line 25
    invoke-virtual {v1, v3, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    .line 26
    .line 27
    .line 28
    const-string v3, "pokeLong"

    .line 29
    .line 30
    const/4 v5, 0x3

    .line 31
    new-array v8, v5, [Ljava/lang/Class;

    .line 32
    .line 33
    aput-object p0, v8, v2

    .line 34
    .line 35
    sget-object v9, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    .line 36
    .line 37
    aput-object v9, v8, v7

    .line 38
    .line 39
    aput-object v6, v8, v4

    .line 40
    .line 41
    invoke-virtual {v1, v3, v8}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    .line 42
    .line 43
    .line 44
    const-string v3, "pokeInt"

    .line 45
    .line 46
    new-array v8, v5, [Ljava/lang/Class;

    .line 47
    .line 48
    aput-object p0, v8, v2

    .line 49
    .line 50
    sget-object v9, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    .line 51
    .line 52
    aput-object v9, v8, v7

    .line 53
    .line 54
    aput-object v6, v8, v4

    .line 55
    .line 56
    invoke-virtual {v1, v3, v8}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    .line 57
    .line 58
    .line 59
    const-string v3, "peekInt"

    .line 60
    .line 61
    new-array v8, v4, [Ljava/lang/Class;

    .line 62
    .line 63
    aput-object p0, v8, v2

    .line 64
    .line 65
    aput-object v6, v8, v7

    .line 66
    .line 67
    invoke-virtual {v1, v3, v8}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    .line 68
    .line 69
    .line 70
    const-string v3, "pokeByte"

    .line 71
    .line 72
    new-array v6, v4, [Ljava/lang/Class;

    .line 73
    .line 74
    aput-object p0, v6, v2

    .line 75
    .line 76
    sget-object v8, Ljava/lang/Byte;->TYPE:Ljava/lang/Class;

    .line 77
    .line 78
    aput-object v8, v6, v7

    .line 79
    .line 80
    invoke-virtual {v1, v3, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    .line 81
    .line 82
    .line 83
    const-string v3, "peekByte"

    .line 84
    .line 85
    new-array v6, v7, [Ljava/lang/Class;

    .line 86
    .line 87
    aput-object p0, v6, v2

    .line 88
    .line 89
    invoke-virtual {v1, v3, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    .line 90
    .line 91
    .line 92
    const-string v3, "pokeByteArray"

    .line 93
    .line 94
    const/4 v6, 0x4

    .line 95
    new-array v8, v6, [Ljava/lang/Class;

    .line 96
    .line 97
    aput-object p0, v8, v2

    .line 98
    .line 99
    aput-object v0, v8, v7

    .line 100
    .line 101
    aput-object v9, v8, v4

    .line 102
    .line 103
    aput-object v9, v8, v5

    .line 104
    .line 105
    invoke-virtual {v1, v3, v8}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    .line 106
    .line 107
    .line 108
    const-string v3, "peekByteArray"

    .line 109
    .line 110
    new-array v6, v6, [Ljava/lang/Class;

    .line 111
    .line 112
    aput-object p0, v6, v2

    .line 113
    .line 114
    aput-object v0, v6, v7

    .line 115
    .line 116
    aput-object v9, v6, v4

    .line 117
    .line 118
    aput-object v9, v6, v5

    .line 119
    .line 120
    invoke-virtual {v1, v3, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    :try_end_7a
    .catchall {:try_start_a .. :try_end_7a} :catchall_7b

    .line 121
    .line 122
    .line 123
    return v7

    .line 124
    :catchall_7b
    return v2
.end method

.method public static getByte([BJ)B
    .registers 5

    .line 1
    sget-wide v0, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->BYTE_ARRAY_BASE_OFFSET:J

    .line 2
    .line 3
    add-long/2addr v0, p1

    .line 4
    sget-object p1, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->MEMORY_ACCESSOR:Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil$JvmMemoryAccessor;

    .line 5
    .line 6
    iget p2, p1, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil$JvmMemoryAccessor;->$r8$classId:I

    .line 7
    .line 8
    packed-switch p2, :pswitch_data_2e

    .line 9
    .line 10
    .line 11
    sget-boolean p1, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->IS_BIG_ENDIAN:Z

    .line 12
    .line 13
    if-eqz p1, :cond_13

    .line 14
    .line 15
    invoke-static {p0, v0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getByteBigEndian(Ljava/lang/Object;J)B

    .line 16
    .line 17
    .line 18
    move-result p0

    .line 19
    goto :goto_2c

    .line 20
    :cond_13
    invoke-static {p0, v0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getByteLittleEndian(Ljava/lang/Object;J)B

    .line 21
    .line 22
    .line 23
    move-result p0

    .line 24
    goto :goto_2c

    .line 25
    :pswitch_18
    sget-boolean p1, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->IS_BIG_ENDIAN:Z

    .line 26
    .line 27
    if-eqz p1, :cond_21

    .line 28
    .line 29
    invoke-static {p0, v0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getByteBigEndian(Ljava/lang/Object;J)B

    .line 30
    .line 31
    .line 32
    move-result p0

    .line 33
    goto :goto_2c

    .line 34
    :cond_21
    invoke-static {p0, v0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getByteLittleEndian(Ljava/lang/Object;J)B

    .line 35
    .line 36
    .line 37
    move-result p0

    .line 38
    goto :goto_2c

    .line 39
    :pswitch_26
    iget-object p1, p1, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil$JvmMemoryAccessor;->unsafe:Lsun/misc/Unsafe;

    .line 40
    .line 41
    invoke-virtual {p1, p0, v0, v1}, Lsun/misc/Unsafe;->getByte(Ljava/lang/Object;J)B

    .line 42
    .line 43
    .line 44
    move-result p0

    .line 45
    :goto_2c
    return p0

    .line 46
    nop

    .line 47
    :pswitch_data_2e
    .packed-switch 0x0
        :pswitch_26
        :pswitch_18
    .end packed-switch
.end method

.method public static getByteBigEndian(Ljava/lang/Object;J)B
    .registers 5

    .line 1
    const-wide/16 v0, -0x4

    .line 2
    .line 3
    and-long/2addr v0, p1

    .line 4
    invoke-static {p0, v0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    .line 5
    .line 6
    .line 7
    move-result p0

    .line 8
    not-long p1, p1

    .line 9
    const-wide/16 v0, 0x3

    .line 10
    .line 11
    and-long/2addr p1, v0

    .line 12
    const/4 v0, 0x3

    .line 13
    shl-long/2addr p1, v0

    .line 14
    long-to-int p1, p1

    .line 15
    ushr-int/2addr p0, p1

    .line 16
    and-int/lit16 p0, p0, 0xff

    .line 17
    .line 18
    int-to-byte p0, p0

    .line 19
    return p0
.end method

.method public static getByteLittleEndian(Ljava/lang/Object;J)B
    .registers 5

    .line 1
    const-wide/16 v0, -0x4

    .line 2
    .line 3
    and-long/2addr v0, p1

    .line 4
    invoke-static {p0, v0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    .line 5
    .line 6
    .line 7
    move-result p0

    .line 8
    const-wide/16 v0, 0x3

    .line 9
    .line 10
    and-long/2addr p1, v0

    .line 11
    const/4 v0, 0x3

    .line 12
    shl-long/2addr p1, v0

    .line 13
    long-to-int p1, p1

    .line 14
    ushr-int/2addr p0, p1

    .line 15
    and-int/lit16 p0, p0, 0xff

    .line 16
    .line 17
    int-to-byte p0, p0

    .line 18
    return p0
.end method

.method public static getInt(Ljava/lang/Object;J)I
    .registers 4

    .line 1
    sget-object v0, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->MEMORY_ACCESSOR:Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil$JvmMemoryAccessor;

    .line 2
    .line 3
    iget-object v0, v0, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil$JvmMemoryAccessor;->unsafe:Lsun/misc/Unsafe;

    .line 4
    .line 5
    invoke-virtual {v0, p0, p1, p2}, Lsun/misc/Unsafe;->getInt(Ljava/lang/Object;J)I

    .line 6
    .line 7
    .line 8
    move-result p0

    .line 9
    return p0
.end method

.method public static getLong(Ljava/lang/Object;J)J
    .registers 4

    .line 1
    sget-object v0, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->MEMORY_ACCESSOR:Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil$JvmMemoryAccessor;

    .line 2
    .line 3
    iget-object v0, v0, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil$JvmMemoryAccessor;->unsafe:Lsun/misc/Unsafe;

    .line 4
    .line 5
    invoke-virtual {v0, p0, p1, p2}, Lsun/misc/Unsafe;->getLong(Ljava/lang/Object;J)J

    .line 6
    .line 7
    .line 8
    move-result-wide p0

    .line 9
    return-wide p0
.end method

.method public static getObject(Ljava/lang/Object;J)Ljava/lang/Object;
    .registers 4

    .line 1
    sget-object v0, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->MEMORY_ACCESSOR:Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil$JvmMemoryAccessor;

    .line 2
    .line 3
    iget-object v0, v0, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil$JvmMemoryAccessor;->unsafe:Lsun/misc/Unsafe;

    .line 4
    .line 5
    invoke-virtual {v0, p0, p1, p2}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    return-object p0
.end method

.method public static putByte([BJB)V
    .registers 6

    .line 1
    sget-wide v0, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->BYTE_ARRAY_BASE_OFFSET:J

    .line 2
    .line 3
    add-long/2addr v0, p1

    .line 4
    sget-object p1, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->MEMORY_ACCESSOR:Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil$JvmMemoryAccessor;

    .line 5
    .line 6
    iget p2, p1, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil$JvmMemoryAccessor;->$r8$classId:I

    .line 7
    .line 8
    packed-switch p2, :pswitch_data_28

    .line 9
    .line 10
    .line 11
    sget-boolean p1, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->IS_BIG_ENDIAN:Z

    .line 12
    .line 13
    if-eqz p1, :cond_12

    .line 14
    .line 15
    invoke-static {p0, v0, v1, p3}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->putByteBigEndian(Ljava/lang/Object;JB)V

    .line 16
    .line 17
    .line 18
    goto :goto_27

    .line 19
    :cond_12
    invoke-static {p0, v0, v1, p3}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->putByteLittleEndian(Ljava/lang/Object;JB)V

    .line 20
    .line 21
    .line 22
    goto :goto_27

    .line 23
    :pswitch_16
    sget-boolean p1, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->IS_BIG_ENDIAN:Z

    .line 24
    .line 25
    if-eqz p1, :cond_1e

    .line 26
    .line 27
    invoke-static {p0, v0, v1, p3}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->putByteBigEndian(Ljava/lang/Object;JB)V

    .line 28
    .line 29
    .line 30
    goto :goto_27

    .line 31
    :cond_1e
    invoke-static {p0, v0, v1, p3}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->putByteLittleEndian(Ljava/lang/Object;JB)V

    .line 32
    .line 33
    .line 34
    goto :goto_27

    .line 35
    :pswitch_22
    iget-object p1, p1, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil$JvmMemoryAccessor;->unsafe:Lsun/misc/Unsafe;

    .line 36
    .line 37
    invoke-virtual {p1, p0, v0, v1, p3}, Lsun/misc/Unsafe;->putByte(Ljava/lang/Object;JB)V

    .line 38
    .line 39
    .line 40
    :goto_27
    return-void

    .line 41
    :pswitch_data_28
    .packed-switch 0x0
        :pswitch_22
        :pswitch_16
    .end packed-switch
.end method

.method public static putByteBigEndian(Ljava/lang/Object;JB)V
    .registers 8

    .line 1
    const-wide/16 v0, -0x4

    .line 2
    .line 3
    and-long/2addr v0, p1

    .line 4
    invoke-static {p0, v0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    .line 5
    .line 6
    .line 7
    move-result v2

    .line 8
    long-to-int p1, p1

    .line 9
    not-int p1, p1

    .line 10
    and-int/lit8 p1, p1, 0x3

    .line 11
    .line 12
    shl-int/lit8 p1, p1, 0x3

    .line 13
    .line 14
    const/16 p2, 0xff

    .line 15
    .line 16
    shl-int v3, p2, p1

    .line 17
    .line 18
    not-int v3, v3

    .line 19
    and-int/2addr v2, v3

    .line 20
    and-int/2addr p2, p3

    .line 21
    shl-int p1, p2, p1

    .line 22
    .line 23
    or-int/2addr p1, v2

    .line 24
    invoke-static {p0, v0, v1, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->putInt(Ljava/lang/Object;JI)V

    .line 25
    .line 26
    .line 27
    return-void
.end method

.method public static putByteLittleEndian(Ljava/lang/Object;JB)V
    .registers 8

    .line 1
    const-wide/16 v0, -0x4

    .line 2
    .line 3
    and-long/2addr v0, p1

    .line 4
    invoke-static {p0, v0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getInt(Ljava/lang/Object;J)I

    .line 5
    .line 6
    .line 7
    move-result v2

    .line 8
    long-to-int p1, p1

    .line 9
    and-int/lit8 p1, p1, 0x3

    .line 10
    .line 11
    shl-int/lit8 p1, p1, 0x3

    .line 12
    .line 13
    const/16 p2, 0xff

    .line 14
    .line 15
    shl-int v3, p2, p1

    .line 16
    .line 17
    not-int v3, v3

    .line 18
    and-int/2addr v2, v3

    .line 19
    and-int/2addr p2, p3

    .line 20
    shl-int p1, p2, p1

    .line 21
    .line 22
    or-int/2addr p1, v2

    .line 23
    invoke-static {p0, v0, v1, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->putInt(Ljava/lang/Object;JI)V

    .line 24
    .line 25
    .line 26
    return-void
.end method

.method public static putInt(Ljava/lang/Object;JI)V
    .registers 5

    .line 1
    sget-object v0, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->MEMORY_ACCESSOR:Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil$JvmMemoryAccessor;

    .line 2
    .line 3
    iget-object v0, v0, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil$JvmMemoryAccessor;->unsafe:Lsun/misc/Unsafe;

    .line 4
    .line 5
    invoke-virtual {v0, p0, p1, p2, p3}, Lsun/misc/Unsafe;->putInt(Ljava/lang/Object;JI)V

    .line 6
    .line 7
    .line 8
    return-void
.end method

.method public static putLong(Ljava/lang/Object;JJ)V
    .registers 12

    .line 1
    sget-object v0, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->MEMORY_ACCESSOR:Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil$JvmMemoryAccessor;

    .line 2
    .line 3
    iget-object v1, v0, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil$JvmMemoryAccessor;->unsafe:Lsun/misc/Unsafe;

    .line 4
    .line 5
    move-object v2, p0

    .line 6
    move-wide v3, p1

    .line 7
    move-wide v5, p3

    .line 8
    invoke-virtual/range {v1 .. v6}, Lsun/misc/Unsafe;->putLong(Ljava/lang/Object;JJ)V

    .line 9
    .line 10
    .line 11
    return-void
.end method

.method public static putObject(Ljava/lang/Object;JLjava/lang/Object;)V
    .registers 5

    .line 1
    sget-object v0, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->MEMORY_ACCESSOR:Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil$JvmMemoryAccessor;

    .line 2
    .line 3
    iget-object v0, v0, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil$JvmMemoryAccessor;->unsafe:Lsun/misc/Unsafe;

    .line 4
    .line 5
    invoke-virtual {v0, p0, p1, p2, p3}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 6
    .line 7
    .line 8
    return-void
.end method
