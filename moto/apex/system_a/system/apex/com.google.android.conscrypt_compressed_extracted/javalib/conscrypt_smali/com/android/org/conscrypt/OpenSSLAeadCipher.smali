.class public abstract Lcom/android/org/conscrypt/OpenSSLAeadCipher;
.super Lcom/android/org/conscrypt/OpenSSLCipher;
.source "OpenSSLAeadCipher.java"


# static fields
.field static final blacklist DEFAULT_TAG_SIZE_BITS:I = 0x80

.field private static final blacklist ENABLE_BYTEBUFFER_OPTIMIZATIONS:Z = true

.field private static final blacklist logger:Ljava/util/logging/Logger;


# instance fields
.field private blacklist aadBuf:Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;

.field private blacklist buf:Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;

.field blacklist bufCount:I

.field blacklist evpAead:J

.field private blacklist mustInitialize:Z

.field private blacklist previousIv:[B

.field private blacklist previousKey:[B

.field blacklist tagLengthInBytes:I


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 41
    const-class v0, Lcom/android/org/conscrypt/OpenSSLAeadCipher;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/logging/Logger;->getLogger(Ljava/lang/String;)Ljava/util/logging/Logger;

    move-result-object v0

    sput-object v0, Lcom/android/org/conscrypt/OpenSSLAeadCipher;->logger:Ljava/util/logging/Logger;

    return-void
.end method

.method protected constructor blacklist <init>(Lcom/android/org/conscrypt/OpenSSLCipher$Mode;)V
    .registers 3
    .param p1, "mode"    # Lcom/android/org/conscrypt/OpenSSLCipher$Mode;

    .line 97
    sget-object v0, Lcom/android/org/conscrypt/OpenSSLCipher$Padding;->NOPADDING:Lcom/android/org/conscrypt/OpenSSLCipher$Padding;

    invoke-direct {p0, p1, v0}, Lcom/android/org/conscrypt/OpenSSLCipher;-><init>(Lcom/android/org/conscrypt/OpenSSLCipher$Mode;Lcom/android/org/conscrypt/OpenSSLCipher$Padding;)V

    .line 74
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/org/conscrypt/OpenSSLAeadCipher;->buf:Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;

    .line 89
    iput-object v0, p0, Lcom/android/org/conscrypt/OpenSSLAeadCipher;->aadBuf:Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;

    .line 98
    return-void
.end method

.method private blacklist arraysAreEqual([B[B)Z
    .registers 8
    .param p1, "a"    # [B
    .param p2, "b"    # [B

    .line 110
    array-length v0, p1

    array-length v1, p2

    const/4 v2, 0x0

    if-eq v0, v1, :cond_6

    .line 111
    return v2

    .line 114
    :cond_6
    const/4 v0, 0x0

    .line 115
    .local v0, "diff":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_8
    array-length v3, p1

    if-ge v1, v3, :cond_14

    .line 116
    aget-byte v3, p1, v1

    aget-byte v4, p2, v1

    xor-int/2addr v3, v4

    or-int/2addr v0, v3

    .line 115
    add-int/lit8 v1, v1, 0x1

    goto :goto_8

    .line 118
    .end local v1    # "i":I
    :cond_14
    if-nez v0, :cond_17

    const/4 v2, 0x1

    :cond_17
    return v2
.end method

.method private blacklist checkInitialization()V
    .registers 3

    .line 101
    iget-boolean v0, p0, Lcom/android/org/conscrypt/OpenSSLAeadCipher;->mustInitialize:Z

    if-nez v0, :cond_5

    .line 105
    return-void

    .line 102
    :cond_5
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Cannot re-use same key and IV for multiple encryptions"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private blacklist getAad()[B
    .registers 4

    .line 354
    iget-object v0, p0, Lcom/android/org/conscrypt/OpenSSLAeadCipher;->aadBuf:Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;

    if-nez v0, :cond_7

    .line 355
    sget-object v0, Lcom/android/org/conscrypt/EmptyArray;->BYTE:[B

    return-object v0

    .line 357
    :cond_7
    iget-object v0, p0, Lcom/android/org/conscrypt/OpenSSLAeadCipher;->aadBuf:Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;

    invoke-virtual {v0}, Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;->array()[B

    move-result-object v0

    array-length v0, v0

    iget-object v1, p0, Lcom/android/org/conscrypt/OpenSSLAeadCipher;->aadBuf:Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;

    invoke-virtual {v1}, Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;->size()I

    move-result v1

    .line 361
    iget-object v2, p0, Lcom/android/org/conscrypt/OpenSSLAeadCipher;->aadBuf:Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;

    .line 357
    if-ne v0, v1, :cond_1d

    .line 359
    invoke-virtual {v2}, Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;->array()[B

    move-result-object v0

    return-object v0

    .line 361
    :cond_1d
    invoke-virtual {v2}, Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    return-object v0
.end method

.method private blacklist reset()V
    .registers 6

    .line 122
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/org/conscrypt/OpenSSLAeadCipher;->aadBuf:Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;

    .line 123
    iget-object v1, p0, Lcom/android/org/conscrypt/OpenSSLAeadCipher;->buf:Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;

    const/4 v2, 0x0

    if-nez v1, :cond_b

    .line 124
    iput v2, p0, Lcom/android/org/conscrypt/OpenSSLAeadCipher;->bufCount:I

    .line 125
    return-void

    .line 127
    :cond_b
    iget-object v1, p0, Lcom/android/org/conscrypt/OpenSSLAeadCipher;->buf:Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;

    invoke-virtual {v1}, Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;->array()[B

    move-result-object v1

    array-length v1, v1

    .line 128
    .local v1, "bufMemSize":I
    const/16 v3, 0x400

    if-le v1, v3, :cond_1f

    iget v3, p0, Lcom/android/org/conscrypt/OpenSSLAeadCipher;->bufCount:I

    div-int/lit8 v4, v1, 0x8

    if-ge v3, v4, :cond_1f

    .line 131
    iput-object v0, p0, Lcom/android/org/conscrypt/OpenSSLAeadCipher;->buf:Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;

    goto :goto_24

    .line 134
    :cond_1f
    iget-object v0, p0, Lcom/android/org/conscrypt/OpenSSLAeadCipher;->buf:Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;

    invoke-virtual {v0}, Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;->reset()V

    .line 136
    :goto_24
    iput v2, p0, Lcom/android/org/conscrypt/OpenSSLAeadCipher;->bufCount:I

    .line 137
    return-void
.end method

.method private blacklist throwAEADBadTagExceptionIfAvailable(Ljava/lang/String;Ljava/lang/Throwable;)V
    .registers 8
    .param p1, "message"    # Ljava/lang/String;
    .param p2, "cause"    # Ljava/lang/Throwable;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/crypto/BadPaddingException;
        }
    .end annotation

    .line 330
    :try_start_0
    const-string v0, "javax.crypto.AEADBadTagException"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Class;

    const-class v2, Ljava/lang/String;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    .line 331
    invoke-virtual {v0, v1}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0
    :try_end_12
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_12} :catch_3c

    .line 334
    .local v0, "aeadBadTagConstructor":Ljava/lang/reflect/Constructor;, "Ljava/lang/reflect/Constructor<*>;"
    nop

    .line 336
    const/4 v1, 0x0

    .line 338
    .local v1, "badTagException":Ljavax/crypto/BadPaddingException;
    :try_start_14
    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljavax/crypto/BadPaddingException;

    move-object v1, v2

    .line 339
    invoke-virtual {v1, p2}, Ljavax/crypto/BadPaddingException;->initCause(Ljava/lang/Throwable;)Ljava/lang/Throwable;
    :try_end_22
    .catch Ljava/lang/IllegalAccessException; {:try_start_14 .. :try_end_22} :catch_36
    .catch Ljava/lang/InstantiationException; {:try_start_14 .. :try_end_22} :catch_34
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_14 .. :try_end_22} :catch_23

    goto :goto_37

    .line 344
    :catch_23
    move-exception v2

    .line 345
    .local v2, "e2":Ljava/lang/reflect/InvocationTargetException;
    new-instance v3, Ljavax/crypto/BadPaddingException;

    invoke-direct {v3}, Ljavax/crypto/BadPaddingException;-><init>()V

    .line 346
    invoke-virtual {v2}, Ljava/lang/reflect/InvocationTargetException;->getTargetException()Ljava/lang/Throwable;

    move-result-object v4

    .line 345
    invoke-virtual {v3, v4}, Ljavax/crypto/BadPaddingException;->initCause(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    move-result-object v3

    check-cast v3, Ljavax/crypto/BadPaddingException;

    throw v3

    .line 342
    .end local v2    # "e2":Ljava/lang/reflect/InvocationTargetException;
    :catch_34
    move-exception v2

    goto :goto_37

    .line 340
    :catch_36
    move-exception v2

    .line 347
    :goto_37
    nop

    .line 348
    if-nez v1, :cond_3b

    .line 351
    return-void

    .line 349
    :cond_3b
    throw v1

    .line 332
    .end local v0    # "aeadBadTagConstructor":Ljava/lang/reflect/Constructor;, "Ljava/lang/reflect/Constructor<*>;"
    .end local v1    # "badTagException":Ljavax/crypto/BadPaddingException;
    :catch_3c
    move-exception v0

    .line 333
    .local v0, "ignored":Ljava/lang/Exception;
    return-void
.end method


# virtual methods
.method blacklist allowsNonceReuse()Z
    .registers 2

    .line 226
    const/4 v0, 0x0

    return v0
.end method

.method blacklist appendToBuf([BII)V
    .registers 5
    .param p1, "input"    # [B
    .param p2, "inputOffset"    # I
    .param p3, "inputLen"    # I

    .line 309
    array-length v0, p1

    invoke-static {v0, p2, p3}, Lcom/android/org/conscrypt/ArrayUtils;->checkOffsetAndCount(III)V

    .line 310
    iget-object v0, p0, Lcom/android/org/conscrypt/OpenSSLAeadCipher;->buf:Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;

    if-nez v0, :cond_f

    .line 311
    new-instance v0, Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;

    invoke-direct {v0, p3}, Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;-><init>(I)V

    iput-object v0, p0, Lcom/android/org/conscrypt/OpenSSLAeadCipher;->buf:Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;

    .line 313
    :cond_f
    iget-object v0, p0, Lcom/android/org/conscrypt/OpenSSLAeadCipher;->buf:Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;

    invoke-virtual {v0, p1, p2, p3}, Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;->write([BII)V

    .line 314
    iget v0, p0, Lcom/android/org/conscrypt/OpenSSLAeadCipher;->bufCount:I

    add-int/2addr v0, p3

    iput v0, p0, Lcom/android/org/conscrypt/OpenSSLAeadCipher;->bufCount:I

    .line 315
    return-void
.end method

.method blacklist checkSupportedPadding(Lcom/android/org/conscrypt/OpenSSLCipher$Padding;)V
    .registers 4
    .param p1, "padding"    # Lcom/android/org/conscrypt/OpenSSLCipher$Padding;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/crypto/NoSuchPaddingException;
        }
    .end annotation

    .line 444
    sget-object v0, Lcom/android/org/conscrypt/OpenSSLCipher$Padding;->NOPADDING:Lcom/android/org/conscrypt/OpenSSLCipher$Padding;

    if-ne p1, v0, :cond_5

    .line 447
    return-void

    .line 445
    :cond_5
    new-instance v0, Ljavax/crypto/NoSuchPaddingException;

    const-string v1, "Must be NoPadding for AEAD ciphers"

    invoke-direct {v0, v1}, Ljavax/crypto/NoSuchPaddingException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method blacklist checkSupportedTagLength(I)V
    .registers 5
    .param p1, "tagLenBits"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/InvalidAlgorithmParameterException;
        }
    .end annotation

    .line 214
    rem-int/lit8 v0, p1, 0x8

    if-nez v0, :cond_5

    .line 218
    return-void

    .line 215
    :cond_5
    new-instance v0, Ljava/security/InvalidAlgorithmParameterException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Tag length must be a multiple of 8; was "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/security/InvalidAlgorithmParameterException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method blacklist doFinalInternal(Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;)I
    .registers 11
    .param p1, "input"    # Ljava/nio/ByteBuffer;
    .param p2, "output"    # Ljava/nio/ByteBuffer;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/crypto/ShortBufferException;,
            Ljavax/crypto/IllegalBlockSizeException;,
            Ljavax/crypto/BadPaddingException;
        }
    .end annotation

    .line 366
    invoke-direct {p0}, Lcom/android/org/conscrypt/OpenSSLAeadCipher;->checkInitialization()V

    .line 367
    invoke-direct {p0}, Lcom/android/org/conscrypt/OpenSSLAeadCipher;->getAad()[B

    move-result-object v7

    .line 370
    .local v7, "aad":[B
    :try_start_7
    invoke-virtual {p0}, Lcom/android/org/conscrypt/OpenSSLAeadCipher;->isEncrypting()Z

    move-result v0
    :try_end_b
    .catch Ljavax/crypto/BadPaddingException; {:try_start_7 .. :try_end_b} :catch_37

    .line 374
    move v2, v0

    iget-wide v0, p0, Lcom/android/org/conscrypt/OpenSSLAeadCipher;->evpAead:J

    .line 370
    if-eqz v2, :cond_1d

    .line 371
    :try_start_10
    iget-object v2, p0, Lcom/android/org/conscrypt/OpenSSLAeadCipher;->encodedKey:[B

    iget v3, p0, Lcom/android/org/conscrypt/OpenSSLAeadCipher;->tagLengthInBytes:I

    iget-object v5, p0, Lcom/android/org/conscrypt/OpenSSLAeadCipher;->iv:[B
    :try_end_16
    .catch Ljavax/crypto/BadPaddingException; {:try_start_10 .. :try_end_16} :catch_37

    move-object v6, p1

    move-object v4, p2

    .end local p1    # "input":Ljava/nio/ByteBuffer;
    .end local p2    # "output":Ljava/nio/ByteBuffer;
    .local v4, "output":Ljava/nio/ByteBuffer;
    .local v6, "input":Ljava/nio/ByteBuffer;
    :try_start_18
    invoke-static/range {v0 .. v7}, Lcom/android/org/conscrypt/NativeCrypto;->EVP_AEAD_CTX_seal_buf(J[BILjava/nio/ByteBuffer;[BLjava/nio/ByteBuffer;[B)I

    move-result p1

    .local p1, "bytesWritten":I
    goto :goto_29

    .line 374
    .end local v4    # "output":Ljava/nio/ByteBuffer;
    .end local v6    # "input":Ljava/nio/ByteBuffer;
    .local p1, "input":Ljava/nio/ByteBuffer;
    .restart local p2    # "output":Ljava/nio/ByteBuffer;
    :cond_1d
    move-object v6, p1

    move-object v4, p2

    .end local p1    # "input":Ljava/nio/ByteBuffer;
    .end local p2    # "output":Ljava/nio/ByteBuffer;
    .restart local v4    # "output":Ljava/nio/ByteBuffer;
    .restart local v6    # "input":Ljava/nio/ByteBuffer;
    iget-object v2, p0, Lcom/android/org/conscrypt/OpenSSLAeadCipher;->encodedKey:[B

    iget v3, p0, Lcom/android/org/conscrypt/OpenSSLAeadCipher;->tagLengthInBytes:I

    iget-object v5, p0, Lcom/android/org/conscrypt/OpenSSLAeadCipher;->iv:[B

    invoke-static/range {v0 .. v7}, Lcom/android/org/conscrypt/NativeCrypto;->EVP_AEAD_CTX_open_buf(J[BILjava/nio/ByteBuffer;[BLjava/nio/ByteBuffer;[B)I

    move-result p1
    :try_end_29
    .catch Ljavax/crypto/BadPaddingException; {:try_start_18 .. :try_end_29} :catch_34

    .line 380
    .local p1, "bytesWritten":I
    :goto_29
    nop

    .line 381
    invoke-virtual {p0}, Lcom/android/org/conscrypt/OpenSSLAeadCipher;->isEncrypting()Z

    move-result p2

    if-eqz p2, :cond_33

    .line 382
    const/4 p2, 0x1

    iput-boolean p2, p0, Lcom/android/org/conscrypt/OpenSSLAeadCipher;->mustInitialize:Z

    .line 384
    :cond_33
    return p1

    .line 377
    .end local p1    # "bytesWritten":I
    :catch_34
    move-exception v0

    move-object p1, v0

    goto :goto_3b

    .end local v4    # "output":Ljava/nio/ByteBuffer;
    .end local v6    # "input":Ljava/nio/ByteBuffer;
    .local p1, "input":Ljava/nio/ByteBuffer;
    .restart local p2    # "output":Ljava/nio/ByteBuffer;
    :catch_37
    move-exception v0

    move-object v6, p1

    move-object v4, p2

    move-object p1, v0

    .line 378
    .end local p2    # "output":Ljava/nio/ByteBuffer;
    .restart local v4    # "output":Ljava/nio/ByteBuffer;
    .restart local v6    # "input":Ljava/nio/ByteBuffer;
    .local p1, "e":Ljavax/crypto/BadPaddingException;
    :goto_3b
    invoke-virtual {p1}, Ljavax/crypto/BadPaddingException;->getMessage()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1}, Ljavax/crypto/BadPaddingException;->getCause()Ljava/lang/Throwable;

    move-result-object v0

    invoke-direct {p0, p2, v0}, Lcom/android/org/conscrypt/OpenSSLAeadCipher;->throwAEADBadTagExceptionIfAvailable(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 379
    throw p1
.end method

.method blacklist doFinalInternal([BII[BI)I
    .registers 18
    .param p1, "input"    # [B
    .param p2, "inputOffset"    # I
    .param p3, "inputLen"    # I
    .param p4, "output"    # [B
    .param p5, "outputOffset"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/crypto/ShortBufferException;,
            Ljavax/crypto/IllegalBlockSizeException;,
            Ljavax/crypto/BadPaddingException;
        }
    .end annotation

    .line 390
    move/from16 v6, p5

    invoke-direct {p0}, Lcom/android/org/conscrypt/OpenSSLAeadCipher;->checkInitialization()V

    .line 395
    iget v0, p0, Lcom/android/org/conscrypt/OpenSSLAeadCipher;->bufCount:I

    if-lez v0, :cond_1d

    .line 396
    if-lez p3, :cond_e

    .line 397
    invoke-virtual/range {p0 .. p3}, Lcom/android/org/conscrypt/OpenSSLAeadCipher;->appendToBuf([BII)V

    .line 399
    :cond_e
    iget-object v0, p0, Lcom/android/org/conscrypt/OpenSSLAeadCipher;->buf:Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;

    invoke-virtual {v0}, Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;->array()[B

    move-result-object v0

    .line 400
    .local v0, "in":[B
    const/4 v1, 0x0

    .line 401
    .local v1, "inOffset":I
    iget v2, p0, Lcom/android/org/conscrypt/OpenSSLAeadCipher;->bufCount:I

    move-object/from16 v5, p4

    move-object v8, v0

    move v9, v1

    move v10, v2

    .local v2, "inLen":I
    goto :goto_48

    .line 403
    .end local v0    # "in":[B
    .end local v1    # "inOffset":I
    .end local v2    # "inLen":I
    :cond_1d
    if-nez p3, :cond_27

    if-nez p1, :cond_27

    .line 404
    sget-object v0, Lcom/android/org/conscrypt/EmptyArray;->BYTE:[B

    .line 405
    .restart local v0    # "in":[B
    move v1, p2

    move-object/from16 v5, p4

    .restart local v1    # "inOffset":I
    goto :goto_44

    .line 406
    .end local v0    # "in":[B
    .end local v1    # "inOffset":I
    :cond_27
    move-object/from16 v5, p4

    if-ne p1, v5, :cond_42

    add-int v0, p2, p3

    if-le v0, v6, :cond_31

    if-le p2, v6, :cond_3a

    :cond_31
    if-lt p2, v6, :cond_42

    add-int v0, v6, p3

    iget v1, p0, Lcom/android/org/conscrypt/OpenSSLAeadCipher;->tagLengthInBytes:I

    add-int/2addr v0, v1

    if-le v0, p2, :cond_42

    .line 412
    :cond_3a
    add-int v0, p2, p3

    invoke-static {p1, p2, v0}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v0

    .line 413
    .restart local v0    # "in":[B
    const/4 v1, 0x0

    .restart local v1    # "inOffset":I
    goto :goto_44

    .line 415
    .end local v0    # "in":[B
    .end local v1    # "inOffset":I
    :cond_42
    move-object v0, p1

    .line 416
    .restart local v0    # "in":[B
    move v1, p2

    .line 418
    .restart local v1    # "inOffset":I
    :goto_44
    move v2, p3

    move-object v8, v0

    move v9, v1

    move v10, v2

    .line 421
    .end local v0    # "in":[B
    .end local v1    # "inOffset":I
    .local v8, "in":[B
    .local v9, "inOffset":I
    .local v10, "inLen":I
    :goto_48
    invoke-direct {p0}, Lcom/android/org/conscrypt/OpenSSLAeadCipher;->getAad()[B

    move-result-object v11

    .line 424
    .local v11, "aad":[B
    :try_start_4c
    invoke-virtual {p0}, Lcom/android/org/conscrypt/OpenSSLAeadCipher;->isEncrypting()Z

    move-result v0
    :try_end_50
    .catch Ljavax/crypto/BadPaddingException; {:try_start_4c .. :try_end_50} :catch_7b

    .line 428
    iget-wide v1, p0, Lcom/android/org/conscrypt/OpenSSLAeadCipher;->evpAead:J

    .line 424
    if-eqz v0, :cond_5f

    .line 425
    :try_start_54
    iget-object v3, p0, Lcom/android/org/conscrypt/OpenSSLAeadCipher;->encodedKey:[B

    iget v4, p0, Lcom/android/org/conscrypt/OpenSSLAeadCipher;->tagLengthInBytes:I

    iget-object v7, p0, Lcom/android/org/conscrypt/OpenSSLAeadCipher;->iv:[B

    invoke-static/range {v1 .. v11}, Lcom/android/org/conscrypt/NativeCrypto;->EVP_AEAD_CTX_seal(J[BI[BI[B[BII[B)I

    move-result v0

    .local v0, "bytesWritten":I
    goto :goto_6d

    .line 428
    .end local v0    # "bytesWritten":I
    :cond_5f
    iget-object v3, p0, Lcom/android/org/conscrypt/OpenSSLAeadCipher;->encodedKey:[B

    iget v4, p0, Lcom/android/org/conscrypt/OpenSSLAeadCipher;->tagLengthInBytes:I

    iget-object v7, p0, Lcom/android/org/conscrypt/OpenSSLAeadCipher;->iv:[B

    move-object/from16 v5, p4

    move/from16 v6, p5

    invoke-static/range {v1 .. v11}, Lcom/android/org/conscrypt/NativeCrypto;->EVP_AEAD_CTX_open(J[BI[BI[B[BII[B)I

    move-result v0
    :try_end_6d
    .catch Ljavax/crypto/BadPaddingException; {:try_start_54 .. :try_end_6d} :catch_7b

    .line 434
    .restart local v0    # "bytesWritten":I
    :goto_6d
    nop

    .line 435
    invoke-virtual {p0}, Lcom/android/org/conscrypt/OpenSSLAeadCipher;->isEncrypting()Z

    move-result v1

    if-eqz v1, :cond_77

    .line 436
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/android/org/conscrypt/OpenSSLAeadCipher;->mustInitialize:Z

    .line 438
    :cond_77
    invoke-direct {p0}, Lcom/android/org/conscrypt/OpenSSLAeadCipher;->reset()V

    .line 439
    return v0

    .line 431
    .end local v0    # "bytesWritten":I
    :catch_7b
    move-exception v0

    .line 432
    .local v0, "e":Ljavax/crypto/BadPaddingException;
    invoke-virtual {v0}, Ljavax/crypto/BadPaddingException;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, Ljavax/crypto/BadPaddingException;->getCause()Ljava/lang/Throwable;

    move-result-object v2

    invoke-direct {p0, v1, v2}, Lcom/android/org/conscrypt/OpenSSLAeadCipher;->throwAEADBadTagExceptionIfAvailable(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 433
    throw v0
.end method

.method protected whitelist test-api engineDoFinal(Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;)I
    .registers 6
    .param p1, "input"    # Ljava/nio/ByteBuffer;
    .param p2, "output"    # Ljava/nio/ByteBuffer;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/crypto/ShortBufferException;,
            Ljavax/crypto/IllegalBlockSizeException;,
            Ljavax/crypto/BadPaddingException;
        }
    .end annotation

    .line 235
    if-eqz p1, :cond_7f

    if-eqz p2, :cond_7f

    .line 238
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/android/org/conscrypt/OpenSSLAeadCipher;->getOutputSizeForFinal(I)I

    move-result v0

    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v1

    if-gt v0, v1, :cond_77

    .line 241
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->isReadOnly()Z

    move-result v0

    if-nez v0, :cond_6f

    .line 244
    iget v0, p0, Lcom/android/org/conscrypt/OpenSSLAeadCipher;->bufCount:I

    if-eqz v0, :cond_21

    .line 245
    invoke-super {p0, p1, p2}, Lcom/android/org/conscrypt/OpenSSLCipher;->engineDoFinal(Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;)I

    move-result v0

    return v0

    .line 248
    :cond_21
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->isDirect()Z

    move-result v0

    if-nez v0, :cond_39

    .line 249
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    .line 250
    .local v0, "incap":I
    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v1

    .line 251
    .local v1, "inputClone":Ljava/nio/ByteBuffer;
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->mark()Ljava/nio/Buffer;

    .line 252
    invoke-virtual {v1, p1}, Ljava/nio/ByteBuffer;->put(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    .line 253
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->reset()Ljava/nio/Buffer;

    .line 254
    move-object p1, v1

    .line 256
    .end local v0    # "incap":I
    .end local v1    # "inputClone":Ljava/nio/ByteBuffer;
    :cond_39
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->isDirect()Z

    move-result v0

    if-nez v0, :cond_5b

    .line 257
    nop

    .line 258
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/android/org/conscrypt/OpenSSLAeadCipher;->getOutputSizeForFinal(I)I

    move-result v0

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 259
    .local v0, "outputClone":Ljava/nio/ByteBuffer;
    invoke-virtual {p0, p1, v0}, Lcom/android/org/conscrypt/OpenSSLAeadCipher;->doFinalInternal(Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;)I

    move-result v1

    .line 260
    .local v1, "bytesWritten":I
    invoke-virtual {p2, v0}, Ljava/nio/ByteBuffer;->put(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    .line 261
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->limit()I

    move-result v2

    invoke-virtual {p1, v2}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 262
    .end local v0    # "outputClone":Ljava/nio/ByteBuffer;
    goto :goto_6e

    .line 263
    .end local v1    # "bytesWritten":I
    :cond_5b
    invoke-virtual {p0, p1, p2}, Lcom/android/org/conscrypt/OpenSSLAeadCipher;->doFinalInternal(Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;)I

    move-result v1

    .line 264
    .restart local v1    # "bytesWritten":I
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    add-int/2addr v0, v1

    invoke-virtual {p2, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 265
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->limit()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 268
    :goto_6e
    return v1

    .line 242
    .end local v1    # "bytesWritten":I
    :cond_6f
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Cannot write to Read Only ByteBuffer"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 239
    :cond_77
    new-instance v0, Lcom/android/org/conscrypt/ShortBufferWithoutStackTraceException;

    const-string v1, "Insufficient Bytes for Output Buffer"

    invoke-direct {v0, v1}, Lcom/android/org/conscrypt/ShortBufferWithoutStackTraceException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 236
    :cond_7f
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "Null ByteBuffer Error"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method protected whitelist test-api engineDoFinal([BII[BI)I
    .registers 8
    .param p1, "input"    # [B
    .param p2, "inputOffset"    # I
    .param p3, "inputLen"    # I
    .param p4, "output"    # [B
    .param p5, "outputOffset"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/crypto/ShortBufferException;,
            Ljavax/crypto/IllegalBlockSizeException;,
            Ljavax/crypto/BadPaddingException;
        }
    .end annotation

    .line 299
    if-eqz p4, :cond_17

    .line 302
    invoke-virtual {p0, p3}, Lcom/android/org/conscrypt/OpenSSLAeadCipher;->getOutputSizeForFinal(I)I

    move-result v0

    array-length v1, p4

    sub-int/2addr v1, p5

    if-gt v0, v1, :cond_f

    .line 305
    invoke-virtual/range {p0 .. p5}, Lcom/android/org/conscrypt/OpenSSLAeadCipher;->doFinalInternal([BII[BI)I

    move-result v0

    return v0

    .line 303
    :cond_f
    new-instance v0, Lcom/android/org/conscrypt/ShortBufferWithoutStackTraceException;

    const-string v1, "Insufficient output space"

    invoke-direct {v0, v1}, Lcom/android/org/conscrypt/ShortBufferWithoutStackTraceException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 300
    :cond_17
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "output == null"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method protected whitelist test-api engineDoFinal([BII)[B
    .registers 12
    .param p1, "input"    # [B
    .param p2, "inputOffset"    # I
    .param p3, "inputLen"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/crypto/IllegalBlockSizeException;,
            Ljavax/crypto/BadPaddingException;
        }
    .end annotation

    .line 274
    invoke-virtual {p0, p3}, Lcom/android/org/conscrypt/OpenSSLAeadCipher;->getOutputSizeForFinal(I)I

    move-result v1

    .line 276
    .local v1, "maximumLen":I
    new-array v6, v1, [B

    .line 280
    .local v6, "output":[B
    const/4 v7, 0x0

    move-object v2, p0

    move-object v3, p1

    move v4, p2

    move v5, p3

    .end local p1    # "input":[B
    .end local p2    # "inputOffset":I
    .end local p3    # "inputLen":I
    .local v3, "input":[B
    .local v4, "inputOffset":I
    .local v5, "inputLen":I
    :try_start_b
    invoke-virtual/range {v2 .. v7}, Lcom/android/org/conscrypt/OpenSSLAeadCipher;->doFinalInternal([BII[BI)I

    move-result p1
    :try_end_f
    .catch Ljavax/crypto/ShortBufferException; {:try_start_b .. :try_end_f} :catch_1e

    .line 284
    .local p1, "bytesWritten":I
    nop

    .line 286
    array-length p2, v6

    if-ne p1, p2, :cond_14

    .line 287
    return-object v6

    .line 288
    :cond_14
    if-nez p1, :cond_19

    .line 289
    sget-object p2, Lcom/android/org/conscrypt/EmptyArray;->BYTE:[B

    return-object p2

    .line 291
    :cond_19
    invoke-static {v6, p1}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object p2

    return-object p2

    .line 281
    .end local p1    # "bytesWritten":I
    :catch_1e
    move-exception v0

    move-object p1, v0

    .line 283
    .local p1, "e":Ljavax/crypto/ShortBufferException;
    new-instance p2, Ljava/lang/RuntimeException;

    const-string p3, "our calculated buffer was too small"

    invoke-direct {p2, p3, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2
.end method

.method blacklist engineInitInternal([BLjava/security/spec/AlgorithmParameterSpec;Ljava/security/SecureRandom;)V
    .registers 12
    .param p1, "encodedKey"    # [B
    .param p2, "params"    # Ljava/security/spec/AlgorithmParameterSpec;
    .param p3, "random"    # Ljava/security/SecureRandom;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/InvalidKeyException;,
            Ljava/security/InvalidAlgorithmParameterException;
        }
    .end annotation

    .line 145
    if-nez p2, :cond_6

    .line 146
    const/4 v0, 0x0

    .line 147
    .local v0, "iv":[B
    const/16 v1, 0x80

    .local v1, "tagLenBits":I
    goto :goto_2b

    .line 149
    .end local v0    # "iv":[B
    .end local v1    # "tagLenBits":I
    :cond_6
    invoke-static {p2}, Lcom/android/org/conscrypt/Platform;->fromGCMParameterSpec(Ljava/security/spec/AlgorithmParameterSpec;)Lcom/android/org/conscrypt/GCMParameters;

    move-result-object v0

    .line 150
    .local v0, "gcmParams":Lcom/android/org/conscrypt/GCMParameters;
    if-eqz v0, :cond_17

    .line 151
    invoke-virtual {v0}, Lcom/android/org/conscrypt/GCMParameters;->getIV()[B

    move-result-object v1

    .line 152
    .local v1, "iv":[B
    invoke-virtual {v0}, Lcom/android/org/conscrypt/GCMParameters;->getTLen()I

    move-result v2

    move-object v0, v1

    move v1, v2

    .local v2, "tagLenBits":I
    goto :goto_2b

    .line 153
    .end local v1    # "iv":[B
    .end local v2    # "tagLenBits":I
    :cond_17
    instance-of v1, p2, Ljavax/crypto/spec/IvParameterSpec;

    if-eqz v1, :cond_26

    .line 154
    move-object v1, p2

    check-cast v1, Ljavax/crypto/spec/IvParameterSpec;

    .line 155
    .local v1, "ivParams":Ljavax/crypto/spec/IvParameterSpec;
    invoke-virtual {v1}, Ljavax/crypto/spec/IvParameterSpec;->getIV()[B

    move-result-object v2

    .line 156
    .local v2, "iv":[B
    const/16 v1, 0x80

    .line 157
    .local v1, "tagLenBits":I
    move-object v0, v2

    goto :goto_2b

    .line 158
    .end local v1    # "tagLenBits":I
    .end local v2    # "iv":[B
    :cond_26
    const/4 v1, 0x0

    .line 159
    .local v1, "iv":[B
    const/16 v2, 0x80

    move-object v0, v1

    move v1, v2

    .line 163
    .local v0, "iv":[B
    .local v1, "tagLenBits":I
    :goto_2b
    invoke-virtual {p0, v1}, Lcom/android/org/conscrypt/OpenSSLAeadCipher;->checkSupportedTagLength(I)V

    .line 165
    div-int/lit8 v2, v1, 0x8

    iput v2, p0, Lcom/android/org/conscrypt/OpenSSLAeadCipher;->tagLengthInBytes:I

    .line 167
    invoke-virtual {p0}, Lcom/android/org/conscrypt/OpenSSLAeadCipher;->isEncrypting()Z

    move-result v2

    .line 169
    .local v2, "encrypting":Z
    array-length v3, p1

    invoke-virtual {p0, v3}, Lcom/android/org/conscrypt/OpenSSLAeadCipher;->getEVP_AEAD(I)J

    move-result-wide v3

    iput-wide v3, p0, Lcom/android/org/conscrypt/OpenSSLAeadCipher;->evpAead:J

    .line 171
    iget-wide v3, p0, Lcom/android/org/conscrypt/OpenSSLAeadCipher;->evpAead:J

    invoke-static {v3, v4}, Lcom/android/org/conscrypt/NativeCrypto;->EVP_AEAD_nonce_length(J)I

    move-result v3

    .line 172
    .local v3, "expectedIvLength":I
    const-string v4, " mode"

    if-nez v0, :cond_76

    if-eqz v3, :cond_76

    .line 173
    if-eqz v2, :cond_57

    .line 178
    new-array v0, v3, [B

    .line 179
    if-eqz p3, :cond_53

    .line 180
    invoke-virtual {p3, v0}, Ljava/security/SecureRandom;->nextBytes([B)V

    goto :goto_c4

    .line 182
    :cond_53
    invoke-static {v0}, Lcom/android/org/conscrypt/NativeCrypto;->RAND_bytes([B)V

    goto :goto_c4

    .line 174
    :cond_57
    new-instance v5, Ljava/security/InvalidAlgorithmParameterException;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "IV must be specified in "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v7, p0, Lcom/android/org/conscrypt/OpenSSLAeadCipher;->mode:Lcom/android/org/conscrypt/OpenSSLCipher$Mode;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v5, v4}, Ljava/security/InvalidAlgorithmParameterException;-><init>(Ljava/lang/String;)V

    throw v5

    .line 184
    :cond_76
    if-nez v3, :cond_9a

    if-nez v0, :cond_7b

    goto :goto_9a

    .line 185
    :cond_7b
    new-instance v5, Ljava/security/InvalidAlgorithmParameterException;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "IV not used in "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v7, p0, Lcom/android/org/conscrypt/OpenSSLAeadCipher;->mode:Lcom/android/org/conscrypt/OpenSSLCipher$Mode;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v5, v4}, Ljava/security/InvalidAlgorithmParameterException;-><init>(Ljava/lang/String;)V

    throw v5

    .line 186
    :cond_9a
    :goto_9a
    if-eqz v0, :cond_c4

    array-length v4, v0

    if-ne v4, v3, :cond_a0

    goto :goto_c4

    .line 187
    :cond_a0
    new-instance v4, Ljava/security/InvalidAlgorithmParameterException;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Expected IV length of "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " but was "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    array-length v6, v0

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/security/InvalidAlgorithmParameterException;-><init>(Ljava/lang/String;)V

    throw v4

    .line 191
    :cond_c4
    :goto_c4
    invoke-virtual {p0}, Lcom/android/org/conscrypt/OpenSSLAeadCipher;->isEncrypting()Z

    move-result v4

    if-eqz v4, :cond_fa

    if-eqz v0, :cond_fa

    invoke-virtual {p0}, Lcom/android/org/conscrypt/OpenSSLAeadCipher;->allowsNonceReuse()Z

    move-result v4

    if-nez v4, :cond_fa

    .line 192
    iget-object v4, p0, Lcom/android/org/conscrypt/OpenSSLAeadCipher;->previousKey:[B

    if-eqz v4, :cond_f6

    iget-object v4, p0, Lcom/android/org/conscrypt/OpenSSLAeadCipher;->previousIv:[B

    if-eqz v4, :cond_f6

    iget-object v4, p0, Lcom/android/org/conscrypt/OpenSSLAeadCipher;->previousKey:[B

    .line 193
    invoke-direct {p0, v4, p1}, Lcom/android/org/conscrypt/OpenSSLAeadCipher;->arraysAreEqual([B[B)Z

    move-result v4

    if-eqz v4, :cond_f6

    iget-object v4, p0, Lcom/android/org/conscrypt/OpenSSLAeadCipher;->previousIv:[B

    .line 194
    invoke-direct {p0, v4, v0}, Lcom/android/org/conscrypt/OpenSSLAeadCipher;->arraysAreEqual([B[B)Z

    move-result v4

    if-nez v4, :cond_eb

    goto :goto_f6

    .line 195
    :cond_eb
    const/4 v4, 0x1

    iput-boolean v4, p0, Lcom/android/org/conscrypt/OpenSSLAeadCipher;->mustInitialize:Z

    .line 196
    new-instance v4, Ljava/security/InvalidAlgorithmParameterException;

    const-string v5, "When using AEAD key and IV must not be re-used"

    invoke-direct {v4, v5}, Ljava/security/InvalidAlgorithmParameterException;-><init>(Ljava/lang/String;)V

    throw v4

    .line 200
    :cond_f6
    :goto_f6
    iput-object p1, p0, Lcom/android/org/conscrypt/OpenSSLAeadCipher;->previousKey:[B

    .line 201
    iput-object v0, p0, Lcom/android/org/conscrypt/OpenSSLAeadCipher;->previousIv:[B

    .line 203
    :cond_fa
    const/4 v4, 0x0

    iput-boolean v4, p0, Lcom/android/org/conscrypt/OpenSSLAeadCipher;->mustInitialize:Z

    .line 204
    iput-object v0, p0, Lcom/android/org/conscrypt/OpenSSLAeadCipher;->iv:[B

    .line 205
    const/4 v5, 0x0

    iput-object v5, p0, Lcom/android/org/conscrypt/OpenSSLAeadCipher;->aadBuf:Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;

    .line 206
    iget-object v5, p0, Lcom/android/org/conscrypt/OpenSSLAeadCipher;->buf:Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;

    if-eqz v5, :cond_10b

    .line 207
    iget-object v5, p0, Lcom/android/org/conscrypt/OpenSSLAeadCipher;->buf:Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;

    invoke-virtual {v5}, Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;->reset()V

    .line 209
    :cond_10b
    iput v4, p0, Lcom/android/org/conscrypt/OpenSSLAeadCipher;->bufCount:I

    .line 210
    return-void
.end method

.method protected whitelist test-api engineUpdateAAD(Ljava/nio/ByteBuffer;)V
    .registers 6
    .param p1, "buf"    # Ljava/nio/ByteBuffer;

    .line 470
    invoke-direct {p0}, Lcom/android/org/conscrypt/OpenSSLAeadCipher;->checkInitialization()V

    .line 471
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    .line 472
    .local v0, "inputLen":I
    iget-object v1, p0, Lcom/android/org/conscrypt/OpenSSLAeadCipher;->aadBuf:Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;

    const/4 v2, 0x0

    if-nez v1, :cond_22

    .line 473
    new-instance v1, Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;

    invoke-direct {v1, v0}, Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;-><init>(I)V

    iput-object v1, p0, Lcom/android/org/conscrypt/OpenSSLAeadCipher;->aadBuf:Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;

    .line 475
    iget-object v1, p0, Lcom/android/org/conscrypt/OpenSSLAeadCipher;->aadBuf:Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;

    invoke-virtual {v1}, Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;->array()[B

    move-result-object v1

    invoke-virtual {p1, v1, v2, v0}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    .line 476
    iget-object v1, p0, Lcom/android/org/conscrypt/OpenSSLAeadCipher;->aadBuf:Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;

    invoke-virtual {v1, v0}, Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;->setCountManually(I)V

    .line 477
    return-void

    .line 479
    :cond_22
    new-array v1, v0, [B

    .line 480
    .local v1, "input":[B
    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 481
    iget-object v3, p0, Lcom/android/org/conscrypt/OpenSSLAeadCipher;->aadBuf:Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;

    invoke-virtual {v3, v1, v2, v0}, Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;->write([BII)V

    .line 482
    return-void
.end method

.method protected whitelist test-api engineUpdateAAD([BII)V
    .registers 5
    .param p1, "input"    # [B
    .param p2, "inputOffset"    # I
    .param p3, "inputLen"    # I

    .line 460
    invoke-direct {p0}, Lcom/android/org/conscrypt/OpenSSLAeadCipher;->checkInitialization()V

    .line 461
    iget-object v0, p0, Lcom/android/org/conscrypt/OpenSSLAeadCipher;->aadBuf:Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;

    if-nez v0, :cond_e

    .line 462
    new-instance v0, Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;

    invoke-direct {v0, p3}, Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;-><init>(I)V

    iput-object v0, p0, Lcom/android/org/conscrypt/OpenSSLAeadCipher;->aadBuf:Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;

    .line 464
    :cond_e
    iget-object v0, p0, Lcom/android/org/conscrypt/OpenSSLAeadCipher;->aadBuf:Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;

    invoke-virtual {v0, p1, p2, p3}, Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;->write([BII)V

    .line 465
    return-void
.end method

.method abstract blacklist getEVP_AEAD(I)J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/InvalidKeyException;
        }
    .end annotation
.end method

.method blacklist getOutputSizeForUpdate(I)I
    .registers 3
    .param p1, "inputLen"    # I

    .line 454
    const/4 v0, 0x0

    return v0
.end method

.method blacklist updateInternal([BII[BII)I
    .registers 8
    .param p1, "input"    # [B
    .param p2, "inputOffset"    # I
    .param p3, "inputLen"    # I
    .param p4, "output"    # [B
    .param p5, "outputOffset"    # I
    .param p6, "maximumLen"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/crypto/ShortBufferException;
        }
    .end annotation

    .line 320
    invoke-direct {p0}, Lcom/android/org/conscrypt/OpenSSLAeadCipher;->checkInitialization()V

    .line 321
    invoke-virtual {p0, p1, p2, p3}, Lcom/android/org/conscrypt/OpenSSLAeadCipher;->appendToBuf([BII)V

    .line 322
    const/4 v0, 0x0

    return v0
.end method
