.class public Lcom/android/org/conscrypt/OpenSslSignatureSlhDsa;
.super Ljava/security/SignatureSpi;
.source "OpenSslSignatureSlhDsa.java"


# instance fields
.field private blacklist buffer:Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;

.field private blacklist privateKey:Lcom/android/org/conscrypt/OpenSslSlhDsaPrivateKey;

.field private blacklist publicKey:Lcom/android/org/conscrypt/OpenSslSlhDsaPublicKey;


# direct methods
.method public constructor blacklist <init>()V
    .registers 2

    .line 40
    invoke-direct {p0}, Ljava/security/SignatureSpi;-><init>()V

    .line 38
    new-instance v0, Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;

    invoke-direct {v0}, Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;-><init>()V

    iput-object v0, p0, Lcom/android/org/conscrypt/OpenSslSignatureSlhDsa;->buffer:Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;

    .line 40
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

    .line 55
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

    .line 60
    move-object v0, p1

    check-cast v0, Lcom/android/org/conscrypt/OpenSslSlhDsaPrivateKey;

    iput-object v0, p0, Lcom/android/org/conscrypt/OpenSslSignatureSlhDsa;->privateKey:Lcom/android/org/conscrypt/OpenSslSlhDsaPrivateKey;

    .line 61
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/org/conscrypt/OpenSslSignatureSlhDsa;->publicKey:Lcom/android/org/conscrypt/OpenSslSlhDsaPublicKey;

    .line 62
    iget-object v0, p0, Lcom/android/org/conscrypt/OpenSslSignatureSlhDsa;->buffer:Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;

    invoke-virtual {v0}, Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;->reset()V

    .line 63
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

    .line 67
    move-object v0, p1

    check-cast v0, Lcom/android/org/conscrypt/OpenSslSlhDsaPublicKey;

    iput-object v0, p0, Lcom/android/org/conscrypt/OpenSslSignatureSlhDsa;->publicKey:Lcom/android/org/conscrypt/OpenSslSlhDsaPublicKey;

    .line 68
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/org/conscrypt/OpenSslSignatureSlhDsa;->privateKey:Lcom/android/org/conscrypt/OpenSslSlhDsaPrivateKey;

    .line 69
    iget-object v0, p0, Lcom/android/org/conscrypt/OpenSslSignatureSlhDsa;->buffer:Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;

    invoke-virtual {v0}, Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;->reset()V

    .line 70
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

    .line 75
    return-void
.end method

.method protected whitelist test-api engineSign()[B
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/SignatureException;
        }
    .end annotation

    .line 79
    iget-object v0, p0, Lcom/android/org/conscrypt/OpenSslSignatureSlhDsa;->privateKey:Lcom/android/org/conscrypt/OpenSslSlhDsaPrivateKey;

    if-eqz v0, :cond_20

    .line 83
    iget-object v0, p0, Lcom/android/org/conscrypt/OpenSslSignatureSlhDsa;->buffer:Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;

    .line 84
    invoke-virtual {v0}, Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;->array()[B

    move-result-object v0

    iget-object v1, p0, Lcom/android/org/conscrypt/OpenSslSignatureSlhDsa;->buffer:Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;

    invoke-virtual {v1}, Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;->size()I

    move-result v1

    iget-object v2, p0, Lcom/android/org/conscrypt/OpenSslSignatureSlhDsa;->privateKey:Lcom/android/org/conscrypt/OpenSslSlhDsaPrivateKey;

    invoke-virtual {v2}, Lcom/android/org/conscrypt/OpenSslSlhDsaPrivateKey;->getRaw()[B

    move-result-object v2

    .line 83
    invoke-static {v0, v1, v2}, Lcom/android/org/conscrypt/NativeCrypto;->SLHDSA_SHA2_128S_sign([BI[B)[B

    move-result-object v0

    .line 85
    .local v0, "sig":[B
    iget-object v1, p0, Lcom/android/org/conscrypt/OpenSslSignatureSlhDsa;->buffer:Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;

    invoke-virtual {v1}, Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;->reset()V

    .line 86
    return-object v0

    .line 81
    .end local v0    # "sig":[B
    :cond_20
    new-instance v0, Ljava/security/SignatureException;

    const-string v1, "No privateKey provided"

    invoke-direct {v0, v1}, Ljava/security/SignatureException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method protected whitelist test-api engineUpdate(B)V
    .registers 3
    .param p1, "input"    # B

    .line 44
    iget-object v0, p0, Lcom/android/org/conscrypt/OpenSslSignatureSlhDsa;->buffer:Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;

    invoke-virtual {v0, p1}, Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;->write(I)V

    .line 45
    return-void
.end method

.method protected whitelist test-api engineUpdate([BII)V
    .registers 5
    .param p1, "input"    # [B
    .param p2, "offset"    # I
    .param p3, "len"    # I

    .line 49
    iget-object v0, p0, Lcom/android/org/conscrypt/OpenSslSignatureSlhDsa;->buffer:Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;

    invoke-virtual {v0, p1, p2, p3}, Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;->write([BII)V

    .line 50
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

    .line 91
    iget-object v0, p0, Lcom/android/org/conscrypt/OpenSslSignatureSlhDsa;->publicKey:Lcom/android/org/conscrypt/OpenSslSlhDsaPublicKey;

    if-eqz v0, :cond_25

    .line 95
    iget-object v0, p0, Lcom/android/org/conscrypt/OpenSslSignatureSlhDsa;->buffer:Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;

    .line 96
    invoke-virtual {v0}, Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;->array()[B

    move-result-object v0

    iget-object v1, p0, Lcom/android/org/conscrypt/OpenSslSignatureSlhDsa;->buffer:Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;

    invoke-virtual {v1}, Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;->size()I

    move-result v1

    iget-object v2, p0, Lcom/android/org/conscrypt/OpenSslSignatureSlhDsa;->publicKey:Lcom/android/org/conscrypt/OpenSslSlhDsaPublicKey;

    invoke-virtual {v2}, Lcom/android/org/conscrypt/OpenSslSlhDsaPublicKey;->getRaw()[B

    move-result-object v2

    .line 95
    invoke-static {v0, v1, p1, v2}, Lcom/android/org/conscrypt/NativeCrypto;->SLHDSA_SHA2_128S_verify([BI[B[B)I

    move-result v0

    .line 97
    .local v0, "result":I
    iget-object v1, p0, Lcom/android/org/conscrypt/OpenSslSignatureSlhDsa;->buffer:Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;

    invoke-virtual {v1}, Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;->reset()V

    .line 98
    const/4 v1, 0x1

    if-ne v0, v1, :cond_23

    goto :goto_24

    :cond_23
    const/4 v1, 0x0

    :goto_24
    return v1

    .line 93
    .end local v0    # "result":I
    :cond_25
    new-instance v0, Ljava/security/SignatureException;

    const-string v1, "No publicKey provided"

    invoke-direct {v0, v1}, Ljava/security/SignatureException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
