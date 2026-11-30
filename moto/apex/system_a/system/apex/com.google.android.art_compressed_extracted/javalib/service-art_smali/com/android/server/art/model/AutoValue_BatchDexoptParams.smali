.class final Lcom/android/server/art/model/AutoValue_BatchDexoptParams;
.super Lcom/android/server/art/model/BatchDexoptParams;
.source "AutoValue_BatchDexoptParams.java"


# instance fields
.field private final dexoptParams:Lcom/android/server/art/model/DexoptParams;

.field private final packages:Ljava/util/List;


# direct methods
.method constructor <init>(Ljava/util/List;Lcom/android/server/art/model/DexoptParams;)V
    .registers 3

    .line 16
    invoke-direct {p0}, Lcom/android/server/art/model/BatchDexoptParams;-><init>()V

    if-eqz p1, :cond_14

    .line 20
    iput-object p1, p0, Lcom/android/server/art/model/AutoValue_BatchDexoptParams;->packages:Ljava/util/List;

    if-eqz p2, :cond_c

    .line 24
    iput-object p2, p0, Lcom/android/server/art/model/AutoValue_BatchDexoptParams;->dexoptParams:Lcom/android/server/art/model/DexoptParams;

    return-void

    .line 22
    :cond_c
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "Null dexoptParams"

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 18
    :cond_14
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "Null packages"

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p1, p0, :cond_4

    return v0

    .line 52
    :cond_4
    instance-of v1, p1, Lcom/android/server/art/model/BatchDexoptParams;

    const/4 v2, 0x0

    if-eqz v1, :cond_24

    .line 53
    check-cast p1, Lcom/android/server/art/model/BatchDexoptParams;

    .line 54
    iget-object v1, p0, Lcom/android/server/art/model/AutoValue_BatchDexoptParams;->packages:Ljava/util/List;

    invoke-virtual {p1}, Lcom/android/server/art/model/BatchDexoptParams;->getPackages()Ljava/util/List;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_24

    iget-object p0, p0, Lcom/android/server/art/model/AutoValue_BatchDexoptParams;->dexoptParams:Lcom/android/server/art/model/DexoptParams;

    .line 55
    invoke-virtual {p1}, Lcom/android/server/art/model/BatchDexoptParams;->getDexoptParams()Lcom/android/server/art/model/DexoptParams;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_24

    return v0

    :cond_24
    return v2
.end method

.method public getDexoptParams()Lcom/android/server/art/model/DexoptParams;
    .registers 1

    .line 36
    iget-object p0, p0, Lcom/android/server/art/model/AutoValue_BatchDexoptParams;->dexoptParams:Lcom/android/server/art/model/DexoptParams;

    return-object p0
.end method

.method public getPackages()Ljava/util/List;
    .registers 1

    .line 30
    iget-object p0, p0, Lcom/android/server/art/model/AutoValue_BatchDexoptParams;->packages:Ljava/util/List;

    return-object p0
.end method

.method public hashCode()I
    .registers 3

    .line 64
    iget-object v0, p0, Lcom/android/server/art/model/AutoValue_BatchDexoptParams;->packages:Ljava/util/List;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    const v1, 0xf4243

    xor-int/2addr v0, v1

    mul-int/2addr v0, v1

    .line 66
    iget-object p0, p0, Lcom/android/server/art/model/AutoValue_BatchDexoptParams;->dexoptParams:Lcom/android/server/art/model/DexoptParams;

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    xor-int/2addr p0, v0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 41
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "BatchDexoptParams{packages="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/art/model/AutoValue_BatchDexoptParams;->packages:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", dexoptParams="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/art/model/AutoValue_BatchDexoptParams;->dexoptParams:Lcom/android/server/art/model/DexoptParams;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
