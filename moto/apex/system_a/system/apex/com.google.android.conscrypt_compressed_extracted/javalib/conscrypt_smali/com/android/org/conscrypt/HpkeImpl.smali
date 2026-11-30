.class public abstract Lcom/android/org/conscrypt/HpkeImpl;
.super Ljava/lang/Object;
.source "HpkeImpl.java"

# interfaces
.implements Lcom/android/org/conscrypt/HpkeSpi;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/org/conscrypt/HpkeImpl$XwingHkdfSha256ChaCha20Poly1305;,
        Lcom/android/org/conscrypt/HpkeImpl$XwingHkdfSha256Aes256Gcm;,
        Lcom/android/org/conscrypt/HpkeImpl$XwingHkdfSha256Aes128Gcm;,
        Lcom/android/org/conscrypt/HpkeImpl$HpkeXwingImpl;,
        Lcom/android/org/conscrypt/HpkeImpl$X25519_CHACHA20;,
        Lcom/android/org/conscrypt/HpkeImpl$X25519_AES_256;,
        Lcom/android/org/conscrypt/HpkeImpl$X25519_AES_128;,
        Lcom/android/org/conscrypt/HpkeImpl$HpkeX25519Impl;
    }
.end annotation


# instance fields
.field private blacklist ctx:Lcom/android/org/conscrypt/NativeRef$EVP_HPKE_CTX;

.field private blacklist encapsulated:[B

.field private final blacklist hpkeSuite:Lcom/android/org/conscrypt/HpkeSuite;


# direct methods
.method public constructor blacklist <init>(Lcom/android/org/conscrypt/HpkeSuite;)V
    .registers 3
    .param p1, "hpkeSuite"    # Lcom/android/org/conscrypt/HpkeSuite;

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 45
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/org/conscrypt/HpkeImpl;->encapsulated:[B

    .line 48
    iput-object p1, p0, Lcom/android/org/conscrypt/HpkeImpl;->hpkeSuite:Lcom/android/org/conscrypt/HpkeSuite;

    .line 49
    return-void
.end method

.method private blacklist checkArgumentsForBaseModeOnly(Ljava/security/Key;[B[B)V
    .registers 6
    .param p1, "senderKey"    # Ljava/security/Key;
    .param p2, "psk"    # [B
    .param p3, "psk_id"    # [B

    .line 107
    if-nez p1, :cond_17

    .line 111
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 112
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 113
    array-length v0, p2

    if-gtz v0, :cond_f

    array-length v0, p3

    if-gtz v0, :cond_f

    .line 116
    return-void

    .line 114
    :cond_f
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "PSK authentication not supported"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 108
    :cond_17
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "Asymmetric authentication not supported"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private blacklist checkInitialised()V
    .registers 3

    .line 148
    iget-object v0, p0, Lcom/android/org/conscrypt/HpkeImpl;->ctx:Lcom/android/org/conscrypt/NativeRef$EVP_HPKE_CTX;

    if-eqz v0, :cond_5

    .line 151
    return-void

    .line 149
    :cond_5
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Not initialised"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private blacklist checkIsRecipient()V
    .registers 3

    .line 167
    invoke-direct {p0}, Lcom/android/org/conscrypt/HpkeImpl;->checkInitialised()V

    .line 168
    iget-object v0, p0, Lcom/android/org/conscrypt/HpkeImpl;->encapsulated:[B

    if-nez v0, :cond_8

    .line 171
    return-void

    .line 169
    :cond_8
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Internal error"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private blacklist checkIsSender()V
    .registers 3

    .line 160
    invoke-direct {p0}, Lcom/android/org/conscrypt/HpkeImpl;->checkInitialised()V

    .line 161
    iget-object v0, p0, Lcom/android/org/conscrypt/HpkeImpl;->encapsulated:[B

    if-eqz v0, :cond_8

    .line 164
    return-void

    .line 162
    :cond_8
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Internal error"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private blacklist checkNotInitialised()V
    .registers 3

    .line 154
    iget-object v0, p0, Lcom/android/org/conscrypt/HpkeImpl;->ctx:Lcom/android/org/conscrypt/NativeRef$EVP_HPKE_CTX;

    if-nez v0, :cond_5

    .line 157
    return-void

    .line 155
    :cond_5
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Already initialised"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public blacklist engineExport(I[B)[B
    .registers 8
    .param p1, "length"    # I
    .param p2, "exporterContext"    # [B

    .line 127
    invoke-direct {p0}, Lcom/android/org/conscrypt/HpkeImpl;->checkInitialised()V

    .line 128
    iget-object v0, p0, Lcom/android/org/conscrypt/HpkeImpl;->hpkeSuite:Lcom/android/org/conscrypt/HpkeSuite;

    invoke-virtual {v0}, Lcom/android/org/conscrypt/HpkeSuite;->getKdf()Lcom/android/org/conscrypt/HpkeSuite$KDF;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/org/conscrypt/HpkeSuite$KDF;->maxExportLength()J

    move-result-wide v0

    .line 129
    .local v0, "maxLength":J
    if-ltz p1, :cond_1b

    int-to-long v2, p1

    cmp-long v2, v2, v0

    if-gtz v2, :cond_1b

    .line 133
    iget-object v2, p0, Lcom/android/org/conscrypt/HpkeImpl;->ctx:Lcom/android/org/conscrypt/NativeRef$EVP_HPKE_CTX;

    invoke-static {v2, p2, p1}, Lcom/android/org/conscrypt/NativeCrypto;->EVP_HPKE_CTX_export(Lcom/android/org/conscrypt/NativeRef$EVP_HPKE_CTX;[BI)[B

    move-result-object v2

    return-object v2

    .line 130
    :cond_1b
    new-instance v2, Ljava/lang/IllegalArgumentException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Export length must be between 0 and "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", but was "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method public blacklist engineInitRecipient([BLjava/security/PrivateKey;[BLjava/security/PublicKey;[B[B)V
    .registers 10
    .param p1, "encapsulated"    # [B
    .param p2, "recipientKey"    # Ljava/security/PrivateKey;
    .param p3, "info"    # [B
    .param p4, "senderKey"    # Ljava/security/PublicKey;
    .param p5, "psk"    # [B
    .param p6, "psk_id"    # [B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/InvalidKeyException;
        }
    .end annotation

    .line 91
    invoke-direct {p0}, Lcom/android/org/conscrypt/HpkeImpl;->checkNotInitialised()V

    .line 92
    invoke-direct {p0, p4, p5, p6}, Lcom/android/org/conscrypt/HpkeImpl;->checkArgumentsForBaseModeOnly(Ljava/security/Key;[B[B)V

    .line 93
    const-string v0, "null encapsulated data"

    invoke-static {p1, v0}, Lcom/android/org/conscrypt/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 94
    array-length v0, p1

    iget-object v1, p0, Lcom/android/org/conscrypt/HpkeImpl;->hpkeSuite:Lcom/android/org/conscrypt/HpkeSuite;

    invoke-virtual {v1}, Lcom/android/org/conscrypt/HpkeSuite;->getKem()Lcom/android/org/conscrypt/HpkeSuite$KEM;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/org/conscrypt/HpkeSuite$KEM;->getEncapsulatedLength()I

    move-result v1

    if-ne v0, v1, :cond_31

    .line 98
    if-eqz p2, :cond_29

    .line 101
    invoke-virtual {p0, p2}, Lcom/android/org/conscrypt/HpkeImpl;->getPrivateRecipientKeyBytes(Ljava/security/PrivateKey;)[B

    move-result-object v0

    .line 102
    .local v0, "recipientKeyBytes":[B
    iget-object v1, p0, Lcom/android/org/conscrypt/HpkeImpl;->hpkeSuite:Lcom/android/org/conscrypt/HpkeSuite;

    invoke-static {v1, v0, p1, p3}, Lcom/android/org/conscrypt/NativeCrypto;->EVP_HPKE_CTX_setup_base_mode_recipient(Lcom/android/org/conscrypt/HpkeSuite;[B[B[B)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/org/conscrypt/NativeRef$EVP_HPKE_CTX;

    iput-object v1, p0, Lcom/android/org/conscrypt/HpkeImpl;->ctx:Lcom/android/org/conscrypt/NativeRef$EVP_HPKE_CTX;

    .line 104
    return-void

    .line 99
    .end local v0    # "recipientKeyBytes":[B
    :cond_29
    new-instance v0, Ljava/security/InvalidKeyException;

    const-string v1, "null recipient key"

    invoke-direct {v0, v1}, Ljava/security/InvalidKeyException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 95
    :cond_31
    new-instance v0, Ljava/security/InvalidKeyException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Invalid encapsulated length: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    array-length v2, p1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/security/InvalidKeyException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist engineInitSender(Ljava/security/PublicKey;[BLjava/security/PrivateKey;[B[B)V
    .registers 9
    .param p1, "recipientKey"    # Ljava/security/PublicKey;
    .param p2, "info"    # [B
    .param p3, "senderKey"    # Ljava/security/PrivateKey;
    .param p4, "psk"    # [B
    .param p5, "psk_id"    # [B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/InvalidKeyException;
        }
    .end annotation

    .line 56
    invoke-direct {p0}, Lcom/android/org/conscrypt/HpkeImpl;->checkNotInitialised()V

    .line 57
    invoke-direct {p0, p3, p4, p5}, Lcom/android/org/conscrypt/HpkeImpl;->checkArgumentsForBaseModeOnly(Ljava/security/Key;[B[B)V

    .line 58
    if-eqz p1, :cond_21

    .line 61
    invoke-virtual {p0, p1}, Lcom/android/org/conscrypt/HpkeImpl;->getRecipientPublicKeyBytes(Ljava/security/PublicKey;)[B

    move-result-object v0

    .line 62
    .local v0, "recipientKeyBytes":[B
    iget-object v1, p0, Lcom/android/org/conscrypt/HpkeImpl;->hpkeSuite:Lcom/android/org/conscrypt/HpkeSuite;

    invoke-static {v1, v0, p2}, Lcom/android/org/conscrypt/NativeCrypto;->EVP_HPKE_CTX_setup_base_mode_sender(Lcom/android/org/conscrypt/HpkeSuite;[B[B)[Ljava/lang/Object;

    move-result-object v1

    .line 64
    .local v1, "result":[Ljava/lang/Object;
    const/4 v2, 0x0

    aget-object v2, v1, v2

    check-cast v2, Lcom/android/org/conscrypt/NativeRef$EVP_HPKE_CTX;

    iput-object v2, p0, Lcom/android/org/conscrypt/HpkeImpl;->ctx:Lcom/android/org/conscrypt/NativeRef$EVP_HPKE_CTX;

    .line 65
    const/4 v2, 0x1

    aget-object v2, v1, v2

    check-cast v2, [B

    iput-object v2, p0, Lcom/android/org/conscrypt/HpkeImpl;->encapsulated:[B

    .line 66
    return-void

    .line 59
    .end local v0    # "recipientKeyBytes":[B
    .end local v1    # "result":[Ljava/lang/Object;
    :cond_21
    new-instance v0, Ljava/security/InvalidKeyException;

    const-string v1, "null recipient key"

    invoke-direct {v0, v1}, Ljava/security/InvalidKeyException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist engineInitSenderForTesting(Ljava/security/PublicKey;[BLjava/security/PrivateKey;[B[B[B)V
    .registers 10
    .param p1, "recipientKey"    # Ljava/security/PublicKey;
    .param p2, "info"    # [B
    .param p3, "senderKey"    # Ljava/security/PrivateKey;
    .param p4, "psk"    # [B
    .param p5, "psk_id"    # [B
    .param p6, "sKe"    # [B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/InvalidKeyException;
        }
    .end annotation

    .line 72
    invoke-direct {p0}, Lcom/android/org/conscrypt/HpkeImpl;->checkNotInitialised()V

    .line 73
    invoke-static {p6}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 74
    invoke-direct {p0, p3, p4, p5}, Lcom/android/org/conscrypt/HpkeImpl;->checkArgumentsForBaseModeOnly(Ljava/security/Key;[B[B)V

    .line 75
    if-eqz p1, :cond_24

    .line 78
    invoke-virtual {p0, p1}, Lcom/android/org/conscrypt/HpkeImpl;->getRecipientPublicKeyBytes(Ljava/security/PublicKey;)[B

    move-result-object v0

    .line 79
    .local v0, "recipientKeyBytes":[B
    iget-object v1, p0, Lcom/android/org/conscrypt/HpkeImpl;->hpkeSuite:Lcom/android/org/conscrypt/HpkeSuite;

    .line 80
    invoke-static {v1, v0, p2, p6}, Lcom/android/org/conscrypt/NativeCrypto;->EVP_HPKE_CTX_setup_base_mode_sender_with_seed_for_testing(Lcom/android/org/conscrypt/HpkeSuite;[B[B[B)[Ljava/lang/Object;

    move-result-object v1

    .line 82
    .local v1, "result":[Ljava/lang/Object;
    const/4 v2, 0x0

    aget-object v2, v1, v2

    check-cast v2, Lcom/android/org/conscrypt/NativeRef$EVP_HPKE_CTX;

    iput-object v2, p0, Lcom/android/org/conscrypt/HpkeImpl;->ctx:Lcom/android/org/conscrypt/NativeRef$EVP_HPKE_CTX;

    .line 83
    const/4 v2, 0x1

    aget-object v2, v1, v2

    check-cast v2, [B

    iput-object v2, p0, Lcom/android/org/conscrypt/HpkeImpl;->encapsulated:[B

    .line 84
    return-void

    .line 76
    .end local v0    # "recipientKeyBytes":[B
    .end local v1    # "result":[Ljava/lang/Object;
    :cond_24
    new-instance v0, Ljava/security/InvalidKeyException;

    const-string v1, "null recipient key"

    invoke-direct {v0, v1}, Ljava/security/InvalidKeyException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist engineOpen([B[B)[B
    .registers 6
    .param p1, "ciphertext"    # [B
    .param p2, "aad"    # [B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/GeneralSecurityException;
        }
    .end annotation

    .line 138
    invoke-direct {p0}, Lcom/android/org/conscrypt/HpkeImpl;->checkIsRecipient()V

    .line 139
    const-string v0, "null ciphertext"

    invoke-static {p1, v0}, Lcom/android/org/conscrypt/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 141
    :try_start_8
    iget-object v0, p0, Lcom/android/org/conscrypt/HpkeImpl;->ctx:Lcom/android/org/conscrypt/NativeRef$EVP_HPKE_CTX;

    invoke-static {v0, p1, p2}, Lcom/android/org/conscrypt/NativeCrypto;->EVP_HPKE_CTX_open(Lcom/android/org/conscrypt/NativeRef$EVP_HPKE_CTX;[B[B)[B

    move-result-object v0
    :try_end_e
    .catch Ljavax/crypto/BadPaddingException; {:try_start_8 .. :try_end_e} :catch_f

    return-object v0

    .line 142
    :catch_f
    move-exception v0

    .line 143
    .local v0, "e":Ljavax/crypto/BadPaddingException;
    new-instance v1, Lcom/android/org/conscrypt/HpkeDecryptException;

    invoke-virtual {v0}, Ljavax/crypto/BadPaddingException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/android/org/conscrypt/HpkeDecryptException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public blacklist engineSeal([B[B)[B
    .registers 4
    .param p1, "plaintext"    # [B
    .param p2, "aad"    # [B

    .line 120
    invoke-direct {p0}, Lcom/android/org/conscrypt/HpkeImpl;->checkIsSender()V

    .line 121
    const-string v0, "null plaintext"

    invoke-static {p1, v0}, Lcom/android/org/conscrypt/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 122
    iget-object v0, p0, Lcom/android/org/conscrypt/HpkeImpl;->ctx:Lcom/android/org/conscrypt/NativeRef$EVP_HPKE_CTX;

    invoke-static {v0, p1, p2}, Lcom/android/org/conscrypt/NativeCrypto;->EVP_HPKE_CTX_seal(Lcom/android/org/conscrypt/NativeRef$EVP_HPKE_CTX;[B[B)[B

    move-result-object v0

    return-object v0
.end method

.method public blacklist getEncapsulated()[B
    .registers 2

    .line 175
    invoke-direct {p0}, Lcom/android/org/conscrypt/HpkeImpl;->checkIsSender()V

    .line 176
    iget-object v0, p0, Lcom/android/org/conscrypt/HpkeImpl;->encapsulated:[B

    return-object v0
.end method

.method abstract blacklist getPrivateRecipientKeyBytes(Ljava/security/PrivateKey;)[B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/InvalidKeyException;
        }
    .end annotation
.end method

.method abstract blacklist getRecipientPublicKeyBytes(Ljava/security/PublicKey;)[B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/InvalidKeyException;
        }
    .end annotation
.end method
