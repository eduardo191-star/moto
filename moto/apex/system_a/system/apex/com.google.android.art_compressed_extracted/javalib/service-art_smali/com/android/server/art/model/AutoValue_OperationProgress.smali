.class final Lcom/android/server/art/model/AutoValue_OperationProgress;
.super Lcom/android/server/art/model/OperationProgress;
.source "AutoValue_OperationProgress.java"


# instance fields
.field private final current:I

.field private final lastPackageDexoptResult:Lcom/android/server/art/model/DexoptResult$PackageDexoptResult;

.field private final total:I


# direct methods
.method constructor <init>(IILcom/android/server/art/model/DexoptResult$PackageDexoptResult;)V
    .registers 4

    .line 19
    invoke-direct {p0}, Lcom/android/server/art/model/OperationProgress;-><init>()V

    .line 20
    iput p1, p0, Lcom/android/server/art/model/AutoValue_OperationProgress;->current:I

    .line 21
    iput p2, p0, Lcom/android/server/art/model/AutoValue_OperationProgress;->total:I

    .line 22
    iput-object p3, p0, Lcom/android/server/art/model/AutoValue_OperationProgress;->lastPackageDexoptResult:Lcom/android/server/art/model/DexoptResult$PackageDexoptResult;

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p1, p0, :cond_4

    return v0

    .line 55
    :cond_4
    instance-of v1, p1, Lcom/android/server/art/model/OperationProgress;

    const/4 v2, 0x0

    if-eqz v1, :cond_31

    .line 56
    check-cast p1, Lcom/android/server/art/model/OperationProgress;

    .line 57
    iget v1, p0, Lcom/android/server/art/model/AutoValue_OperationProgress;->current:I

    invoke-virtual {p1}, Lcom/android/server/art/model/OperationProgress;->getCurrent()I

    move-result v3

    if-ne v1, v3, :cond_31

    iget v1, p0, Lcom/android/server/art/model/AutoValue_OperationProgress;->total:I

    .line 58
    invoke-virtual {p1}, Lcom/android/server/art/model/OperationProgress;->getTotal()I

    move-result v3

    if-ne v1, v3, :cond_31

    iget-object p0, p0, Lcom/android/server/art/model/AutoValue_OperationProgress;->lastPackageDexoptResult:Lcom/android/server/art/model/DexoptResult$PackageDexoptResult;

    if-nez p0, :cond_26

    .line 59
    invoke-virtual {p1}, Lcom/android/server/art/model/OperationProgress;->getLastPackageDexoptResult()Lcom/android/server/art/model/DexoptResult$PackageDexoptResult;

    move-result-object p0

    if-nez p0, :cond_31

    goto :goto_30

    :cond_26
    invoke-virtual {p1}, Lcom/android/server/art/model/OperationProgress;->getLastPackageDexoptResult()Lcom/android/server/art/model/DexoptResult$PackageDexoptResult;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_31

    :goto_30
    return v0

    :cond_31
    return v2
.end method

.method public getCurrent()I
    .registers 1

    .line 27
    iget p0, p0, Lcom/android/server/art/model/AutoValue_OperationProgress;->current:I

    return p0
.end method

.method public getLastPackageDexoptResult()Lcom/android/server/art/model/DexoptResult$PackageDexoptResult;
    .registers 1

    .line 38
    iget-object p0, p0, Lcom/android/server/art/model/AutoValue_OperationProgress;->lastPackageDexoptResult:Lcom/android/server/art/model/DexoptResult$PackageDexoptResult;

    return-object p0
.end method

.method public getTotal()I
    .registers 1

    .line 32
    iget p0, p0, Lcom/android/server/art/model/AutoValue_OperationProgress;->total:I

    return p0
.end method

.method public hashCode()I
    .registers 4

    .line 68
    iget v0, p0, Lcom/android/server/art/model/AutoValue_OperationProgress;->current:I

    const v1, 0xf4243

    xor-int/2addr v0, v1

    mul-int/2addr v0, v1

    .line 70
    iget v2, p0, Lcom/android/server/art/model/AutoValue_OperationProgress;->total:I

    xor-int/2addr v0, v2

    mul-int/2addr v0, v1

    .line 72
    iget-object p0, p0, Lcom/android/server/art/model/AutoValue_OperationProgress;->lastPackageDexoptResult:Lcom/android/server/art/model/DexoptResult$PackageDexoptResult;

    if-nez p0, :cond_11

    const/4 p0, 0x0

    goto :goto_15

    :cond_11
    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    :goto_15
    xor-int/2addr p0, v0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 43
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "OperationProgress{current="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/art/model/AutoValue_OperationProgress;->current:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", total="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/art/model/AutoValue_OperationProgress;->total:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", lastPackageDexoptResult="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/art/model/AutoValue_OperationProgress;->lastPackageDexoptResult:Lcom/android/server/art/model/DexoptResult$PackageDexoptResult;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
