.class final Lcom/android/server/art/AutoValue_DexUseManagerLocal_DexLoader;
.super Lcom/android/server/art/DexUseManagerLocal$DexLoader;
.source "AutoValue_DexUseManagerLocal_DexLoader.java"


# instance fields
.field private final isolatedProcess:Z

.field private final loadingPackageName:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Z)V
    .registers 3

    .line 15
    invoke-direct {p0}, Lcom/android/server/art/DexUseManagerLocal$DexLoader;-><init>()V

    if-eqz p1, :cond_a

    .line 19
    iput-object p1, p0, Lcom/android/server/art/AutoValue_DexUseManagerLocal_DexLoader;->loadingPackageName:Ljava/lang/String;

    .line 20
    iput-boolean p2, p0, Lcom/android/server/art/AutoValue_DexUseManagerLocal_DexLoader;->isolatedProcess:Z

    return-void

    .line 17
    :cond_a
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "Null loadingPackageName"

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p1, p0, :cond_4

    return v0

    .line 39
    :cond_4
    instance-of v1, p1, Lcom/android/server/art/DexUseManagerLocal$DexLoader;

    const/4 v2, 0x0

    if-eqz v1, :cond_20

    .line 40
    check-cast p1, Lcom/android/server/art/DexUseManagerLocal$DexLoader;

    .line 41
    iget-object v1, p0, Lcom/android/server/art/AutoValue_DexUseManagerLocal_DexLoader;->loadingPackageName:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/android/server/art/DexUseManagerLocal$DexLoader;->loadingPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_20

    iget-boolean p0, p0, Lcom/android/server/art/AutoValue_DexUseManagerLocal_DexLoader;->isolatedProcess:Z

    .line 42
    invoke-virtual {p1}, Lcom/android/server/art/DexUseManagerLocal$DexLoader;->isolatedProcess()Z

    move-result p1

    if-ne p0, p1, :cond_20

    return v0

    :cond_20
    return v2
.end method

.method public hashCode()I
    .registers 3

    .line 51
    iget-object v0, p0, Lcom/android/server/art/AutoValue_DexUseManagerLocal_DexLoader;->loadingPackageName:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    const v1, 0xf4243

    xor-int/2addr v0, v1

    mul-int/2addr v0, v1

    .line 53
    iget-boolean p0, p0, Lcom/android/server/art/AutoValue_DexUseManagerLocal_DexLoader;->isolatedProcess:Z

    if-eqz p0, :cond_12

    const/16 p0, 0x4cf

    goto :goto_14

    :cond_12
    const/16 p0, 0x4d5

    :goto_14
    xor-int/2addr p0, v0

    return p0
.end method

.method isolatedProcess()Z
    .registers 1

    .line 31
    iget-boolean p0, p0, Lcom/android/server/art/AutoValue_DexUseManagerLocal_DexLoader;->isolatedProcess:Z

    return p0
.end method

.method loadingPackageName()Ljava/lang/String;
    .registers 1

    .line 26
    iget-object p0, p0, Lcom/android/server/art/AutoValue_DexUseManagerLocal_DexLoader;->loadingPackageName:Ljava/lang/String;

    return-object p0
.end method
