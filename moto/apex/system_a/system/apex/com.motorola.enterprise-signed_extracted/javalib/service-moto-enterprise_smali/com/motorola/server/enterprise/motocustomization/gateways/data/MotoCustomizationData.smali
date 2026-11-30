.class public Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationData;
.super Ljava/lang/Object;
.source "MotoCustomizationData.java"


# instance fields
.field private mCustomShutdownLogoState:Z

.field private mProtectedPackages:Ljava/lang/String;

.field private mUserHandle:I


# direct methods
.method public constructor <init>(I)V
    .registers 3

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 10
    iput-boolean v0, p0, Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationData;->mCustomShutdownLogoState:Z

    .line 13
    iput p1, p0, Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationData;->mUserHandle:I

    return-void
.end method


# virtual methods
.method public getCustomShutdownLogoState()Z
    .registers 1

    .line 37
    iget-boolean p0, p0, Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationData;->mCustomShutdownLogoState:Z

    return p0
.end method

.method public getProtectedPackages()Ljava/lang/String;
    .registers 1

    .line 29
    iget-object p0, p0, Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationData;->mProtectedPackages:Ljava/lang/String;

    return-object p0
.end method

.method public setCustomShutdownLogoState(Z)V
    .registers 2

    .line 33
    iput-boolean p1, p0, Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationData;->mCustomShutdownLogoState:Z

    return-void
.end method

.method public setProtectedPackages(Ljava/lang/String;)V
    .registers 2

    .line 25
    iput-object p1, p0, Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationData;->mProtectedPackages:Ljava/lang/String;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 18
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "MotoCustomizationData: \nUserHandle: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationData;->mUserHandle:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " mProtectedPackages: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationData;->mProtectedPackages:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " mCustomShutdownLogoState: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean p0, p0, Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationData;->mCustomShutdownLogoState:Z

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
