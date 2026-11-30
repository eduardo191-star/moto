.class public Lcom/android/org/conscrypt/OpenSslSignatureEdDsa;
.super Ljava/security/SignatureSpi;
.source "OpenSslSignatureEdDsa.java"


# instance fields
.field private final blacklist buffer:Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;

.field private blacklist ctx:Lcom/android/org/conscrypt/NativeRef$EVP_MD_CTX;

.field private blacklist key:Lcom/android/org/conscrypt/OpenSSLKey;


# direct methods
.method public constructor blacklist <init>()V
    .registers 2

    .line 42
    invoke-direct {p0}, Ljava/security/SignatureSpi;-><init>()V

    .line 40
    new-instance v0, Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;

    invoke-direct {v0}, Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;-><init>()V

    iput-object v0, p0, Lcom/android/org/conscrypt/OpenSslSignatureEdDsa;->buffer:Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;

    .line 42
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

    .line 61
    invoke-virtual {p0}, Lcom/android/org/conscrypt/OpenSSLKey;->getNativeRef()Lcom/android/org/conscrypt/NativeRef$EVP_PKEY;

    move-result-object v0

    invoke-static {v0}, Lcom/android/org/conscrypt/NativeCrypto;->EVP_PKEY_type(Lcom/android/org/conscrypt/NativeRef$EVP_PKEY;)I

    move-result v0

    .line 62
    .local v0, "pkeyType":I
    const/16 v1, 0x3b5

    if-ne v0, v1, :cond_d

    .line 65
    return-object p0

    .line 63
    :cond_d
    new-instance v1, Ljava/security/InvalidKeyException;

    const-string v2, "Non-ED25519 key used to initialize ED25519 signature."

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

    .line 57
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

    .line 70
    invoke-static {p1}, Lcom/android/org/conscrypt/OpenSSLKey;->fromPrivateKey(Ljava/security/PrivateKey;)Lcom/android/org/conscrypt/OpenSSLKey;

    move-result-object v0

    invoke-static {v0}, Lcom/android/org/conscrypt/OpenSslSignatureEdDsa;->verifyKey(Lcom/android/org/conscrypt/OpenSSLKey;)Lcom/android/org/conscrypt/OpenSSLKey;

    move-result-object v0

    iput-object v0, p0, Lcom/android/org/conscrypt/OpenSslSignatureEdDsa;->key:Lcom/android/org/conscrypt/OpenSSLKey;

    .line 71
    new-instance v0, Lcom/android/org/conscrypt/NativeRef$EVP_MD_CTX;

    invoke-static {}, Lcom/android/org/conscrypt/NativeCrypto;->EVP_MD_CTX_create()J

    move-result-wide v1

    invoke-direct {v0, v1, v2}, Lcom/android/org/conscrypt/NativeRef$EVP_MD_CTX;-><init>(J)V

    .line 72
    .local v0, "ctxLocal":Lcom/android/org/conscrypt/NativeRef$EVP_MD_CTX;
    iget-object v1, p0, Lcom/android/org/conscrypt/OpenSslSignatureEdDsa;->key:Lcom/android/org/conscrypt/OpenSSLKey;

    invoke-virtual {v1}, Lcom/android/org/conscrypt/OpenSSLKey;->getNativeRef()Lcom/android/org/conscrypt/NativeRef$EVP_PKEY;

    move-result-object v1

    const-wide/16 v2, 0x0

    invoke-static {v0, v2, v3, v1}, Lcom/android/org/conscrypt/NativeCrypto;->EVP_DigestSignInit(Lcom/android/org/conscrypt/NativeRef$EVP_MD_CTX;JLcom/android/org/conscrypt/NativeRef$EVP_PKEY;)J

    .line 73
    iput-object v0, p0, Lcom/android/org/conscrypt/OpenSslSignatureEdDsa;->ctx:Lcom/android/org/conscrypt/NativeRef$EVP_MD_CTX;

    .line 74
    return-void
.end method

.method protected whitelist test-api engineInitVerify(Ljava/security/PublicKey;)V
    .registers 6
    .param p1, "publicKey"    # Ljava/security/PublicKey;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/InvalidKeyException;
        }
    .end annotation

    .line 78
    invoke-static {p1}, Lcom/android/org/conscrypt/OpenSSLKey;->fromPublicKey(Ljava/security/PublicKey;)Lcom/android/org/conscrypt/OpenSSLKey;

    move-result-object v0

    invoke-static {v0}, Lcom/android/org/conscrypt/OpenSslSignatureEdDsa;->verifyKey(Lcom/android/org/conscrypt/OpenSSLKey;)Lcom/android/org/conscrypt/OpenSSLKey;

    move-result-object v0

    iput-object v0, p0, Lcom/android/org/conscrypt/OpenSslSignatureEdDsa;->key:Lcom/android/org/conscrypt/OpenSSLKey;

    .line 79
    new-instance v0, Lcom/android/org/conscrypt/NativeRef$EVP_MD_CTX;

    invoke-static {}, Lcom/android/org/conscrypt/NativeCrypto;->EVP_MD_CTX_create()J

    move-result-wide v1

    invoke-direct {v0, v1, v2}, Lcom/android/org/conscrypt/NativeRef$EVP_MD_CTX;-><init>(J)V

    .line 80
    .local v0, "ctxLocal":Lcom/android/org/conscrypt/NativeRef$EVP_MD_CTX;
    iget-object v1, p0, Lcom/android/org/conscrypt/OpenSslSignatureEdDsa;->key:Lcom/android/org/conscrypt/OpenSSLKey;

    invoke-virtual {v1}, Lcom/android/org/conscrypt/OpenSSLKey;->getNativeRef()Lcom/android/org/conscrypt/NativeRef$EVP_PKEY;

    move-result-object v1

    const-wide/16 v2, 0x0

    invoke-static {v0, v2, v3, v1}, Lcom/android/org/conscrypt/NativeCrypto;->EVP_DigestVerifyInit(Lcom/android/org/conscrypt/NativeRef$EVP_MD_CTX;JLcom/android/org/conscrypt/NativeRef$EVP_PKEY;)J

    .line 81
    iput-object v0, p0, Lcom/android/org/conscrypt/OpenSslSignatureEdDsa;->ctx:Lcom/android/org/conscrypt/NativeRef$EVP_MD_CTX;

    .line 82
    return-void
.end method

.method protected whitelist test-api engineSetParameter(Ljava/lang/String;Ljava/lang/Object;)V
    .registers 3
    .param p1, "param"    # Ljava/lang/String;
    .param p2, "value"    # Ljava/lang/Object;

    .line 86
    return-void
.end method

.method protected whitelist test-api engineSign()[B
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/SignatureException;
        }
    .end annotation

    .line 90
    iget-object v0, p0, Lcom/android/org/conscrypt/OpenSslSignatureEdDsa;->ctx:Lcom/android/org/conscrypt/NativeRef$EVP_MD_CTX;

    .line 91
    .local v0, "ctxLocal":Lcom/android/org/conscrypt/NativeRef$EVP_MD_CTX;
    iget-object v1, p0, Lcom/android/org/conscrypt/OpenSslSignatureEdDsa;->key:Lcom/android/org/conscrypt/OpenSSLKey;

    if-eqz v1, :cond_1d

    .line 95
    iget-object v1, p0, Lcom/android/org/conscrypt/OpenSslSignatureEdDsa;->buffer:Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;

    invoke-virtual {v1}, Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;->array()[B

    move-result-object v1

    iget-object v2, p0, Lcom/android/org/conscrypt/OpenSslSignatureEdDsa;->buffer:Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;

    invoke-virtual {v2}, Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;->size()I

    move-result v2

    const/4 v3, 0x0

    invoke-static {v0, v1, v3, v2}, Lcom/android/org/conscrypt/NativeCrypto;->EVP_DigestSign(Lcom/android/org/conscrypt/NativeRef$EVP_MD_CTX;[BII)[B

    move-result-object v1

    .line 96
    .local v1, "sig":[B
    iget-object v2, p0, Lcom/android/org/conscrypt/OpenSslSignatureEdDsa;->buffer:Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;

    invoke-virtual {v2}, Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;->reset()V

    .line 97
    return-object v1

    .line 93
    .end local v1    # "sig":[B
    :cond_1d
    new-instance v1, Ljava/security/SignatureException;

    const-string v2, "No key provided"

    invoke-direct {v1, v2}, Ljava/security/SignatureException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method protected whitelist test-api engineUpdate(B)V
    .registers 3
    .param p1, "input"    # B

    .line 46
    iget-object v0, p0, Lcom/android/org/conscrypt/OpenSslSignatureEdDsa;->buffer:Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;

    invoke-virtual {v0, p1}, Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;->write(I)V

    .line 47
    return-void
.end method

.method protected whitelist test-api engineUpdate([BII)V
    .registers 5
    .param p1, "input"    # [B
    .param p2, "offset"    # I
    .param p3, "len"    # I

    .line 51
    iget-object v0, p0, Lcom/android/org/conscrypt/OpenSslSignatureEdDsa;->buffer:Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;

    invoke-virtual {v0, p1, p2, p3}, Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;->write([BII)V

    .line 52
    return-void
.end method

.method protected whitelist test-api engineVerify([B)Z
    .registers 9
    .param p1, "sigBytes"    # [B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/SignatureException;
        }
    .end annotation

    .line 102
    iget-object v0, p0, Lcom/android/org/conscrypt/OpenSslSignatureEdDsa;->ctx:Lcom/android/org/conscrypt/NativeRef$EVP_MD_CTX;

    .line 103
    .local v0, "ctxLocal":Lcom/android/org/conscrypt/NativeRef$EVP_MD_CTX;
    iget-object v1, p0, Lcom/android/org/conscrypt/OpenSslSignatureEdDsa;->key:Lcom/android/org/conscrypt/OpenSSLKey;

    if-eqz v1, :cond_20

    .line 108
    array-length v3, p1

    iget-object v1, p0, Lcom/android/org/conscrypt/OpenSslSignatureEdDsa;->buffer:Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;

    .line 109
    invoke-virtual {v1}, Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;->array()[B

    move-result-object v4

    iget-object v1, p0, Lcom/android/org/conscrypt/OpenSslSignatureEdDsa;->buffer:Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;

    invoke-virtual {v1}, Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;->size()I

    move-result v6

    .line 108
    const/4 v2, 0x0

    const/4 v5, 0x0

    move-object v1, p1

    .end local p1    # "sigBytes":[B
    .local v1, "sigBytes":[B
    invoke-static/range {v0 .. v6}, Lcom/android/org/conscrypt/NativeCrypto;->EVP_DigestVerify(Lcom/android/org/conscrypt/NativeRef$EVP_MD_CTX;[BII[BII)Z

    move-result p1

    .line 110
    .local p1, "result":Z
    iget-object v2, p0, Lcom/android/org/conscrypt/OpenSslSignatureEdDsa;->buffer:Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;

    invoke-virtual {v2}, Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;->reset()V

    .line 111
    return p1

    .line 105
    .end local v1    # "sigBytes":[B
    .local p1, "sigBytes":[B
    :cond_20
    move-object v1, p1

    .end local p1    # "sigBytes":[B
    .restart local v1    # "sigBytes":[B
    new-instance p1, Ljava/security/SignatureException;

    const-string v2, "No key provided"

    invoke-direct {p1, v2}, Ljava/security/SignatureException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
