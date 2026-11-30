.class Lcom/android/wifi/x/com/android/libraries/entitlement/eapaka/MasterKey;
.super Ljava/lang/Object;
.source "MasterKey.java"


# instance fields
.field private mAut:[B

.field private mEmsk:[B

.field private mEncr:[B

.field private mMasterKey:[B

.field private mMsk:[B


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 60
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static addTwoBytes([B[B)[B
    .registers 3

    .line 319
    new-instance v0, Ljava/math/BigInteger;

    invoke-direct {v0, p0}, Ljava/math/BigInteger;-><init>([B)V

    .line 320
    new-instance p0, Ljava/math/BigInteger;

    invoke-direct {p0, p1}, Ljava/math/BigInteger;-><init>([B)V

    .line 321
    invoke-virtual {v0, p0}, Ljava/math/BigInteger;->add(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object p0

    invoke-virtual {p0}, Ljava/math/BigInteger;->intValue()I

    move-result p0

    invoke-static {p0}, Lcom/android/wifi/x/com/android/libraries/entitlement/utils/BytesConverter;->convertIntegerTo4Bytes(I)[B

    move-result-object p0

    return-object p0
.end method

.method public static create(Ljava/lang/String;[B[B)Lcom/android/wifi/x/com/android/libraries/entitlement/eapaka/MasterKey;
    .registers 4

    .line 68
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1a

    if-eqz p1, :cond_1a

    array-length v0, p1

    if-eqz v0, :cond_1a

    if-eqz p2, :cond_1a

    array-length v0, p2

    if-nez v0, :cond_11

    goto :goto_1a

    .line 76
    :cond_11
    new-instance v0, Lcom/android/wifi/x/com/android/libraries/entitlement/eapaka/MasterKey;

    invoke-direct {v0}, Lcom/android/wifi/x/com/android/libraries/entitlement/eapaka/MasterKey;-><init>()V

    .line 77
    invoke-virtual {v0, p0, p1, p2}, Lcom/android/wifi/x/com/android/libraries/entitlement/eapaka/MasterKey;->from(Ljava/lang/String;[B[B)V

    return-object v0

    .line 73
    :cond_1a
    :goto_1a
    const-string p0, "ServiceEntitlement"

    const-string p1, "Can\'t create master key due to invalid input!"

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return-object p0
.end method

.method private static doFunctionF(I[B[B[B)I
    .registers 7

    .line 356
    new-instance v0, Ljava/math/BigInteger;

    invoke-direct {v0, p1}, Ljava/math/BigInteger;-><init>([B)V

    .line 357
    new-instance p1, Ljava/math/BigInteger;

    invoke-direct {p1, p2}, Ljava/math/BigInteger;-><init>([B)V

    .line 358
    new-instance p2, Ljava/math/BigInteger;

    invoke-direct {p2, p3}, Ljava/math/BigInteger;-><init>([B)V

    const-wide/16 v1, -0x1

    .line 359
    invoke-static {v1, v2}, Ljava/math/BigInteger;->valueOf(J)Ljava/math/BigInteger;

    move-result-object p3

    if-ltz p0, :cond_2c

    const/16 v1, 0x13

    if-gt p0, v1, :cond_2c

    .line 361
    invoke-virtual {v0, p1}, Ljava/math/BigInteger;->and(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object p0

    invoke-virtual {v0}, Ljava/math/BigInteger;->not()Ljava/math/BigInteger;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/math/BigInteger;->and(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/math/BigInteger;->or(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object p3

    goto :goto_6a

    :cond_2c
    const/16 v1, 0x14

    if-gt v1, p0, :cond_3d

    const/16 v1, 0x27

    if-gt p0, v1, :cond_3d

    .line 363
    invoke-virtual {v0, p1}, Ljava/math/BigInteger;->xor(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/math/BigInteger;->xor(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object p3

    goto :goto_6a

    :cond_3d
    const/16 v1, 0x28

    if-gt v1, p0, :cond_5a

    const/16 v1, 0x3b

    if-gt p0, v1, :cond_5a

    .line 365
    invoke-virtual {v0, p1}, Ljava/math/BigInteger;->and(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object p0

    invoke-virtual {v0, p2}, Ljava/math/BigInteger;->and(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object p3

    invoke-virtual {p0, p3}, Ljava/math/BigInteger;->or(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object p0

    invoke-virtual {p1, p2}, Ljava/math/BigInteger;->and(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/math/BigInteger;->or(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object p3

    goto :goto_6a

    :cond_5a
    const/16 v1, 0x3c

    if-gt v1, p0, :cond_6a

    const/16 v1, 0x4f

    if-gt p0, v1, :cond_6a

    .line 367
    invoke-virtual {v0, p1}, Ljava/math/BigInteger;->xor(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/math/BigInteger;->xor(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object p3

    .line 370
    :cond_6a
    :goto_6a
    invoke-virtual {p3}, Ljava/math/BigInteger;->intValue()I

    move-result p0

    return p0
.end method

.method private doFunctionG([I[B)[B
    .registers 20

    const/4 v0, 0x2

    .line 239
    new-array v1, v0, [I

    const/4 v2, 0x1

    const/4 v3, 0x4

    aput v3, v1, v2

    const/4 v4, 0x0

    const/4 v5, 0x5

    aput v5, v1, v4

    sget-object v6, Ljava/lang/Byte;->TYPE:Ljava/lang/Class;

    invoke-static {v6, v1}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [[B

    move v6, v4

    :goto_14
    if-ge v6, v5, :cond_24

    .line 241
    aget v7, p1, v6

    invoke-static {v7}, Lcom/android/wifi/x/com/android/libraries/entitlement/utils/BytesConverter;->convertIntegerTo4Bytes(I)[B

    move-result-object v7

    aget-object v8, v1, v6

    invoke-static {v7, v4, v8, v4, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/lit8 v6, v6, 0x1

    goto :goto_14

    :cond_24
    const/16 v6, 0x40

    .line 246
    new-array v7, v6, [B

    const/16 v8, 0x14

    move-object/from16 v9, p2

    .line 247
    invoke-static {v9, v4, v7, v4, v8}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    move v9, v8

    :goto_30
    if-ge v9, v6, :cond_37

    .line 249
    aput-byte v4, v7, v9

    add-int/lit8 v9, v9, 0x1

    goto :goto_30

    .line 256
    :cond_37
    new-array v6, v0, [I

    aput v3, v6, v2

    const/16 v9, 0x50

    aput v9, v6, v4

    sget-object v10, Ljava/lang/Byte;->TYPE:Ljava/lang/Class;

    invoke-static {v10, v6}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [[B

    move v10, v4

    :goto_48
    const/16 v11, 0x10

    if-ge v10, v11, :cond_56

    mul-int/lit8 v11, v10, 0x4

    .line 260
    aget-object v12, v6, v10

    invoke-static {v7, v11, v12, v4, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/lit8 v10, v10, 0x1

    goto :goto_48

    :cond_56
    move v7, v11

    :goto_57
    if-ge v7, v9, :cond_76

    add-int/lit8 v10, v7, -0x3

    .line 265
    aget-object v10, v6, v10

    add-int/lit8 v12, v7, -0x8

    aget-object v12, v6, v12

    add-int/lit8 v13, v7, -0xe

    aget-object v13, v6, v13

    add-int/lit8 v14, v7, -0x10

    aget-object v14, v6, v14

    .line 267
    invoke-static {v10, v12, v13, v14}, Lcom/android/wifi/x/com/android/libraries/entitlement/eapaka/MasterKey;->doXor([B[B[B[B)[B

    move-result-object v10

    .line 266
    invoke-static {v2, v10}, Lcom/android/wifi/x/com/android/libraries/entitlement/eapaka/MasterKey;->doFunctionS(I[B)[B

    move-result-object v10

    aput-object v10, v6, v7

    add-int/lit8 v7, v7, 0x1

    goto :goto_57

    .line 271
    :cond_76
    new-array v7, v3, [B

    .line 272
    new-array v10, v3, [B

    .line 273
    new-array v12, v3, [B

    .line 274
    new-array v13, v3, [B

    .line 275
    new-array v14, v3, [B

    .line 276
    aget-object v15, v1, v4

    invoke-static {v15, v4, v7, v4, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 277
    aget-object v15, v1, v2

    invoke-static {v15, v4, v10, v4, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 278
    aget-object v15, v1, v0

    invoke-static {v15, v4, v12, v4, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    const/4 v15, 0x3

    move/from16 p0, v0

    .line 279
    aget-object v0, v1, v15

    invoke-static {v0, v4, v13, v4, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 280
    aget-object v0, v1, v3

    invoke-static {v0, v4, v14, v4, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    move v0, v4

    :goto_9d
    if-ge v0, v9, :cond_e9

    move/from16 v16, v2

    .line 286
    new-instance v2, Ljava/math/BigInteger;

    invoke-static {v5, v7}, Lcom/android/wifi/x/com/android/libraries/entitlement/eapaka/MasterKey;->doFunctionS(I[B)[B

    move-result-object v9

    invoke-direct {v2, v9}, Ljava/math/BigInteger;-><init>([B)V

    invoke-virtual {v2}, Ljava/math/BigInteger;->intValue()I

    move-result v2

    .line 287
    invoke-static {v0, v10, v12, v13}, Lcom/android/wifi/x/com/android/libraries/entitlement/eapaka/MasterKey;->doFunctionF(I[B[B[B)I

    move-result v9

    .line 288
    new-instance v5, Ljava/math/BigInteger;

    invoke-direct {v5, v14}, Ljava/math/BigInteger;-><init>([B)V

    invoke-virtual {v5}, Ljava/math/BigInteger;->intValue()I

    move-result v5

    .line 289
    new-instance v14, Ljava/math/BigInteger;

    move/from16 p2, v15

    aget-object v15, v6, v0

    invoke-direct {v14, v15}, Ljava/math/BigInteger;-><init>([B)V

    invoke-virtual {v14}, Ljava/math/BigInteger;->intValue()I

    move-result v14

    .line 290
    invoke-static {v0}, Lcom/android/wifi/x/com/android/libraries/entitlement/eapaka/MasterKey;->doFunctionK(I)I

    move-result v15

    add-int/2addr v2, v9

    add-int/2addr v2, v5

    add-int/2addr v2, v14

    add-int/2addr v2, v15

    const/16 v5, 0x1e

    .line 294
    invoke-static {v5, v10}, Lcom/android/wifi/x/com/android/libraries/entitlement/eapaka/MasterKey;->doFunctionS(I[B)[B

    move-result-object v5

    .line 296
    invoke-static {v2}, Lcom/android/wifi/x/com/android/libraries/entitlement/utils/BytesConverter;->convertIntegerTo4Bytes(I)[B

    move-result-object v2

    add-int/lit8 v0, v0, 0x1

    move/from16 v15, p2

    move-object v10, v7

    move-object v14, v13

    const/16 v9, 0x50

    move-object v7, v2

    move-object v13, v12

    move/from16 v2, v16

    move-object v12, v5

    const/4 v5, 0x5

    goto :goto_9d

    :cond_e9
    move/from16 v16, v2

    move/from16 p2, v15

    .line 300
    aget-object v0, v1, v4

    invoke-static {v0, v7}, Lcom/android/wifi/x/com/android/libraries/entitlement/eapaka/MasterKey;->addTwoBytes([B[B)[B

    move-result-object v0

    aput-object v0, v1, v4

    .line 301
    aget-object v0, v1, v16

    invoke-static {v0, v10}, Lcom/android/wifi/x/com/android/libraries/entitlement/eapaka/MasterKey;->addTwoBytes([B[B)[B

    move-result-object v0

    aput-object v0, v1, v16

    .line 302
    aget-object v0, v1, p0

    invoke-static {v0, v12}, Lcom/android/wifi/x/com/android/libraries/entitlement/eapaka/MasterKey;->addTwoBytes([B[B)[B

    move-result-object v0

    aput-object v0, v1, p0

    .line 303
    aget-object v0, v1, p2

    invoke-static {v0, v13}, Lcom/android/wifi/x/com/android/libraries/entitlement/eapaka/MasterKey;->addTwoBytes([B[B)[B

    move-result-object v0

    aput-object v0, v1, p2

    .line 304
    aget-object v0, v1, v3

    invoke-static {v0, v14}, Lcom/android/wifi/x/com/android/libraries/entitlement/eapaka/MasterKey;->addTwoBytes([B[B)[B

    move-result-object v0

    aput-object v0, v1, v3

    .line 308
    new-array v0, v8, [B

    .line 309
    aget-object v2, v1, v4

    invoke-static {v2, v4, v0, v4, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 310
    aget-object v2, v1, v16

    invoke-static {v2, v4, v0, v3, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 311
    aget-object v2, v1, p0

    const/16 v5, 0x8

    invoke-static {v2, v4, v0, v5, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 312
    aget-object v2, v1, p2

    const/16 v5, 0xc

    invoke-static {v2, v4, v0, v5, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 313
    aget-object v1, v1, v3

    invoke-static {v1, v4, v0, v11, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v0
.end method

.method private static doFunctionK(I)I
    .registers 2

    .line 0
    if-ltz p0, :cond_a

    const/16 v0, 0x13

    if-gt p0, v0, :cond_a

    const p0, 0x5a827999

    return p0

    :cond_a
    const/16 v0, 0x14

    if-gt v0, p0, :cond_16

    const/16 v0, 0x27

    if-gt p0, v0, :cond_16

    const p0, 0x6ed9eba1

    return p0

    :cond_16
    const/16 v0, 0x28

    if-gt v0, p0, :cond_22

    const/16 v0, 0x3b

    if-gt p0, v0, :cond_22

    const p0, -0x70e44324

    return p0

    :cond_22
    const/16 v0, 0x3c

    if-gt v0, p0, :cond_2e

    const/16 v0, 0x4f

    if-gt p0, v0, :cond_2e

    const p0, -0x359d3e2a    # -3715189.5f

    return p0

    :cond_2e
    const/4 p0, -0x1

    return p0
.end method

.method private static doFunctionS(I[B)[B
    .registers 4

    .line 327
    new-instance v0, Ljava/math/BigInteger;

    invoke-direct {v0, p1}, Ljava/math/BigInteger;-><init>([B)V

    invoke-virtual {v0, p0}, Ljava/math/BigInteger;->shiftLeft(I)Ljava/math/BigInteger;

    move-result-object v0

    .line 330
    new-instance v1, Ljava/math/BigInteger;

    invoke-direct {v1, p1}, Ljava/math/BigInteger;-><init>([B)V

    invoke-virtual {v1}, Ljava/math/BigInteger;->intValue()I

    move-result p1

    rsub-int/lit8 p0, p0, 0x20

    ushr-int p0, p1, p0

    int-to-long p0, p0

    .line 332
    invoke-static {p0, p1}, Ljava/math/BigInteger;->valueOf(J)Ljava/math/BigInteger;

    move-result-object p0

    .line 333
    invoke-virtual {v0, p0}, Ljava/math/BigInteger;->or(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object p0

    .line 334
    invoke-virtual {p0}, Ljava/math/BigInteger;->intValue()I

    move-result p0

    invoke-static {p0}, Lcom/android/wifi/x/com/android/libraries/entitlement/utils/BytesConverter;->convertIntegerTo4Bytes(I)[B

    move-result-object p0

    return-object p0
.end method

.method private static doXor([B[B[B[B)[B
    .registers 5

    .line 338
    new-instance v0, Ljava/math/BigInteger;

    invoke-direct {v0, p0}, Ljava/math/BigInteger;-><init>([B)V

    .line 339
    new-instance p0, Ljava/math/BigInteger;

    invoke-direct {p0, p1}, Ljava/math/BigInteger;-><init>([B)V

    .line 340
    new-instance p1, Ljava/math/BigInteger;

    invoke-direct {p1, p2}, Ljava/math/BigInteger;-><init>([B)V

    .line 341
    new-instance p2, Ljava/math/BigInteger;

    invoke-direct {p2, p3}, Ljava/math/BigInteger;-><init>([B)V

    .line 342
    invoke-virtual {v0, p0}, Ljava/math/BigInteger;->xor(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/math/BigInteger;->xor(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/math/BigInteger;->xor(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object p0

    .line 343
    invoke-virtual {p0}, Ljava/math/BigInteger;->intValue()I

    move-result p0

    invoke-static {p0}, Lcom/android/wifi/x/com/android/libraries/entitlement/utils/BytesConverter;->convertIntegerTo4Bytes(I)[B

    move-result-object p0

    return-object p0
.end method

.method private generatePsudoRandomNumber()[B
    .registers 16

    .line 146
    iget-object v0, p0, Lcom/android/wifi/x/com/android/libraries/entitlement/eapaka/MasterKey;->mMasterKey:[B

    const/4 v1, 0x0

    .line 151
    const-string v2, "ServiceEntitlement"

    if-eqz v0, :cond_63

    array-length v3, v0

    const/16 v4, 0x14

    if-eq v3, v4, :cond_d

    goto :goto_63

    :cond_d
    const v3, 0x10325476

    const v5, -0x3c2d1e10

    const v6, 0x67452301

    const v7, -0x10325477

    const v8, -0x67452302

    .line 160
    filled-new-array {v6, v7, v8, v3, v5}, [I

    move-result-object v3

    const/16 v5, 0xa0

    .line 183
    new-array v5, v5, [B

    const/4 v6, 0x0

    move v7, v6

    move v8, v7

    :goto_27
    const/4 v9, 0x4

    if-ge v7, v9, :cond_62

    move v9, v6

    :goto_2b
    const/4 v10, 0x2

    if-ge v9, v10, :cond_5f

    .line 193
    invoke-direct {p0, v3, v0}, Lcom/android/wifi/x/com/android/libraries/entitlement/eapaka/MasterKey;->doFunctionG([I[B)[B

    move-result-object v10

    if-eqz v10, :cond_59

    .line 194
    array-length v11, v10

    if-eq v11, v4, :cond_38

    goto :goto_59

    .line 199
    :cond_38
    invoke-static {v10, v6, v5, v8, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/lit8 v8, v8, 0x14

    const/4 v11, 0x1

    const/16 v12, 0x13

    :goto_40
    if-ltz v12, :cond_56

    .line 206
    aget-byte v13, v0, v12

    and-int/lit16 v13, v13, 0xff

    aget-byte v14, v10, v12

    and-int/lit16 v14, v14, 0xff

    add-int/2addr v13, v14

    add-int/2addr v11, v13

    and-int/lit16 v13, v11, 0xff

    int-to-byte v13, v13

    .line 207
    aput-byte v13, v0, v12

    shr-int/lit8 v11, v11, 0x8

    add-int/lit8 v12, v12, -0x1

    goto :goto_40

    :cond_56
    add-int/lit8 v9, v9, 0x1

    goto :goto_2b

    .line 195
    :cond_59
    :goto_59
    const-string p0, "Get invalid w value from G function!"

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    :cond_5f
    add-int/lit8 v7, v7, 0x1

    goto :goto_27

    :cond_62
    return-object v5

    .line 152
    :cond_63
    :goto_63
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v3, "Not a valid XKey!length="

    invoke-direct {p0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-nez v0, :cond_6f

    const-string v0, "null"

    goto :goto_74

    :cond_6f
    array-length v0, v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    :goto_74
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1
.end method


# virtual methods
.method from(Ljava/lang/String;[B[B)V
    .registers 7

    .line 83
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    .line 84
    array-length v0, p1

    array-length v1, p2

    add-int/2addr v0, v1

    array-length v1, p3

    add-int/2addr v0, v1

    new-array v0, v0, [B

    .line 86
    array-length v1, p1

    const/4 v2, 0x0

    invoke-static {p1, v2, v0, v2, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 87
    array-length p1, p1

    .line 88
    array-length v1, p2

    invoke-static {p2, v2, v0, p1, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 89
    array-length p2, p2

    add-int/2addr p1, p2

    .line 90
    array-length p2, p3

    invoke-static {p3, v2, v0, p1, p2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 94
    :try_start_1d
    const-string p1, "SHA-1"

    invoke-static {p1}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object p1

    .line 95
    invoke-virtual {p1, v0}, Ljava/security/MessageDigest;->update([B)V

    .line 96
    invoke-virtual {p1}, Ljava/security/MessageDigest;->digest()[B

    move-result-object p1

    iput-object p1, p0, Lcom/android/wifi/x/com/android/libraries/entitlement/eapaka/MasterKey;->mMasterKey:[B
    :try_end_2c
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_1d .. :try_end_2c} :catch_2d

    goto :goto_35

    :catch_2d
    move-exception p1

    .line 98
    const-string p2, "ServiceEntitlement"

    const-string p3, "process SHA-1 failed"

    invoke-static {p2, p3, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 102
    :goto_35
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/libraries/entitlement/eapaka/MasterKey;->generateTransientEapKeys()V

    return-void
.end method

.method generateTransientEapKeys()V
    .registers 6

    .line 115
    invoke-direct {p0}, Lcom/android/wifi/x/com/android/libraries/entitlement/eapaka/MasterKey;->generatePsudoRandomNumber()[B

    move-result-object v0

    if-eqz v0, :cond_32

    .line 117
    array-length v1, v0

    const/16 v2, 0xa0

    if-eq v1, v2, :cond_c

    goto :goto_32

    :cond_c
    const/16 v1, 0x10

    .line 123
    new-array v2, v1, [B

    iput-object v2, p0, Lcom/android/wifi/x/com/android/libraries/entitlement/eapaka/MasterKey;->mEncr:[B

    const/4 v3, 0x0

    .line 124
    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 126
    new-array v2, v1, [B

    iput-object v2, p0, Lcom/android/wifi/x/com/android/libraries/entitlement/eapaka/MasterKey;->mAut:[B

    .line 127
    invoke-static {v0, v1, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    const/16 v1, 0x40

    .line 129
    new-array v2, v1, [B

    iput-object v2, p0, Lcom/android/wifi/x/com/android/libraries/entitlement/eapaka/MasterKey;->mMsk:[B

    const/16 v4, 0x20

    .line 130
    invoke-static {v0, v4, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 132
    new-array v2, v1, [B

    iput-object v2, p0, Lcom/android/wifi/x/com/android/libraries/entitlement/eapaka/MasterKey;->mEmsk:[B

    const/16 p0, 0x60

    .line 133
    invoke-static {v0, p0, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-void

    .line 118
    :cond_32
    :goto_32
    const-string p0, "ServiceEntitlement"

    const-string v0, "Invalid TEKs data!"

    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public getAut()[B
    .registers 1

    .line 139
    iget-object p0, p0, Lcom/android/wifi/x/com/android/libraries/entitlement/eapaka/MasterKey;->mAut:[B

    return-object p0
.end method
