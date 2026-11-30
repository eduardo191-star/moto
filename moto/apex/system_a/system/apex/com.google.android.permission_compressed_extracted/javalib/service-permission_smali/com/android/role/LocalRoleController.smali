.class public Lcom/android/role/LocalRoleController;
.super Ljava/lang/Object;
.source "LocalRoleController.java"

# interfaces
.implements Lcom/android/role/RoleController;


# instance fields
.field private final mService:Lcom/android/role/controller/service/RoleControllerServiceImpl;

.field private final mWorkerHandler:Landroid/os/Handler;

.field private final mWorkerThread:Landroid/os/HandlerThread;


# direct methods
.method public static synthetic $r8$lambda$I6pB_gnvIGSi1AaBTs_ZmG0nXbY(Lcom/android/role/LocalRoleController;Ljava/lang/String;ILandroid/os/RemoteCallback;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/role/LocalRoleController;->lambda$onClearRoleHolders$4(Ljava/lang/String;ILandroid/os/RemoteCallback;)V

    return-void
.end method

.method public static synthetic $r8$lambda$LrNpVshW3pUcOU1InI5v-8F_MBM(Ljava/util/function/Consumer;Z)V
    .registers 2

    .line 57
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    return-void
.end method

.method public static synthetic $r8$lambda$Z1bEufodyavfPPArVpPIvCVCY1I(Lcom/android/role/LocalRoleController;Ljava/lang/String;Ljava/lang/String;ILandroid/os/RemoteCallback;)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/role/LocalRoleController;->lambda$onRemoveRoleHolder$3(Ljava/lang/String;Ljava/lang/String;ILandroid/os/RemoteCallback;)V

    return-void
.end method

.method public static synthetic $r8$lambda$vTaDAZ-nMdy0k2ZleW6K4UKCcFs(Lcom/android/role/LocalRoleController;Ljava/lang/String;Ljava/lang/String;ILandroid/os/RemoteCallback;)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/role/LocalRoleController;->lambda$onAddRoleHolder$2(Ljava/lang/String;Ljava/lang/String;ILandroid/os/RemoteCallback;)V

    return-void
.end method

.method public static synthetic $r8$lambda$ye-flP7Mf14AbTzwSmiTgndT6Cg(Lcom/android/role/LocalRoleController;Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/role/LocalRoleController;->lambda$grantDefaultRoles$1(Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V

    return-void
.end method

.method public constructor <init>(Landroid/os/UserHandle;Landroid/content/Context;)V
    .registers 4

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 47
    new-instance v0, Lcom/android/role/controller/service/RoleControllerServiceImpl;

    invoke-direct {v0, p1, p2}, Lcom/android/role/controller/service/RoleControllerServiceImpl;-><init>(Landroid/os/UserHandle;Landroid/content/Context;)V

    iput-object v0, p0, Lcom/android/role/LocalRoleController;->mService:Lcom/android/role/controller/service/RoleControllerServiceImpl;

    .line 48
    new-instance p1, Landroid/os/HandlerThread;

    const-class p2, Landroid/app/role/RoleControllerService;

    invoke-virtual {p2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object p1, p0, Lcom/android/role/LocalRoleController;->mWorkerThread:Landroid/os/HandlerThread;

    .line 49
    invoke-virtual {p1}, Landroid/os/HandlerThread;->start()V

    .line 50
    new-instance p2, Landroid/os/Handler;

    invoke-virtual {p1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object p1

    invoke-direct {p2, p1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p2, p0, Lcom/android/role/LocalRoleController;->mWorkerHandler:Landroid/os/Handler;

    return-void
.end method

.method private synthetic lambda$grantDefaultRoles$1(Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V
    .registers 4

    .line 56
    iget-object p0, p0, Lcom/android/role/LocalRoleController;->mService:Lcom/android/role/controller/service/RoleControllerServiceImpl;

    invoke-virtual {p0}, Lcom/android/role/controller/service/RoleControllerServiceImpl;->onGrantDefaultRoles()Z

    move-result p0

    .line 57
    new-instance v0, Lcom/android/role/LocalRoleController$$ExternalSyntheticLambda3;

    invoke-direct {v0, p2, p0}, Lcom/android/role/LocalRoleController$$ExternalSyntheticLambda3;-><init>(Ljava/util/function/Consumer;Z)V

    invoke-interface {p1, v0}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private synthetic lambda$onAddRoleHolder$2(Ljava/lang/String;Ljava/lang/String;ILandroid/os/RemoteCallback;)V
    .registers 5

    .line 65
    iget-object p0, p0, Lcom/android/role/LocalRoleController;->mService:Lcom/android/role/controller/service/RoleControllerServiceImpl;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/role/controller/service/RoleControllerServiceImpl;->onAddRoleHolder(Ljava/lang/String;Ljava/lang/String;I)Z

    move-result p0

    if-eqz p0, :cond_b

    .line 66
    sget-object p0, Landroid/os/Bundle;->EMPTY:Landroid/os/Bundle;

    goto :goto_c

    :cond_b
    const/4 p0, 0x0

    :goto_c
    invoke-virtual {p4, p0}, Landroid/os/RemoteCallback;->sendResult(Landroid/os/Bundle;)V

    return-void
.end method

.method private synthetic lambda$onClearRoleHolders$4(Ljava/lang/String;ILandroid/os/RemoteCallback;)V
    .registers 4

    .line 83
    iget-object p0, p0, Lcom/android/role/LocalRoleController;->mService:Lcom/android/role/controller/service/RoleControllerServiceImpl;

    invoke-virtual {p0, p1, p2}, Lcom/android/role/controller/service/RoleControllerServiceImpl;->onClearRoleHolders(Ljava/lang/String;I)Z

    move-result p0

    if-eqz p0, :cond_b

    .line 84
    sget-object p0, Landroid/os/Bundle;->EMPTY:Landroid/os/Bundle;

    goto :goto_c

    :cond_b
    const/4 p0, 0x0

    :goto_c
    invoke-virtual {p3, p0}, Landroid/os/RemoteCallback;->sendResult(Landroid/os/Bundle;)V

    return-void
.end method

.method private synthetic lambda$onRemoveRoleHolder$3(Ljava/lang/String;Ljava/lang/String;ILandroid/os/RemoteCallback;)V
    .registers 5

    .line 74
    iget-object p0, p0, Lcom/android/role/LocalRoleController;->mService:Lcom/android/role/controller/service/RoleControllerServiceImpl;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/role/controller/service/RoleControllerServiceImpl;->onRemoveRoleHolder(Ljava/lang/String;Ljava/lang/String;I)Z

    move-result p0

    if-eqz p0, :cond_b

    .line 75
    sget-object p0, Landroid/os/Bundle;->EMPTY:Landroid/os/Bundle;

    goto :goto_c

    :cond_b
    const/4 p0, 0x0

    :goto_c
    invoke-virtual {p4, p0}, Landroid/os/RemoteCallback;->sendResult(Landroid/os/Bundle;)V

    return-void
.end method


# virtual methods
.method public getLegacyFallbackDisabledRoles(Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V
    .registers 3

    .line 102
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0
.end method

.method public grantDefaultRoles(Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V
    .registers 5

    .line 55
    iget-object v0, p0, Lcom/android/role/LocalRoleController;->mWorkerHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/role/LocalRoleController$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1, p2}, Lcom/android/role/LocalRoleController$$ExternalSyntheticLambda1;-><init>(Lcom/android/role/LocalRoleController;Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public isApplicationVisibleForRole(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 3

    .line 96
    iget-object p0, p0, Lcom/android/role/LocalRoleController;->mService:Lcom/android/role/controller/service/RoleControllerServiceImpl;

    invoke-virtual {p0, p1, p2}, Lcom/android/role/controller/service/RoleControllerServiceImpl;->onIsApplicationVisibleForRole(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public isRoleVisible(Ljava/lang/String;)Z
    .registers 2

    .line 90
    iget-object p0, p0, Lcom/android/role/LocalRoleController;->mService:Lcom/android/role/controller/service/RoleControllerServiceImpl;

    invoke-virtual {p0, p1}, Lcom/android/role/controller/service/RoleControllerServiceImpl;->onIsRoleVisible(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public onAddRoleHolder(Ljava/lang/String;Ljava/lang/String;ILandroid/os/RemoteCallback;)V
    .registers 12

    .line 64
    iget-object v0, p0, Lcom/android/role/LocalRoleController;->mWorkerHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/role/LocalRoleController$$ExternalSyntheticLambda4;

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move v5, p3

    move-object v6, p4

    invoke-direct/range {v1 .. v6}, Lcom/android/role/LocalRoleController$$ExternalSyntheticLambda4;-><init>(Lcom/android/role/LocalRoleController;Ljava/lang/String;Ljava/lang/String;ILandroid/os/RemoteCallback;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onClearRoleHolders(Ljava/lang/String;ILandroid/os/RemoteCallback;)V
    .registers 6

    .line 82
    iget-object v0, p0, Lcom/android/role/LocalRoleController;->mWorkerHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/role/LocalRoleController$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1, p2, p3}, Lcom/android/role/LocalRoleController$$ExternalSyntheticLambda0;-><init>(Lcom/android/role/LocalRoleController;Ljava/lang/String;ILandroid/os/RemoteCallback;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onRemoveRoleHolder(Ljava/lang/String;Ljava/lang/String;ILandroid/os/RemoteCallback;)V
    .registers 12

    .line 73
    iget-object v0, p0, Lcom/android/role/LocalRoleController;->mWorkerHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/role/LocalRoleController$$ExternalSyntheticLambda2;

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move v5, p3

    move-object v6, p4

    invoke-direct/range {v1 .. v6}, Lcom/android/role/LocalRoleController$$ExternalSyntheticLambda2;-><init>(Lcom/android/role/LocalRoleController;Ljava/lang/String;Ljava/lang/String;ILandroid/os/RemoteCallback;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
