.class final Lcom/android/server/art/model/AutoValue_DexoptResult_PackageDexoptResult;
.super Lcom/android/server/art/model/DexoptResult$PackageDexoptResult;
.source "AutoValue_DexoptResult_PackageDexoptResult.java"


# instance fields
.field private final dexContainerFileDexoptResults:Ljava/util/List;

.field private final packageLevelStatus:Ljava/lang/Integer;

.field private final packageName:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/util/List;Ljava/lang/Integer;)V
    .registers 4

    .line 21
    invoke-direct {p0}, Lcom/android/server/art/model/DexoptResult$PackageDexoptResult;-><init>()V

    if-eqz p1, :cond_16

    .line 25
    iput-object p1, p0, Lcom/android/server/art/model/AutoValue_DexoptResult_PackageDexoptResult;->packageName:Ljava/lang/String;

    if-eqz p2, :cond_e

    .line 29
    iput-object p2, p0, Lcom/android/server/art/model/AutoValue_DexoptResult_PackageDexoptResult;->dexContainerFileDexoptResults:Ljava/util/List;

    .line 30
    iput-object p3, p0, Lcom/android/server/art/model/AutoValue_DexoptResult_PackageDexoptResult;->packageLevelStatus:Ljava/lang/Integer;

    return-void

    .line 27
    :cond_e
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "Null dexContainerFileDexoptResults"

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 23
    :cond_16
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "Null packageName"

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p1, p0, :cond_4

    return v0

    .line 66
    :cond_4
    instance-of v1, p1, Lcom/android/server/art/model/DexoptResult$PackageDexoptResult;

    const/4 v2, 0x0

    if-eqz v1, :cond_39

    .line 67
    check-cast p1, Lcom/android/server/art/model/DexoptResult$PackageDexoptResult;

    .line 68
    iget-object v1, p0, Lcom/android/server/art/model/AutoValue_DexoptResult_PackageDexoptResult;->packageName:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/android/server/art/model/DexoptResult$PackageDexoptResult;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_39

    iget-object v1, p0, Lcom/android/server/art/model/AutoValue_DexoptResult_PackageDexoptResult;->dexContainerFileDexoptResults:Ljava/util/List;

    .line 69
    invoke-virtual {p1}, Lcom/android/server/art/model/DexoptResult$PackageDexoptResult;->getDexContainerFileDexoptResults()Ljava/util/List;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_39

    iget-object p0, p0, Lcom/android/server/art/model/AutoValue_DexoptResult_PackageDexoptResult;->packageLevelStatus:Ljava/lang/Integer;

    if-nez p0, :cond_2e

    .line 70
    invoke-virtual {p1}, Lcom/android/server/art/model/DexoptResult$PackageDexoptResult;->getPackageLevelStatus()Ljava/lang/Integer;

    move-result-object p0

    if-nez p0, :cond_39

    goto :goto_38

    :cond_2e
    invoke-virtual {p1}, Lcom/android/server/art/model/DexoptResult$PackageDexoptResult;->getPackageLevelStatus()Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_39

    :goto_38
    return v0

    :cond_39
    return v2
.end method

.method public getDexContainerFileDexoptResults()Ljava/util/List;
    .registers 1

    .line 42
    iget-object p0, p0, Lcom/android/server/art/model/AutoValue_DexoptResult_PackageDexoptResult;->dexContainerFileDexoptResults:Ljava/util/List;

    return-object p0
.end method

.method public getPackageLevelStatus()Ljava/lang/Integer;
    .registers 1

    .line 49
    iget-object p0, p0, Lcom/android/server/art/model/AutoValue_DexoptResult_PackageDexoptResult;->packageLevelStatus:Ljava/lang/Integer;

    return-object p0
.end method

.method public getPackageName()Ljava/lang/String;
    .registers 1

    .line 36
    iget-object p0, p0, Lcom/android/server/art/model/AutoValue_DexoptResult_PackageDexoptResult;->packageName:Ljava/lang/String;

    return-object p0
.end method

.method public hashCode()I
    .registers 4

    .line 79
    iget-object v0, p0, Lcom/android/server/art/model/AutoValue_DexoptResult_PackageDexoptResult;->packageName:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    const v1, 0xf4243

    xor-int/2addr v0, v1

    mul-int/2addr v0, v1

    .line 81
    iget-object v2, p0, Lcom/android/server/art/model/AutoValue_DexoptResult_PackageDexoptResult;->dexContainerFileDexoptResults:Ljava/util/List;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    xor-int/2addr v0, v2

    mul-int/2addr v0, v1

    .line 83
    iget-object p0, p0, Lcom/android/server/art/model/AutoValue_DexoptResult_PackageDexoptResult;->packageLevelStatus:Ljava/lang/Integer;

    if-nez p0, :cond_19

    const/4 p0, 0x0

    goto :goto_1d

    :cond_19
    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    :goto_1d
    xor-int/2addr p0, v0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 54
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "PackageDexoptResult{packageName="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/art/model/AutoValue_DexoptResult_PackageDexoptResult;->packageName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", dexContainerFileDexoptResults="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/art/model/AutoValue_DexoptResult_PackageDexoptResult;->dexContainerFileDexoptResults:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", packageLevelStatus="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/art/model/AutoValue_DexoptResult_PackageDexoptResult;->packageLevelStatus:Ljava/lang/Integer;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
