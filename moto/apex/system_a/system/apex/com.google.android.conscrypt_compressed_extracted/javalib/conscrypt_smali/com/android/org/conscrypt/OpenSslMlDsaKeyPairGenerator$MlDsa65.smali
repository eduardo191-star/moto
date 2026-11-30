.class public Lcom/android/org/conscrypt/OpenSslMlDsaKeyPairGenerator$MlDsa65;
.super Lcom/android/org/conscrypt/OpenSslMlDsaKeyPairGenerator;
.source "OpenSslMlDsaKeyPairGenerator.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/org/conscrypt/OpenSslMlDsaKeyPairGenerator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "MlDsa65"
.end annotation


# direct methods
.method public constructor blacklist <init>()V
    .registers 3

    .line 40
    const-string v0, "ML-DSA-65"

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/android/org/conscrypt/OpenSslMlDsaKeyPairGenerator;-><init>(Ljava/lang/String;Lcom/android/org/conscrypt/OpenSslMlDsaKeyPairGenerator-IA;)V

    .line 41
    return-void
.end method

.method constructor blacklist <init>(Ljava/lang/String;)V
    .registers 3
    .param p1, "algorithm"    # Ljava/lang/String;

    .line 44
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/android/org/conscrypt/OpenSslMlDsaKeyPairGenerator;-><init>(Ljava/lang/String;Lcom/android/org/conscrypt/OpenSslMlDsaKeyPairGenerator-IA;)V

    .line 45
    return-void
.end method


# virtual methods
.method public whitelist test-api generateKeyPair()Ljava/security/KeyPair;
    .registers 7

    .line 49
    const/16 v0, 0x20

    new-array v0, v0, [B

    .line 50
    .local v0, "privateKeyBytes":[B
    invoke-static {v0}, Lcom/android/org/conscrypt/NativeCrypto;->RAND_bytes([B)V

    .line 51
    invoke-static {v0}, Lcom/android/org/conscrypt/NativeCrypto;->MLDSA65_public_key_from_seed([B)[B

    move-result-object v1

    .line 52
    .local v1, "publicKeyBytes":[B
    new-instance v2, Ljava/security/KeyPair;

    new-instance v3, Lcom/android/org/conscrypt/OpenSslMlDsaPublicKey;

    sget-object v4, Lcom/android/org/conscrypt/MlDsaAlgorithm;->ML_DSA_65:Lcom/android/org/conscrypt/MlDsaAlgorithm;

    invoke-direct {v3, v1, v4}, Lcom/android/org/conscrypt/OpenSslMlDsaPublicKey;-><init>([BLcom/android/org/conscrypt/MlDsaAlgorithm;)V

    new-instance v4, Lcom/android/org/conscrypt/OpenSslMlDsaPrivateKey;

    sget-object v5, Lcom/android/org/conscrypt/MlDsaAlgorithm;->ML_DSA_65:Lcom/android/org/conscrypt/MlDsaAlgorithm;

    invoke-direct {v4, v0, v5}, Lcom/android/org/conscrypt/OpenSslMlDsaPrivateKey;-><init>([BLcom/android/org/conscrypt/MlDsaAlgorithm;)V

    invoke-direct {v2, v3, v4}, Ljava/security/KeyPair;-><init>(Ljava/security/PublicKey;Ljava/security/PrivateKey;)V

    return-object v2
.end method
