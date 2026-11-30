.class public Lcom/android/role/RemoteRoleController;
.super Ljava/lang/Object;
.source "RemoteRoleController.java"

# interfaces
.implements Lcom/android/role/RoleController;


# instance fields
.field private final mRoleControllerManager:Landroid/app/role/RoleControllerManager;


# direct methods
.method public constructor <init>(Landroid/os/UserHandle;Landroid/content/Context;)V
    .registers 4

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 39
    invoke-virtual {p2, p1, v0}, Landroid/content/Context;->createContextAsUser(Landroid/os/UserHandle;I)Landroid/content/Context;

    move-result-object p1

    .line 42
    invoke-static {}, Lcom/android/permission/util/ForegroundThread;->getHandler()Landroid/os/Handler;

    move-result-object p2

    .line 41
    invoke-static {p2, p1}, Landroid/app/role/RoleControllerManager;->createWithInitializedRemoteServiceComponentName(Landroid/os/Handler;Landroid/content/Context;)Landroid/app/role/RoleControllerManager;

    move-result-object p1

    iput-object p1, p0, Lcom/android/role/RemoteRoleController;->mRoleControllerManager:Landroid/app/role/RoleControllerManager;

    return-void
.end method


# virtual methods
.method public getLegacyFallbackDisabledRoles(Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V
    .registers 3

    .line 82
    iget-object p0, p0, Lcom/android/role/RemoteRoleController;->mRoleControllerManager:Landroid/app/role/RoleControllerManager;

    invoke-virtual {p0, p1, p2}, Landroid/app/role/RoleControllerManager;->getLegacyFallbackDisabledRoles(Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V

    return-void
.end method

.method public grantDefaultRoles(Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V
    .registers 3

    .line 47
    iget-object p0, p0, Lcom/android/role/RemoteRoleController;->mRoleControllerManager:Landroid/app/role/RoleControllerManager;

    invoke-virtual {p0, p1, p2}, Landroid/app/role/RoleControllerManager;->grantDefaultRoles(Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V

    return-void
.end method

.method public isApplicationVisibleForRole(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 3

    .line 76
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0
.end method

.method public isRoleVisible(Ljava/lang/String;)Z
    .registers 2

    .line 70
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0
.end method

.method public onAddRoleHolder(Ljava/lang/String;Ljava/lang/String;ILandroid/os/RemoteCallback;)V
    .registers 5

    .line 53
    iget-object p0, p0, Lcom/android/role/RemoteRoleController;->mRoleControllerManager:Landroid/app/role/RoleControllerManager;

    invoke-virtual {p0, p1, p2, p3, p4}, Landroid/app/role/RoleControllerManager;->onAddRoleHolder(Ljava/lang/String;Ljava/lang/String;ILandroid/os/RemoteCallback;)V

    return-void
.end method

.method public onClearRoleHolders(Ljava/lang/String;ILandroid/os/RemoteCallback;)V
    .registers 4

    .line 65
    iget-object p0, p0, Lcom/android/role/RemoteRoleController;->mRoleControllerManager:Landroid/app/role/RoleControllerManager;

    invoke-virtual {p0, p1, p2, p3}, Landroid/app/role/RoleControllerManager;->onClearRoleHolders(Ljava/lang/String;ILandroid/os/RemoteCallback;)V

    return-void
.end method

.method public onRemoveRoleHolder(Ljava/lang/String;Ljava/lang/String;ILandroid/os/RemoteCallback;)V
    .registers 5

    .line 59
    iget-object p0, p0, Lcom/android/role/RemoteRoleController;->mRoleControllerManager:Landroid/app/role/RoleControllerManager;

    invoke-virtual {p0, p1, p2, p3, p4}, Landroid/app/role/RoleControllerManager;->onRemoveRoleHolder(Ljava/lang/String;Ljava/lang/String;ILandroid/os/RemoteCallback;)V

    return-void
.end method
