.class final Lcom/android/server/art/AutoValue_DexUseManagerLocal_CheckedSecondaryDexInfo;
.super Lcom/android/server/art/DexUseManagerLocal$CheckedSecondaryDexInfo;
.source "AutoValue_DexUseManagerLocal_CheckedSecondaryDexInfo.java"


# instance fields
.field private final abiNames:Ljava/util/Set;

.field private final dexPath:Ljava/lang/String;

.field private final displayClassLoaderContext:Ljava/lang/String;

.field private final fileVisibility:I

.field private final isUsedByOtherApps:Z

.field private final loaders:Ljava/util/Set;

.field private final userHandle:Landroid/os/UserHandle;


# direct methods
.method constructor <init>(Ljava/lang/String;Landroid/os/UserHandle;Ljava/lang/String;Ljava/util/Set;Ljava/util/Set;ZI)V
    .registers 8

    .line 32
    invoke-direct {p0}, Lcom/android/server/art/DexUseManagerLocal$CheckedSecondaryDexInfo;-><init>()V

    if-eqz p1, :cond_3c

    .line 36
    iput-object p1, p0, Lcom/android/server/art/AutoValue_DexUseManagerLocal_CheckedSecondaryDexInfo;->dexPath:Ljava/lang/String;

    if-eqz p2, :cond_34

    .line 40
    iput-object p2, p0, Lcom/android/server/art/AutoValue_DexUseManagerLocal_CheckedSecondaryDexInfo;->userHandle:Landroid/os/UserHandle;

    if-eqz p3, :cond_2c

    .line 44
    iput-object p3, p0, Lcom/android/server/art/AutoValue_DexUseManagerLocal_CheckedSecondaryDexInfo;->displayClassLoaderContext:Ljava/lang/String;

    if-eqz p4, :cond_24

    .line 48
    iput-object p4, p0, Lcom/android/server/art/AutoValue_DexUseManagerLocal_CheckedSecondaryDexInfo;->abiNames:Ljava/util/Set;

    if-eqz p5, :cond_1c

    .line 52
    iput-object p5, p0, Lcom/android/server/art/AutoValue_DexUseManagerLocal_CheckedSecondaryDexInfo;->loaders:Ljava/util/Set;

    .line 53
    iput-boolean p6, p0, Lcom/android/server/art/AutoValue_DexUseManagerLocal_CheckedSecondaryDexInfo;->isUsedByOtherApps:Z

    .line 54
    iput p7, p0, Lcom/android/server/art/AutoValue_DexUseManagerLocal_CheckedSecondaryDexInfo;->fileVisibility:I

    return-void

    .line 50
    :cond_1c
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "Null loaders"

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 46
    :cond_24
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "Null abiNames"

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 42
    :cond_2c
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "Null displayClassLoaderContext"

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 38
    :cond_34
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "Null userHandle"

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 34
    :cond_3c
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "Null dexPath"

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public abiNames()Ljava/util/Set;
    .registers 1

    .line 78
    iget-object p0, p0, Lcom/android/server/art/AutoValue_DexUseManagerLocal_CheckedSecondaryDexInfo;->abiNames:Ljava/util/Set;

    return-object p0
.end method

.method public dexPath()Ljava/lang/String;
    .registers 1

    .line 60
    iget-object p0, p0, Lcom/android/server/art/AutoValue_DexUseManagerLocal_CheckedSecondaryDexInfo;->dexPath:Ljava/lang/String;

    return-object p0
.end method

.method public displayClassLoaderContext()Ljava/lang/String;
    .registers 1

    .line 72
    iget-object p0, p0, Lcom/android/server/art/AutoValue_DexUseManagerLocal_CheckedSecondaryDexInfo;->displayClassLoaderContext:Ljava/lang/String;

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p1, p0, :cond_4

    return v0

    .line 116
    :cond_4
    instance-of v1, p1, Lcom/android/server/art/DexUseManagerLocal$CheckedSecondaryDexInfo;

    const/4 v2, 0x0

    if-eqz v1, :cond_58

    .line 117
    check-cast p1, Lcom/android/server/art/DexUseManagerLocal$CheckedSecondaryDexInfo;

    .line 118
    iget-object v1, p0, Lcom/android/server/art/AutoValue_DexUseManagerLocal_CheckedSecondaryDexInfo;->dexPath:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/android/server/art/DexUseManagerLocal$SecondaryDexInfo;->dexPath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_58

    iget-object v1, p0, Lcom/android/server/art/AutoValue_DexUseManagerLocal_CheckedSecondaryDexInfo;->userHandle:Landroid/os/UserHandle;

    .line 119
    invoke-virtual {p1}, Lcom/android/server/art/DexUseManagerLocal$SecondaryDexInfo;->userHandle()Landroid/os/UserHandle;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_58

    iget-object v1, p0, Lcom/android/server/art/AutoValue_DexUseManagerLocal_CheckedSecondaryDexInfo;->displayClassLoaderContext:Ljava/lang/String;

    .line 120
    invoke-virtual {p1}, Lcom/android/server/art/DexUseManagerLocal$SecondaryDexInfo;->displayClassLoaderContext()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_58

    iget-object v1, p0, Lcom/android/server/art/AutoValue_DexUseManagerLocal_CheckedSecondaryDexInfo;->abiNames:Ljava/util/Set;

    .line 121
    invoke-virtual {p1}, Lcom/android/server/art/DexUseManagerLocal$SecondaryDexInfo;->abiNames()Ljava/util/Set;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_58

    iget-object v1, p0, Lcom/android/server/art/AutoValue_DexUseManagerLocal_CheckedSecondaryDexInfo;->loaders:Ljava/util/Set;

    .line 122
    invoke-virtual {p1}, Lcom/android/server/art/DexUseManagerLocal$SecondaryDexInfo;->loaders()Ljava/util/Set;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_58

    iget-boolean v1, p0, Lcom/android/server/art/AutoValue_DexUseManagerLocal_CheckedSecondaryDexInfo;->isUsedByOtherApps:Z

    .line 123
    invoke-virtual {p1}, Lcom/android/server/art/DexUseManagerLocal$SecondaryDexInfo;->isUsedByOtherApps()Z

    move-result v3

    if-ne v1, v3, :cond_58

    iget p0, p0, Lcom/android/server/art/AutoValue_DexUseManagerLocal_CheckedSecondaryDexInfo;->fileVisibility:I

    .line 124
    invoke-virtual {p1}, Lcom/android/server/art/DexUseManagerLocal$CheckedSecondaryDexInfo;->fileVisibility()I

    move-result p1

    if-ne p0, p1, :cond_58

    return v0

    :cond_58
    return v2
.end method

.method public fileVisibility()I
    .registers 1

    .line 95
    iget p0, p0, Lcom/android/server/art/AutoValue_DexUseManagerLocal_CheckedSecondaryDexInfo;->fileVisibility:I

    return p0
.end method

.method public hashCode()I
    .registers 4

    .line 133
    iget-object v0, p0, Lcom/android/server/art/AutoValue_DexUseManagerLocal_CheckedSecondaryDexInfo;->dexPath:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    const v1, 0xf4243

    xor-int/2addr v0, v1

    mul-int/2addr v0, v1

    .line 135
    iget-object v2, p0, Lcom/android/server/art/AutoValue_DexUseManagerLocal_CheckedSecondaryDexInfo;->userHandle:Landroid/os/UserHandle;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    xor-int/2addr v0, v2

    mul-int/2addr v0, v1

    .line 137
    iget-object v2, p0, Lcom/android/server/art/AutoValue_DexUseManagerLocal_CheckedSecondaryDexInfo;->displayClassLoaderContext:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    xor-int/2addr v0, v2

    mul-int/2addr v0, v1

    .line 139
    iget-object v2, p0, Lcom/android/server/art/AutoValue_DexUseManagerLocal_CheckedSecondaryDexInfo;->abiNames:Ljava/util/Set;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    xor-int/2addr v0, v2

    mul-int/2addr v0, v1

    .line 141
    iget-object v2, p0, Lcom/android/server/art/AutoValue_DexUseManagerLocal_CheckedSecondaryDexInfo;->loaders:Ljava/util/Set;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    xor-int/2addr v0, v2

    mul-int/2addr v0, v1

    .line 143
    iget-boolean v2, p0, Lcom/android/server/art/AutoValue_DexUseManagerLocal_CheckedSecondaryDexInfo;->isUsedByOtherApps:Z

    if-eqz v2, :cond_32

    const/16 v2, 0x4cf

    goto :goto_34

    :cond_32
    const/16 v2, 0x4d5

    :goto_34
    xor-int/2addr v0, v2

    mul-int/2addr v0, v1

    .line 145
    iget p0, p0, Lcom/android/server/art/AutoValue_DexUseManagerLocal_CheckedSecondaryDexInfo;->fileVisibility:I

    xor-int/2addr p0, v0

    return p0
.end method

.method public isUsedByOtherApps()Z
    .registers 1

    .line 89
    iget-boolean p0, p0, Lcom/android/server/art/AutoValue_DexUseManagerLocal_CheckedSecondaryDexInfo;->isUsedByOtherApps:Z

    return p0
.end method

.method public loaders()Ljava/util/Set;
    .registers 1

    .line 84
    iget-object p0, p0, Lcom/android/server/art/AutoValue_DexUseManagerLocal_CheckedSecondaryDexInfo;->loaders:Ljava/util/Set;

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 100
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "CheckedSecondaryDexInfo{dexPath="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/art/AutoValue_DexUseManagerLocal_CheckedSecondaryDexInfo;->dexPath:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", userHandle="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/art/AutoValue_DexUseManagerLocal_CheckedSecondaryDexInfo;->userHandle:Landroid/os/UserHandle;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", displayClassLoaderContext="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/art/AutoValue_DexUseManagerLocal_CheckedSecondaryDexInfo;->displayClassLoaderContext:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", abiNames="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/art/AutoValue_DexUseManagerLocal_CheckedSecondaryDexInfo;->abiNames:Ljava/util/Set;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", loaders="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/art/AutoValue_DexUseManagerLocal_CheckedSecondaryDexInfo;->loaders:Ljava/util/Set;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", isUsedByOtherApps="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/server/art/AutoValue_DexUseManagerLocal_CheckedSecondaryDexInfo;->isUsedByOtherApps:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", fileVisibility="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Lcom/android/server/art/AutoValue_DexUseManagerLocal_CheckedSecondaryDexInfo;->fileVisibility:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public userHandle()Landroid/os/UserHandle;
    .registers 1

    .line 66
    iget-object p0, p0, Lcom/android/server/art/AutoValue_DexUseManagerLocal_CheckedSecondaryDexInfo;->userHandle:Landroid/os/UserHandle;

    return-object p0
.end method
