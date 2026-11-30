.class final Lcom/android/server/art/AutoValue_ArtFileManager_Options;
.super Lcom/android/server/art/ArtFileManager$Options;
.source "AutoValue_ArtFileManager_Options.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/art/AutoValue_ArtFileManager_Options$Builder;
    }
.end annotation


# instance fields
.field private final excludeForObsoleteDexesAndLoaders:Z

.field private final excludeObsoleteClcs:Z

.field private final forPrimaryDex:Z

.field private final forSecondaryDex:Z


# direct methods
.method private constructor <init>(ZZZZ)V
    .registers 5

    .line 20
    invoke-direct {p0}, Lcom/android/server/art/ArtFileManager$Options;-><init>()V

    .line 21
    iput-boolean p1, p0, Lcom/android/server/art/AutoValue_ArtFileManager_Options;->forPrimaryDex:Z

    .line 22
    iput-boolean p2, p0, Lcom/android/server/art/AutoValue_ArtFileManager_Options;->forSecondaryDex:Z

    .line 23
    iput-boolean p3, p0, Lcom/android/server/art/AutoValue_ArtFileManager_Options;->excludeObsoleteClcs:Z

    .line 24
    iput-boolean p4, p0, Lcom/android/server/art/AutoValue_ArtFileManager_Options;->excludeForObsoleteDexesAndLoaders:Z

    return-void
.end method

.method synthetic constructor <init>(ZZZZLcom/android/server/art/AutoValue_ArtFileManager_Options-IA;)V
    .registers 6

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/art/AutoValue_ArtFileManager_Options;-><init>(ZZZZ)V

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p1, p0, :cond_4

    return v0

    .line 62
    :cond_4
    instance-of v1, p1, Lcom/android/server/art/ArtFileManager$Options;

    const/4 v2, 0x0

    if-eqz v1, :cond_2c

    .line 63
    check-cast p1, Lcom/android/server/art/ArtFileManager$Options;

    .line 64
    iget-boolean v1, p0, Lcom/android/server/art/AutoValue_ArtFileManager_Options;->forPrimaryDex:Z

    invoke-virtual {p1}, Lcom/android/server/art/ArtFileManager$Options;->forPrimaryDex()Z

    move-result v3

    if-ne v1, v3, :cond_2c

    iget-boolean v1, p0, Lcom/android/server/art/AutoValue_ArtFileManager_Options;->forSecondaryDex:Z

    .line 65
    invoke-virtual {p1}, Lcom/android/server/art/ArtFileManager$Options;->forSecondaryDex()Z

    move-result v3

    if-ne v1, v3, :cond_2c

    iget-boolean v1, p0, Lcom/android/server/art/AutoValue_ArtFileManager_Options;->excludeObsoleteClcs:Z

    .line 66
    invoke-virtual {p1}, Lcom/android/server/art/ArtFileManager$Options;->excludeObsoleteClcs()Z

    move-result v3

    if-ne v1, v3, :cond_2c

    iget-boolean p0, p0, Lcom/android/server/art/AutoValue_ArtFileManager_Options;->excludeForObsoleteDexesAndLoaders:Z

    .line 67
    invoke-virtual {p1}, Lcom/android/server/art/ArtFileManager$Options;->excludeForObsoleteDexesAndLoaders()Z

    move-result p1

    if-ne p0, p1, :cond_2c

    return v0

    :cond_2c
    return v2
.end method

.method public excludeForObsoleteDexesAndLoaders()Z
    .registers 1

    .line 44
    iget-boolean p0, p0, Lcom/android/server/art/AutoValue_ArtFileManager_Options;->excludeForObsoleteDexesAndLoaders:Z

    return p0
.end method

.method public excludeObsoleteClcs()Z
    .registers 1

    .line 39
    iget-boolean p0, p0, Lcom/android/server/art/AutoValue_ArtFileManager_Options;->excludeObsoleteClcs:Z

    return p0
.end method

.method public forPrimaryDex()Z
    .registers 1

    .line 29
    iget-boolean p0, p0, Lcom/android/server/art/AutoValue_ArtFileManager_Options;->forPrimaryDex:Z

    return p0
.end method

.method public forSecondaryDex()Z
    .registers 1

    .line 34
    iget-boolean p0, p0, Lcom/android/server/art/AutoValue_ArtFileManager_Options;->forSecondaryDex:Z

    return p0
.end method

.method public hashCode()I
    .registers 6

    .line 76
    iget-boolean v0, p0, Lcom/android/server/art/AutoValue_ArtFileManager_Options;->forPrimaryDex:Z

    const/16 v1, 0x4d5

    const/16 v2, 0x4cf

    if-eqz v0, :cond_a

    move v0, v2

    goto :goto_b

    :cond_a
    move v0, v1

    :goto_b
    const v3, 0xf4243

    xor-int/2addr v0, v3

    mul-int/2addr v0, v3

    .line 78
    iget-boolean v4, p0, Lcom/android/server/art/AutoValue_ArtFileManager_Options;->forSecondaryDex:Z

    if-eqz v4, :cond_16

    move v4, v2

    goto :goto_17

    :cond_16
    move v4, v1

    :goto_17
    xor-int/2addr v0, v4

    mul-int/2addr v0, v3

    .line 80
    iget-boolean v4, p0, Lcom/android/server/art/AutoValue_ArtFileManager_Options;->excludeObsoleteClcs:Z

    if-eqz v4, :cond_1f

    move v4, v2

    goto :goto_20

    :cond_1f
    move v4, v1

    :goto_20
    xor-int/2addr v0, v4

    mul-int/2addr v0, v3

    .line 82
    iget-boolean p0, p0, Lcom/android/server/art/AutoValue_ArtFileManager_Options;->excludeForObsoleteDexesAndLoaders:Z

    if-eqz p0, :cond_27

    move v1, v2

    :cond_27
    xor-int p0, v0, v1

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 49
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Options{forPrimaryDex="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/server/art/AutoValue_ArtFileManager_Options;->forPrimaryDex:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", forSecondaryDex="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/server/art/AutoValue_ArtFileManager_Options;->forSecondaryDex:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", excludeObsoleteClcs="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/server/art/AutoValue_ArtFileManager_Options;->excludeObsoleteClcs:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", excludeForObsoleteDexesAndLoaders="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean p0, p0, Lcom/android/server/art/AutoValue_ArtFileManager_Options;->excludeForObsoleteDexesAndLoaders:Z

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
