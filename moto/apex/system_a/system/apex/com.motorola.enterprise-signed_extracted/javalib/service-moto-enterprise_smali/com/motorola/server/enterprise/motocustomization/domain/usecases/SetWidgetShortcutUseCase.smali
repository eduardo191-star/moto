.class public Lcom/motorola/server/enterprise/motocustomization/domain/usecases/SetWidgetShortcutUseCase;
.super Ljava/lang/Object;
.source "SetWidgetShortcutUseCase.java"


# instance fields
.field private final mSetWidgetShortcut:Lcom/motorola/server/enterprise/customization/shortcuts/common/domain/interfaces/SetWidgetShortcut;


# direct methods
.method public constructor <init>(Lcom/motorola/server/enterprise/customization/shortcuts/common/domain/interfaces/SetWidgetShortcut;)V
    .registers 2

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    iput-object p1, p0, Lcom/motorola/server/enterprise/motocustomization/domain/usecases/SetWidgetShortcutUseCase;->mSetWidgetShortcut:Lcom/motorola/server/enterprise/customization/shortcuts/common/domain/interfaces/SetWidgetShortcut;

    return-void
.end method


# virtual methods
.method public setWidgetShortcuts([Landroid/os/Bundle;)V
    .registers 3

    .line 20
    iget-object p0, p0, Lcom/motorola/server/enterprise/motocustomization/domain/usecases/SetWidgetShortcutUseCase;->mSetWidgetShortcut:Lcom/motorola/server/enterprise/customization/shortcuts/common/domain/interfaces/SetWidgetShortcut;

    const/4 v0, 0x1

    invoke-interface {p0, p1, v0}, Lcom/motorola/server/enterprise/customization/shortcuts/common/domain/interfaces/SetWidgetShortcut;->execute([Landroid/os/Bundle;Z)Z

    return-void
.end method
