.class final Lcom/android/server/art/model/AutoValue_DexoptResult;
.super Lcom/android/server/art/model/DexoptResult;
.source "AutoValue_DexoptResult.java"


# instance fields
.field private final overallStatus:Ljava/lang/Integer;

.field private final packageDexoptResults:Ljava/util/List;

.field private final reason:Ljava/lang/String;

.field private final requestedCompilerFilter:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/lang/Integer;)V
    .registers 5

    .line 24
    invoke-direct {p0}, Lcom/android/server/art/model/DexoptResult;-><init>()V

    if-eqz p1, :cond_22

    .line 28
    iput-object p1, p0, Lcom/android/server/art/model/AutoValue_DexoptResult;->requestedCompilerFilter:Ljava/lang/String;

    if-eqz p2, :cond_1a

    .line 32
    iput-object p2, p0, Lcom/android/server/art/model/AutoValue_DexoptResult;->reason:Ljava/lang/String;

    if-eqz p3, :cond_12

    .line 36
    iput-object p3, p0, Lcom/android/server/art/model/AutoValue_DexoptResult;->packageDexoptResults:Ljava/util/List;

    .line 37
    iput-object p4, p0, Lcom/android/server/art/model/AutoValue_DexoptResult;->overallStatus:Ljava/lang/Integer;

    return-void

    .line 34
    :cond_12
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "Null packageDexoptResults"

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 30
    :cond_1a
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "Null reason"

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 26
    :cond_22
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "Null requestedCompilerFilter"

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p1, p0, :cond_4

    return v0

    .line 80
    :cond_4
    instance-of v1, p1, Lcom/android/server/art/model/DexoptResult;

    const/4 v2, 0x0

    if-eqz v1, :cond_45

    .line 81
    check-cast p1, Lcom/android/server/art/model/DexoptResult;

    .line 82
    iget-object v1, p0, Lcom/android/server/art/model/AutoValue_DexoptResult;->requestedCompilerFilter:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/android/server/art/model/DexoptResult;->getRequestedCompilerFilter()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_45

    iget-object v1, p0, Lcom/android/server/art/model/AutoValue_DexoptResult;->reason:Ljava/lang/String;

    .line 83
    invoke-virtual {p1}, Lcom/android/server/art/model/DexoptResult;->getReason()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_45

    iget-object v1, p0, Lcom/android/server/art/model/AutoValue_DexoptResult;->packageDexoptResults:Ljava/util/List;

    .line 84
    invoke-virtual {p1}, Lcom/android/server/art/model/DexoptResult;->getPackageDexoptResults()Ljava/util/List;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_45

    iget-object p0, p0, Lcom/android/server/art/model/AutoValue_DexoptResult;->overallStatus:Ljava/lang/Integer;

    if-nez p0, :cond_3a

    .line 85
    invoke-virtual {p1}, Lcom/android/server/art/model/DexoptResult;->getOverallStatus()Ljava/lang/Integer;

    move-result-object p0

    if-nez p0, :cond_45

    goto :goto_44

    :cond_3a
    invoke-virtual {p1}, Lcom/android/server/art/model/DexoptResult;->getOverallStatus()Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_45

    :goto_44
    return v0

    :cond_45
    return v2
.end method

.method public getOverallStatus()Ljava/lang/Integer;
    .registers 1

    .line 62
    iget-object p0, p0, Lcom/android/server/art/model/AutoValue_DexoptResult;->overallStatus:Ljava/lang/Integer;

    return-object p0
.end method

.method public getPackageDexoptResults()Ljava/util/List;
    .registers 1

    .line 55
    iget-object p0, p0, Lcom/android/server/art/model/AutoValue_DexoptResult;->packageDexoptResults:Ljava/util/List;

    return-object p0
.end method

.method public getReason()Ljava/lang/String;
    .registers 1

    .line 49
    iget-object p0, p0, Lcom/android/server/art/model/AutoValue_DexoptResult;->reason:Ljava/lang/String;

    return-object p0
.end method

.method public getRequestedCompilerFilter()Ljava/lang/String;
    .registers 1

    .line 43
    iget-object p0, p0, Lcom/android/server/art/model/AutoValue_DexoptResult;->requestedCompilerFilter:Ljava/lang/String;

    return-object p0
.end method

.method public hashCode()I
    .registers 4

    .line 94
    iget-object v0, p0, Lcom/android/server/art/model/AutoValue_DexoptResult;->requestedCompilerFilter:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    const v1, 0xf4243

    xor-int/2addr v0, v1

    mul-int/2addr v0, v1

    .line 96
    iget-object v2, p0, Lcom/android/server/art/model/AutoValue_DexoptResult;->reason:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    xor-int/2addr v0, v2

    mul-int/2addr v0, v1

    .line 98
    iget-object v2, p0, Lcom/android/server/art/model/AutoValue_DexoptResult;->packageDexoptResults:Ljava/util/List;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    xor-int/2addr v0, v2

    mul-int/2addr v0, v1

    .line 100
    iget-object p0, p0, Lcom/android/server/art/model/AutoValue_DexoptResult;->overallStatus:Ljava/lang/Integer;

    if-nez p0, :cond_21

    const/4 p0, 0x0

    goto :goto_25

    :cond_21
    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    :goto_25
    xor-int/2addr p0, v0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 67
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "DexoptResult{requestedCompilerFilter="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/art/model/AutoValue_DexoptResult;->requestedCompilerFilter:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", reason="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/art/model/AutoValue_DexoptResult;->reason:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", packageDexoptResults="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/art/model/AutoValue_DexoptResult;->packageDexoptResults:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", overallStatus="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/art/model/AutoValue_DexoptResult;->overallStatus:Ljava/lang/Integer;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
