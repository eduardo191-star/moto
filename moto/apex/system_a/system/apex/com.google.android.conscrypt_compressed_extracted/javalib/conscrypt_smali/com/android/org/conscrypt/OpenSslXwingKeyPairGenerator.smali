.class public final Lcom/android/org/conscrypt/OpenSslXwingKeyPairGenerator;
.super Ljava/security/KeyPairGenerator;
.source "OpenSslXwingKeyPairGenerator.java"


# direct methods
.method public constructor blacklist <init>()V
    .registers 2

    .line 32
    const-string v0, "XWING"

    invoke-direct {p0, v0}, Ljava/security/KeyPairGenerator;-><init>(Ljava/lang/String;)V

    .line 33
    return-void
.end method


# virtual methods
.method public whitelist test-api generateKeyPair()Ljava/security/KeyPair;
    .registers 6

    .line 44
    const/16 v0, 0x20

    new-array v0, v0, [B

    .line 45
    .local v0, "privateKeyBytes":[B
    invoke-static {v0}, Lcom/android/org/conscrypt/NativeCrypto;->RAND_bytes([B)V

    .line 46
    invoke-static {v0}, Lcom/android/org/conscrypt/NativeCrypto;->XWING_public_key_from_seed([B)[B

    move-result-object v1

    .line 47
    .local v1, "publicKeyBytes":[B
    new-instance v2, Ljava/security/KeyPair;

    new-instance v3, Lcom/android/org/conscrypt/OpenSslXwingPublicKey;

    invoke-direct {v3, v1}, Lcom/android/org/conscrypt/OpenSslXwingPublicKey;-><init>([B)V

    new-instance v4, Lcom/android/org/conscrypt/OpenSslXwingPrivateKey;

    invoke-direct {v4, v0}, Lcom/android/org/conscrypt/OpenSslXwingPrivateKey;-><init>([B)V

    invoke-direct {v2, v3, v4}, Ljava/security/KeyPair;-><init>(Ljava/security/PublicKey;Ljava/security/PrivateKey;)V

    return-object v2
.end method

.method public whitelist test-api initialize(I)V
    .registers 4
    .param p1, "bits"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/InvalidParameterException;
        }
    .end annotation

    .line 37
    const/4 v0, -0x1

    if-ne p1, v0, :cond_4

    .line 40
    return-void

    .line 38
    :cond_4
    new-instance v0, Ljava/security/InvalidParameterException;

    const-string v1, "XWING only supports -1 for bits"

    invoke-direct {v0, v1}, Ljava/security/InvalidParameterException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
