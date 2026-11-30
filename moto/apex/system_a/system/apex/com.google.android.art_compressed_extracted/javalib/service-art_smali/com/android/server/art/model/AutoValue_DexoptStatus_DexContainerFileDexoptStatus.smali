.class final Lcom/android/server/art/model/AutoValue_DexoptStatus_DexContainerFileDexoptStatus;
.super Lcom/android/server/art/model/DexoptStatus$DexContainerFileDexoptStatus;
.source "AutoValue_DexoptStatus_DexContainerFileDexoptStatus.java"


# instance fields
.field private final abi:Ljava/lang/String;

.field private final compilationReason:Ljava/lang/String;

.field private final compilerFilter:Ljava/lang/String;

.field private final dexContainerFile:Ljava/lang/String;

.field private final locationDebugString:Ljava/lang/String;

.field private final primaryAbi:Z

.field private final primaryDex:Z


# direct methods
.method constructor <init>(Ljava/lang/String;ZZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 8

    .line 30
    invoke-direct {p0}, Lcom/android/server/art/model/DexoptStatus$DexContainerFileDexoptStatus;-><init>()V

    if-eqz p1, :cond_3c

    .line 34
    iput-object p1, p0, Lcom/android/server/art/model/AutoValue_DexoptStatus_DexContainerFileDexoptStatus;->dexContainerFile:Ljava/lang/String;

    .line 35
    iput-boolean p2, p0, Lcom/android/server/art/model/AutoValue_DexoptStatus_DexContainerFileDexoptStatus;->primaryDex:Z

    .line 36
    iput-boolean p3, p0, Lcom/android/server/art/model/AutoValue_DexoptStatus_DexContainerFileDexoptStatus;->primaryAbi:Z

    if-eqz p4, :cond_34

    .line 40
    iput-object p4, p0, Lcom/android/server/art/model/AutoValue_DexoptStatus_DexContainerFileDexoptStatus;->abi:Ljava/lang/String;

    if-eqz p5, :cond_2c

    .line 44
    iput-object p5, p0, Lcom/android/server/art/model/AutoValue_DexoptStatus_DexContainerFileDexoptStatus;->compilerFilter:Ljava/lang/String;

    if-eqz p6, :cond_24

    .line 48
    iput-object p6, p0, Lcom/android/server/art/model/AutoValue_DexoptStatus_DexContainerFileDexoptStatus;->compilationReason:Ljava/lang/String;

    if-eqz p7, :cond_1c

    .line 52
    iput-object p7, p0, Lcom/android/server/art/model/AutoValue_DexoptStatus_DexContainerFileDexoptStatus;->locationDebugString:Ljava/lang/String;

    return-void

    .line 50
    :cond_1c
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "Null locationDebugString"

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 46
    :cond_24
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "Null compilationReason"

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 42
    :cond_2c
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "Null compilerFilter"

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 38
    :cond_34
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "Null abi"

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 32
    :cond_3c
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

    .line 113
    :cond_4
    instance-of v1, p1, Lcom/android/server/art/model/DexoptStatus$DexContainerFileDexoptStatus;

    const/4 v2, 0x0

    if-eqz v1, :cond_58

    .line 114
    check-cast p1, Lcom/android/server/art/model/DexoptStatus$DexContainerFileDexoptStatus;

    .line 115
    iget-object v1, p0, Lcom/android/server/art/model/AutoValue_DexoptStatus_DexContainerFileDexoptStatus;->dexContainerFile:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/android/server/art/model/DexoptStatus$DexContainerFileDexoptStatus;->getDexContainerFile()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_58

    iget-boolean v1, p0, Lcom/android/server/art/model/AutoValue_DexoptStatus_DexContainerFileDexoptStatus;->primaryDex:Z

    .line 116
    invoke-virtual {p1}, Lcom/android/server/art/model/DexoptStatus$DexContainerFileDexoptStatus;->isPrimaryDex()Z

    move-result v3

    if-ne v1, v3, :cond_58

    iget-boolean v1, p0, Lcom/android/server/art/model/AutoValue_DexoptStatus_DexContainerFileDexoptStatus;->primaryAbi:Z

    .line 117
    invoke-virtual {p1}, Lcom/android/server/art/model/DexoptStatus$DexContainerFileDexoptStatus;->isPrimaryAbi()Z

    move-result v3

    if-ne v1, v3, :cond_58

    iget-object v1, p0, Lcom/android/server/art/model/AutoValue_DexoptStatus_DexContainerFileDexoptStatus;->abi:Ljava/lang/String;

    .line 118
    invoke-virtual {p1}, Lcom/android/server/art/model/DexoptStatus$DexContainerFileDexoptStatus;->getAbi()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_58

    iget-object v1, p0, Lcom/android/server/art/model/AutoValue_DexoptStatus_DexContainerFileDexoptStatus;->compilerFilter:Ljava/lang/String;

    .line 119
    invoke-virtual {p1}, Lcom/android/server/art/model/DexoptStatus$DexContainerFileDexoptStatus;->getCompilerFilter()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_58

    iget-object v1, p0, Lcom/android/server/art/model/AutoValue_DexoptStatus_DexContainerFileDexoptStatus;->compilationReason:Ljava/lang/String;

    .line 120
    invoke-virtual {p1}, Lcom/android/server/art/model/DexoptStatus$DexContainerFileDexoptStatus;->getCompilationReason()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_58

    iget-object p0, p0, Lcom/android/server/art/model/AutoValue_DexoptStatus_DexContainerFileDexoptStatus;->locationDebugString:Ljava/lang/String;

    .line 121
    invoke-virtual {p1}, Lcom/android/server/art/model/DexoptStatus$DexContainerFileDexoptStatus;->getLocationDebugString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_58

    return v0

    :cond_58
    return v2
.end method

.method public getAbi()Ljava/lang/String;
    .registers 1

    .line 74
    iget-object p0, p0, Lcom/android/server/art/model/AutoValue_DexoptStatus_DexContainerFileDexoptStatus;->abi:Ljava/lang/String;

    return-object p0
.end method

.method public getCompilationReason()Ljava/lang/String;
    .registers 1

    .line 86
    iget-object p0, p0, Lcom/android/server/art/model/AutoValue_DexoptStatus_DexContainerFileDexoptStatus;->compilationReason:Ljava/lang/String;

    return-object p0
.end method

.method public getCompilerFilter()Ljava/lang/String;
    .registers 1

    .line 80
    iget-object p0, p0, Lcom/android/server/art/model/AutoValue_DexoptStatus_DexContainerFileDexoptStatus;->compilerFilter:Ljava/lang/String;

    return-object p0
.end method

.method public getDexContainerFile()Ljava/lang/String;
    .registers 1

    .line 58
    iget-object p0, p0, Lcom/android/server/art/model/AutoValue_DexoptStatus_DexContainerFileDexoptStatus;->dexContainerFile:Ljava/lang/String;

    return-object p0
.end method

.method public getLocationDebugString()Ljava/lang/String;
    .registers 1

    .line 92
    iget-object p0, p0, Lcom/android/server/art/model/AutoValue_DexoptStatus_DexContainerFileDexoptStatus;->locationDebugString:Ljava/lang/String;

    return-object p0
.end method

.method public hashCode()I
    .registers 6

    .line 130
    iget-object v0, p0, Lcom/android/server/art/model/AutoValue_DexoptStatus_DexContainerFileDexoptStatus;->dexContainerFile:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    const v1, 0xf4243

    xor-int/2addr v0, v1

    mul-int/2addr v0, v1

    .line 132
    iget-boolean v2, p0, Lcom/android/server/art/model/AutoValue_DexoptStatus_DexContainerFileDexoptStatus;->primaryDex:Z

    const/16 v3, 0x4d5

    const/16 v4, 0x4cf

    if-eqz v2, :cond_15

    move v2, v4

    goto :goto_16

    :cond_15
    move v2, v3

    :goto_16
    xor-int/2addr v0, v2

    mul-int/2addr v0, v1

    .line 134
    iget-boolean v2, p0, Lcom/android/server/art/model/AutoValue_DexoptStatus_DexContainerFileDexoptStatus;->primaryAbi:Z

    if-eqz v2, :cond_1d

    move v3, v4

    :cond_1d
    xor-int/2addr v0, v3

    mul-int/2addr v0, v1

    .line 136
    iget-object v2, p0, Lcom/android/server/art/model/AutoValue_DexoptStatus_DexContainerFileDexoptStatus;->abi:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    xor-int/2addr v0, v2

    mul-int/2addr v0, v1

    .line 138
    iget-object v2, p0, Lcom/android/server/art/model/AutoValue_DexoptStatus_DexContainerFileDexoptStatus;->compilerFilter:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    xor-int/2addr v0, v2

    mul-int/2addr v0, v1

    .line 140
    iget-object v2, p0, Lcom/android/server/art/model/AutoValue_DexoptStatus_DexContainerFileDexoptStatus;->compilationReason:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    xor-int/2addr v0, v2

    mul-int/2addr v0, v1

    .line 142
    iget-object p0, p0, Lcom/android/server/art/model/AutoValue_DexoptStatus_DexContainerFileDexoptStatus;->locationDebugString:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    xor-int/2addr p0, v0

    return p0
.end method

.method public isPrimaryAbi()Z
    .registers 1

    .line 68
    iget-boolean p0, p0, Lcom/android/server/art/model/AutoValue_DexoptStatus_DexContainerFileDexoptStatus;->primaryAbi:Z

    return p0
.end method

.method public isPrimaryDex()Z
    .registers 1

    .line 63
    iget-boolean p0, p0, Lcom/android/server/art/model/AutoValue_DexoptStatus_DexContainerFileDexoptStatus;->primaryDex:Z

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 97
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "DexContainerFileDexoptStatus{dexContainerFile="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/art/model/AutoValue_DexoptStatus_DexContainerFileDexoptStatus;->dexContainerFile:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", primaryDex="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/server/art/model/AutoValue_DexoptStatus_DexContainerFileDexoptStatus;->primaryDex:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", primaryAbi="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/server/art/model/AutoValue_DexoptStatus_DexContainerFileDexoptStatus;->primaryAbi:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", abi="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/art/model/AutoValue_DexoptStatus_DexContainerFileDexoptStatus;->abi:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", compilerFilter="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/art/model/AutoValue_DexoptStatus_DexContainerFileDexoptStatus;->compilerFilter:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", compilationReason="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/art/model/AutoValue_DexoptStatus_DexContainerFileDexoptStatus;->compilationReason:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", locationDebugString="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/art/model/AutoValue_DexoptStatus_DexContainerFileDexoptStatus;->locationDebugString:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
