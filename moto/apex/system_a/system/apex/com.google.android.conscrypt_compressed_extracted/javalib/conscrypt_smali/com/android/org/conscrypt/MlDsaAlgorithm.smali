.class public final enum Lcom/android/org/conscrypt/MlDsaAlgorithm;
.super Ljava/lang/Enum;
.source "MlDsaAlgorithm.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/android/org/conscrypt/MlDsaAlgorithm;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic blacklist $VALUES:[Lcom/android/org/conscrypt/MlDsaAlgorithm;

.field public static final enum blacklist ML_DSA_65:Lcom/android/org/conscrypt/MlDsaAlgorithm;

.field public static final enum blacklist ML_DSA_87:Lcom/android/org/conscrypt/MlDsaAlgorithm;


# instance fields
.field private final blacklist name:Ljava/lang/String;

.field private final blacklist publicKeySize:I


# direct methods
.method private static synthetic blacklist $values()[Lcom/android/org/conscrypt/MlDsaAlgorithm;
    .registers 2

    .line 22
    sget-object v0, Lcom/android/org/conscrypt/MlDsaAlgorithm;->ML_DSA_65:Lcom/android/org/conscrypt/MlDsaAlgorithm;

    sget-object v1, Lcom/android/org/conscrypt/MlDsaAlgorithm;->ML_DSA_87:Lcom/android/org/conscrypt/MlDsaAlgorithm;

    filled-new-array {v0, v1}, [Lcom/android/org/conscrypt/MlDsaAlgorithm;

    move-result-object v0

    return-object v0
.end method

.method static constructor blacklist <clinit>()V
    .registers 5

    .line 23
    new-instance v0, Lcom/android/org/conscrypt/MlDsaAlgorithm;

    const-string v1, "ML-DSA-65"

    const/16 v2, 0x7a0

    const-string v3, "ML_DSA_65"

    const/4 v4, 0x0

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/android/org/conscrypt/MlDsaAlgorithm;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/android/org/conscrypt/MlDsaAlgorithm;->ML_DSA_65:Lcom/android/org/conscrypt/MlDsaAlgorithm;

    .line 24
    new-instance v0, Lcom/android/org/conscrypt/MlDsaAlgorithm;

    const-string v1, "ML-DSA-87"

    const/16 v2, 0xa20

    const-string v3, "ML_DSA_87"

    const/4 v4, 0x1

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/android/org/conscrypt/MlDsaAlgorithm;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/android/org/conscrypt/MlDsaAlgorithm;->ML_DSA_87:Lcom/android/org/conscrypt/MlDsaAlgorithm;

    .line 22
    invoke-static {}, Lcom/android/org/conscrypt/MlDsaAlgorithm;->$values()[Lcom/android/org/conscrypt/MlDsaAlgorithm;

    move-result-object v0

    sput-object v0, Lcom/android/org/conscrypt/MlDsaAlgorithm;->$VALUES:[Lcom/android/org/conscrypt/MlDsaAlgorithm;

    return-void
.end method

.method private constructor blacklist <init>(Ljava/lang/String;ILjava/lang/String;I)V
    .registers 5
    .param p3, "name"    # Ljava/lang/String;
    .param p4, "publicKeySize"    # I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000,
            0x0,
            0x0
        }
        names = {
            null,
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I)V"
        }
    .end annotation

    .line 29
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 30
    iput-object p3, p0, Lcom/android/org/conscrypt/MlDsaAlgorithm;->name:Ljava/lang/String;

    .line 31
    iput p4, p0, Lcom/android/org/conscrypt/MlDsaAlgorithm;->publicKeySize:I

    .line 32
    return-void
.end method

.method public static blacklist parse(Ljava/lang/String;)Lcom/android/org/conscrypt/MlDsaAlgorithm;
    .registers 4
    .param p0, "name"    # Ljava/lang/String;

    .line 44
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_40

    :cond_7
    goto :goto_1c

    :sswitch_8
    const-string v0, "ML-DSA-87"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/4 v0, 0x1

    goto :goto_1d

    :sswitch_12
    const-string v0, "ML-DSA-65"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/4 v0, 0x0

    goto :goto_1d

    :goto_1c
    const/4 v0, -0x1

    :goto_1d
    packed-switch v0, :pswitch_data_4a

    .line 50
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unsupported algorithm: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 48
    :pswitch_39
    sget-object v0, Lcom/android/org/conscrypt/MlDsaAlgorithm;->ML_DSA_87:Lcom/android/org/conscrypt/MlDsaAlgorithm;

    return-object v0

    .line 46
    :pswitch_3c
    sget-object v0, Lcom/android/org/conscrypt/MlDsaAlgorithm;->ML_DSA_65:Lcom/android/org/conscrypt/MlDsaAlgorithm;

    return-object v0

    nop

    :sswitch_data_40
    .sparse-switch
        0x34a084c8 -> :sswitch_12
        0x34a08508 -> :sswitch_8
    .end sparse-switch

    :pswitch_data_4a
    .packed-switch 0x0
        :pswitch_3c
        :pswitch_39
    .end packed-switch
.end method

.method public static blacklist valueOf(Ljava/lang/String;)Lcom/android/org/conscrypt/MlDsaAlgorithm;
    .registers 2
    .param p0, "name"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            null
        }
    .end annotation

    .line 22
    const-class v0, Lcom/android/org/conscrypt/MlDsaAlgorithm;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/android/org/conscrypt/MlDsaAlgorithm;

    return-object v0
.end method

.method public static blacklist values()[Lcom/android/org/conscrypt/MlDsaAlgorithm;
    .registers 1

    .line 22
    sget-object v0, Lcom/android/org/conscrypt/MlDsaAlgorithm;->$VALUES:[Lcom/android/org/conscrypt/MlDsaAlgorithm;

    invoke-virtual {v0}, [Lcom/android/org/conscrypt/MlDsaAlgorithm;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/org/conscrypt/MlDsaAlgorithm;

    return-object v0
.end method


# virtual methods
.method public blacklist publicKeySize()I
    .registers 2

    .line 40
    iget v0, p0, Lcom/android/org/conscrypt/MlDsaAlgorithm;->publicKeySize:I

    return v0
.end method

.method public whitelist test-api toString()Ljava/lang/String;
    .registers 2

    .line 36
    iget-object v0, p0, Lcom/android/org/conscrypt/MlDsaAlgorithm;->name:Ljava/lang/String;

    return-object v0
.end method
