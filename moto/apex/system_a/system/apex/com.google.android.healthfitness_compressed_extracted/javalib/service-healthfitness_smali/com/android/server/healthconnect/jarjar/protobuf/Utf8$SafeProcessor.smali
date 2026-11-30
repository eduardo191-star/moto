.class public final Lcom/android/server/healthconnect/jarjar/protobuf/Utf8$SafeProcessor;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# instance fields
.field public final synthetic $r8$classId:I


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    .line 1
    iput p1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/Utf8$SafeProcessor;->$r8$classId:I

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public static isNotTrailingByte(B)Z
    .registers 2

    .line 1
    const/16 v0, -0x41

    .line 2
    .line 3
    if-le p0, v0, :cond_6

    .line 4
    .line 5
    const/4 p0, 0x1

    .line 6
    return p0

    .line 7
    :cond_6
    const/4 p0, 0x0

    .line 8
    return p0
.end method

.method public static unsafeIncompleteStateFor([BIJI)I
    .registers 7

    .line 1
    if-eqz p4, :cond_27

    .line 2
    .line 3
    const/4 v0, 0x1

    .line 4
    if-eq p4, v0, :cond_1e

    .line 5
    .line 6
    const/4 v0, 0x2

    .line 7
    if-ne p4, v0, :cond_18

    .line 8
    .line 9
    invoke-static {p0, p2, p3}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getByte([BJ)B

    .line 10
    .line 11
    .line 12
    move-result p4

    .line 13
    const-wide/16 v0, 0x1

    .line 14
    .line 15
    add-long/2addr p2, v0

    .line 16
    invoke-static {p0, p2, p3}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getByte([BJ)B

    .line 17
    .line 18
    .line 19
    move-result p0

    .line 20
    invoke-static {p1, p4, p0}, Lcom/android/server/healthconnect/jarjar/protobuf/Utf8;->incompleteStateFor(III)I

    .line 21
    .line 22
    .line 23
    move-result p0

    .line 24
    return p0

    .line 25
    :cond_18
    new-instance p0, Ljava/lang/AssertionError;

    .line 26
    .line 27
    invoke-direct {p0}, Ljava/lang/AssertionError;-><init>()V

    .line 28
    .line 29
    .line 30
    throw p0

    .line 31
    :cond_1e
    invoke-static {p0, p2, p3}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getByte([BJ)B

    .line 32
    .line 33
    .line 34
    move-result p0

    .line 35
    invoke-static {p1, p0}, Lcom/android/server/healthconnect/jarjar/protobuf/Utf8;->incompleteStateFor(II)I

    .line 36
    .line 37
    .line 38
    move-result p0

    .line 39
    return p0

    .line 40
    :cond_27
    sget-object p0, Lcom/android/server/healthconnect/jarjar/protobuf/Utf8;->processor:Lcom/android/server/healthconnect/jarjar/protobuf/Utf8$SafeProcessor;

    .line 41
    .line 42
    const/16 p0, -0xc

    .line 43
    .line 44
    if-le p1, p0, :cond_2f

    .line 45
    .line 46
    const/4 p0, -0x1

    .line 47
    return p0

    .line 48
    :cond_2f
    return p1
.end method


# virtual methods
.method public final decodeUtf8([BII)Ljava/lang/String;
    .registers 13

    .line 1
    iget p0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/Utf8$SafeProcessor;->$r8$classId:I

    .line 2
    .line 3
    packed-switch p0, :pswitch_data_15a

    .line 4
    .line 5
    .line 6
    new-instance p0, Ljava/lang/String;

    .line 7
    .line 8
    sget-object v0, Lcom/android/server/healthconnect/jarjar/protobuf/Internal;->UTF_8:Ljava/nio/charset/Charset;

    .line 9
    .line 10
    invoke-direct {p0, p1, p2, p3, v0}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    .line 11
    .line 12
    .line 13
    const v1, 0xfffd

    .line 14
    .line 15
    .line 16
    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(I)I

    .line 17
    .line 18
    .line 19
    move-result v1

    .line 20
    if-gez v1, :cond_16

    .line 21
    .line 22
    goto :goto_25

    .line 23
    :cond_16
    invoke-virtual {p0, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    .line 24
    .line 25
    .line 26
    move-result-object v0

    .line 27
    add-int/2addr p3, p2

    .line 28
    invoke-static {p1, p2, p3}, Ljava/util/Arrays;->copyOfRange([BII)[B

    .line 29
    .line 30
    .line 31
    move-result-object p1

    .line 32
    invoke-static {v0, p1}, Ljava/util/Arrays;->equals([B[B)Z

    .line 33
    .line 34
    .line 35
    move-result p1

    .line 36
    if-eqz p1, :cond_26

    .line 37
    .line 38
    :goto_25
    return-object p0

    .line 39
    :cond_26
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->invalidUtf8()Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;

    .line 40
    .line 41
    .line 42
    move-result-object p0

    .line 43
    throw p0

    .line 44
    :pswitch_2b
    or-int p0, p2, p3

    .line 45
    .line 46
    array-length v0, p1

    .line 47
    sub-int/2addr v0, p2

    .line 48
    sub-int/2addr v0, p3

    .line 49
    or-int/2addr p0, v0

    .line 50
    if-ltz p0, :cond_13d

    .line 51
    .line 52
    add-int p0, p2, p3

    .line 53
    .line 54
    new-array p3, p3, [C

    .line 55
    .line 56
    const/4 v0, 0x0

    .line 57
    move v1, v0

    .line 58
    :goto_39
    if-ge p2, p0, :cond_48

    .line 59
    .line 60
    aget-byte v2, p1, p2

    .line 61
    .line 62
    if-ltz v2, :cond_48

    .line 63
    .line 64
    add-int/lit8 p2, p2, 0x1

    .line 65
    .line 66
    add-int/lit8 v3, v1, 0x1

    .line 67
    .line 68
    int-to-char v2, v2

    .line 69
    aput-char v2, p3, v1

    .line 70
    .line 71
    move v1, v3

    .line 72
    goto :goto_39

    .line 73
    :cond_48
    :goto_48
    if-ge p2, p0, :cond_137

    .line 74
    .line 75
    add-int/lit8 v2, p2, 0x1

    .line 76
    .line 77
    aget-byte v3, p1, p2

    .line 78
    .line 79
    if-ltz v3, :cond_67

    .line 80
    .line 81
    add-int/lit8 p2, v1, 0x1

    .line 82
    .line 83
    int-to-char v3, v3

    .line 84
    aput-char v3, p3, v1

    .line 85
    .line 86
    :goto_55
    if-ge v2, p0, :cond_64

    .line 87
    .line 88
    aget-byte v1, p1, v2

    .line 89
    .line 90
    if-ltz v1, :cond_64

    .line 91
    .line 92
    add-int/lit8 v2, v2, 0x1

    .line 93
    .line 94
    add-int/lit8 v3, p2, 0x1

    .line 95
    .line 96
    int-to-char v1, v1

    .line 97
    aput-char v1, p3, p2

    .line 98
    .line 99
    move p2, v3

    .line 100
    goto :goto_55

    .line 101
    :cond_64
    move v1, p2

    .line 102
    move p2, v2

    .line 103
    goto :goto_48

    .line 104
    :cond_67
    const/16 v4, -0x20

    .line 105
    .line 106
    if-ge v3, v4, :cond_93

    .line 107
    .line 108
    if-ge v2, p0, :cond_8e

    .line 109
    .line 110
    add-int/lit8 p2, p2, 0x2

    .line 111
    .line 112
    aget-byte v2, p1, v2

    .line 113
    .line 114
    add-int/lit8 v4, v1, 0x1

    .line 115
    .line 116
    const/16 v5, -0x3e

    .line 117
    .line 118
    if-lt v3, v5, :cond_89

    .line 119
    .line 120
    invoke-static {v2}, Lcom/android/server/healthconnect/jarjar/protobuf/Utf8$SafeProcessor;->isNotTrailingByte(B)Z

    .line 121
    .line 122
    .line 123
    move-result v5

    .line 124
    if-nez v5, :cond_89

    .line 125
    .line 126
    and-int/lit8 v3, v3, 0x1f

    .line 127
    .line 128
    shl-int/lit8 v3, v3, 0x6

    .line 129
    .line 130
    and-int/lit8 v2, v2, 0x3f

    .line 131
    .line 132
    or-int/2addr v2, v3

    .line 133
    int-to-char v2, v2

    .line 134
    aput-char v2, p3, v1

    .line 135
    .line 136
    move v1, v4

    .line 137
    goto :goto_48

    .line 138
    :cond_89
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->invalidUtf8()Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;

    .line 139
    .line 140
    .line 141
    move-result-object p0

    .line 142
    throw p0

    .line 143
    :cond_8e
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->invalidUtf8()Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;

    .line 144
    .line 145
    .line 146
    move-result-object p0

    .line 147
    throw p0

    .line 148
    :cond_93
    const/16 v5, -0x10

    .line 149
    .line 150
    if-ge v3, v5, :cond_d9

    .line 151
    .line 152
    add-int/lit8 v5, p0, -0x1

    .line 153
    .line 154
    if-ge v2, v5, :cond_d4

    .line 155
    .line 156
    add-int/lit8 v5, p2, 0x2

    .line 157
    .line 158
    aget-byte v2, p1, v2

    .line 159
    .line 160
    add-int/lit8 p2, p2, 0x3

    .line 161
    .line 162
    aget-byte v5, p1, v5

    .line 163
    .line 164
    add-int/lit8 v6, v1, 0x1

    .line 165
    .line 166
    invoke-static {v2}, Lcom/android/server/healthconnect/jarjar/protobuf/Utf8$SafeProcessor;->isNotTrailingByte(B)Z

    .line 167
    .line 168
    .line 169
    move-result v7

    .line 170
    if-nez v7, :cond_cf

    .line 171
    .line 172
    const/16 v7, -0x60

    .line 173
    .line 174
    if-ne v3, v4, :cond_b1

    .line 175
    .line 176
    if-lt v2, v7, :cond_cf

    .line 177
    .line 178
    :cond_b1
    const/16 v4, -0x13

    .line 179
    .line 180
    if-ne v3, v4, :cond_b7

    .line 181
    .line 182
    if-ge v2, v7, :cond_cf

    .line 183
    .line 184
    :cond_b7
    invoke-static {v5}, Lcom/android/server/healthconnect/jarjar/protobuf/Utf8$SafeProcessor;->isNotTrailingByte(B)Z

    .line 185
    .line 186
    .line 187
    move-result v4

    .line 188
    if-nez v4, :cond_cf

    .line 189
    .line 190
    and-int/lit8 v3, v3, 0xf

    .line 191
    .line 192
    shl-int/lit8 v3, v3, 0xc

    .line 193
    .line 194
    and-int/lit8 v2, v2, 0x3f

    .line 195
    .line 196
    shl-int/lit8 v2, v2, 0x6

    .line 197
    .line 198
    or-int/2addr v2, v3

    .line 199
    and-int/lit8 v3, v5, 0x3f

    .line 200
    .line 201
    or-int/2addr v2, v3

    .line 202
    int-to-char v2, v2

    .line 203
    aput-char v2, p3, v1

    .line 204
    .line 205
    move v1, v6

    .line 206
    goto/16 :goto_48

    .line 207
    .line 208
    :cond_cf
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->invalidUtf8()Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;

    .line 209
    .line 210
    .line 211
    move-result-object p0

    .line 212
    throw p0

    .line 213
    :cond_d4
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->invalidUtf8()Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;

    .line 214
    .line 215
    .line 216
    move-result-object p0

    .line 217
    throw p0

    .line 218
    :cond_d9
    add-int/lit8 v4, p0, -0x2

    .line 219
    .line 220
    if-ge v2, v4, :cond_132

    .line 221
    .line 222
    add-int/lit8 v4, p2, 0x2

    .line 223
    .line 224
    aget-byte v2, p1, v2

    .line 225
    .line 226
    add-int/lit8 v5, p2, 0x3

    .line 227
    .line 228
    aget-byte v4, p1, v4

    .line 229
    .line 230
    add-int/lit8 p2, p2, 0x4

    .line 231
    .line 232
    aget-byte v5, p1, v5

    .line 233
    .line 234
    add-int/lit8 v6, v1, 0x1

    .line 235
    .line 236
    invoke-static {v2}, Lcom/android/server/healthconnect/jarjar/protobuf/Utf8$SafeProcessor;->isNotTrailingByte(B)Z

    .line 237
    .line 238
    .line 239
    move-result v7

    .line 240
    if-nez v7, :cond_12d

    .line 241
    .line 242
    shl-int/lit8 v7, v3, 0x1c

    .line 243
    .line 244
    add-int/lit8 v8, v2, 0x70

    .line 245
    .line 246
    add-int/2addr v8, v7

    .line 247
    shr-int/lit8 v7, v8, 0x1e

    .line 248
    .line 249
    if-nez v7, :cond_12d

    .line 250
    .line 251
    invoke-static {v4}, Lcom/android/server/healthconnect/jarjar/protobuf/Utf8$SafeProcessor;->isNotTrailingByte(B)Z

    .line 252
    .line 253
    .line 254
    move-result v7

    .line 255
    if-nez v7, :cond_12d

    .line 256
    .line 257
    invoke-static {v5}, Lcom/android/server/healthconnect/jarjar/protobuf/Utf8$SafeProcessor;->isNotTrailingByte(B)Z

    .line 258
    .line 259
    .line 260
    move-result v7

    .line 261
    if-nez v7, :cond_12d

    .line 262
    .line 263
    and-int/lit8 v3, v3, 0x7

    .line 264
    .line 265
    shl-int/lit8 v3, v3, 0x12

    .line 266
    .line 267
    and-int/lit8 v2, v2, 0x3f

    .line 268
    .line 269
    shl-int/lit8 v2, v2, 0xc

    .line 270
    .line 271
    or-int/2addr v2, v3

    .line 272
    and-int/lit8 v3, v4, 0x3f

    .line 273
    .line 274
    shl-int/lit8 v3, v3, 0x6

    .line 275
    .line 276
    or-int/2addr v2, v3

    .line 277
    and-int/lit8 v3, v5, 0x3f

    .line 278
    .line 279
    or-int/2addr v2, v3

    .line 280
    ushr-int/lit8 v3, v2, 0xa

    .line 281
    .line 282
    const v4, 0xd7c0

    .line 283
    .line 284
    .line 285
    add-int/2addr v3, v4

    .line 286
    int-to-char v3, v3

    .line 287
    aput-char v3, p3, v1

    .line 288
    .line 289
    and-int/lit16 v2, v2, 0x3ff

    .line 290
    .line 291
    const v3, 0xdc00

    .line 292
    .line 293
    .line 294
    add-int/2addr v2, v3

    .line 295
    int-to-char v2, v2

    .line 296
    aput-char v2, p3, v6

    .line 297
    .line 298
    add-int/lit8 v1, v1, 0x2

    .line 299
    .line 300
    goto/16 :goto_48

    .line 301
    .line 302
    :cond_12d
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->invalidUtf8()Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;

    .line 303
    .line 304
    .line 305
    move-result-object p0

    .line 306
    throw p0

    .line 307
    :cond_132
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->invalidUtf8()Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;

    .line 308
    .line 309
    .line 310
    move-result-object p0

    .line 311
    throw p0

    .line 312
    :cond_137
    new-instance p0, Ljava/lang/String;

    .line 313
    .line 314
    invoke-direct {p0, p3, v0, v1}, Ljava/lang/String;-><init>([CII)V

    .line 315
    .line 316
    .line 317
    return-object p0

    .line 318
    :cond_13d
    new-instance p0, Ljava/lang/ArrayIndexOutOfBoundsException;

    .line 319
    .line 320
    array-length p1, p1

    .line 321
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 322
    .line 323
    .line 324
    move-result-object p1

    .line 325
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 326
    .line 327
    .line 328
    move-result-object p2

    .line 329
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 330
    .line 331
    .line 332
    move-result-object p3

    .line 333
    filled-new-array {p1, p2, p3}, [Ljava/lang/Object;

    .line 334
    .line 335
    .line 336
    move-result-object p1

    .line 337
    const-string p2, "buffer length=%d, index=%d, size=%d"

    .line 338
    .line 339
    invoke-static {p2, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 340
    .line 341
    .line 342
    move-result-object p1

    .line 343
    invoke-direct {p0, p1}, Ljava/lang/ArrayIndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    .line 344
    .line 345
    .line 346
    throw p0

    .line 347
    :pswitch_data_15a
    .packed-switch 0x0
        :pswitch_2b
    .end packed-switch
.end method

.method public final encodeUtf8(Ljava/lang/String;[BII)I
    .registers 27

    .line 1
    move-object/from16 v0, p1

    .line 2
    .line 3
    move-object/from16 v1, p2

    .line 4
    .line 5
    move/from16 v2, p3

    .line 6
    .line 7
    move-object/from16 v3, p0

    .line 8
    .line 9
    move/from16 v4, p4

    .line 10
    .line 11
    iget v3, v3, Lcom/android/server/healthconnect/jarjar/protobuf/Utf8$SafeProcessor;->$r8$classId:I

    .line 12
    .line 13
    packed-switch v3, :pswitch_data_206

    .line 14
    .line 15
    .line 16
    int-to-long v5, v2

    .line 17
    int-to-long v7, v4

    .line 18
    add-long/2addr v7, v5

    .line 19
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    .line 20
    .line 21
    .line 22
    move-result v3

    .line 23
    const-string v9, "Not enough space in output buffer to encode UTF-8 string"

    .line 24
    .line 25
    if-gt v3, v4, :cond_115

    .line 26
    .line 27
    array-length v10, v1

    .line 28
    sub-int/2addr v10, v4

    .line 29
    if-lt v10, v2, :cond_115

    .line 30
    .line 31
    const/4 v2, 0x0

    .line 32
    :goto_1f
    const-wide/16 v10, 0x1

    .line 33
    .line 34
    const/16 v4, 0x80

    .line 35
    .line 36
    if-ge v2, v3, :cond_34

    .line 37
    .line 38
    invoke-virtual {v0, v2}, Ljava/lang/String;->charAt(I)C

    .line 39
    .line 40
    .line 41
    move-result v12

    .line 42
    if-ge v12, v4, :cond_34

    .line 43
    .line 44
    add-long/2addr v10, v5

    .line 45
    int-to-byte v4, v12

    .line 46
    invoke-static {v1, v5, v6, v4}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->putByte([BJB)V

    .line 47
    .line 48
    .line 49
    add-int/lit8 v2, v2, 0x1

    .line 50
    .line 51
    move-wide v5, v10

    .line 52
    goto :goto_1f

    .line 53
    :cond_34
    if-ne v2, v3, :cond_39

    .line 54
    .line 55
    :cond_36
    long-to-int v0, v5

    .line 56
    goto/16 :goto_114

    .line 57
    .line 58
    :cond_39
    :goto_39
    if-ge v2, v3, :cond_36

    .line 59
    .line 60
    invoke-virtual {v0, v2}, Ljava/lang/String;->charAt(I)C

    .line 61
    .line 62
    .line 63
    move-result v12

    .line 64
    if-ge v12, v4, :cond_50

    .line 65
    .line 66
    cmp-long v13, v5, v7

    .line 67
    .line 68
    if-gez v13, :cond_50

    .line 69
    .line 70
    add-long v13, v5, v10

    .line 71
    .line 72
    int-to-byte v12, v12

    .line 73
    invoke-static {v1, v5, v6, v12}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->putByte([BJB)V

    .line 74
    .line 75
    .line 76
    move-wide/from16 p3, v10

    .line 77
    .line 78
    move-wide v5, v13

    .line 79
    goto/16 :goto_e7

    .line 80
    .line 81
    :cond_50
    const/16 v13, 0x800

    .line 82
    .line 83
    const-wide/16 v14, 0x2

    .line 84
    .line 85
    if-ge v12, v13, :cond_72

    .line 86
    .line 87
    sub-long v16, v7, v14

    .line 88
    .line 89
    cmp-long v13, v5, v16

    .line 90
    .line 91
    if-gtz v13, :cond_72

    .line 92
    .line 93
    move-wide/from16 p3, v10

    .line 94
    .line 95
    add-long v10, v5, p3

    .line 96
    .line 97
    ushr-int/lit8 v13, v12, 0x6

    .line 98
    .line 99
    or-int/lit16 v13, v13, 0x3c0

    .line 100
    .line 101
    int-to-byte v13, v13

    .line 102
    invoke-static {v1, v5, v6, v13}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->putByte([BJB)V

    .line 103
    .line 104
    .line 105
    add-long/2addr v5, v14

    .line 106
    and-int/lit8 v12, v12, 0x3f

    .line 107
    .line 108
    or-int/2addr v12, v4

    .line 109
    int-to-byte v12, v12

    .line 110
    invoke-static {v1, v10, v11, v12}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->putByte([BJB)V

    .line 111
    .line 112
    .line 113
    goto/16 :goto_e7

    .line 114
    .line 115
    :cond_72
    move-wide/from16 p3, v10

    .line 116
    .line 117
    const v10, 0xdfff

    .line 118
    .line 119
    .line 120
    const v11, 0xd800

    .line 121
    .line 122
    .line 123
    const-wide/16 v16, 0x3

    .line 124
    .line 125
    if-lt v12, v11, :cond_80

    .line 126
    .line 127
    if-ge v10, v12, :cond_a4

    .line 128
    .line 129
    :cond_80
    sub-long v18, v7, v16

    .line 130
    .line 131
    cmp-long v13, v5, v18

    .line 132
    .line 133
    if-gtz v13, :cond_a4

    .line 134
    .line 135
    add-long v10, v5, p3

    .line 136
    .line 137
    ushr-int/lit8 v13, v12, 0xc

    .line 138
    .line 139
    or-int/lit16 v13, v13, 0x1e0

    .line 140
    .line 141
    int-to-byte v13, v13

    .line 142
    invoke-static {v1, v5, v6, v13}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->putByte([BJB)V

    .line 143
    .line 144
    .line 145
    add-long/2addr v14, v5

    .line 146
    ushr-int/lit8 v13, v12, 0x6

    .line 147
    .line 148
    and-int/lit8 v13, v13, 0x3f

    .line 149
    .line 150
    or-int/2addr v13, v4

    .line 151
    int-to-byte v13, v13

    .line 152
    invoke-static {v1, v10, v11, v13}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->putByte([BJB)V

    .line 153
    .line 154
    .line 155
    add-long v5, v5, v16

    .line 156
    .line 157
    and-int/lit8 v10, v12, 0x3f

    .line 158
    .line 159
    or-int/2addr v10, v4

    .line 160
    int-to-byte v10, v10

    .line 161
    invoke-static {v1, v14, v15, v10}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->putByte([BJB)V

    .line 162
    .line 163
    .line 164
    goto :goto_e7

    .line 165
    :cond_a4
    const-wide/16 v18, 0x4

    .line 166
    .line 167
    sub-long v20, v7, v18

    .line 168
    .line 169
    cmp-long v13, v5, v20

    .line 170
    .line 171
    if-gtz v13, :cond_f6

    .line 172
    .line 173
    add-int/lit8 v10, v2, 0x1

    .line 174
    .line 175
    if-eq v10, v3, :cond_ee

    .line 176
    .line 177
    invoke-virtual {v0, v10}, Ljava/lang/String;->charAt(I)C

    .line 178
    .line 179
    .line 180
    move-result v2

    .line 181
    invoke-static {v12, v2}, Ljava/lang/Character;->isSurrogatePair(CC)Z

    .line 182
    .line 183
    .line 184
    move-result v11

    .line 185
    if-eqz v11, :cond_ed

    .line 186
    .line 187
    invoke-static {v12, v2}, Ljava/lang/Character;->toCodePoint(CC)I

    .line 188
    .line 189
    .line 190
    move-result v2

    .line 191
    add-long v11, v5, p3

    .line 192
    .line 193
    ushr-int/lit8 v13, v2, 0x12

    .line 194
    .line 195
    or-int/lit16 v13, v13, 0xf0

    .line 196
    .line 197
    int-to-byte v13, v13

    .line 198
    invoke-static {v1, v5, v6, v13}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->putByte([BJB)V

    .line 199
    .line 200
    .line 201
    add-long/2addr v14, v5

    .line 202
    ushr-int/lit8 v13, v2, 0xc

    .line 203
    .line 204
    and-int/lit8 v13, v13, 0x3f

    .line 205
    .line 206
    or-int/2addr v13, v4

    .line 207
    int-to-byte v13, v13

    .line 208
    invoke-static {v1, v11, v12, v13}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->putByte([BJB)V

    .line 209
    .line 210
    .line 211
    add-long v11, v5, v16

    .line 212
    .line 213
    ushr-int/lit8 v13, v2, 0x6

    .line 214
    .line 215
    and-int/lit8 v13, v13, 0x3f

    .line 216
    .line 217
    or-int/2addr v13, v4

    .line 218
    int-to-byte v13, v13

    .line 219
    invoke-static {v1, v14, v15, v13}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->putByte([BJB)V

    .line 220
    .line 221
    .line 222
    add-long v5, v5, v18

    .line 223
    .line 224
    and-int/lit8 v2, v2, 0x3f

    .line 225
    .line 226
    or-int/2addr v2, v4

    .line 227
    int-to-byte v2, v2

    .line 228
    invoke-static {v1, v11, v12, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->putByte([BJB)V

    .line 229
    .line 230
    .line 231
    move v2, v10

    .line 232
    :goto_e7
    add-int/lit8 v2, v2, 0x1

    .line 233
    .line 234
    move-wide/from16 v10, p3

    .line 235
    .line 236
    goto/16 :goto_39

    .line 237
    .line 238
    :cond_ed
    move v2, v10

    .line 239
    :cond_ee
    new-instance v0, Lcom/android/server/healthconnect/jarjar/protobuf/Utf8$UnpairedSurrogateException;

    .line 240
    .line 241
    add-int/lit8 v2, v2, -0x1

    .line 242
    .line 243
    invoke-direct {v0, v2, v3}, Lcom/android/server/healthconnect/jarjar/protobuf/Utf8$UnpairedSurrogateException;-><init>(II)V

    .line 244
    .line 245
    .line 246
    throw v0

    .line 247
    :cond_f6
    if-gt v11, v12, :cond_10e

    .line 248
    .line 249
    if-gt v12, v10, :cond_10e

    .line 250
    .line 251
    add-int/lit8 v1, v2, 0x1

    .line 252
    .line 253
    if-eq v1, v3, :cond_108

    .line 254
    .line 255
    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    .line 256
    .line 257
    .line 258
    move-result v0

    .line 259
    invoke-static {v12, v0}, Ljava/lang/Character;->isSurrogatePair(CC)Z

    .line 260
    .line 261
    .line 262
    move-result v0

    .line 263
    if-nez v0, :cond_10e

    .line 264
    .line 265
    :cond_108
    new-instance v0, Lcom/android/server/healthconnect/jarjar/protobuf/Utf8$UnpairedSurrogateException;

    .line 266
    .line 267
    invoke-direct {v0, v2, v3}, Lcom/android/server/healthconnect/jarjar/protobuf/Utf8$UnpairedSurrogateException;-><init>(II)V

    .line 268
    .line 269
    .line 270
    throw v0

    .line 271
    :cond_10e
    new-instance v0, Ljava/lang/ArrayIndexOutOfBoundsException;

    .line 272
    .line 273
    invoke-direct {v0, v9}, Ljava/lang/ArrayIndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    .line 274
    .line 275
    .line 276
    throw v0

    .line 277
    :goto_114
    return v0

    .line 278
    :cond_115
    new-instance v0, Ljava/lang/ArrayIndexOutOfBoundsException;

    .line 279
    .line 280
    invoke-direct {v0, v9}, Ljava/lang/ArrayIndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    .line 281
    .line 282
    .line 283
    throw v0

    .line 284
    :pswitch_11b
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    .line 285
    .line 286
    .line 287
    move-result v3

    .line 288
    add-int/2addr v4, v2

    .line 289
    const/4 v5, 0x0

    .line 290
    :goto_121
    const/16 v6, 0x80

    .line 291
    .line 292
    if-ge v5, v3, :cond_135

    .line 293
    .line 294
    add-int v7, v5, v2

    .line 295
    .line 296
    if-ge v7, v4, :cond_135

    .line 297
    .line 298
    invoke-virtual {v0, v5}, Ljava/lang/String;->charAt(I)C

    .line 299
    .line 300
    .line 301
    move-result v8

    .line 302
    if-ge v8, v6, :cond_135

    .line 303
    .line 304
    int-to-byte v6, v8

    .line 305
    aput-byte v6, v1, v7

    .line 306
    .line 307
    add-int/lit8 v5, v5, 0x1

    .line 308
    .line 309
    goto :goto_121

    .line 310
    :cond_135
    if-ne v5, v3, :cond_13b

    .line 311
    .line 312
    add-int v0, v2, v3

    .line 313
    .line 314
    goto/16 :goto_204

    .line 315
    .line 316
    :cond_13b
    add-int/2addr v2, v5

    .line 317
    :goto_13c
    if-ge v5, v3, :cond_203

    .line 318
    .line 319
    invoke-virtual {v0, v5}, Ljava/lang/String;->charAt(I)C

    .line 320
    .line 321
    .line 322
    move-result v7

    .line 323
    if-ge v7, v6, :cond_14e

    .line 324
    .line 325
    if-ge v2, v4, :cond_14e

    .line 326
    .line 327
    add-int/lit8 v8, v2, 0x1

    .line 328
    .line 329
    int-to-byte v7, v7

    .line 330
    aput-byte v7, v1, v2

    .line 331
    .line 332
    move v2, v8

    .line 333
    goto/16 :goto_1d2

    .line 334
    .line 335
    :cond_14e
    const/16 v8, 0x800

    .line 336
    .line 337
    if-ge v7, v8, :cond_168

    .line 338
    .line 339
    add-int/lit8 v8, v4, -0x2

    .line 340
    .line 341
    if-gt v2, v8, :cond_168

    .line 342
    .line 343
    add-int/lit8 v8, v2, 0x1

    .line 344
    .line 345
    ushr-int/lit8 v9, v7, 0x6

    .line 346
    .line 347
    or-int/lit16 v9, v9, 0x3c0

    .line 348
    .line 349
    int-to-byte v9, v9

    .line 350
    aput-byte v9, v1, v2

    .line 351
    .line 352
    add-int/lit8 v2, v2, 0x2

    .line 353
    .line 354
    and-int/lit8 v7, v7, 0x3f

    .line 355
    .line 356
    or-int/2addr v7, v6

    .line 357
    int-to-byte v7, v7

    .line 358
    aput-byte v7, v1, v8

    .line 359
    .line 360
    goto :goto_1d2

    .line 361
    :cond_168
    const v8, 0xdfff

    .line 362
    .line 363
    .line 364
    const v9, 0xd800

    .line 365
    .line 366
    .line 367
    if-lt v7, v9, :cond_172

    .line 368
    .line 369
    if-ge v8, v7, :cond_192

    .line 370
    .line 371
    :cond_172
    add-int/lit8 v10, v4, -0x3

    .line 372
    .line 373
    if-gt v2, v10, :cond_192

    .line 374
    .line 375
    add-int/lit8 v8, v2, 0x1

    .line 376
    .line 377
    ushr-int/lit8 v9, v7, 0xc

    .line 378
    .line 379
    or-int/lit16 v9, v9, 0x1e0

    .line 380
    .line 381
    int-to-byte v9, v9

    .line 382
    aput-byte v9, v1, v2

    .line 383
    .line 384
    add-int/lit8 v9, v2, 0x2

    .line 385
    .line 386
    ushr-int/lit8 v10, v7, 0x6

    .line 387
    .line 388
    and-int/lit8 v10, v10, 0x3f

    .line 389
    .line 390
    or-int/2addr v10, v6

    .line 391
    int-to-byte v10, v10

    .line 392
    aput-byte v10, v1, v8

    .line 393
    .line 394
    add-int/lit8 v2, v2, 0x3

    .line 395
    .line 396
    and-int/lit8 v7, v7, 0x3f

    .line 397
    .line 398
    or-int/2addr v7, v6

    .line 399
    int-to-byte v7, v7

    .line 400
    aput-byte v7, v1, v9

    .line 401
    .line 402
    goto :goto_1d2

    .line 403
    :cond_192
    add-int/lit8 v10, v4, -0x4

    .line 404
    .line 405
    if-gt v2, v10, :cond_1df

    .line 406
    .line 407
    add-int/lit8 v8, v5, 0x1

    .line 408
    .line 409
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    .line 410
    .line 411
    .line 412
    move-result v9

    .line 413
    if-eq v8, v9, :cond_1d7

    .line 414
    .line 415
    invoke-virtual {v0, v8}, Ljava/lang/String;->charAt(I)C

    .line 416
    .line 417
    .line 418
    move-result v5

    .line 419
    invoke-static {v7, v5}, Ljava/lang/Character;->isSurrogatePair(CC)Z

    .line 420
    .line 421
    .line 422
    move-result v9

    .line 423
    if-eqz v9, :cond_1d6

    .line 424
    .line 425
    invoke-static {v7, v5}, Ljava/lang/Character;->toCodePoint(CC)I

    .line 426
    .line 427
    .line 428
    move-result v5

    .line 429
    add-int/lit8 v7, v2, 0x1

    .line 430
    .line 431
    ushr-int/lit8 v9, v5, 0x12

    .line 432
    .line 433
    or-int/lit16 v9, v9, 0xf0

    .line 434
    .line 435
    int-to-byte v9, v9

    .line 436
    aput-byte v9, v1, v2

    .line 437
    .line 438
    add-int/lit8 v9, v2, 0x2

    .line 439
    .line 440
    ushr-int/lit8 v10, v5, 0xc

    .line 441
    .line 442
    and-int/lit8 v10, v10, 0x3f

    .line 443
    .line 444
    or-int/2addr v10, v6

    .line 445
    int-to-byte v10, v10

    .line 446
    aput-byte v10, v1, v7

    .line 447
    .line 448
    add-int/lit8 v7, v2, 0x3

    .line 449
    .line 450
    ushr-int/lit8 v10, v5, 0x6

    .line 451
    .line 452
    and-int/lit8 v10, v10, 0x3f

    .line 453
    .line 454
    or-int/2addr v10, v6

    .line 455
    int-to-byte v10, v10

    .line 456
    aput-byte v10, v1, v9

    .line 457
    .line 458
    add-int/lit8 v2, v2, 0x4

    .line 459
    .line 460
    and-int/lit8 v5, v5, 0x3f

    .line 461
    .line 462
    or-int/2addr v5, v6

    .line 463
    int-to-byte v5, v5

    .line 464
    aput-byte v5, v1, v7

    .line 465
    .line 466
    move v5, v8

    .line 467
    :goto_1d2
    add-int/lit8 v5, v5, 0x1

    .line 468
    .line 469
    goto/16 :goto_13c

    .line 470
    .line 471
    :cond_1d6
    move v5, v8

    .line 472
    :cond_1d7
    new-instance v0, Lcom/android/server/healthconnect/jarjar/protobuf/Utf8$UnpairedSurrogateException;

    .line 473
    .line 474
    add-int/lit8 v5, v5, -0x1

    .line 475
    .line 476
    invoke-direct {v0, v5, v3}, Lcom/android/server/healthconnect/jarjar/protobuf/Utf8$UnpairedSurrogateException;-><init>(II)V

    .line 477
    .line 478
    .line 479
    throw v0

    .line 480
    :cond_1df
    if-gt v9, v7, :cond_1fb

    .line 481
    .line 482
    if-gt v7, v8, :cond_1fb

    .line 483
    .line 484
    add-int/lit8 v1, v5, 0x1

    .line 485
    .line 486
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    .line 487
    .line 488
    .line 489
    move-result v2

    .line 490
    if-eq v1, v2, :cond_1f5

    .line 491
    .line 492
    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    .line 493
    .line 494
    .line 495
    move-result v0

    .line 496
    invoke-static {v7, v0}, Ljava/lang/Character;->isSurrogatePair(CC)Z

    .line 497
    .line 498
    .line 499
    move-result v0

    .line 500
    if-nez v0, :cond_1fb

    .line 501
    .line 502
    :cond_1f5
    new-instance v0, Lcom/android/server/healthconnect/jarjar/protobuf/Utf8$UnpairedSurrogateException;

    .line 503
    .line 504
    invoke-direct {v0, v5, v3}, Lcom/android/server/healthconnect/jarjar/protobuf/Utf8$UnpairedSurrogateException;-><init>(II)V

    .line 505
    .line 506
    .line 507
    throw v0

    .line 508
    :cond_1fb
    new-instance v0, Ljava/lang/ArrayIndexOutOfBoundsException;

    .line 509
    .line 510
    const-string v1, "Not enough space in output buffer to encode UTF-8 string"

    .line 511
    .line 512
    invoke-direct {v0, v1}, Ljava/lang/ArrayIndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    .line 513
    .line 514
    .line 515
    throw v0

    .line 516
    :cond_203
    move v0, v2

    .line 517
    :goto_204
    return v0

    .line 518
    nop

    .line 519
    :pswitch_data_206
    .packed-switch 0x0
        :pswitch_11b
    .end packed-switch
.end method

.method public final partialIsValidUtf8([BII)I
    .registers 16

    .line 1
    iget p0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/Utf8$SafeProcessor;->$r8$classId:I

    .line 2
    .line 3
    packed-switch p0, :pswitch_data_182

    .line 4
    .line 5
    .line 6
    or-int p0, p2, p3

    .line 7
    .line 8
    array-length v0, p1

    .line 9
    sub-int/2addr v0, p3

    .line 10
    or-int/2addr p0, v0

    .line 11
    if-ltz p0, :cond_ea

    .line 12
    .line 13
    int-to-long v0, p2

    .line 14
    int-to-long p2, p3

    .line 15
    sub-long/2addr p2, v0

    .line 16
    long-to-int p0, p2

    .line 17
    const/16 p2, 0x10

    .line 18
    .line 19
    const/4 p3, 0x0

    .line 20
    const-wide/16 v2, 0x1

    .line 21
    .line 22
    if-ge p0, p2, :cond_19

    .line 23
    .line 24
    move v4, p3

    .line 25
    goto :goto_5c

    .line 26
    :cond_19
    long-to-int p2, v0

    .line 27
    and-int/lit8 p2, p2, 0x7

    .line 28
    .line 29
    rsub-int/lit8 p2, p2, 0x8

    .line 30
    .line 31
    move v4, p3

    .line 32
    move-wide v5, v0

    .line 33
    :goto_20
    if-ge v4, p2, :cond_2f

    .line 34
    .line 35
    add-long v7, v5, v2

    .line 36
    .line 37
    invoke-static {p1, v5, v6}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getByte([BJ)B

    .line 38
    .line 39
    .line 40
    move-result v5

    .line 41
    if-gez v5, :cond_2b

    .line 42
    .line 43
    goto :goto_5c

    .line 44
    :cond_2b
    add-int/lit8 v4, v4, 0x1

    .line 45
    .line 46
    move-wide v5, v7

    .line 47
    goto :goto_20

    .line 48
    :cond_2f
    :goto_2f
    add-int/lit8 p2, v4, 0x8

    .line 49
    .line 50
    if-gt p2, p0, :cond_4c

    .line 51
    .line 52
    sget-wide v7, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->BYTE_ARRAY_BASE_OFFSET:J

    .line 53
    .line 54
    add-long/2addr v7, v5

    .line 55
    invoke-static {p1, v7, v8}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getLong(Ljava/lang/Object;J)J

    .line 56
    .line 57
    .line 58
    move-result-wide v7

    .line 59
    const-wide v9, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    .line 60
    .line 61
    .line 62
    .line 63
    .line 64
    and-long/2addr v7, v9

    .line 65
    const-wide/16 v9, 0x0

    .line 66
    .line 67
    cmp-long v7, v7, v9

    .line 68
    .line 69
    if-eqz v7, :cond_47

    .line 70
    .line 71
    goto :goto_4c

    .line 72
    :cond_47
    const-wide/16 v7, 0x8

    .line 73
    .line 74
    add-long/2addr v5, v7

    .line 75
    move v4, p2

    .line 76
    goto :goto_2f

    .line 77
    :cond_4c
    :goto_4c
    if-ge v4, p0, :cond_5b

    .line 78
    .line 79
    add-long v7, v5, v2

    .line 80
    .line 81
    invoke-static {p1, v5, v6}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getByte([BJ)B

    .line 82
    .line 83
    .line 84
    move-result p2

    .line 85
    if-gez p2, :cond_57

    .line 86
    .line 87
    goto :goto_5c

    .line 88
    :cond_57
    add-int/lit8 v4, v4, 0x1

    .line 89
    .line 90
    move-wide v5, v7

    .line 91
    goto :goto_4c

    .line 92
    :cond_5b
    move v4, p0

    .line 93
    :goto_5c
    sub-int/2addr p0, v4

    .line 94
    int-to-long v4, v4

    .line 95
    add-long/2addr v0, v4

    .line 96
    :cond_5f
    :goto_5f
    move p2, p3

    .line 97
    :goto_60
    if-lez p0, :cond_6f

    .line 98
    .line 99
    add-long v4, v0, v2

    .line 100
    .line 101
    invoke-static {p1, v0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getByte([BJ)B

    .line 102
    .line 103
    .line 104
    move-result p2

    .line 105
    if-ltz p2, :cond_6e

    .line 106
    .line 107
    add-int/lit8 p0, p0, -0x1

    .line 108
    .line 109
    move-wide v0, v4

    .line 110
    goto :goto_60

    .line 111
    :cond_6e
    move-wide v0, v4

    .line 112
    :cond_6f
    if-nez p0, :cond_73

    .line 113
    .line 114
    goto/16 :goto_e9

    .line 115
    .line 116
    :cond_73
    add-int/lit8 v4, p0, -0x1

    .line 117
    .line 118
    const/16 v5, -0x20

    .line 119
    .line 120
    const/16 v6, -0x41

    .line 121
    .line 122
    if-ge p2, v5, :cond_91

    .line 123
    .line 124
    if-nez v4, :cond_80

    .line 125
    .line 126
    move p3, p2

    .line 127
    goto/16 :goto_e9

    .line 128
    .line 129
    :cond_80
    add-int/lit8 p0, p0, -0x2

    .line 130
    .line 131
    const/16 v4, -0x3e

    .line 132
    .line 133
    if-lt p2, v4, :cond_e8

    .line 134
    .line 135
    add-long v4, v0, v2

    .line 136
    .line 137
    invoke-static {p1, v0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getByte([BJ)B

    .line 138
    .line 139
    .line 140
    move-result p2

    .line 141
    if-le p2, v6, :cond_8f

    .line 142
    .line 143
    goto :goto_e8

    .line 144
    :cond_8f
    move-wide v0, v4

    .line 145
    goto :goto_5f

    .line 146
    :cond_91
    const/16 v7, -0x10

    .line 147
    .line 148
    const-wide/16 v8, 0x2

    .line 149
    .line 150
    if-ge p2, v7, :cond_bd

    .line 151
    .line 152
    const/4 v7, 0x2

    .line 153
    if-ge v4, v7, :cond_9f

    .line 154
    .line 155
    invoke-static {p1, p2, v0, v1, v4}, Lcom/android/server/healthconnect/jarjar/protobuf/Utf8$SafeProcessor;->unsafeIncompleteStateFor([BIJI)I

    .line 156
    .line 157
    .line 158
    move-result p3

    .line 159
    goto :goto_e9

    .line 160
    :cond_9f
    add-int/lit8 p0, p0, -0x3

    .line 161
    .line 162
    add-long v10, v0, v2

    .line 163
    .line 164
    invoke-static {p1, v0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getByte([BJ)B

    .line 165
    .line 166
    .line 167
    move-result v4

    .line 168
    if-gt v4, v6, :cond_e8

    .line 169
    .line 170
    const/16 v7, -0x60

    .line 171
    .line 172
    if-ne p2, v5, :cond_af

    .line 173
    .line 174
    if-lt v4, v7, :cond_e8

    .line 175
    .line 176
    :cond_af
    const/16 v5, -0x13

    .line 177
    .line 178
    if-ne p2, v5, :cond_b5

    .line 179
    .line 180
    if-ge v4, v7, :cond_e8

    .line 181
    .line 182
    :cond_b5
    add-long/2addr v0, v8

    .line 183
    invoke-static {p1, v10, v11}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getByte([BJ)B

    .line 184
    .line 185
    .line 186
    move-result p2

    .line 187
    if-le p2, v6, :cond_5f

    .line 188
    .line 189
    goto :goto_e8

    .line 190
    :cond_bd
    const/4 v5, 0x3

    .line 191
    if-ge v4, v5, :cond_c5

    .line 192
    .line 193
    invoke-static {p1, p2, v0, v1, v4}, Lcom/android/server/healthconnect/jarjar/protobuf/Utf8$SafeProcessor;->unsafeIncompleteStateFor([BIJI)I

    .line 194
    .line 195
    .line 196
    move-result p3

    .line 197
    goto :goto_e9

    .line 198
    :cond_c5
    add-int/lit8 p0, p0, -0x4

    .line 199
    .line 200
    add-long v4, v0, v2

    .line 201
    .line 202
    invoke-static {p1, v0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getByte([BJ)B

    .line 203
    .line 204
    .line 205
    move-result v7

    .line 206
    if-gt v7, v6, :cond_e8

    .line 207
    .line 208
    shl-int/lit8 p2, p2, 0x1c

    .line 209
    .line 210
    add-int/lit8 v7, v7, 0x70

    .line 211
    .line 212
    add-int/2addr v7, p2

    .line 213
    shr-int/lit8 p2, v7, 0x1e

    .line 214
    .line 215
    if-nez p2, :cond_e8

    .line 216
    .line 217
    add-long/2addr v8, v0

    .line 218
    invoke-static {p1, v4, v5}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getByte([BJ)B

    .line 219
    .line 220
    .line 221
    move-result p2

    .line 222
    if-gt p2, v6, :cond_e8

    .line 223
    .line 224
    const-wide/16 v4, 0x3

    .line 225
    .line 226
    add-long/2addr v0, v4

    .line 227
    invoke-static {p1, v8, v9}, Lcom/android/server/healthconnect/jarjar/protobuf/UnsafeUtil;->getByte([BJ)B

    .line 228
    .line 229
    .line 230
    move-result p2

    .line 231
    if-le p2, v6, :cond_5f

    .line 232
    .line 233
    :cond_e8
    :goto_e8
    const/4 p3, -0x1

    .line 234
    :goto_e9
    return p3

    .line 235
    :cond_ea
    new-instance p0, Ljava/lang/ArrayIndexOutOfBoundsException;

    .line 236
    .line 237
    array-length p1, p1

    .line 238
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 239
    .line 240
    .line 241
    move-result-object p1

    .line 242
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 243
    .line 244
    .line 245
    move-result-object p2

    .line 246
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 247
    .line 248
    .line 249
    move-result-object p3

    .line 250
    filled-new-array {p1, p2, p3}, [Ljava/lang/Object;

    .line 251
    .line 252
    .line 253
    move-result-object p1

    .line 254
    const-string p2, "Array length=%d, index=%d, limit=%d"

    .line 255
    .line 256
    invoke-static {p2, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 257
    .line 258
    .line 259
    move-result-object p1

    .line 260
    invoke-direct {p0, p1}, Ljava/lang/ArrayIndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    .line 261
    .line 262
    .line 263
    throw p0

    .line 264
    :goto_107
    :pswitch_107
    if-ge p2, p3, :cond_110

    .line 265
    .line 266
    aget-byte p0, p1, p2

    .line 267
    .line 268
    if-ltz p0, :cond_110

    .line 269
    .line 270
    add-int/lit8 p2, p2, 0x1

    .line 271
    .line 272
    goto :goto_107

    .line 273
    :cond_110
    if-lt p2, p3, :cond_113

    .line 274
    .line 275
    goto :goto_115

    .line 276
    :cond_113
    :goto_113
    if-lt p2, p3, :cond_118

    .line 277
    .line 278
    :goto_115
    const/4 p0, 0x0

    .line 279
    goto/16 :goto_17e

    .line 280
    .line 281
    :cond_118
    add-int/lit8 p0, p2, 0x1

    .line 282
    .line 283
    aget-byte v0, p1, p2

    .line 284
    .line 285
    if-gez v0, :cond_17f

    .line 286
    .line 287
    const/16 v1, -0x20

    .line 288
    .line 289
    const/16 v2, -0x41

    .line 290
    .line 291
    if-ge v0, v1, :cond_133

    .line 292
    .line 293
    if-lt p0, p3, :cond_128

    .line 294
    .line 295
    move p0, v0

    .line 296
    goto :goto_17e

    .line 297
    :cond_128
    const/16 v1, -0x3e

    .line 298
    .line 299
    if-lt v0, v1, :cond_17d

    .line 300
    .line 301
    add-int/lit8 p2, p2, 0x2

    .line 302
    .line 303
    aget-byte p0, p1, p0

    .line 304
    .line 305
    if-le p0, v2, :cond_113

    .line 306
    .line 307
    goto :goto_17d

    .line 308
    :cond_133
    const/16 v3, -0x10

    .line 309
    .line 310
    if-ge v0, v3, :cond_159

    .line 311
    .line 312
    add-int/lit8 v3, p3, -0x1

    .line 313
    .line 314
    if-lt p0, v3, :cond_140

    .line 315
    .line 316
    invoke-static {p1, p0, p3}, Lcom/android/server/healthconnect/jarjar/protobuf/Utf8;->access$1100([BII)I

    .line 317
    .line 318
    .line 319
    move-result p0

    .line 320
    goto :goto_17e

    .line 321
    :cond_140
    add-int/lit8 v3, p2, 0x2

    .line 322
    .line 323
    aget-byte p0, p1, p0

    .line 324
    .line 325
    if-gt p0, v2, :cond_17d

    .line 326
    .line 327
    const/16 v4, -0x60

    .line 328
    .line 329
    if-ne v0, v1, :cond_14c

    .line 330
    .line 331
    if-lt p0, v4, :cond_17d

    .line 332
    .line 333
    :cond_14c
    const/16 v1, -0x13

    .line 334
    .line 335
    if-ne v0, v1, :cond_152

    .line 336
    .line 337
    if-ge p0, v4, :cond_17d

    .line 338
    .line 339
    :cond_152
    add-int/lit8 p2, p2, 0x3

    .line 340
    .line 341
    aget-byte p0, p1, v3

    .line 342
    .line 343
    if-le p0, v2, :cond_113

    .line 344
    .line 345
    goto :goto_17d

    .line 346
    :cond_159
    add-int/lit8 v1, p3, -0x2

    .line 347
    .line 348
    if-lt p0, v1, :cond_162

    .line 349
    .line 350
    invoke-static {p1, p0, p3}, Lcom/android/server/healthconnect/jarjar/protobuf/Utf8;->access$1100([BII)I

    .line 351
    .line 352
    .line 353
    move-result p0

    .line 354
    goto :goto_17e

    .line 355
    :cond_162
    add-int/lit8 v1, p2, 0x2

    .line 356
    .line 357
    aget-byte p0, p1, p0

    .line 358
    .line 359
    if-gt p0, v2, :cond_17d

    .line 360
    .line 361
    shl-int/lit8 v0, v0, 0x1c

    .line 362
    .line 363
    add-int/lit8 p0, p0, 0x70

    .line 364
    .line 365
    add-int/2addr p0, v0

    .line 366
    shr-int/lit8 p0, p0, 0x1e

    .line 367
    .line 368
    if-nez p0, :cond_17d

    .line 369
    .line 370
    add-int/lit8 p0, p2, 0x3

    .line 371
    .line 372
    aget-byte v0, p1, v1

    .line 373
    .line 374
    if-gt v0, v2, :cond_17d

    .line 375
    .line 376
    add-int/lit8 p2, p2, 0x4

    .line 377
    .line 378
    aget-byte p0, p1, p0

    .line 379
    .line 380
    if-le p0, v2, :cond_113

    .line 381
    .line 382
    :cond_17d
    :goto_17d
    const/4 p0, -0x1

    .line 383
    :goto_17e
    return p0

    .line 384
    :cond_17f
    move p2, p0

    .line 385
    goto :goto_113

    .line 386
    nop

    .line 387
    :pswitch_data_182
    .packed-switch 0x0
        :pswitch_107
    .end packed-switch
.end method
