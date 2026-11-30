.class final Lcom/android/server/art/AutoValue_Dexopter_GetDexoptNeededOptions;
.super Lcom/android/server/art/Dexopter$GetDexoptNeededOptions;
.source "AutoValue_Dexopter_GetDexoptNeededOptions.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/art/AutoValue_Dexopter_GetDexoptNeededOptions$Builder;
    }
.end annotation


# instance fields
.field private final flags:I

.field private final needsToBePublic:Z

.field private final profileMerged:Z


# direct methods
.method private constructor <init>(IZZ)V
    .registers 4

    .line 18
    invoke-direct {p0}, Lcom/android/server/art/Dexopter$GetDexoptNeededOptions;-><init>()V

    .line 19
    iput p1, p0, Lcom/android/server/art/AutoValue_Dexopter_GetDexoptNeededOptions;->flags:I

    .line 20
    iput-boolean p2, p0, Lcom/android/server/art/AutoValue_Dexopter_GetDexoptNeededOptions;->profileMerged:Z

    .line 21
    iput-boolean p3, p0, Lcom/android/server/art/AutoValue_Dexopter_GetDexoptNeededOptions;->needsToBePublic:Z

    return-void
.end method

.method synthetic constructor <init>(IZZLcom/android/server/art/AutoValue_Dexopter_GetDexoptNeededOptions-IA;)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/art/AutoValue_Dexopter_GetDexoptNeededOptions;-><init>(IZZ)V

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p1, p0, :cond_4

    return v0

    .line 54
    :cond_4
    instance-of v1, p1, Lcom/android/server/art/Dexopter$GetDexoptNeededOptions;

    const/4 v2, 0x0

    if-eqz v1, :cond_24

    .line 55
    check-cast p1, Lcom/android/server/art/Dexopter$GetDexoptNeededOptions;

    .line 56
    iget v1, p0, Lcom/android/server/art/AutoValue_Dexopter_GetDexoptNeededOptions;->flags:I

    invoke-virtual {p1}, Lcom/android/server/art/Dexopter$GetDexoptNeededOptions;->flags()I

    move-result v3

    if-ne v1, v3, :cond_24

    iget-boolean v1, p0, Lcom/android/server/art/AutoValue_Dexopter_GetDexoptNeededOptions;->profileMerged:Z

    .line 57
    invoke-virtual {p1}, Lcom/android/server/art/Dexopter$GetDexoptNeededOptions;->profileMerged()Z

    move-result v3

    if-ne v1, v3, :cond_24

    iget-boolean p0, p0, Lcom/android/server/art/AutoValue_Dexopter_GetDexoptNeededOptions;->needsToBePublic:Z

    .line 58
    invoke-virtual {p1}, Lcom/android/server/art/Dexopter$GetDexoptNeededOptions;->needsToBePublic()Z

    move-result p1

    if-ne p0, p1, :cond_24

    return v0

    :cond_24
    return v2
.end method

.method flags()I
    .registers 1

    .line 27
    iget p0, p0, Lcom/android/server/art/AutoValue_Dexopter_GetDexoptNeededOptions;->flags:I

    return p0
.end method

.method public hashCode()I
    .registers 6

    .line 67
    iget v0, p0, Lcom/android/server/art/AutoValue_Dexopter_GetDexoptNeededOptions;->flags:I

    const v1, 0xf4243

    xor-int/2addr v0, v1

    mul-int/2addr v0, v1

    .line 69
    iget-boolean v2, p0, Lcom/android/server/art/AutoValue_Dexopter_GetDexoptNeededOptions;->profileMerged:Z

    const/16 v3, 0x4d5

    const/16 v4, 0x4cf

    if-eqz v2, :cond_11

    move v2, v4

    goto :goto_12

    :cond_11
    move v2, v3

    :goto_12
    xor-int/2addr v0, v2

    mul-int/2addr v0, v1

    .line 71
    iget-boolean p0, p0, Lcom/android/server/art/AutoValue_Dexopter_GetDexoptNeededOptions;->needsToBePublic:Z

    if-eqz p0, :cond_19

    move v3, v4

    :cond_19
    xor-int p0, v0, v3

    return p0
.end method

.method needsToBePublic()Z
    .registers 1

    .line 37
    iget-boolean p0, p0, Lcom/android/server/art/AutoValue_Dexopter_GetDexoptNeededOptions;->needsToBePublic:Z

    return p0
.end method

.method profileMerged()Z
    .registers 1

    .line 32
    iget-boolean p0, p0, Lcom/android/server/art/AutoValue_Dexopter_GetDexoptNeededOptions;->profileMerged:Z

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 42
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "GetDexoptNeededOptions{flags="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/art/AutoValue_Dexopter_GetDexoptNeededOptions;->flags:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", profileMerged="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/server/art/AutoValue_Dexopter_GetDexoptNeededOptions;->profileMerged:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", needsToBePublic="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean p0, p0, Lcom/android/server/art/AutoValue_Dexopter_GetDexoptNeededOptions;->needsToBePublic:Z

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
