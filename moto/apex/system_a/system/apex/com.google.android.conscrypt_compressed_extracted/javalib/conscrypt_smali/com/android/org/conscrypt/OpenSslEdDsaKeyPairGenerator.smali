.class public final Lcom/android/org/conscrypt/OpenSslEdDsaKeyPairGenerator;
.super Ljava/security/KeyPairGenerator;
.source "OpenSslEdDsaKeyPairGenerator.java"


# static fields
.field private static final blacklist ALGORITHM:Ljava/lang/String; = "EdDSA"


# direct methods
.method public constructor blacklist <init>()V
    .registers 2

    .line 37
    const-string v0, "EdDSA"

    invoke-direct {p0, v0}, Ljava/security/KeyPairGenerator;-><init>(Ljava/lang/String;)V

    .line 38
    return-void
.end method


# virtual methods
.method public whitelist test-api generateKeyPair()Ljava/security/KeyPair;
    .registers 7

    .line 42
    const/16 v0, 0x20

    new-array v1, v0, [B

    .line 43
    .local v1, "publicKeyBytes":[B
    const/16 v2, 0x40

    new-array v2, v2, [B

    .line 45
    .local v2, "privateKeyBytes":[B
    invoke-static {v1, v2}, Lcom/android/org/conscrypt/NativeCrypto;->ED25519_keypair([B[B)V

    .line 48
    invoke-static {v2, v0}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v0

    .line 50
    .local v0, "privateKeySeed":[B
    new-instance v3, Ljava/security/KeyPair;

    new-instance v4, Lcom/android/org/conscrypt/OpenSslEdDsaPublicKey;

    invoke-direct {v4, v1}, Lcom/android/org/conscrypt/OpenSslEdDsaPublicKey;-><init>([B)V

    new-instance v5, Lcom/android/org/conscrypt/OpenSslEdDsaPrivateKey;

    invoke-direct {v5, v0}, Lcom/android/org/conscrypt/OpenSslEdDsaPrivateKey;-><init>([B)V

    invoke-direct {v3, v4, v5}, Ljava/security/KeyPair;-><init>(Ljava/security/PublicKey;Ljava/security/PrivateKey;)V

    return-object v3
.end method

.method public whitelist test-api initialize(ILjava/security/SecureRandom;)V
    .registers 5
    .param p1, "keysize"    # I
    .param p2, "random"    # Ljava/security/SecureRandom;

    .line 56
    const/16 v0, 0xff

    if-ne p1, v0, :cond_5

    .line 59
    return-void

    .line 57
    :cond_5
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "EdDSA only supports key size 255"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist test-api initialize(Ljava/security/spec/AlgorithmParameterSpec;Ljava/security/SecureRandom;)V
    .registers 5
    .param p1, "param"    # Ljava/security/spec/AlgorithmParameterSpec;
    .param p2, "random"    # Ljava/security/SecureRandom;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/InvalidAlgorithmParameterException;
        }
    .end annotation

    .line 64
    new-instance v0, Ljava/security/InvalidAlgorithmParameterException;

    const-string v1, "No AlgorithmParameterSpec classes are supported"

    invoke-direct {v0, v1}, Ljava/security/InvalidAlgorithmParameterException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
