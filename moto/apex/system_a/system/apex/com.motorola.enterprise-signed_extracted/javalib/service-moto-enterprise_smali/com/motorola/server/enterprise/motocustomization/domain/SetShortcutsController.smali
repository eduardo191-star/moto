.class public Lcom/motorola/server/enterprise/motocustomization/domain/SetShortcutsController;
.super Ljava/lang/Object;
.source "SetShortcutsController.java"


# instance fields
.field private final mSetAppShortcutUsecase:Lcom/motorola/server/enterprise/motocustomization/domain/usecases/SetAppShortcutUseCase;

.field private final mSetBookmarkShortcutUsecase:Lcom/motorola/server/enterprise/motocustomization/domain/usecases/SetBookmarkShortcutUseCase;

.field private final mSetFolderShortcutUsecase:Lcom/motorola/server/enterprise/motocustomization/domain/usecases/SetFolderShortcutUseCase;

.field private final mSetWidgetShortcutUsecase:Lcom/motorola/server/enterprise/motocustomization/domain/usecases/SetWidgetShortcutUseCase;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/motorola/server/enterprise/a11n/Authorizer;Landroid/content/pm/PackageManager;)V
    .registers 6

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    new-instance v0, Lcom/motorola/server/enterprise/motocustomization/domain/usecases/SetAppShortcutUseCase;

    new-instance v1, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetAppShortcutImpl;

    invoke-direct {v1, p1, p2}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetAppShortcutImpl;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/a11n/Authorizer;)V

    invoke-direct {v0, v1}, Lcom/motorola/server/enterprise/motocustomization/domain/usecases/SetAppShortcutUseCase;-><init>(Lcom/motorola/server/enterprise/customization/shortcuts/common/domain/interfaces/SetAppShortcut;)V

    iput-object v0, p0, Lcom/motorola/server/enterprise/motocustomization/domain/SetShortcutsController;->mSetAppShortcutUsecase:Lcom/motorola/server/enterprise/motocustomization/domain/usecases/SetAppShortcutUseCase;

    .line 39
    new-instance v0, Lcom/motorola/server/enterprise/motocustomization/domain/usecases/SetBookmarkShortcutUseCase;

    new-instance v1, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetBookmarkShortcutImpl;

    invoke-direct {v1, p1, p2}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetBookmarkShortcutImpl;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/a11n/Authorizer;)V

    invoke-direct {v0, v1}, Lcom/motorola/server/enterprise/motocustomization/domain/usecases/SetBookmarkShortcutUseCase;-><init>(Lcom/motorola/server/enterprise/customization/shortcuts/common/domain/interfaces/SetBookmarkShortcut;)V

    iput-object v0, p0, Lcom/motorola/server/enterprise/motocustomization/domain/SetShortcutsController;->mSetBookmarkShortcutUsecase:Lcom/motorola/server/enterprise/motocustomization/domain/usecases/SetBookmarkShortcutUseCase;

    .line 41
    new-instance v0, Lcom/motorola/server/enterprise/motocustomization/domain/usecases/SetFolderShortcutUseCase;

    new-instance v1, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetFolderShortcutImpl;

    invoke-direct {v1, p1, p2, p3}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetFolderShortcutImpl;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/a11n/Authorizer;Landroid/content/pm/PackageManager;)V

    invoke-direct {v0, v1}, Lcom/motorola/server/enterprise/motocustomization/domain/usecases/SetFolderShortcutUseCase;-><init>(Lcom/motorola/server/enterprise/customization/shortcuts/common/domain/interfaces/SetFolderShortcut;)V

    iput-object v0, p0, Lcom/motorola/server/enterprise/motocustomization/domain/SetShortcutsController;->mSetFolderShortcutUsecase:Lcom/motorola/server/enterprise/motocustomization/domain/usecases/SetFolderShortcutUseCase;

    .line 43
    new-instance p3, Lcom/motorola/server/enterprise/motocustomization/domain/usecases/SetWidgetShortcutUseCase;

    new-instance v0, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetWidgetShortcutImpl;

    invoke-direct {v0, p1, p2}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetWidgetShortcutImpl;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/a11n/Authorizer;)V

    invoke-direct {p3, v0}, Lcom/motorola/server/enterprise/motocustomization/domain/usecases/SetWidgetShortcutUseCase;-><init>(Lcom/motorola/server/enterprise/customization/shortcuts/common/domain/interfaces/SetWidgetShortcut;)V

    iput-object p3, p0, Lcom/motorola/server/enterprise/motocustomization/domain/SetShortcutsController;->mSetWidgetShortcutUsecase:Lcom/motorola/server/enterprise/motocustomization/domain/usecases/SetWidgetShortcutUseCase;

    return-void
.end method


# virtual methods
.method public setShortcuts([Landroid/os/Bundle;I)V
    .registers 4

    const/4 v0, 0x1

    if-eq p2, v0, :cond_2a

    const/4 v0, 0x2

    if-eq p2, v0, :cond_24

    const/4 v0, 0x3

    if-eq p2, v0, :cond_1e

    const/4 v0, 0x4

    if-eq p2, v0, :cond_18

    .line 62
    sget-boolean p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->DEBUG_LOG:Z

    if-eqz p0, :cond_2f

    .line 63
    sget-object p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    const-string p1, "setShortcuts: Invalid method value"

    invoke-static {p0, p1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2f

    .line 59
    :cond_18
    iget-object p0, p0, Lcom/motorola/server/enterprise/motocustomization/domain/SetShortcutsController;->mSetWidgetShortcutUsecase:Lcom/motorola/server/enterprise/motocustomization/domain/usecases/SetWidgetShortcutUseCase;

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/motocustomization/domain/usecases/SetWidgetShortcutUseCase;->setWidgetShortcuts([Landroid/os/Bundle;)V

    goto :goto_2f

    .line 56
    :cond_1e
    iget-object p0, p0, Lcom/motorola/server/enterprise/motocustomization/domain/SetShortcutsController;->mSetFolderShortcutUsecase:Lcom/motorola/server/enterprise/motocustomization/domain/usecases/SetFolderShortcutUseCase;

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/motocustomization/domain/usecases/SetFolderShortcutUseCase;->setFolderShortcuts([Landroid/os/Bundle;)V

    goto :goto_2f

    .line 53
    :cond_24
    iget-object p0, p0, Lcom/motorola/server/enterprise/motocustomization/domain/SetShortcutsController;->mSetBookmarkShortcutUsecase:Lcom/motorola/server/enterprise/motocustomization/domain/usecases/SetBookmarkShortcutUseCase;

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/motocustomization/domain/usecases/SetBookmarkShortcutUseCase;->setBookmarkShortcuts([Landroid/os/Bundle;)V

    goto :goto_2f

    .line 50
    :cond_2a
    iget-object p0, p0, Lcom/motorola/server/enterprise/motocustomization/domain/SetShortcutsController;->mSetAppShortcutUsecase:Lcom/motorola/server/enterprise/motocustomization/domain/usecases/SetAppShortcutUseCase;

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/motocustomization/domain/usecases/SetAppShortcutUseCase;->setAppShortcuts([Landroid/os/Bundle;)V

    :cond_2f
    :goto_2f
    return-void
.end method
