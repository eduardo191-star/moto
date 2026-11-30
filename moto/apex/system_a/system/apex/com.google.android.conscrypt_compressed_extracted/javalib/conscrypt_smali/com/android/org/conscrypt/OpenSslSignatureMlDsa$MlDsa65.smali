.class public Lcom/android/org/conscrypt/OpenSslSignatureMlDsa$MlDsa65;
.super Lcom/android/org/conscrypt/OpenSslSignatureMlDsa;
.source "OpenSslSignatureMlDsa.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/org/conscrypt/OpenSslSignatureMlDsa;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "MlDsa65"
.end annotation


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 64
    invoke-direct {p0}, Lcom/android/org/conscrypt/OpenSslSignatureMlDsa;-><init>()V

    .line 65
    return-void
.end method


# virtual methods
.method blacklist supportsAlgorithm(Lcom/android/org/conscrypt/MlDsaAlgorithm;)Z
    .registers 3
    .param p1, "algorithm"    # Lcom/android/org/conscrypt/MlDsaAlgorithm;

    .line 68
    sget-object v0, Lcom/android/org/conscrypt/MlDsaAlgorithm;->ML_DSA_65:Lcom/android/org/conscrypt/MlDsaAlgorithm;

    invoke-virtual {p1, v0}, Lcom/android/org/conscrypt/MlDsaAlgorithm;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method
