.class public Lcom/motorola/server/enterprise/motocustomization/domain/usecases/PreventUninstallInteractor;
.super Ljava/lang/Object;
.source "PreventUninstallInteractor.java"


# instance fields
.field mCustomizationFactory:Lcom/motorola/server/enterprise/motocustomization/CustomizationFactory;


# direct methods
.method public constructor <init>(Lcom/motorola/server/enterprise/motocustomization/CustomizationFactory;)V
    .registers 2

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    iput-object p1, p0, Lcom/motorola/server/enterprise/motocustomization/domain/usecases/PreventUninstallInteractor;->mCustomizationFactory:Lcom/motorola/server/enterprise/motocustomization/CustomizationFactory;

    return-void
.end method


# virtual methods
.method public saveProtectedPackages([Landroid/os/Bundle;)Z
    .registers 2

    .line 20
    iget-object p0, p0, Lcom/motorola/server/enterprise/motocustomization/domain/usecases/PreventUninstallInteractor;->mCustomizationFactory:Lcom/motorola/server/enterprise/motocustomization/CustomizationFactory;

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/motocustomization/CustomizationFactory;->getPreventUninstallGateway()Lcom/motorola/server/enterprise/motocustomization/domain/interfaces/PreventUninstallGateway;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/motorola/server/enterprise/motocustomization/domain/interfaces/PreventUninstallGateway;->saveProtectedPackages([Landroid/os/Bundle;)Z

    move-result p0

    return p0
.end method
