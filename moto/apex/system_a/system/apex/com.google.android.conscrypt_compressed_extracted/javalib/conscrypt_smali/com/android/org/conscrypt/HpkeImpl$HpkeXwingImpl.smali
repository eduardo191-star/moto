.class Lcom/android/org/conscrypt/HpkeImpl$HpkeXwingImpl;
.super Lcom/android/org/conscrypt/HpkeImpl;
.source "HpkeImpl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/org/conscrypt/HpkeImpl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "HpkeXwingImpl"
.end annotation


# direct methods
.method constructor blacklist <init>(Lcom/android/org/conscrypt/HpkeSuite;)V
    .registers 2
    .param p1, "hpkeSuite"    # Lcom/android/org/conscrypt/HpkeSuite;

    .line 236
    invoke-direct {p0, p1}, Lcom/android/org/conscrypt/HpkeImpl;-><init>(Lcom/android/org/conscrypt/HpkeSuite;)V

    .line 237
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

    .line 250
    instance-of v0, p1, Lcom/android/org/conscrypt/OpenSslXwingPrivateKey;

    if-eqz v0, :cond_c

    .line 254
    move-object v0, p1

    check-cast v0, Lcom/android/org/conscrypt/OpenSslXwingPrivateKey;

    invoke-virtual {v0}, Lcom/android/org/conscrypt/OpenSslXwingPrivateKey;->getRaw()[B

    move-result-object v0

    return-object v0

    .line 251
    :cond_c
    new-instance v0, Ljava/security/InvalidKeyException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unsupported recipient private key class: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 252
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
    .param p1, "publicKey"    # Ljava/security/PublicKey;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/InvalidKeyException;
        }
    .end annotation

    .line 241
    instance-of v0, p1, Lcom/android/org/conscrypt/OpenSslXwingPublicKey;

    if-eqz v0, :cond_c

    .line 245
    move-object v0, p1

    check-cast v0, Lcom/android/org/conscrypt/OpenSslXwingPublicKey;

    invoke-virtual {v0}, Lcom/android/org/conscrypt/OpenSslXwingPublicKey;->getRaw()[B

    move-result-object v0

    return-object v0

    .line 242
    :cond_c
    new-instance v0, Ljava/security/InvalidKeyException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unsupported recipient key class: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 243
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/security/InvalidKeyException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
