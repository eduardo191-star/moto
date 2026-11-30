.class public Lcom/motorola/server/enterprise/motocustomization/domain/usecases/AddFoldersToAppTrayUseCase;
.super Ljava/lang/Object;
.source "AddFoldersToAppTrayUseCase.java"


# instance fields
.field private final mAddFoldersToAppTray:Lcom/motorola/server/enterprise/customization/shortcuts/common/domain/interfaces/AddFoldersToAppTray;


# direct methods
.method public constructor <init>(Lcom/motorola/server/enterprise/customization/shortcuts/common/domain/interfaces/AddFoldersToAppTray;)V
    .registers 2

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    iput-object p1, p0, Lcom/motorola/server/enterprise/motocustomization/domain/usecases/AddFoldersToAppTrayUseCase;->mAddFoldersToAppTray:Lcom/motorola/server/enterprise/customization/shortcuts/common/domain/interfaces/AddFoldersToAppTray;

    return-void
.end method


# virtual methods
.method public addFoldersToAppTray([Landroid/os/Bundle;)V
    .registers 2

    .line 22
    iget-object p0, p0, Lcom/motorola/server/enterprise/motocustomization/domain/usecases/AddFoldersToAppTrayUseCase;->mAddFoldersToAppTray:Lcom/motorola/server/enterprise/customization/shortcuts/common/domain/interfaces/AddFoldersToAppTray;

    invoke-interface {p0, p1}, Lcom/motorola/server/enterprise/customization/shortcuts/common/domain/interfaces/AddFoldersToAppTray;->execute([Landroid/os/Bundle;)V

    return-void
.end method
