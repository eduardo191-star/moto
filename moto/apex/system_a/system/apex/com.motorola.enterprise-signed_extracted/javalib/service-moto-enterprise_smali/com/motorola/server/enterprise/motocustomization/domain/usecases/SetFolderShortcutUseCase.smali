.class public Lcom/motorola/server/enterprise/motocustomization/domain/usecases/SetFolderShortcutUseCase;
.super Ljava/lang/Object;
.source "SetFolderShortcutUseCase.java"


# instance fields
.field private final mSetFolderShortcut:Lcom/motorola/server/enterprise/customization/shortcuts/common/domain/interfaces/SetFolderShortcut;


# direct methods
.method public constructor <init>(Lcom/motorola/server/enterprise/customization/shortcuts/common/domain/interfaces/SetFolderShortcut;)V
    .registers 2

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    iput-object p1, p0, Lcom/motorola/server/enterprise/motocustomization/domain/usecases/SetFolderShortcutUseCase;->mSetFolderShortcut:Lcom/motorola/server/enterprise/customization/shortcuts/common/domain/interfaces/SetFolderShortcut;

    return-void
.end method


# virtual methods
.method public setFolderShortcuts([Landroid/os/Bundle;)V
    .registers 3

    .line 21
    iget-object p0, p0, Lcom/motorola/server/enterprise/motocustomization/domain/usecases/SetFolderShortcutUseCase;->mSetFolderShortcut:Lcom/motorola/server/enterprise/customization/shortcuts/common/domain/interfaces/SetFolderShortcut;

    const/4 v0, 0x1

    invoke-interface {p0, p1, v0}, Lcom/motorola/server/enterprise/customization/shortcuts/common/domain/interfaces/SetFolderShortcut;->execute([Landroid/os/Bundle;Z)Z

    return-void
.end method
