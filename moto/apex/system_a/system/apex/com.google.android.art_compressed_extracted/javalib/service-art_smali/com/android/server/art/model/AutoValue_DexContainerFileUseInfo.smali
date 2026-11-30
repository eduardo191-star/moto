.class final Lcom/android/server/art/model/AutoValue_DexContainerFileUseInfo;
.super Lcom/android/server/art/model/DexContainerFileUseInfo;
.source "AutoValue_DexContainerFileUseInfo.java"


# instance fields
.field private final dexContainerFile:Ljava/lang/String;

.field private final loadingPackages:Ljava/util/Set;

.field private final userHandle:Landroid/os/UserHandle;


# direct methods
.method constructor <init>(Ljava/lang/String;Landroid/os/UserHandle;Ljava/util/Set;)V
    .registers 4

    .line 20
    invoke-direct {p0}, Lcom/android/server/art/model/DexContainerFileUseInfo;-><init>()V

    if-eqz p1, :cond_20

    .line 24
    iput-object p1, p0, Lcom/android/server/art/model/AutoValue_DexContainerFileUseInfo;->dexContainerFile:Ljava/lang/String;

    if-eqz p2, :cond_18

    .line 28
    iput-object p2, p0, Lcom/android/server/art/model/AutoValue_DexContainerFileUseInfo;->userHandle:Landroid/os/UserHandle;

    if-eqz p3, :cond_10

    .line 32
    iput-object p3, p0, Lcom/android/server/art/model/AutoValue_DexContainerFileUseInfo;->loadingPackages:Ljava/util/Set;

    return-void

    .line 30
    :cond_10
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "Null loadingPackages"

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 26
    :cond_18
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "Null userHandle"

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 22
    :cond_20
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "Null dexContainerFile"

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p1, p0, :cond_4

    return v0

    .line 67
    :cond_4
    instance-of v1, p1, Lcom/android/server/art/model/DexContainerFileUseInfo;

    const/4 v2, 0x0

    if-eqz v1, :cond_30

    .line 68
    check-cast p1, Lcom/android/server/art/model/DexContainerFileUseInfo;

    .line 69
    iget-object v1, p0, Lcom/android/server/art/model/AutoValue_DexContainerFileUseInfo;->dexContainerFile:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/android/server/art/model/DexContainerFileUseInfo;->getDexContainerFile()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_30

    iget-object v1, p0, Lcom/android/server/art/model/AutoValue_DexContainerFileUseInfo;->userHandle:Landroid/os/UserHandle;

    .line 70
    invoke-virtual {p1}, Lcom/android/server/art/model/DexContainerFileUseInfo;->getUserHandle()Landroid/os/UserHandle;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_30

    iget-object p0, p0, Lcom/android/server/art/model/AutoValue_DexContainerFileUseInfo;->loadingPackages:Ljava/util/Set;

    .line 71
    invoke-virtual {p1}, Lcom/android/server/art/model/DexContainerFileUseInfo;->getLoadingPackages()Ljava/util/Set;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_30

    return v0

    :cond_30
    return v2
.end method

.method public getDexContainerFile()Ljava/lang/String;
    .registers 1

    .line 38
    iget-object p0, p0, Lcom/android/server/art/model/AutoValue_DexContainerFileUseInfo;->dexContainerFile:Ljava/lang/String;

    return-object p0
.end method

.method public getLoadingPackages()Ljava/util/Set;
    .registers 1

    .line 50
    iget-object p0, p0, Lcom/android/server/art/model/AutoValue_DexContainerFileUseInfo;->loadingPackages:Ljava/util/Set;

    return-object p0
.end method

.method public getUserHandle()Landroid/os/UserHandle;
    .registers 1

    .line 44
    iget-object p0, p0, Lcom/android/server/art/model/AutoValue_DexContainerFileUseInfo;->userHandle:Landroid/os/UserHandle;

    return-object p0
.end method

.method public hashCode()I
    .registers 4

    .line 80
    iget-object v0, p0, Lcom/android/server/art/model/AutoValue_DexContainerFileUseInfo;->dexContainerFile:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    const v1, 0xf4243

    xor-int/2addr v0, v1

    mul-int/2addr v0, v1

    .line 82
    iget-object v2, p0, Lcom/android/server/art/model/AutoValue_DexContainerFileUseInfo;->userHandle:Landroid/os/UserHandle;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    xor-int/2addr v0, v2

    mul-int/2addr v0, v1

    .line 84
    iget-object p0, p0, Lcom/android/server/art/model/AutoValue_DexContainerFileUseInfo;->loadingPackages:Ljava/util/Set;

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    xor-int/2addr p0, v0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 55
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "DexContainerFileUseInfo{dexContainerFile="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/art/model/AutoValue_DexContainerFileUseInfo;->dexContainerFile:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", userHandle="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/art/model/AutoValue_DexContainerFileUseInfo;->userHandle:Landroid/os/UserHandle;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", loadingPackages="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/art/model/AutoValue_DexContainerFileUseInfo;->loadingPackages:Ljava/util/Set;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
