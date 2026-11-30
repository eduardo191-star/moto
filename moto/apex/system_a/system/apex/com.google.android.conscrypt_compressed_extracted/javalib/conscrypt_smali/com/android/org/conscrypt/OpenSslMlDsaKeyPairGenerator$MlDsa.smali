.class public Lcom/android/org/conscrypt/OpenSslMlDsaKeyPairGenerator$MlDsa;
.super Lcom/android/org/conscrypt/OpenSslMlDsaKeyPairGenerator$MlDsa65;
.source "OpenSslMlDsaKeyPairGenerator.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/org/conscrypt/OpenSslMlDsaKeyPairGenerator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "MlDsa"
.end annotation


# direct methods
.method public constructor blacklist <init>()V
    .registers 2

    .line 61
    const-string v0, "ML-DSA"

    invoke-direct {p0, v0}, Lcom/android/org/conscrypt/OpenSslMlDsaKeyPairGenerator$MlDsa65;-><init>(Ljava/lang/String;)V

    .line 62
    return-void
.end method
