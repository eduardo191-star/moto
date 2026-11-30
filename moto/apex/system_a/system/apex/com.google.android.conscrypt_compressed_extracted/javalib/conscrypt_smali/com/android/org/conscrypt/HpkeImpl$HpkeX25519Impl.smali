.class Lcom/android/org/conscrypt/HpkeImpl$HpkeX25519Impl;
.super Lcom/android/org/conscrypt/HpkeImpl;
.source "HpkeImpl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/org/conscrypt/HpkeImpl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "HpkeX25519Impl"
.end annotation


# direct methods
.method private constructor blacklist <init>(Lcom/android/org/conscrypt/HpkeSuite;)V
    .registers 2
    .param p1, "hpkeSuite"    # Lcom/android/org/conscrypt/HpkeSuite;

    .line 181
    invoke-direct {p0, p1}, Lcom/android/org/conscrypt/HpkeImpl;-><init>(Lcom/android/org/conscrypt/HpkeSuite;)V

    .line 182
    return-void
.end method

.method synthetic constructor blacklist <init>(Lcom/android/org/conscrypt/HpkeSuite;Lcom/android/org/conscrypt/HpkeImpl-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/android/org/conscrypt/HpkeImpl$HpkeX25519Impl;-><init>(Lcom/android/org/conscrypt/HpkeSuite;)V

    return-void
.end method


# virtual methods
.method blacklist getPrivateRecipientKeyBytes(Ljava/security/PrivateKey;)[B
    .registers 5
    .param p1, "recipientKey"    # Ljava/security/PrivateKey;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/InvalidKeyException;
        }
    .end annotation

    .line 195
    instance-of v0, p1, Lcom/android/org/conscrypt/OpenSSLX25519PrivateKey;

    if-eqz v0, :cond_c

    .line 199
    move-object v0, p1

    check-cast v0, Lcom/android/org/conscrypt/OpenSSLX25519PrivateKey;

    invoke-virtual {v0}, Lcom/android/org/conscrypt/OpenSSLX25519PrivateKey;->getU()[B

    move-result-object v0

    return-object v0

    .line 196
    :cond_c
    new-instance v0, Ljava/security/InvalidKeyException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unsupported recipient private key class: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 197
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/security/InvalidKeyException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method blacklist getRecipientPublicKeyBytes(Ljava/security/PublicKey;)[B
    .registers 5
    .param p1, "recipientKey"    # Ljava/security/PublicKey;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/InvalidKeyException;
        }
    .end annotation

    .line 186
    instance-of v0, p1, Lcom/android/org/conscrypt/OpenSSLX25519PublicKey;

    if-eqz v0, :cond_c

    .line 190
    move-object v0, p1

    check-cast v0, Lcom/android/org/conscrypt/OpenSSLX25519PublicKey;

    invoke-virtual {v0}, Lcom/android/org/conscrypt/OpenSSLX25519PublicKey;->getU()[B

    move-result-object v0

    return-object v0

    .line 187
    :cond_c
    new-instance v0, Ljava/security/InvalidKeyException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unsupported recipient key class: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 188
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/security/InvalidKeyException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
