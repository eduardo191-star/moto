.class public Lcom/motorola/server/enterprise/motocustomization/domain/usecases/DeleteLauncherItemsUseCase;
.super Ljava/lang/Object;
.source "DeleteLauncherItemsUseCase.java"


# instance fields
.field private final mDeleteLauncherItems:Lcom/motorola/server/enterprise/customization/shortcuts/common/domain/interfaces/DeleteLauncherItems;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/motorola/server/enterprise/a11n/Authorizer;)V
    .registers 4

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    new-instance v0, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/DeleteLauncherItemsImpl;

    invoke-direct {v0, p1, p2}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/DeleteLauncherItemsImpl;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/a11n/Authorizer;)V

    iput-object v0, p0, Lcom/motorola/server/enterprise/motocustomization/domain/usecases/DeleteLauncherItemsUseCase;->mDeleteLauncherItems:Lcom/motorola/server/enterprise/customization/shortcuts/common/domain/interfaces/DeleteLauncherItems;

    return-void
.end method


# virtual methods
.method public deleteLauncherItems([Landroid/os/Bundle;)V
    .registers 2

    .line 23
    iget-object p0, p0, Lcom/motorola/server/enterprise/motocustomization/domain/usecases/DeleteLauncherItemsUseCase;->mDeleteLauncherItems:Lcom/motorola/server/enterprise/customization/shortcuts/common/domain/interfaces/DeleteLauncherItems;

    invoke-interface {p0, p1}, Lcom/motorola/server/enterprise/customization/shortcuts/common/domain/interfaces/DeleteLauncherItems;->execute([Landroid/os/Bundle;)Z

    return-void
.end method
