.class public final Lcom/android/org/conscrypt/OpenSslSlhDsaKeyPairGenerator;
.super Ljava/security/KeyPairGenerator;
.source "OpenSslSlhDsaKeyPairGenerator.java"


# static fields
.field private static final blacklist ALGORITHM:Ljava/lang/String; = "SLH-DSA-SHA2-128S"


# direct methods
.method public constructor blacklist <init>()V
    .registers 2

    .line 34
    const-string v0, "SLH-DSA-SHA2-128S"

    invoke-direct {p0, v0}, Ljava/security/KeyPairGenerator;-><init>(Ljava/lang/String;)V

    .line 35
    return-void
.end method


# virtual methods
.method public whitelist test-api generateKeyPair()Ljava/security/KeyPair;
    .registers 6

    .line 46
    const/16 v0, 0x40

    new-array v0, v0, [B

    .line 47
    .local v0, "privateKeyBytes":[B
    const/16 v1, 0x20

    new-array v1, v1, [B

    .line 48
    .local v1, "publicKeyBytes":[B
    invoke-static {v1, v0}, Lcom/android/org/conscrypt/NativeCrypto;->SLHDSA_SHA2_128S_generate_key([B[B)V

    .line 50
    new-instance v2, Ljava/security/KeyPair;

    new-instance v3, Lcom/android/org/conscrypt/OpenSslSlhDsaPublicKey;

    invoke-direct {v3, v1}, Lcom/android/org/conscrypt/OpenSslSlhDsaPublicKey;-><init>([B)V

    new-instance v4, Lcom/android/org/conscrypt/OpenSslSlhDsaPrivateKey;

    invoke-direct {v4, v0}, Lcom/android/org/conscrypt/OpenSslSlhDsaPrivateKey;-><init>([B)V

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

    .line 39
    const/4 v0, -0x1

    if-ne p1, v0, :cond_4

    .line 42
    return-void

    .line 40
    :cond_4
    new-instance v0, Ljava/security/InvalidParameterException;

    const-string v1, "SLH-DSA only supports -1 for bits"

    invoke-direct {v0, v1}, Ljava/security/InvalidParameterException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
