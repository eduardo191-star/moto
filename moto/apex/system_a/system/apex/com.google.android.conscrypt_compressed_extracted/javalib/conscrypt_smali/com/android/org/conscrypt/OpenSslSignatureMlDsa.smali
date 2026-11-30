.class public abstract Lcom/android/org/conscrypt/OpenSslSignatureMlDsa;
.super Ljava/security/SignatureSpi;
.source "OpenSslSignatureMlDsa.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/org/conscrypt/OpenSslSignatureMlDsa$MlDsa87;,
        Lcom/android/org/conscrypt/OpenSslSignatureMlDsa$MlDsa65;,
        Lcom/android/org/conscrypt/OpenSslSignatureMlDsa$MlDsa;
    }
.end annotation


# instance fields
.field private blacklist buffer:Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;

.field private blacklist privateKey:Lcom/android/org/conscrypt/OpenSslMlDsaPrivateKey;

.field private blacklist publicKey:Lcom/android/org/conscrypt/OpenSslMlDsaPublicKey;


# direct methods
.method public constructor blacklist <init>()V
    .registers 2

    .line 33
    invoke-direct {p0}, Ljava/security/SignatureSpi;-><init>()V

    .line 43
    new-instance v0, Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;

    invoke-direct {v0}, Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;-><init>()V

    iput-object v0, p0, Lcom/android/org/conscrypt/OpenSslSignatureMlDsa;->buffer:Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;

    return-void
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

    .line 97
    const/4 v0, 0x0

    return-object v0
.end method

.method protected whitelist test-api engineInitSign(Ljava/security/PrivateKey;)V
    .registers 6
    .param p1, "privateKey"    # Ljava/security/PrivateKey;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/InvalidKeyException;
        }
    .end annotation

    .line 102
    instance-of v0, p1, Lcom/android/org/conscrypt/OpenSslMlDsaPrivateKey;

    if-eqz v0, :cond_39

    .line 105
    move-object v0, p1

    check-cast v0, Lcom/android/org/conscrypt/OpenSslMlDsaPrivateKey;

    .line 106
    .local v0, "conscryptPrivateKey":Lcom/android/org/conscrypt/OpenSslMlDsaPrivateKey;
    invoke-virtual {v0}, Lcom/android/org/conscrypt/OpenSslMlDsaPrivateKey;->getMlDsaAlgorithm()Lcom/android/org/conscrypt/MlDsaAlgorithm;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/android/org/conscrypt/OpenSslSignatureMlDsa;->supportsAlgorithm(Lcom/android/org/conscrypt/MlDsaAlgorithm;)Z

    move-result v1

    if-eqz v1, :cond_1c

    .line 110
    iput-object v0, p0, Lcom/android/org/conscrypt/OpenSslSignatureMlDsa;->privateKey:Lcom/android/org/conscrypt/OpenSslMlDsaPrivateKey;

    .line 111
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/android/org/conscrypt/OpenSslSignatureMlDsa;->publicKey:Lcom/android/org/conscrypt/OpenSslMlDsaPublicKey;

    .line 112
    iget-object v1, p0, Lcom/android/org/conscrypt/OpenSslSignatureMlDsa;->buffer:Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;

    invoke-virtual {v1}, Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;->reset()V

    .line 113
    return-void

    .line 107
    :cond_1c
    new-instance v1, Ljava/security/InvalidKeyException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Key version mismatch: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 108
    invoke-virtual {v0}, Lcom/android/org/conscrypt/OpenSslMlDsaPrivateKey;->getMlDsaAlgorithm()Lcom/android/org/conscrypt/MlDsaAlgorithm;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/security/InvalidKeyException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 103
    .end local v0    # "conscryptPrivateKey":Lcom/android/org/conscrypt/OpenSslMlDsaPrivateKey;
    :cond_39
    new-instance v0, Ljava/security/InvalidKeyException;

    const-string v1, "PrivateKey must be OpenSslMlDsaPrivateKey"

    invoke-direct {v0, v1}, Ljava/security/InvalidKeyException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method protected whitelist test-api engineInitVerify(Ljava/security/PublicKey;)V
    .registers 5
    .param p1, "publicKey"    # Ljava/security/PublicKey;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/InvalidKeyException;
        }
    .end annotation

    .line 117
    instance-of v0, p1, Lcom/android/org/conscrypt/OpenSslMlDsaPublicKey;

    if-eqz v0, :cond_24

    .line 120
    move-object v0, p1

    check-cast v0, Lcom/android/org/conscrypt/OpenSslMlDsaPublicKey;

    .line 121
    .local v0, "conscryptPublicKey":Lcom/android/org/conscrypt/OpenSslMlDsaPublicKey;
    invoke-virtual {v0}, Lcom/android/org/conscrypt/OpenSslMlDsaPublicKey;->getMlDsaAlgorithm()Lcom/android/org/conscrypt/MlDsaAlgorithm;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/android/org/conscrypt/OpenSslSignatureMlDsa;->supportsAlgorithm(Lcom/android/org/conscrypt/MlDsaAlgorithm;)Z

    move-result v1

    if-eqz v1, :cond_1c

    .line 124
    iput-object v0, p0, Lcom/android/org/conscrypt/OpenSslSignatureMlDsa;->publicKey:Lcom/android/org/conscrypt/OpenSslMlDsaPublicKey;

    .line 125
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/android/org/conscrypt/OpenSslSignatureMlDsa;->privateKey:Lcom/android/org/conscrypt/OpenSslMlDsaPrivateKey;

    .line 126
    iget-object v1, p0, Lcom/android/org/conscrypt/OpenSslSignatureMlDsa;->buffer:Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;

    invoke-virtual {v1}, Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;->reset()V

    .line 127
    return-void

    .line 122
    :cond_1c
    new-instance v1, Ljava/security/InvalidKeyException;

    const-string v2, "Key algorithm mismatch"

    invoke-direct {v1, v2}, Ljava/security/InvalidKeyException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 118
    .end local v0    # "conscryptPublicKey":Lcom/android/org/conscrypt/OpenSslMlDsaPublicKey;
    :cond_24
    new-instance v0, Ljava/security/InvalidKeyException;

    const-string v1, "PublicKey must be OpenSslMlDsaPublicKey"

    invoke-direct {v0, v1}, Ljava/security/InvalidKeyException;-><init>(Ljava/lang/String;)V

    throw v0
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

    .line 132
    return-void
.end method

.method protected whitelist test-api engineSign()[B
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/SignatureException;
        }
    .end annotation

    .line 136
    iget-object v0, p0, Lcom/android/org/conscrypt/OpenSslSignatureMlDsa;->privateKey:Lcom/android/org/conscrypt/OpenSslMlDsaPrivateKey;

    if-eqz v0, :cond_6c

    .line 141
    sget-object v0, Lcom/android/org/conscrypt/OpenSslSignatureMlDsa$1;->$SwitchMap$com$android$org$conscrypt$MlDsaAlgorithm:[I

    iget-object v1, p0, Lcom/android/org/conscrypt/OpenSslSignatureMlDsa;->privateKey:Lcom/android/org/conscrypt/OpenSslMlDsaPrivateKey;

    invoke-virtual {v1}, Lcom/android/org/conscrypt/OpenSslMlDsaPrivateKey;->getMlDsaAlgorithm()Lcom/android/org/conscrypt/MlDsaAlgorithm;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/org/conscrypt/MlDsaAlgorithm;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_74

    .line 153
    new-instance v0, Ljava/security/SignatureException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unsupported algorithm: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/android/org/conscrypt/OpenSslSignatureMlDsa;->privateKey:Lcom/android/org/conscrypt/OpenSslMlDsaPrivateKey;

    invoke-virtual {v2}, Lcom/android/org/conscrypt/OpenSslMlDsaPrivateKey;->getMlDsaAlgorithm()Lcom/android/org/conscrypt/MlDsaAlgorithm;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/security/SignatureException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 148
    :pswitch_34
    iget-object v0, p0, Lcom/android/org/conscrypt/OpenSslSignatureMlDsa;->buffer:Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;

    .line 149
    invoke-virtual {v0}, Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;->array()[B

    move-result-object v0

    iget-object v1, p0, Lcom/android/org/conscrypt/OpenSslSignatureMlDsa;->buffer:Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;

    invoke-virtual {v1}, Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;->size()I

    move-result v1

    iget-object v2, p0, Lcom/android/org/conscrypt/OpenSslSignatureMlDsa;->privateKey:Lcom/android/org/conscrypt/OpenSslMlDsaPrivateKey;

    invoke-virtual {v2}, Lcom/android/org/conscrypt/OpenSslMlDsaPrivateKey;->getSeed()[B

    move-result-object v2

    .line 148
    invoke-static {v0, v1, v2}, Lcom/android/org/conscrypt/NativeCrypto;->MLDSA87_sign([BI[B)[B

    move-result-object v0

    .line 150
    .local v0, "sig":[B
    iget-object v1, p0, Lcom/android/org/conscrypt/OpenSslSignatureMlDsa;->buffer:Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;

    invoke-virtual {v1}, Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;->reset()V

    .line 151
    return-object v0

    .line 143
    .end local v0    # "sig":[B
    :pswitch_50
    iget-object v0, p0, Lcom/android/org/conscrypt/OpenSslSignatureMlDsa;->buffer:Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;

    .line 144
    invoke-virtual {v0}, Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;->array()[B

    move-result-object v0

    iget-object v1, p0, Lcom/android/org/conscrypt/OpenSslSignatureMlDsa;->buffer:Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;

    invoke-virtual {v1}, Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;->size()I

    move-result v1

    iget-object v2, p0, Lcom/android/org/conscrypt/OpenSslSignatureMlDsa;->privateKey:Lcom/android/org/conscrypt/OpenSslMlDsaPrivateKey;

    invoke-virtual {v2}, Lcom/android/org/conscrypt/OpenSslMlDsaPrivateKey;->getSeed()[B

    move-result-object v2

    .line 143
    invoke-static {v0, v1, v2}, Lcom/android/org/conscrypt/NativeCrypto;->MLDSA65_sign([BI[B)[B

    move-result-object v0

    .line 145
    .restart local v0    # "sig":[B
    iget-object v1, p0, Lcom/android/org/conscrypt/OpenSslSignatureMlDsa;->buffer:Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;

    invoke-virtual {v1}, Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;->reset()V

    .line 146
    return-object v0

    .line 138
    .end local v0    # "sig":[B
    :cond_6c
    new-instance v0, Ljava/security/SignatureException;

    const-string v1, "No privateKey provided"

    invoke-direct {v0, v1}, Ljava/security/SignatureException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_data_74
    .packed-switch 0x1
        :pswitch_50
        :pswitch_34
    .end packed-switch
.end method

.method protected whitelist test-api engineUpdate(B)V
    .registers 3
    .param p1, "input"    # B

    .line 86
    iget-object v0, p0, Lcom/android/org/conscrypt/OpenSslSignatureMlDsa;->buffer:Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;

    invoke-virtual {v0, p1}, Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;->write(I)V

    .line 87
    return-void
.end method

.method protected whitelist test-api engineUpdate([BII)V
    .registers 5
    .param p1, "input"    # [B
    .param p2, "offset"    # I
    .param p3, "len"    # I

    .line 91
    iget-object v0, p0, Lcom/android/org/conscrypt/OpenSslSignatureMlDsa;->buffer:Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;

    invoke-virtual {v0, p1, p2, p3}, Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;->write([BII)V

    .line 92
    return-void
.end method

.method protected whitelist test-api engineVerify([B)Z
    .registers 7
    .param p1, "sigBytes"    # [B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/SignatureException;
        }
    .end annotation

    .line 158
    iget-object v0, p0, Lcom/android/org/conscrypt/OpenSslSignatureMlDsa;->publicKey:Lcom/android/org/conscrypt/OpenSslMlDsaPublicKey;

    if-eqz v0, :cond_74

    .line 163
    sget-object v0, Lcom/android/org/conscrypt/OpenSslSignatureMlDsa$1;->$SwitchMap$com$android$org$conscrypt$MlDsaAlgorithm:[I

    iget-object v1, p0, Lcom/android/org/conscrypt/OpenSslSignatureMlDsa;->publicKey:Lcom/android/org/conscrypt/OpenSslMlDsaPublicKey;

    invoke-virtual {v1}, Lcom/android/org/conscrypt/OpenSslMlDsaPublicKey;->getMlDsaAlgorithm()Lcom/android/org/conscrypt/MlDsaAlgorithm;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/org/conscrypt/MlDsaAlgorithm;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x0

    const/4 v2, 0x1

    packed-switch v0, :pswitch_data_7c

    .line 175
    new-instance v0, Ljava/security/SignatureException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unsupported algorithm: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/android/org/conscrypt/OpenSslSignatureMlDsa;->publicKey:Lcom/android/org/conscrypt/OpenSslMlDsaPublicKey;

    invoke-virtual {v2}, Lcom/android/org/conscrypt/OpenSslMlDsaPublicKey;->getMlDsaAlgorithm()Lcom/android/org/conscrypt/MlDsaAlgorithm;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/security/SignatureException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 170
    :pswitch_36
    iget-object v0, p0, Lcom/android/org/conscrypt/OpenSslSignatureMlDsa;->buffer:Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;

    .line 171
    invoke-virtual {v0}, Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;->array()[B

    move-result-object v0

    iget-object v3, p0, Lcom/android/org/conscrypt/OpenSslSignatureMlDsa;->buffer:Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;

    invoke-virtual {v3}, Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;->size()I

    move-result v3

    iget-object v4, p0, Lcom/android/org/conscrypt/OpenSslSignatureMlDsa;->publicKey:Lcom/android/org/conscrypt/OpenSslMlDsaPublicKey;

    invoke-virtual {v4}, Lcom/android/org/conscrypt/OpenSslMlDsaPublicKey;->getRaw()[B

    move-result-object v4

    .line 170
    invoke-static {v0, v3, p1, v4}, Lcom/android/org/conscrypt/NativeCrypto;->MLDSA87_verify([BI[B[B)I

    move-result v0

    .line 172
    .local v0, "result":I
    iget-object v3, p0, Lcom/android/org/conscrypt/OpenSslSignatureMlDsa;->buffer:Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;

    invoke-virtual {v3}, Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;->reset()V

    .line 173
    if-ne v0, v2, :cond_54

    move v1, v2

    :cond_54
    return v1

    .line 165
    .end local v0    # "result":I
    :pswitch_55
    iget-object v0, p0, Lcom/android/org/conscrypt/OpenSslSignatureMlDsa;->buffer:Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;

    .line 166
    invoke-virtual {v0}, Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;->array()[B

    move-result-object v0

    iget-object v3, p0, Lcom/android/org/conscrypt/OpenSslSignatureMlDsa;->buffer:Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;

    invoke-virtual {v3}, Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;->size()I

    move-result v3

    iget-object v4, p0, Lcom/android/org/conscrypt/OpenSslSignatureMlDsa;->publicKey:Lcom/android/org/conscrypt/OpenSslMlDsaPublicKey;

    invoke-virtual {v4}, Lcom/android/org/conscrypt/OpenSslMlDsaPublicKey;->getRaw()[B

    move-result-object v4

    .line 165
    invoke-static {v0, v3, p1, v4}, Lcom/android/org/conscrypt/NativeCrypto;->MLDSA65_verify([BI[B[B)I

    move-result v0

    .line 167
    .restart local v0    # "result":I
    iget-object v3, p0, Lcom/android/org/conscrypt/OpenSslSignatureMlDsa;->buffer:Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;

    invoke-virtual {v3}, Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;->reset()V

    .line 168
    if-ne v0, v2, :cond_73

    move v1, v2

    :cond_73
    return v1

    .line 160
    .end local v0    # "result":I
    :cond_74
    new-instance v0, Ljava/security/SignatureException;

    const-string v1, "No publicKey provided"

    invoke-direct {v0, v1}, Ljava/security/SignatureException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_data_7c
    .packed-switch 0x1
        :pswitch_55
        :pswitch_36
    .end packed-switch
.end method

.method abstract blacklist supportsAlgorithm(Lcom/android/org/conscrypt/MlDsaAlgorithm;)Z
.end method
