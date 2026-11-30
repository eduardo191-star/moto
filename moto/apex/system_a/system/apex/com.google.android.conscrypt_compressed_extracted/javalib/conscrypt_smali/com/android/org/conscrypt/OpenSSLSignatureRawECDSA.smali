.class public Lcom/android/org/conscrypt/OpenSSLSignatureRawECDSA;
.super Ljava/security/SignatureSpi;
.source "OpenSSLSignatureRawECDSA.java"


# instance fields
.field private blacklist buffer:Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;

.field private blacklist key:Lcom/android/org/conscrypt/OpenSSLKey;


# direct methods
.method public constructor blacklist <init>()V
    .registers 2

    .line 43
    invoke-direct {p0}, Ljava/security/SignatureSpi;-><init>()V

    .line 41
    new-instance v0, Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;

    invoke-direct {v0}, Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;-><init>()V

    iput-object v0, p0, Lcom/android/org/conscrypt/OpenSSLSignatureRawECDSA;->buffer:Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;

    .line 43
    return-void
.end method

.method private static blacklist verifyKey(Lcom/android/org/conscrypt/OpenSSLKey;)Lcom/android/org/conscrypt/OpenSSLKey;
    .registers 4
    .param p0, "key"    # Lcom/android/org/conscrypt/OpenSSLKey;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/InvalidKeyException;
        }
    .end annotation

    .line 62
    invoke-virtual {p0}, Lcom/android/org/conscrypt/OpenSSLKey;->getNativeRef()Lcom/android/org/conscrypt/NativeRef$EVP_PKEY;

    move-result-object v0

    invoke-static {v0}, Lcom/android/org/conscrypt/NativeCrypto;->EVP_PKEY_type(Lcom/android/org/conscrypt/NativeRef$EVP_PKEY;)I

    move-result v0

    .line 63
    .local v0, "pkeyType":I
    const/16 v1, 0x198

    if-ne v0, v1, :cond_d

    .line 66
    return-object p0

    .line 64
    :cond_d
    new-instance v1, Ljava/security/InvalidKeyException;

    const-string v2, "Non-EC key used to initialize EC signature."

    invoke-direct {v1, v2}, Ljava/security/InvalidKeyException;-><init>(Ljava/lang/String;)V

    throw v1
.end method


# virtual methods
.method protected whitelist test-api engineGetParameter(Ljava/lang/String;)Ljava/lang/Object;
    .registers 3
    .param p1, "param"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/InvalidParameterException;
        }
    .end annotation

    .line 58
    const/4 v0, 0x0

    return-object v0
.end method

.method protected whitelist test-api engineInitSign(Ljava/security/PrivateKey;)V
    .registers 3
    .param p1, "privateKey"    # Ljava/security/PrivateKey;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/InvalidKeyException;
        }
    .end annotation

    .line 71
    invoke-static {p1}, Lcom/android/org/conscrypt/OpenSSLKey;->fromPrivateKey(Ljava/security/PrivateKey;)Lcom/android/org/conscrypt/OpenSSLKey;

    move-result-object v0

    invoke-static {v0}, Lcom/android/org/conscrypt/OpenSSLSignatureRawECDSA;->verifyKey(Lcom/android/org/conscrypt/OpenSSLKey;)Lcom/android/org/conscrypt/OpenSSLKey;

    move-result-object v0

    iput-object v0, p0, Lcom/android/org/conscrypt/OpenSSLSignatureRawECDSA;->key:Lcom/android/org/conscrypt/OpenSSLKey;

    .line 72
    return-void
.end method

.method protected whitelist test-api engineInitVerify(Ljava/security/PublicKey;)V
    .registers 3
    .param p1, "publicKey"    # Ljava/security/PublicKey;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/InvalidKeyException;
        }
    .end annotation

    .line 76
    invoke-static {p1}, Lcom/android/org/conscrypt/OpenSSLKey;->fromPublicKey(Ljava/security/PublicKey;)Lcom/android/org/conscrypt/OpenSSLKey;

    move-result-object v0

    invoke-static {v0}, Lcom/android/org/conscrypt/OpenSSLSignatureRawECDSA;->verifyKey(Lcom/android/org/conscrypt/OpenSSLKey;)Lcom/android/org/conscrypt/OpenSSLKey;

    move-result-object v0

    iput-object v0, p0, Lcom/android/org/conscrypt/OpenSSLSignatureRawECDSA;->key:Lcom/android/org/conscrypt/OpenSSLKey;

    .line 77
    return-void
.end method

.method protected whitelist test-api engineSetParameter(Ljava/lang/String;Ljava/lang/Object;)V
    .registers 3
    .param p1, "param"    # Ljava/lang/String;
    .param p2, "value"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/InvalidParameterException;
        }
    .end annotation

    .line 82
    return-void
.end method

.method protected whitelist test-api engineSign()[B
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/SignatureException;
        }
    .end annotation

    .line 86
    iget-object v0, p0, Lcom/android/org/conscrypt/OpenSSLSignatureRawECDSA;->key:Lcom/android/org/conscrypt/OpenSSLKey;

    if-eqz v0, :cond_4f

    .line 91
    iget-object v0, p0, Lcom/android/org/conscrypt/OpenSSLSignatureRawECDSA;->key:Lcom/android/org/conscrypt/OpenSSLKey;

    invoke-virtual {v0}, Lcom/android/org/conscrypt/OpenSSLKey;->getNativeRef()Lcom/android/org/conscrypt/NativeRef$EVP_PKEY;

    move-result-object v0

    invoke-static {v0}, Lcom/android/org/conscrypt/NativeCrypto;->ECDSA_size(Lcom/android/org/conscrypt/NativeRef$EVP_PKEY;)I

    move-result v0

    .line 92
    .local v0, "output_size":I
    new-array v1, v0, [B

    .line 94
    .local v1, "outputBuffer":[B
    :try_start_10
    iget-object v2, p0, Lcom/android/org/conscrypt/OpenSSLSignatureRawECDSA;->buffer:Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;

    .line 95
    invoke-virtual {v2}, Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;->array()[B

    move-result-object v2

    iget-object v3, p0, Lcom/android/org/conscrypt/OpenSSLSignatureRawECDSA;->buffer:Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;

    invoke-virtual {v3}, Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;->size()I

    move-result v3

    iget-object v4, p0, Lcom/android/org/conscrypt/OpenSSLSignatureRawECDSA;->key:Lcom/android/org/conscrypt/OpenSSLKey;

    invoke-virtual {v4}, Lcom/android/org/conscrypt/OpenSSLKey;->getNativeRef()Lcom/android/org/conscrypt/NativeRef$EVP_PKEY;

    move-result-object v4

    .line 94
    invoke-static {v2, v3, v1, v4}, Lcom/android/org/conscrypt/NativeCrypto;->ECDSA_sign([BI[BLcom/android/org/conscrypt/NativeRef$EVP_PKEY;)I

    move-result v2

    .line 96
    .local v2, "bytes_written":I
    if-ltz v2, :cond_38

    .line 102
    if-eq v2, v0, :cond_31

    .line 103
    new-array v3, v2, [B

    .line 104
    .local v3, "newBuffer":[B
    const/4 v4, 0x0

    invoke-static {v1, v4, v3, v4, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    :try_end_30
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_30} :catch_42
    .catchall {:try_start_10 .. :try_end_30} :catchall_40

    .line 105
    move-object v1, v3

    .line 107
    .end local v3    # "newBuffer":[B
    :cond_31
    nop

    .line 111
    iget-object v3, p0, Lcom/android/org/conscrypt/OpenSSLSignatureRawECDSA;->buffer:Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;

    invoke-virtual {v3}, Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;->reset()V

    .line 107
    return-object v1

    .line 97
    :cond_38
    :try_start_38
    new-instance v3, Ljava/security/SignatureException;

    const-string v4, "Could not compute signature."

    invoke-direct {v3, v4}, Ljava/security/SignatureException;-><init>(Ljava/lang/String;)V

    .end local v0    # "output_size":I
    .end local v1    # "outputBuffer":[B
    .end local p0    # "this":Lcom/android/org/conscrypt/OpenSSLSignatureRawECDSA;
    throw v3
    :try_end_40
    .catch Ljava/lang/Exception; {:try_start_38 .. :try_end_40} :catch_42
    .catchall {:try_start_38 .. :try_end_40} :catchall_40

    .line 111
    .end local v2    # "bytes_written":I
    .restart local v0    # "output_size":I
    .restart local v1    # "outputBuffer":[B
    .restart local p0    # "this":Lcom/android/org/conscrypt/OpenSSLSignatureRawECDSA;
    :catchall_40
    move-exception v2

    goto :goto_49

    .line 108
    :catch_42
    move-exception v2

    .line 109
    .local v2, "ex":Ljava/lang/Exception;
    :try_start_43
    new-instance v3, Ljava/security/SignatureException;

    invoke-direct {v3, v2}, Ljava/security/SignatureException;-><init>(Ljava/lang/Throwable;)V

    .end local v0    # "output_size":I
    .end local v1    # "outputBuffer":[B
    .end local p0    # "this":Lcom/android/org/conscrypt/OpenSSLSignatureRawECDSA;
    throw v3
    :try_end_49
    .catchall {:try_start_43 .. :try_end_49} :catchall_40

    .line 111
    .end local v2    # "ex":Ljava/lang/Exception;
    .restart local v0    # "output_size":I
    .restart local v1    # "outputBuffer":[B
    .restart local p0    # "this":Lcom/android/org/conscrypt/OpenSSLSignatureRawECDSA;
    :goto_49
    iget-object v3, p0, Lcom/android/org/conscrypt/OpenSSLSignatureRawECDSA;->buffer:Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;

    invoke-virtual {v3}, Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;->reset()V

    .line 112
    throw v2

    .line 88
    .end local v0    # "output_size":I
    .end local v1    # "outputBuffer":[B
    :cond_4f
    new-instance v0, Ljava/security/SignatureException;

    const-string v1, "No key provided"

    invoke-direct {v0, v1}, Ljava/security/SignatureException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method protected whitelist test-api engineUpdate(B)V
    .registers 3
    .param p1, "input"    # B

    .line 47
    iget-object v0, p0, Lcom/android/org/conscrypt/OpenSSLSignatureRawECDSA;->buffer:Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;

    invoke-virtual {v0, p1}, Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;->write(I)V

    .line 48
    return-void
.end method

.method protected whitelist test-api engineUpdate([BII)V
    .registers 5
    .param p1, "input"    # [B
    .param p2, "offset"    # I
    .param p3, "len"    # I

    .line 52
    iget-object v0, p0, Lcom/android/org/conscrypt/OpenSSLSignatureRawECDSA;->buffer:Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;

    invoke-virtual {v0, p1, p2, p3}, Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;->write([BII)V

    .line 53
    return-void
.end method

.method protected whitelist test-api engineVerify([B)Z
    .registers 5
    .param p1, "sigBytes"    # [B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/SignatureException;
        }
    .end annotation

    .line 117
    iget-object v0, p0, Lcom/android/org/conscrypt/OpenSSLSignatureRawECDSA;->key:Lcom/android/org/conscrypt/OpenSSLKey;

    if-eqz v0, :cond_3f

    .line 123
    :try_start_4
    iget-object v0, p0, Lcom/android/org/conscrypt/OpenSSLSignatureRawECDSA;->buffer:Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;

    .line 124
    invoke-virtual {v0}, Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;->array()[B

    move-result-object v0

    iget-object v1, p0, Lcom/android/org/conscrypt/OpenSSLSignatureRawECDSA;->buffer:Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;

    invoke-virtual {v1}, Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;->size()I

    move-result v1

    iget-object v2, p0, Lcom/android/org/conscrypt/OpenSSLSignatureRawECDSA;->key:Lcom/android/org/conscrypt/OpenSSLKey;

    invoke-virtual {v2}, Lcom/android/org/conscrypt/OpenSSLKey;->getNativeRef()Lcom/android/org/conscrypt/NativeRef$EVP_PKEY;

    move-result-object v2

    .line 123
    invoke-static {v0, v1, p1, v2}, Lcom/android/org/conscrypt/NativeCrypto;->ECDSA_verify([BI[BLcom/android/org/conscrypt/NativeRef$EVP_PKEY;)I

    move-result v0
    :try_end_1a
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_1a} :catch_32
    .catchall {:try_start_4 .. :try_end_1a} :catchall_30

    .line 125
    .local v0, "result":I
    const/4 v1, -0x1

    if-eq v0, v1, :cond_28

    .line 128
    const/4 v1, 0x1

    if-ne v0, v1, :cond_21

    goto :goto_22

    :cond_21
    const/4 v1, 0x0

    .line 132
    :goto_22
    iget-object v2, p0, Lcom/android/org/conscrypt/OpenSSLSignatureRawECDSA;->buffer:Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;

    invoke-virtual {v2}, Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;->reset()V

    .line 128
    return v1

    .line 126
    :cond_28
    :try_start_28
    new-instance v1, Ljava/security/SignatureException;

    const-string v2, "Could not verify signature."

    invoke-direct {v1, v2}, Ljava/security/SignatureException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Lcom/android/org/conscrypt/OpenSSLSignatureRawECDSA;
    .end local p1    # "sigBytes":[B
    throw v1
    :try_end_30
    .catch Ljava/lang/Exception; {:try_start_28 .. :try_end_30} :catch_32
    .catchall {:try_start_28 .. :try_end_30} :catchall_30

    .line 132
    .end local v0    # "result":I
    .restart local p0    # "this":Lcom/android/org/conscrypt/OpenSSLSignatureRawECDSA;
    .restart local p1    # "sigBytes":[B
    :catchall_30
    move-exception v0

    goto :goto_39

    .line 129
    :catch_32
    move-exception v0

    .line 130
    .local v0, "ex":Ljava/lang/Exception;
    :try_start_33
    new-instance v1, Ljava/security/SignatureException;

    invoke-direct {v1, v0}, Ljava/security/SignatureException;-><init>(Ljava/lang/Throwable;)V

    .end local p0    # "this":Lcom/android/org/conscrypt/OpenSSLSignatureRawECDSA;
    .end local p1    # "sigBytes":[B
    throw v1
    :try_end_39
    .catchall {:try_start_33 .. :try_end_39} :catchall_30

    .line 132
    .end local v0    # "ex":Ljava/lang/Exception;
    .restart local p0    # "this":Lcom/android/org/conscrypt/OpenSSLSignatureRawECDSA;
    .restart local p1    # "sigBytes":[B
    :goto_39
    iget-object v1, p0, Lcom/android/org/conscrypt/OpenSSLSignatureRawECDSA;->buffer:Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;

    invoke-virtual {v1}, Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;->reset()V

    .line 133
    throw v0

    .line 119
    :cond_3f
    new-instance v0, Ljava/security/SignatureException;

    const-string v1, "No key provided"

    invoke-direct {v0, v1}, Ljava/security/SignatureException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
