.class public Lcom/android/org/conscrypt/OpenSslMlDsaKeyPairGenerator;
.super Ljava/security/KeyPairGenerator;
.source "OpenSslMlDsaKeyPairGenerator.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/org/conscrypt/OpenSslMlDsaKeyPairGenerator$MlDsa87;,
        Lcom/android/org/conscrypt/OpenSslMlDsaKeyPairGenerator$MlDsa;,
        Lcom/android/org/conscrypt/OpenSslMlDsaKeyPairGenerator$MlDsa65;
    }
.end annotation


# direct methods
.method private constructor blacklist <init>(Ljava/lang/String;)V
    .registers 2
    .param p1, "algorithm"    # Ljava/lang/String;

    .line 33
    invoke-direct {p0, p1}, Ljava/security/KeyPairGenerator;-><init>(Ljava/lang/String;)V

    .line 34
    return-void
.end method

.method synthetic constructor blacklist <init>(Ljava/lang/String;Lcom/android/org/conscrypt/OpenSslMlDsaKeyPairGenerator-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/android/org/conscrypt/OpenSslMlDsaKeyPairGenerator;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public whitelist test-api initialize(I)V
    .registers 4
    .param p1, "bits"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/InvalidParameterException;
        }
    .end annotation

    .line 84
    const/4 v0, -0x1

    if-ne p1, v0, :cond_4

    .line 87
    return-void

    .line 85
    :cond_4
    new-instance v0, Ljava/security/InvalidParameterException;

    const-string v1, "ML-DSA only supports -1 for bits"

    invoke-direct {v0, v1}, Ljava/security/InvalidParameterException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
