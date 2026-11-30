.class final Lcom/android/server/art/AutoValue_Dexopter_DexoptTarget;
.super Lcom/android/server/art/Dexopter$DexoptTarget;
.source "AutoValue_Dexopter_DexoptTarget.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/art/AutoValue_Dexopter_DexoptTarget$Builder;
    }
.end annotation


# instance fields
.field private final compilerFilter:Ljava/lang/String;

.field private final dexInfo:Lcom/android/server/art/model/DetailedDexInfo;

.field private final dmPath:Lcom/android/server/art/DexMetadataPath;

.field private final isInDalvikCache:Z

.field private final isa:Ljava/lang/String;


# direct methods
.method private constructor <init>(Lcom/android/server/art/model/DetailedDexInfo;Ljava/lang/String;ZLjava/lang/String;Lcom/android/server/art/DexMetadataPath;)V
    .registers 6

    .line 27
    invoke-direct {p0}, Lcom/android/server/art/Dexopter$DexoptTarget;-><init>()V

    .line 28
    iput-object p1, p0, Lcom/android/server/art/AutoValue_Dexopter_DexoptTarget;->dexInfo:Lcom/android/server/art/model/DetailedDexInfo;

    .line 29
    iput-object p2, p0, Lcom/android/server/art/AutoValue_Dexopter_DexoptTarget;->isa:Ljava/lang/String;

    .line 30
    iput-boolean p3, p0, Lcom/android/server/art/AutoValue_Dexopter_DexoptTarget;->isInDalvikCache:Z

    .line 31
    iput-object p4, p0, Lcom/android/server/art/AutoValue_Dexopter_DexoptTarget;->compilerFilter:Ljava/lang/String;

    .line 32
    iput-object p5, p0, Lcom/android/server/art/AutoValue_Dexopter_DexoptTarget;->dmPath:Lcom/android/server/art/DexMetadataPath;

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/art/model/DetailedDexInfo;Ljava/lang/String;ZLjava/lang/String;Lcom/android/server/art/DexMetadataPath;Lcom/android/server/art/AutoValue_Dexopter_DexoptTarget-IA;)V
    .registers 7

    .line 0
    invoke-direct/range {p0 .. p5}, Lcom/android/server/art/AutoValue_Dexopter_DexoptTarget;-><init>(Lcom/android/server/art/model/DetailedDexInfo;Ljava/lang/String;ZLjava/lang/String;Lcom/android/server/art/DexMetadataPath;)V

    return-void
.end method


# virtual methods
.method compilerFilter()Ljava/lang/String;
    .registers 1

    .line 55
    iget-object p0, p0, Lcom/android/server/art/AutoValue_Dexopter_DexoptTarget;->compilerFilter:Ljava/lang/String;

    return-object p0
.end method

.method dexInfo()Lcom/android/server/art/model/DetailedDexInfo;
    .registers 1

    .line 38
    iget-object p0, p0, Lcom/android/server/art/AutoValue_Dexopter_DexoptTarget;->dexInfo:Lcom/android/server/art/model/DetailedDexInfo;

    return-object p0
.end method

.method dmPath()Lcom/android/server/art/DexMetadataPath;
    .registers 1

    .line 61
    iget-object p0, p0, Lcom/android/server/art/AutoValue_Dexopter_DexoptTarget;->dmPath:Lcom/android/server/art/DexMetadataPath;

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p1, p0, :cond_4

    return v0

    .line 80
    :cond_4
    instance-of v1, p1, Lcom/android/server/art/Dexopter$DexoptTarget;

    const/4 v2, 0x0

    if-eqz v1, :cond_4d

    .line 81
    check-cast p1, Lcom/android/server/art/Dexopter$DexoptTarget;

    .line 82
    iget-object v1, p0, Lcom/android/server/art/AutoValue_Dexopter_DexoptTarget;->dexInfo:Lcom/android/server/art/model/DetailedDexInfo;

    invoke-virtual {p1}, Lcom/android/server/art/Dexopter$DexoptTarget;->dexInfo()Lcom/android/server/art/model/DetailedDexInfo;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4d

    iget-object v1, p0, Lcom/android/server/art/AutoValue_Dexopter_DexoptTarget;->isa:Ljava/lang/String;

    .line 83
    invoke-virtual {p1}, Lcom/android/server/art/Dexopter$DexoptTarget;->isa()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4d

    iget-boolean v1, p0, Lcom/android/server/art/AutoValue_Dexopter_DexoptTarget;->isInDalvikCache:Z

    .line 84
    invoke-virtual {p1}, Lcom/android/server/art/Dexopter$DexoptTarget;->isInDalvikCache()Z

    move-result v3

    if-ne v1, v3, :cond_4d

    iget-object v1, p0, Lcom/android/server/art/AutoValue_Dexopter_DexoptTarget;->compilerFilter:Ljava/lang/String;

    .line 85
    invoke-virtual {p1}, Lcom/android/server/art/Dexopter$DexoptTarget;->compilerFilter()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4d

    iget-object p0, p0, Lcom/android/server/art/AutoValue_Dexopter_DexoptTarget;->dmPath:Lcom/android/server/art/DexMetadataPath;

    if-nez p0, :cond_42

    .line 86
    invoke-virtual {p1}, Lcom/android/server/art/Dexopter$DexoptTarget;->dmPath()Lcom/android/server/art/DexMetadataPath;

    move-result-object p0

    if-nez p0, :cond_4d

    goto :goto_4c

    :cond_42
    invoke-virtual {p1}, Lcom/android/server/art/Dexopter$DexoptTarget;->dmPath()Lcom/android/server/art/DexMetadataPath;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_4d

    :goto_4c
    return v0

    :cond_4d
    return v2
.end method

.method public hashCode()I
    .registers 4

    .line 95
    iget-object v0, p0, Lcom/android/server/art/AutoValue_Dexopter_DexoptTarget;->dexInfo:Lcom/android/server/art/model/DetailedDexInfo;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    const v1, 0xf4243

    xor-int/2addr v0, v1

    mul-int/2addr v0, v1

    .line 97
    iget-object v2, p0, Lcom/android/server/art/AutoValue_Dexopter_DexoptTarget;->isa:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    xor-int/2addr v0, v2

    mul-int/2addr v0, v1

    .line 99
    iget-boolean v2, p0, Lcom/android/server/art/AutoValue_Dexopter_DexoptTarget;->isInDalvikCache:Z

    if-eqz v2, :cond_1a

    const/16 v2, 0x4cf

    goto :goto_1c

    :cond_1a
    const/16 v2, 0x4d5

    :goto_1c
    xor-int/2addr v0, v2

    mul-int/2addr v0, v1

    .line 101
    iget-object v2, p0, Lcom/android/server/art/AutoValue_Dexopter_DexoptTarget;->compilerFilter:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    xor-int/2addr v0, v2

    mul-int/2addr v0, v1

    .line 103
    iget-object p0, p0, Lcom/android/server/art/AutoValue_Dexopter_DexoptTarget;->dmPath:Lcom/android/server/art/DexMetadataPath;

    if-nez p0, :cond_2c

    const/4 p0, 0x0

    goto :goto_30

    :cond_2c
    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    :goto_30
    xor-int/2addr p0, v0

    return p0
.end method

.method isInDalvikCache()Z
    .registers 1

    .line 49
    iget-boolean p0, p0, Lcom/android/server/art/AutoValue_Dexopter_DexoptTarget;->isInDalvikCache:Z

    return p0
.end method

.method isa()Ljava/lang/String;
    .registers 1

    .line 44
    iget-object p0, p0, Lcom/android/server/art/AutoValue_Dexopter_DexoptTarget;->isa:Ljava/lang/String;

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 66
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "DexoptTarget{dexInfo="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/art/AutoValue_Dexopter_DexoptTarget;->dexInfo:Lcom/android/server/art/model/DetailedDexInfo;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", isa="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/art/AutoValue_Dexopter_DexoptTarget;->isa:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", isInDalvikCache="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/server/art/AutoValue_Dexopter_DexoptTarget;->isInDalvikCache:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", compilerFilter="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/art/AutoValue_Dexopter_DexoptTarget;->compilerFilter:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", dmPath="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/art/AutoValue_Dexopter_DexoptTarget;->dmPath:Lcom/android/server/art/DexMetadataPath;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
