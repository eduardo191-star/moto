.class public abstract Lcom/android/server/art/model/OperationProgress;
.super Ljava/lang/Object;
.source "OperationProgress.java"


# annotations
.annotation runtime Landroid/annotation/SystemApi;
    client = .enum Landroid/annotation/SystemApi$Client;->SYSTEM_SERVER:Landroid/annotation/SystemApi$Client;
.end annotation


# direct methods
.method protected constructor <init>()V
    .registers 1

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static create(IILcom/android/server/art/model/DexoptResult$PackageDexoptResult;)Lcom/android/server/art/model/OperationProgress;
    .registers 4

    .line 44
    new-instance v0, Lcom/android/server/art/model/AutoValue_OperationProgress;

    invoke-direct {v0, p0, p1, p2}, Lcom/android/server/art/model/AutoValue_OperationProgress;-><init>(IILcom/android/server/art/model/DexoptResult$PackageDexoptResult;)V

    return-object v0
.end method


# virtual methods
.method public abstract getCurrent()I
.end method

.method public abstract getLastPackageDexoptResult()Lcom/android/server/art/model/DexoptResult$PackageDexoptResult;
.end method

.method public getPercentage()I
    .registers 3

    .line 49
    invoke-virtual {p0}, Lcom/android/server/art/model/OperationProgress;->getTotal()I

    move-result v0

    const/16 v1, 0x64

    if-nez v0, :cond_9

    return v1

    :cond_9
    invoke-virtual {p0}, Lcom/android/server/art/model/OperationProgress;->getCurrent()I

    move-result v0

    mul-int/2addr v0, v1

    invoke-virtual {p0}, Lcom/android/server/art/model/OperationProgress;->getTotal()I

    move-result p0

    div-int/2addr v0, p0

    return v0
.end method

.method public abstract getTotal()I
.end method
