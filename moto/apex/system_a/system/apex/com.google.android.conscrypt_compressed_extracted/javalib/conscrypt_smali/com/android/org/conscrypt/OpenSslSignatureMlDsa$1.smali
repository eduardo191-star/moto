.class synthetic Lcom/android/org/conscrypt/OpenSslSignatureMlDsa$1;
.super Ljava/lang/Object;
.source "OpenSslSignatureMlDsa.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/org/conscrypt/OpenSslSignatureMlDsa;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic blacklist $SwitchMap$com$android$org$conscrypt$MlDsaAlgorithm:[I


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 3

    .line 141
    invoke-static {}, Lcom/android/org/conscrypt/MlDsaAlgorithm;->values()[Lcom/android/org/conscrypt/MlDsaAlgorithm;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/android/org/conscrypt/OpenSslSignatureMlDsa$1;->$SwitchMap$com$android$org$conscrypt$MlDsaAlgorithm:[I

    :try_start_9
    sget-object v0, Lcom/android/org/conscrypt/OpenSslSignatureMlDsa$1;->$SwitchMap$com$android$org$conscrypt$MlDsaAlgorithm:[I

    sget-object v1, Lcom/android/org/conscrypt/MlDsaAlgorithm;->ML_DSA_65:Lcom/android/org/conscrypt/MlDsaAlgorithm;

    invoke-virtual {v1}, Lcom/android/org/conscrypt/MlDsaAlgorithm;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_14
    .catch Ljava/lang/NoSuchFieldError; {:try_start_9 .. :try_end_14} :catch_15

    goto :goto_16

    :catch_15
    move-exception v0

    :goto_16
    :try_start_16
    sget-object v0, Lcom/android/org/conscrypt/OpenSslSignatureMlDsa$1;->$SwitchMap$com$android$org$conscrypt$MlDsaAlgorithm:[I

    sget-object v1, Lcom/android/org/conscrypt/MlDsaAlgorithm;->ML_DSA_87:Lcom/android/org/conscrypt/MlDsaAlgorithm;

    invoke-virtual {v1}, Lcom/android/org/conscrypt/MlDsaAlgorithm;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_21
    .catch Ljava/lang/NoSuchFieldError; {:try_start_16 .. :try_end_21} :catch_22

    goto :goto_23

    :catch_22
    move-exception v0

    :goto_23
    return-void
.end method
