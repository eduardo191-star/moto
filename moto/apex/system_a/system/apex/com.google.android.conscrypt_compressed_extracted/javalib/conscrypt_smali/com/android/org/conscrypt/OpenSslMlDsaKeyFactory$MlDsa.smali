.class public Lcom/android/org/conscrypt/OpenSslMlDsaKeyFactory$MlDsa;
.super Lcom/android/org/conscrypt/OpenSslMlDsaKeyFactory;
.source "OpenSslMlDsaKeyFactory.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/org/conscrypt/OpenSslMlDsaKeyFactory;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "MlDsa"
.end annotation


# direct methods
.method public constructor blacklist <init>()V
    .registers 3

    .line 49
    sget-object v0, Lcom/android/org/conscrypt/MlDsaAlgorithm;->ML_DSA_65:Lcom/android/org/conscrypt/MlDsaAlgorithm;

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/android/org/conscrypt/OpenSslMlDsaKeyFactory;-><init>(Lcom/android/org/conscrypt/MlDsaAlgorithm;Lcom/android/org/conscrypt/OpenSslMlDsaKeyFactory-IA;)V

    .line 50
    return-void
.end method


# virtual methods
.method blacklist supportsAlgorithm(Lcom/android/org/conscrypt/MlDsaAlgorithm;)Z
    .registers 3
    .param p1, "algorithm"    # Lcom/android/org/conscrypt/MlDsaAlgorithm;

    .line 53
    sget-object v0, Lcom/android/org/conscrypt/MlDsaAlgorithm;->ML_DSA_65:Lcom/android/org/conscrypt/MlDsaAlgorithm;

    invoke-virtual {p1, v0}, Lcom/android/org/conscrypt/MlDsaAlgorithm;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_13

    sget-object v0, Lcom/android/org/conscrypt/MlDsaAlgorithm;->ML_DSA_87:Lcom/android/org/conscrypt/MlDsaAlgorithm;

    .line 54
    invoke-virtual {p1, v0}, Lcom/android/org/conscrypt/MlDsaAlgorithm;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11

    goto :goto_13

    :cond_11
    const/4 v0, 0x0

    goto :goto_14

    :cond_13
    :goto_13
    const/4 v0, 0x1

    .line 53
    :goto_14
    return v0
.end method
