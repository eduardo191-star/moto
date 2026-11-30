.class public Lcom/motorola/server/enterprise/motocustomization/domain/usecases/SetAppShortcutUseCase;
.super Ljava/lang/Object;
.source "SetAppShortcutUseCase.java"


# instance fields
.field private final mSetAppShortcut:Lcom/motorola/server/enterprise/customization/shortcuts/common/domain/interfaces/SetAppShortcut;


# direct methods
.method public constructor <init>(Lcom/motorola/server/enterprise/customization/shortcuts/common/domain/interfaces/SetAppShortcut;)V
    .registers 2

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    iput-object p1, p0, Lcom/motorola/server/enterprise/motocustomization/domain/usecases/SetAppShortcutUseCase;->mSetAppShortcut:Lcom/motorola/server/enterprise/customization/shortcuts/common/domain/interfaces/SetAppShortcut;

    return-void
.end method


# virtual methods
.method public setAppShortcuts([Landroid/os/Bundle;)V
    .registers 3

    .line 22
    iget-object p0, p0, Lcom/motorola/server/enterprise/motocustomization/domain/usecases/SetAppShortcutUseCase;->mSetAppShortcut:Lcom/motorola/server/enterprise/customization/shortcuts/common/domain/interfaces/SetAppShortcut;

    const/4 v0, 0x1

    invoke-interface {p0, p1, v0}, Lcom/motorola/server/enterprise/customization/shortcuts/common/domain/interfaces/SetAppShortcut;->execute([Landroid/os/Bundle;Z)Z

    return-void
.end method
