.class Lcom/android/role/RoleService$Stub;
.super Landroid/app/role/IRoleManager$Stub;
.source "RoleService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/role/RoleService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "Stub"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/role/RoleService;


# direct methods
.method public static synthetic $r8$lambda$8HS4EpXNMLM0_teSiSglC5iud1w(Lcom/android/permission/jarjar/com/android/internal/infra/AndroidFuture;Landroid/os/Bundle;)V
    .registers 2

    if-eqz p1, :cond_7

    const/4 p1, 0x0

    .line 1142
    invoke-virtual {p0, p1}, Lcom/android/permission/jarjar/com/android/internal/infra/AndroidFuture;->complete(Ljava/lang/Object;)Z

    return-void

    .line 1144
    :cond_7
    new-instance p1, Ljava/lang/RuntimeException;

    invoke-direct {p1}, Ljava/lang/RuntimeException;-><init>()V

    invoke-virtual {p0, p1}, Lcom/android/permission/jarjar/com/android/internal/infra/AndroidFuture;->completeExceptionally(Ljava/lang/Throwable;)Z

    return-void
.end method

.method public static synthetic $r8$lambda$AZ31wP2HymXzOQVhX2Njg7q70zw(Lcom/android/role/RoleService$Stub;Landroid/os/RemoteCallback;Ljava/lang/String;I)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/role/RoleService$Stub;->lambda$clearRoleHoldersAsUser$0(Landroid/os/RemoteCallback;Ljava/lang/String;I)V

    return-void
.end method

.method private constructor <init>(Lcom/android/role/RoleService;)V
    .registers 2

    .line 612
    iput-object p1, p0, Lcom/android/role/RoleService$Stub;->this$0:Lcom/android/role/RoleService;

    invoke-direct {p0}, Landroid/app/role/IRoleManager$Stub;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/role/RoleService;Lcom/android/role/RoleService-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/role/RoleService$Stub;-><init>(Lcom/android/role/RoleService;)V

    return-void
.end method

.method private checkDumpPermission(Ljava/lang/String;Ljava/io/PrintWriter;)Z
    .registers 4

    .line 1342
    iget-object p0, p0, Lcom/android/role/RoleService$Stub;->this$0:Lcom/android/role/RoleService;

    invoke-virtual {p0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object p0

    const-string v0, "android.permission.DUMP"

    invoke-virtual {p0, v0}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result p0

    if-eqz p0, :cond_3e

    .line 1344
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Permission Denial: can\'t dump "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " from from pid="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1345
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    move-result p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", uid="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " due to missing android.permission.DUMP permission"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 1344
    invoke-virtual {p2, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0

    :cond_3e
    const/4 p0, 0x1

    return p0
.end method

.method private enforceCallingOrSelfAnyPermissions([Ljava/lang/String;Ljava/lang/String;)V
    .registers 7

    .line 1355
    array-length v0, p1

    const/4 v1, 0x0

    :goto_2
    if-ge v1, v0, :cond_16

    aget-object v2, p1, v1

    .line 1356
    iget-object v3, p0, Lcom/android/role/RoleService$Stub;->this$0:Lcom/android/role/RoleService;

    invoke-virtual {v3}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result v2

    if-nez v2, :cond_13

    return-void

    :cond_13
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 1362
    :cond_16
    new-instance p0, Ljava/lang/SecurityException;

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    .line 1363
    invoke-static {p1}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 1362
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ": Neither user "

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " nor current process has at least one of"

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1363
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "."

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private isInstantApp(I)Z
    .registers 6

    .line 1106
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 1108
    :try_start_4
    invoke-static {p1}, Landroid/os/UserHandle;->getUserHandleForUid(I)Landroid/os/UserHandle;

    move-result-object v2

    .line 1109
    iget-object p0, p0, Lcom/android/role/RoleService$Stub;->this$0:Lcom/android/role/RoleService;

    invoke-virtual {p0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object p0

    const/4 v3, 0x0

    invoke-virtual {p0, v2, v3}, Landroid/content/Context;->createContextAsUser(Landroid/os/UserHandle;I)Landroid/content/Context;

    move-result-object p0

    .line 1110
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    .line 1114
    invoke-virtual {p0, p1}, Landroid/content/pm/PackageManager;->getPackagesForUid(I)[Ljava/lang/String;

    move-result-object p1

    .line 1113
    invoke-static {p1}, Lcom/android/permission/util/ArrayUtils;->firstOrNull([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;
    :try_end_21
    .catchall {:try_start_4 .. :try_end_21} :catchall_2f

    if-nez p1, :cond_27

    .line 1120
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return v3

    .line 1118
    :cond_27
    :try_start_27
    invoke-virtual {p0, p1}, Landroid/content/pm/PackageManager;->isInstantApp(Ljava/lang/String;)Z

    move-result p0
    :try_end_2b
    .catchall {:try_start_27 .. :try_end_2b} :catchall_2f

    .line 1120
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return p0

    :catchall_2f
    move-exception p0

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1121
    throw p0
.end method

.method private synthetic lambda$clearRoleHoldersAsUser$0(Landroid/os/RemoteCallback;Ljava/lang/String;I)V
    .registers 5

    const/4 v0, 0x0

    .line 762
    invoke-virtual {p1, v0}, Landroid/os/RemoteCallback;->sendResult(Landroid/os/Bundle;)V

    .line 765
    iget-object p0, p0, Lcom/android/role/RoleService$Stub;->this$0:Lcom/android/role/RoleService;

    invoke-virtual {p0, p2, p3}, Lcom/android/role/RoleService;->onRoleHoldersChanged(Ljava/lang/String;I)V

    return-void
.end method


# virtual methods
.method public addOnRoleHoldersChangedListenerAsUser(Landroid/app/role/IOnRoleHoldersChangedListener;I)V
    .registers 7

    .line 883
    iget-object v0, p0, Lcom/android/role/RoleService$Stub;->this$0:Lcom/android/role/RoleService;

    .line 885
    invoke-virtual {v0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 883
    const-string v3, "addOnRoleHoldersChangedListenerAsUser"

    invoke-static {p2, v1, v2, v3, v0}, Lcom/android/permission/util/UserUtils;->enforceCrossUserPermission(IZZLjava/lang/String;Landroid/content/Context;)V

    .line 886
    sget v0, Landroid/permission/internal/compat/UserHandleCompat;->USER_ALL:I

    if-eq p2, v0, :cond_38

    iget-object v0, p0, Lcom/android/role/RoleService$Stub;->this$0:Lcom/android/role/RoleService;

    .line 887
    invoke-virtual {v0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 886
    invoke-static {p2, v0}, Lcom/android/permission/util/UserUtils;->isUserExistent(ILandroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_38

    .line 888
    invoke-static {}, Lcom/android/role/RoleService;->-$$Nest$sfgetLOG_TAG()Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "user "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " does not exist"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 892
    :cond_38
    iget-object v0, p0, Lcom/android/role/RoleService$Stub;->this$0:Lcom/android/role/RoleService;

    invoke-virtual {v0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "android.permission.OBSERVE_ROLE_HOLDERS"

    invoke-virtual {v0, v1, v3}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 895
    const-string v0, "listener cannot be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 897
    iget-object p0, p0, Lcom/android/role/RoleService$Stub;->this$0:Lcom/android/role/RoleService;

    invoke-static {p0, p2}, Lcom/android/role/RoleService;->-$$Nest$mgetOrCreateListeners(Lcom/android/role/RoleService;I)Landroid/os/RemoteCallbackList;

    move-result-object p0

    .line 899
    invoke-virtual {p0, p1}, Landroid/os/RemoteCallbackList;->register(Landroid/os/IInterface;)Z

    return-void
.end method

.method public addRoleHolderAsUser(Ljava/lang/String;Ljava/lang/String;IILandroid/os/RemoteCallback;)V
    .registers 10

    .line 685
    iget-object v0, p0, Lcom/android/role/RoleService$Stub;->this$0:Lcom/android/role/RoleService;

    invoke-virtual {v0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/android/role/RoleService;->-$$Nest$smisProfileGroupExclusiveRole(Ljava/lang/String;Landroid/content/Context;)Z

    move-result v0

    .line 686
    iget-object v1, p0, Lcom/android/role/RoleService$Stub;->this$0:Lcom/android/role/RoleService;

    .line 687
    invoke-virtual {v1}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v1

    const/4 v2, 0x0

    .line 686
    const-string v3, "addRoleHolderAsUser"

    invoke-static {p4, v2, v0, v3, v1}, Lcom/android/permission/util/UserUtils;->enforceCrossUserPermission(IZZLjava/lang/String;Landroid/content/Context;)V

    .line 688
    iget-object v0, p0, Lcom/android/role/RoleService$Stub;->this$0:Lcom/android/role/RoleService;

    invoke-virtual {v0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {p4, v0}, Lcom/android/permission/util/UserUtils;->isUserExistent(ILandroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_3d

    .line 689
    invoke-static {}, Lcom/android/role/RoleService;->-$$Nest$sfgetLOG_TAG()Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "user "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " does not exist"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 693
    :cond_3d
    iget-object v0, p0, Lcom/android/role/RoleService$Stub;->this$0:Lcom/android/role/RoleService;

    invoke-virtual {v0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "android.permission.MANAGE_ROLE_HOLDERS"

    invoke-virtual {v0, v1, v3}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 696
    const-string v0, "roleName cannot be null or empty"

    invoke-static {p1, v0}, Lcom/android/permission/jarjar/com/android/internal/util/Preconditions;->checkStringNotEmpty(Ljava/lang/CharSequence;Ljava/lang/Object;)Ljava/lang/CharSequence;

    .line 697
    const-string v0, "packageName cannot be null or empty"

    invoke-static {p2, v0}, Lcom/android/permission/jarjar/com/android/internal/util/Preconditions;->checkStringNotEmpty(Ljava/lang/CharSequence;Ljava/lang/Object;)Ljava/lang/CharSequence;

    .line 698
    const-string v0, "callback cannot be null"

    invoke-static {p5, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 700
    iget-object p0, p0, Lcom/android/role/RoleService$Stub;->this$0:Lcom/android/role/RoleService;

    invoke-static {p0, p4}, Lcom/android/role/RoleService;->-$$Nest$mgetOrCreateController(Lcom/android/role/RoleService;I)Lcom/android/role/RoleController;

    move-result-object p0

    invoke-interface {p0, p1, p2, p3, p5}, Lcom/android/role/RoleController;->onAddRoleHolder(Ljava/lang/String;Ljava/lang/String;ILandroid/os/RemoteCallback;)V

    return-void
.end method

.method public addRoleHolderFromControllerAsUser(Ljava/lang/String;Ljava/lang/String;I)Z
    .registers 7

    .line 1017
    iget-object v0, p0, Lcom/android/role/RoleService$Stub;->this$0:Lcom/android/role/RoleService;

    .line 1019
    invoke-virtual {v0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x0

    .line 1017
    const-string v2, "addRoleHolderFromControllerAsUser"

    invoke-static {p3, v1, v1, v2, v0}, Lcom/android/permission/util/UserUtils;->enforceCrossUserPermission(IZZLjava/lang/String;Landroid/content/Context;)V

    .line 1020
    iget-object v0, p0, Lcom/android/role/RoleService$Stub;->this$0:Lcom/android/role/RoleService;

    invoke-virtual {v0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {p3, v0}, Lcom/android/permission/util/UserUtils;->isUserExistent(ILandroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_33

    .line 1021
    invoke-static {}, Lcom/android/role/RoleService;->-$$Nest$sfgetLOG_TAG()Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "user "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " does not exist"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 1025
    :cond_33
    iget-object v0, p0, Lcom/android/role/RoleService$Stub;->this$0:Lcom/android/role/RoleService;

    invoke-virtual {v0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "com.android.permissioncontroller.permission.MANAGE_ROLES_FROM_CONTROLLER"

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 1029
    const-string v0, "roleName cannot be null or empty"

    invoke-static {p1, v0}, Lcom/android/permission/jarjar/com/android/internal/util/Preconditions;->checkStringNotEmpty(Ljava/lang/CharSequence;Ljava/lang/Object;)Ljava/lang/CharSequence;

    .line 1030
    const-string v0, "packageName cannot be null or empty"

    invoke-static {p2, v0}, Lcom/android/permission/jarjar/com/android/internal/util/Preconditions;->checkStringNotEmpty(Ljava/lang/CharSequence;Ljava/lang/Object;)Ljava/lang/CharSequence;

    .line 1032
    iget-object p0, p0, Lcom/android/role/RoleService$Stub;->this$0:Lcom/android/role/RoleService;

    invoke-static {p0, p3}, Lcom/android/role/RoleService;->-$$Nest$mgetOrCreateUserState(Lcom/android/role/RoleService;I)Lcom/android/role/RoleUserState;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/android/role/RoleUserState;->addRoleHolder(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public clearRoleHoldersAsUser(Ljava/lang/String;IILandroid/os/RemoteCallback;)V
    .registers 11

    .line 729
    iget-object v0, p0, Lcom/android/role/RoleService$Stub;->this$0:Lcom/android/role/RoleService;

    .line 730
    invoke-virtual {v0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x0

    .line 729
    const-string v2, "clearRoleHoldersAsUser"

    invoke-static {p3, v1, v1, v2, v0}, Lcom/android/permission/util/UserUtils;->enforceCrossUserPermission(IZZLjava/lang/String;Landroid/content/Context;)V

    .line 731
    iget-object v0, p0, Lcom/android/role/RoleService$Stub;->this$0:Lcom/android/role/RoleService;

    invoke-virtual {v0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {p3, v0}, Lcom/android/permission/util/UserUtils;->isUserExistent(ILandroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_33

    .line 732
    invoke-static {}, Lcom/android/role/RoleService;->-$$Nest$sfgetLOG_TAG()Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "user "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " does not exist"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 736
    :cond_33
    iget-object v0, p0, Lcom/android/role/RoleService$Stub;->this$0:Lcom/android/role/RoleService;

    invoke-virtual {v0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v3, "android.permission.MANAGE_ROLE_HOLDERS"

    invoke-virtual {v0, v3, v2}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 739
    const-string v0, "roleName cannot be null or empty"

    invoke-static {p1, v0}, Lcom/android/permission/jarjar/com/android/internal/util/Preconditions;->checkStringNotEmpty(Ljava/lang/CharSequence;Ljava/lang/Object;)Ljava/lang/CharSequence;

    .line 740
    const-string v0, "callback cannot be null"

    invoke-static {p4, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 744
    invoke-static {}, Lcom/android/permission/jarjar/com/android/modules/utils/build/SdkLevel;->isAtLeastV()Z

    move-result v0

    if-nez v0, :cond_9e

    const-string v0, "android.app.role.ASSISTANT"

    invoke-static {p1, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9e

    .line 745
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v2

    if-ne v0, v2, :cond_9e

    .line 746
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v0

    .line 748
    array-length v2, v0

    :goto_69
    if-ge v1, v2, :cond_9e

    aget-object v3, v0, v1

    .line 749
    invoke-virtual {v3}, Ljava/lang/StackTraceElement;->getClassName()Ljava/lang/String;

    move-result-object v4

    const-string v5, "com.android.server.voiceinteraction.VoiceInteractionManagerService"

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_9b

    .line 751
    invoke-virtual {v3}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "onHandleForceStop"

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_9b

    .line 757
    invoke-static {}, Lcom/android/role/RoleService;->-$$Nest$sfgetLOG_TAG()Ljava/lang/String;

    move-result-object p2

    const-string v0, "Ignoring clearRoleHoldersAsUser() call from VoiceInteractionManagerService due to force stopping the current assistant"

    invoke-static {p2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 760
    invoke-static {}, Lcom/android/permission/util/ForegroundThread;->getHandler()Landroid/os/Handler;

    move-result-object p2

    new-instance v0, Lcom/android/role/RoleService$Stub$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p4, p1, p3}, Lcom/android/role/RoleService$Stub$$ExternalSyntheticLambda0;-><init>(Lcom/android/role/RoleService$Stub;Landroid/os/RemoteCallback;Ljava/lang/String;I)V

    invoke-virtual {p2, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :cond_9b
    add-int/lit8 v1, v1, 0x1

    goto :goto_69

    .line 771
    :cond_9e
    iget-object p0, p0, Lcom/android/role/RoleService$Stub;->this$0:Lcom/android/role/RoleService;

    invoke-static {p0, p3}, Lcom/android/role/RoleService;->-$$Nest$mgetOrCreateController(Lcom/android/role/RoleService;I)Lcom/android/role/RoleController;

    move-result-object p0

    invoke-interface {p0, p1, p2, p4}, Lcom/android/role/RoleController;->onClearRoleHolders(Ljava/lang/String;ILandroid/os/RemoteCallback;)V

    return-void
.end method

.method protected dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 9

    .line 1313
    const-string v0, "role"

    invoke-direct {p0, v0, p2}, Lcom/android/role/RoleService$Stub;->checkDumpPermission(Ljava/lang/String;Ljava/io/PrintWriter;)Z

    move-result v0

    if-nez v0, :cond_9

    return-void

    :cond_9
    if-eqz p3, :cond_23

    .line 1317
    const-string v0, "--proto"

    invoke-static {p3, v0}, Lcom/android/permission/util/ArrayUtils;->contains([Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_23

    .line 1320
    new-instance p2, Lcom/android/permission/jarjar/com/android/internal/util/dump/DualDumpOutputStream;

    new-instance p3, Landroid/util/proto/ProtoOutputStream;

    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/FileDescriptor;)V

    invoke-direct {p3, v0}, Landroid/util/proto/ProtoOutputStream;-><init>(Ljava/io/OutputStream;)V

    invoke-direct {p2, p3}, Lcom/android/permission/jarjar/com/android/internal/util/dump/DualDumpOutputStream;-><init>(Landroid/util/proto/ProtoOutputStream;)V

    goto :goto_35

    .line 1323
    :cond_23
    const-string p1, "ROLE STATE (dumpsys role):"

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1324
    new-instance p1, Lcom/android/permission/jarjar/com/android/internal/util/dump/DualDumpOutputStream;

    new-instance p3, Lcom/android/permission/jarjar/android/util/IndentingPrintWriter;

    const-string v0, "  "

    invoke-direct {p3, p2, v0}, Lcom/android/permission/jarjar/android/util/IndentingPrintWriter;-><init>(Ljava/io/Writer;Ljava/lang/String;)V

    invoke-direct {p1, p3}, Lcom/android/permission/jarjar/com/android/internal/util/dump/DualDumpOutputStream;-><init>(Lcom/android/permission/jarjar/android/util/IndentingPrintWriter;)V

    move-object p2, p1

    .line 1327
    :goto_35
    iget-object p1, p0, Lcom/android/role/RoleService$Stub;->this$0:Lcom/android/role/RoleService;

    invoke-static {p1}, Lcom/android/role/RoleService;->-$$Nest$fgetmLock(Lcom/android/role/RoleService;)Ljava/lang/Object;

    move-result-object p1

    monitor-enter p1

    .line 1328
    :try_start_3c
    iget-object p3, p0, Lcom/android/role/RoleService$Stub;->this$0:Lcom/android/role/RoleService;

    invoke-static {p3}, Lcom/android/role/RoleService;->-$$Nest$fgetmUserStates(Lcom/android/role/RoleService;)Landroid/util/SparseArray;

    move-result-object p3

    invoke-virtual {p3}, Landroid/util/SparseArray;->size()I

    move-result p3

    const/4 v0, 0x0

    :goto_47
    if-ge v0, p3, :cond_64

    .line 1330
    iget-object v1, p0, Lcom/android/role/RoleService$Stub;->this$0:Lcom/android/role/RoleService;

    invoke-static {v1}, Lcom/android/role/RoleService;->-$$Nest$fgetmUserStates(Lcom/android/role/RoleService;)Landroid/util/SparseArray;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/role/RoleUserState;

    .line 1332
    const-string v2, "user_states"

    const-wide v3, 0x20b00000001L

    invoke-virtual {v1, p2, v2, v3, v4}, Lcom/android/role/RoleUserState;->dump(Lcom/android/permission/jarjar/com/android/internal/util/dump/DualDumpOutputStream;Ljava/lang/String;J)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_47

    :catchall_62
    move-exception p0

    goto :goto_69

    .line 1335
    :cond_64
    monitor-exit p1
    :try_end_65
    .catchall {:try_start_3c .. :try_end_65} :catchall_62

    .line 1337
    invoke-virtual {p2}, Lcom/android/permission/jarjar/com/android/internal/util/dump/DualDumpOutputStream;->flush()V

    return-void

    .line 1335
    :goto_69
    :try_start_69
    monitor-exit p1
    :try_end_6a
    .catchall {:try_start_69 .. :try_end_6a} :catchall_62

    throw p0
.end method

.method public getActiveUserForRoleAsUser(Ljava/lang/String;I)I
    .registers 8

    .line 834
    const-string v0, "getActiveUserForRole"

    const-string v1, "user "

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/android/role/RoleService;->-$$Nest$sfgetTRACE_TAG()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "_getActiveUserForRoleAsUser"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V

    .line 836
    :try_start_1c
    invoke-static {}, Lcom/android/role/controller/util/RoleFlags;->isProfileGroupExclusivityAvailable()Z

    move-result v2

    const-string v3, "getActiveUserForRoleAsUser not available"

    invoke-static {v2, v3}, Lcom/android/permission/jarjar/com/android/internal/util/Preconditions;->checkState(ZLjava/lang/String;)V

    .line 838
    iget-object v2, p0, Lcom/android/role/RoleService$Stub;->this$0:Lcom/android/role/RoleService;

    invoke-static {v2, p1}, Lcom/android/role/RoleService;->-$$Nest$menforceProfileGroupExclusiveRole(Lcom/android/role/RoleService;Ljava/lang/String;)V

    .line 840
    iget-object v2, p0, Lcom/android/role/RoleService$Stub;->this$0:Lcom/android/role/RoleService;

    .line 841
    invoke-virtual {v2}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x1

    .line 840
    invoke-static {p2, v3, v4, v0, v2}, Lcom/android/permission/util/UserUtils;->enforceCrossUserPermission(IZZLjava/lang/String;Landroid/content/Context;)V

    .line 842
    iget-object v2, p0, Lcom/android/role/RoleService$Stub;->this$0:Lcom/android/role/RoleService;

    invoke-virtual {v2}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {p2, v2}, Lcom/android/permission/util/UserUtils;->isUserExistent(ILandroid/content/Context;)Z

    move-result v2

    if-nez v2, :cond_5f

    .line 843
    invoke-static {}, Lcom/android/role/RoleService;->-$$Nest$sfgetLOG_TAG()Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " does not exist"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_59
    .catchall {:try_start_1c .. :try_end_59} :catchall_82

    .line 856
    invoke-static {}, Landroid/os/Trace;->endSection()V

    const/16 p0, -0x2710

    return p0

    .line 847
    :cond_5f
    :try_start_5f
    const-string v1, "android.permission.MANAGE_DEFAULT_APPLICATIONS"

    const-string v2, "android.permission.MANAGE_ROLE_HOLDERS"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1, v0}, Lcom/android/role/RoleService$Stub;->enforceCallingOrSelfAnyPermissions([Ljava/lang/String;Ljava/lang/String;)V

    .line 852
    iget-object v0, p0, Lcom/android/role/RoleService$Stub;->this$0:Lcom/android/role/RoleService;

    invoke-virtual {v0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {p2, v0}, Lcom/android/permission/util/UserUtils;->getProfileParentIdOrSelf(ILandroid/content/Context;)I

    move-result p2

    .line 853
    iget-object p0, p0, Lcom/android/role/RoleService$Stub;->this$0:Lcom/android/role/RoleService;

    invoke-static {p0, p2}, Lcom/android/role/RoleService;->-$$Nest$mgetOrCreateUserState(Lcom/android/role/RoleService;I)Lcom/android/role/RoleUserState;

    move-result-object p0

    .line 854
    invoke-virtual {p0, p1}, Lcom/android/role/RoleUserState;->getActiveUserForRole(Ljava/lang/String;)I

    move-result p0
    :try_end_7e
    .catchall {:try_start_5f .. :try_end_7e} :catchall_82

    .line 856
    invoke-static {}, Landroid/os/Trace;->endSection()V

    return p0

    :catchall_82
    move-exception p0

    invoke-static {}, Landroid/os/Trace;->endSection()V

    .line 857
    throw p0
.end method

.method public getBrowserRoleHolder(I)Ljava/lang/String;
    .registers 6

    .line 1087
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    .line 1088
    invoke-static {v0}, Landroid/permission/internal/compat/UserHandleCompat;->getUserId(I)I

    move-result v1

    const/4 v2, 0x0

    if-eq v1, p1, :cond_16

    .line 1089
    iget-object v1, p0, Lcom/android/role/RoleService$Stub;->this$0:Lcom/android/role/RoleService;

    invoke-virtual {v1}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v3, "android.permission.INTERACT_ACROSS_USERS_FULL"

    invoke-virtual {v1, v3, v2}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 1092
    :cond_16
    invoke-direct {p0, v0}, Lcom/android/role/RoleService$Stub;->isInstantApp(I)Z

    move-result v0

    if-eqz v0, :cond_1d

    return-object v2

    .line 1096
    :cond_1d
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 1098
    :try_start_21
    const-string v2, "android.app.role.BROWSER"

    invoke-virtual {p0, v2, p1}, Lcom/android/role/RoleService$Stub;->getRoleHoldersAsUser(Ljava/lang/String;I)Ljava/util/List;

    move-result-object p0

    invoke-static {p0}, Lcom/android/permission/util/CollectionUtils;->firstOrNull(Ljava/util/List;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;
    :try_end_2d
    .catchall {:try_start_21 .. :try_end_2d} :catchall_31

    .line 1101
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-object p0

    :catchall_31
    move-exception p0

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1102
    throw p0
.end method

.method public getDefaultApplicationAsUser(Ljava/lang/String;I)Ljava/lang/String;
    .registers 8

    .line 778
    invoke-static {}, Lcom/android/permission/jarjar/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result v0

    const-string v1, "This API is only available on Android 34 and above"

    invoke-static {v0, v1}, Lcom/android/permission/jarjar/com/android/internal/util/Preconditions;->checkState(ZLjava/lang/String;)V

    .line 780
    iget-object v0, p0, Lcom/android/role/RoleService$Stub;->this$0:Lcom/android/role/RoleService;

    .line 782
    invoke-virtual {v0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x0

    .line 780
    const-string v2, "getDefaultApplicationAsUser"

    invoke-static {p2, v1, v1, v2, v0}, Lcom/android/permission/util/UserUtils;->enforceCrossUserPermission(IZZLjava/lang/String;Landroid/content/Context;)V

    .line 783
    iget-object v0, p0, Lcom/android/role/RoleService$Stub;->this$0:Lcom/android/role/RoleService;

    invoke-virtual {v0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {p2, v0}, Lcom/android/permission/util/UserUtils;->isUserExistent(ILandroid/content/Context;)Z

    move-result v0

    const/4 v3, 0x0

    if-nez v0, :cond_3d

    .line 784
    invoke-static {}, Lcom/android/role/RoleService;->-$$Nest$sfgetLOG_TAG()Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "user "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " does not exist"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v3

    .line 788
    :cond_3d
    iget-object v0, p0, Lcom/android/role/RoleService$Stub;->this$0:Lcom/android/role/RoleService;

    invoke-virtual {v0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v4, "android.permission.MANAGE_DEFAULT_APPLICATIONS"

    invoke-virtual {v0, v4, v2}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 791
    const-string v0, "roleName cannot be null or empty"

    invoke-static {p1, v0}, Lcom/android/permission/jarjar/com/android/internal/util/Preconditions;->checkStringNotEmpty(Ljava/lang/CharSequence;Ljava/lang/Object;)Ljava/lang/CharSequence;

    .line 792
    invoke-static {}, Lcom/android/role/RoleService;->-$$Nest$sfgetDEFAULT_APPLICATION_ROLES()[Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/android/permission/jarjar/com/android/internal/util/Preconditions;->checkArgumentIsSupported([Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 794
    iget-object p0, p0, Lcom/android/role/RoleService$Stub;->this$0:Lcom/android/role/RoleService;

    invoke-static {p0, p2}, Lcom/android/role/RoleService;->-$$Nest$mgetOrCreateUserState(Lcom/android/role/RoleService;I)Lcom/android/role/RoleUserState;

    move-result-object p0

    .line 795
    invoke-virtual {p0, p1}, Lcom/android/role/RoleUserState;->getRoleHolders(Ljava/lang/String;)Landroid/util/ArraySet;

    move-result-object p0

    .line 796
    invoke-static {p0}, Lcom/android/permission/util/CollectionUtils;->isEmpty(Ljava/util/Collection;)Z

    move-result p1

    if-eqz p1, :cond_65

    return-object v3

    .line 799
    :cond_65
    invoke-virtual {p0, v1}, Landroid/util/ArraySet;->valueAt(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public getDefaultHoldersForTestAsUser(Ljava/lang/String;I)Ljava/util/List;
    .registers 6

    .line 1261
    invoke-static {}, Lcom/android/role/controller/util/RoleFlags;->isProfileGroupExclusivityAvailable()Z

    move-result v0

    const-string v1, "getDefaultHoldersForTest not available"

    invoke-static {v0, v1}, Lcom/android/permission/jarjar/com/android/internal/util/Preconditions;->checkState(ZLjava/lang/String;)V

    .line 1263
    iget-object v0, p0, Lcom/android/role/RoleService$Stub;->this$0:Lcom/android/role/RoleService;

    invoke-virtual {v0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "android.permission.MANAGE_ROLE_HOLDERS"

    const-string v2, "getDefaultHoldersForTest"

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 1265
    const-string v0, "roleName cannot be null or empty"

    invoke-static {p1, v0}, Lcom/android/permission/jarjar/com/android/internal/util/Preconditions;->checkStringNotEmpty(Ljava/lang/CharSequence;Ljava/lang/Object;)Ljava/lang/CharSequence;

    .line 1266
    invoke-static {}, Lcom/android/role/RoleService;->-$$Nest$sfgetTEST_ROLES()[Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/android/permission/jarjar/com/android/internal/util/Preconditions;->checkArgumentIsSupported([Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 1268
    iget-object p0, p0, Lcom/android/role/RoleService$Stub;->this$0:Lcom/android/role/RoleService;

    invoke-static {p0, p2}, Lcom/android/role/RoleService;->-$$Nest$mgetOrCreateUserState(Lcom/android/role/RoleService;I)Lcom/android/role/RoleUserState;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/android/role/RoleUserState;->getDefaultHoldersForTest(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public getEmergencyRoleHolder(I)Ljava/lang/String;
    .registers 7

    .line 1194
    iget-object v0, p0, Lcom/android/role/RoleService$Stub;->this$0:Lcom/android/role/RoleService;

    invoke-virtual {v0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x0

    .line 1195
    const-string v2, "getEmergencyRoleHolder"

    invoke-static {p1, v1, v1, v2, v0}, Lcom/android/permission/util/UserUtils;->enforceCrossUserPermission(IZZLjava/lang/String;Landroid/content/Context;)V

    .line 1197
    iget-object v1, p0, Lcom/android/role/RoleService$Stub;->this$0:Lcom/android/role/RoleService;

    invoke-virtual {v1}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {p1, v1}, Lcom/android/permission/util/UserUtils;->isUserExistent(ILandroid/content/Context;)Z

    move-result v1

    const/4 v3, 0x0

    if-nez v1, :cond_34

    .line 1198
    invoke-static {}, Lcom/android/role/RoleService;->-$$Nest$sfgetLOG_TAG()Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "user "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " does not exist"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v3

    .line 1202
    :cond_34
    iget-object v1, p0, Lcom/android/role/RoleService$Stub;->this$0:Lcom/android/role/RoleService;

    invoke-virtual {v1}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v4, "android.permission.READ_PRIVILEGED_PHONE_STATE"

    invoke-virtual {v1, v4, v2}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 1206
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v1

    .line 1208
    :try_start_43
    const-string v4, "android.app.role.EMERGENCY"

    invoke-virtual {p0, v4, p1}, Lcom/android/role/RoleService$Stub;->getRoleHoldersAsUser(Ljava/lang/String;I)Ljava/util/List;

    move-result-object p0

    invoke-static {p0}, Lcom/android/permission/util/CollectionUtils;->firstOrNull(Ljava/util/List;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;
    :try_end_4f
    .catchall {:try_start_43 .. :try_end_4f} :catchall_5c

    .line 1211
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    if-eqz p0, :cond_5b

    .line 1213
    invoke-static {p0, p1, v0}, Lcom/android/permission/util/PackageUtils;->canCallingOrSelfPackageQuery(Ljava/lang/String;ILandroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_5b

    return-object v3

    :cond_5b
    return-object p0

    :catchall_5c
    move-exception p0

    .line 1211
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1212
    throw p0
.end method

.method public getHeldRolesFromControllerAsUser(Ljava/lang/String;I)Ljava/util/List;
    .registers 6

    .line 1059
    iget-object v0, p0, Lcom/android/role/RoleService$Stub;->this$0:Lcom/android/role/RoleService;

    .line 1061
    invoke-virtual {v0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x0

    .line 1059
    const-string v2, "getHeldRolesFromControllerAsUser"

    invoke-static {p2, v1, v1, v2, v0}, Lcom/android/permission/util/UserUtils;->enforceCrossUserPermission(IZZLjava/lang/String;Landroid/content/Context;)V

    .line 1062
    iget-object v0, p0, Lcom/android/role/RoleService$Stub;->this$0:Lcom/android/role/RoleService;

    invoke-virtual {v0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {p2, v0}, Lcom/android/permission/util/UserUtils;->isUserExistent(ILandroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_35

    .line 1063
    invoke-static {}, Lcom/android/role/RoleService;->-$$Nest$sfgetLOG_TAG()Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "user "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " does not exist"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1064
    sget-object p0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    return-object p0

    .line 1067
    :cond_35
    iget-object v0, p0, Lcom/android/role/RoleService$Stub;->this$0:Lcom/android/role/RoleService;

    invoke-virtual {v0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "com.android.permissioncontroller.permission.MANAGE_ROLES_FROM_CONTROLLER"

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 1071
    const-string v0, "packageName cannot be null or empty"

    invoke-static {p1, v0}, Lcom/android/permission/jarjar/com/android/internal/util/Preconditions;->checkStringNotEmpty(Ljava/lang/CharSequence;Ljava/lang/Object;)Ljava/lang/CharSequence;

    .line 1073
    iget-object p0, p0, Lcom/android/role/RoleService$Stub;->this$0:Lcom/android/role/RoleService;

    invoke-static {p0, p2}, Lcom/android/role/RoleService;->-$$Nest$mgetOrCreateUserState(Lcom/android/role/RoleService;I)Lcom/android/role/RoleUserState;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/android/role/RoleUserState;->getHeldRoles(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public getRoleHoldersAsUser(Ljava/lang/String;I)Ljava/util/List;
    .registers 6

    .line 653
    iget-object v0, p0, Lcom/android/role/RoleService$Stub;->this$0:Lcom/android/role/RoleService;

    .line 654
    invoke-virtual {v0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x0

    .line 653
    const-string v2, "getRoleHoldersAsUser"

    invoke-static {p2, v1, v1, v2, v0}, Lcom/android/permission/util/UserUtils;->enforceCrossUserPermission(IZZLjava/lang/String;Landroid/content/Context;)V

    .line 655
    iget-object v0, p0, Lcom/android/role/RoleService$Stub;->this$0:Lcom/android/role/RoleService;

    invoke-virtual {v0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {p2, v0}, Lcom/android/permission/util/UserUtils;->isUserExistent(ILandroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_35

    .line 656
    invoke-static {}, Lcom/android/role/RoleService;->-$$Nest$sfgetLOG_TAG()Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "user "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " does not exist"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 657
    sget-object p0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    return-object p0

    .line 662
    :cond_35
    invoke-static {}, Lcom/android/permission/jarjar/android/permission/flags/Flags;->supervisionRoleEnabled()Z

    move-result v0

    const-string v1, "android.permission.MANAGE_ROLE_HOLDERS"

    if-eqz v0, :cond_47

    .line 663
    const-string v0, "android.permission.GET_ROLE_HOLDERS"

    filled-new-array {v1, v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0, v2}, Lcom/android/role/RoleService$Stub;->enforceCallingOrSelfAnyPermissions([Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_50

    .line 668
    :cond_47
    iget-object v0, p0, Lcom/android/role/RoleService$Stub;->this$0:Lcom/android/role/RoleService;

    invoke-virtual {v0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 672
    :goto_50
    const-string v0, "roleName cannot be null or empty"

    invoke-static {p1, v0}, Lcom/android/permission/jarjar/com/android/internal/util/Preconditions;->checkStringNotEmpty(Ljava/lang/CharSequence;Ljava/lang/Object;)Ljava/lang/CharSequence;

    .line 674
    iget-object p0, p0, Lcom/android/role/RoleService$Stub;->this$0:Lcom/android/role/RoleService;

    invoke-static {p0, p2}, Lcom/android/role/RoleService;->-$$Nest$mgetOrCreateUserState(Lcom/android/role/RoleService;I)Lcom/android/role/RoleUserState;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/android/role/RoleUserState;->getRoleHolders(Ljava/lang/String;)Landroid/util/ArraySet;

    move-result-object p0

    if-nez p0, :cond_64

    .line 676
    sget-object p0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    return-object p0

    .line 678
    :cond_64
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object p1
.end method

.method public getSmsRoleHolder(I)Ljava/lang/String;
    .registers 7

    .line 1169
    iget-object v0, p0, Lcom/android/role/RoleService$Stub;->this$0:Lcom/android/role/RoleService;

    invoke-virtual {v0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x0

    .line 1170
    const-string v2, "getSmsRoleHolder"

    invoke-static {p1, v1, v1, v2, v0}, Lcom/android/permission/util/UserUtils;->enforceCrossUserPermission(IZZLjava/lang/String;Landroid/content/Context;)V

    .line 1172
    iget-object v1, p0, Lcom/android/role/RoleService$Stub;->this$0:Lcom/android/role/RoleService;

    invoke-virtual {v1}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {p1, v1}, Lcom/android/permission/util/UserUtils;->isUserExistent(ILandroid/content/Context;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_34

    .line 1173
    invoke-static {}, Lcom/android/role/RoleService;->-$$Nest$sfgetLOG_TAG()Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "user "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " does not exist"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v2

    .line 1178
    :cond_34
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v3

    .line 1180
    :try_start_38
    const-string v1, "android.app.role.SMS"

    invoke-virtual {p0, v1, p1}, Lcom/android/role/RoleService$Stub;->getRoleHoldersAsUser(Ljava/lang/String;I)Ljava/util/List;

    move-result-object p0

    invoke-static {p0}, Lcom/android/permission/util/CollectionUtils;->firstOrNull(Ljava/util/List;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;
    :try_end_44
    .catchall {:try_start_38 .. :try_end_44} :catchall_51

    .line 1183
    invoke-static {v3, v4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    if-eqz p0, :cond_50

    .line 1185
    invoke-static {p0, p1, v0}, Lcom/android/permission/util/PackageUtils;->canCallingOrSelfPackageQuery(Ljava/lang/String;ILandroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_50

    return-object v2

    :cond_50
    return-object p0

    :catchall_51
    move-exception p0

    .line 1183
    invoke-static {v3, v4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1184
    throw p0
.end method

.method public handleShellCommand(Landroid/os/ParcelFileDescriptor;Landroid/os/ParcelFileDescriptor;Landroid/os/ParcelFileDescriptor;[Ljava/lang/String;)I
    .registers 11

    .line 1080
    new-instance v0, Lcom/android/role/RoleShellCommand;

    invoke-direct {v0, p0}, Lcom/android/role/RoleShellCommand;-><init>(Landroid/app/role/IRoleManager;)V

    invoke-virtual {p1}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v2

    .line 1081
    invoke-virtual {p2}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v3

    invoke-virtual {p3}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v4

    move-object v1, p0

    move-object v5, p4

    .line 1080
    invoke-virtual/range {v0 .. v5}, Lcom/android/permission/jarjar/com/android/modules/utils/BasicShellCommandHandler;->exec(Landroid/os/Binder;Ljava/io/FileDescriptor;Ljava/io/FileDescriptor;Ljava/io/FileDescriptor;[Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public isApplicationVisibleForRoleAsUser(Ljava/lang/String;Ljava/lang/String;I)Z
    .registers 7

    .line 1240
    iget-object v0, p0, Lcom/android/role/RoleService$Stub;->this$0:Lcom/android/role/RoleService;

    .line 1242
    invoke-virtual {v0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x0

    .line 1240
    const-string v2, "isApplicationVisibleForRoleAsUser"

    invoke-static {p3, v1, v1, v2, v0}, Lcom/android/permission/util/UserUtils;->enforceCrossUserPermission(IZZLjava/lang/String;Landroid/content/Context;)V

    .line 1243
    iget-object v0, p0, Lcom/android/role/RoleService$Stub;->this$0:Lcom/android/role/RoleService;

    invoke-virtual {v0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {p3, v0}, Lcom/android/permission/util/UserUtils;->isUserExistent(ILandroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_33

    .line 1244
    invoke-static {}, Lcom/android/role/RoleService;->-$$Nest$sfgetLOG_TAG()Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "user "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " does not exist"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 1248
    :cond_33
    iget-object v0, p0, Lcom/android/role/RoleService$Stub;->this$0:Lcom/android/role/RoleService;

    invoke-virtual {v0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "android.permission.MANAGE_ROLE_HOLDERS"

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 1251
    const-string v0, "roleName cannot be null or empty"

    invoke-static {p1, v0}, Lcom/android/permission/jarjar/com/android/internal/util/Preconditions;->checkStringNotEmpty(Ljava/lang/CharSequence;Ljava/lang/Object;)Ljava/lang/CharSequence;

    .line 1252
    const-string v0, "packageName cannot be null or empty"

    invoke-static {p2, v0}, Lcom/android/permission/jarjar/com/android/internal/util/Preconditions;->checkStringNotEmpty(Ljava/lang/CharSequence;Ljava/lang/Object;)Ljava/lang/CharSequence;

    .line 1254
    iget-object p0, p0, Lcom/android/role/RoleService$Stub;->this$0:Lcom/android/role/RoleService;

    invoke-static {p0, p3}, Lcom/android/role/RoleService;->-$$Nest$mgetOrCreateController(Lcom/android/role/RoleService;I)Lcom/android/role/RoleController;

    move-result-object p0

    invoke-interface {p0, p1, p2}, Lcom/android/role/RoleController;->isApplicationVisibleForRole(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public isBypassingRoleQualification()Z
    .registers 4

    .line 928
    iget-object v0, p0, Lcom/android/role/RoleService$Stub;->this$0:Lcom/android/role/RoleService;

    invoke-virtual {v0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "android.permission.MANAGE_ROLE_HOLDERS"

    const-string v2, "isBypassingRoleQualification"

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 931
    iget-object v0, p0, Lcom/android/role/RoleService$Stub;->this$0:Lcom/android/role/RoleService;

    invoke-static {v0}, Lcom/android/role/RoleService;->-$$Nest$fgetmLock(Lcom/android/role/RoleService;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 932
    :try_start_14
    iget-object p0, p0, Lcom/android/role/RoleService$Stub;->this$0:Lcom/android/role/RoleService;

    invoke-static {p0}, Lcom/android/role/RoleService;->-$$Nest$fgetmBypassingRoleQualification(Lcom/android/role/RoleService;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_1c
    move-exception p0

    .line 933
    monitor-exit v0
    :try_end_1e
    .catchall {:try_start_14 .. :try_end_1e} :catchall_1c

    throw p0
.end method

.method public isRoleAvailableAsUser(Ljava/lang/String;I)Z
    .registers 6

    .line 616
    iget-object v0, p0, Lcom/android/role/RoleService$Stub;->this$0:Lcom/android/role/RoleService;

    .line 617
    invoke-virtual {v0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x0

    .line 616
    const-string v2, "isRoleAvailableAsUser"

    invoke-static {p2, v1, v1, v2, v0}, Lcom/android/permission/util/UserUtils;->enforceCrossUserPermission(IZZLjava/lang/String;Landroid/content/Context;)V

    .line 618
    iget-object v0, p0, Lcom/android/role/RoleService$Stub;->this$0:Lcom/android/role/RoleService;

    invoke-virtual {v0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {p2, v0}, Lcom/android/permission/util/UserUtils;->isUserExistent(ILandroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_33

    .line 619
    invoke-static {}, Lcom/android/role/RoleService;->-$$Nest$sfgetLOG_TAG()Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "user "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " does not exist"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 623
    :cond_33
    const-string v0, "roleName cannot be null or empty"

    invoke-static {p1, v0}, Lcom/android/permission/jarjar/com/android/internal/util/Preconditions;->checkStringNotEmpty(Ljava/lang/CharSequence;Ljava/lang/Object;)Ljava/lang/CharSequence;

    .line 625
    iget-object p0, p0, Lcom/android/role/RoleService$Stub;->this$0:Lcom/android/role/RoleService;

    invoke-static {p0, p2}, Lcom/android/role/RoleService;->-$$Nest$mgetOrCreateUserState(Lcom/android/role/RoleService;I)Lcom/android/role/RoleUserState;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/android/role/RoleUserState;->isRoleAvailable(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public isRoleFallbackEnabledAsUser(Ljava/lang/String;I)Z
    .registers 6

    .line 959
    iget-object v0, p0, Lcom/android/role/RoleService$Stub;->this$0:Lcom/android/role/RoleService;

    .line 961
    invoke-virtual {v0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x0

    .line 959
    const-string v2, "isRoleFallbackEnabledAsUser"

    invoke-static {p2, v1, v1, v2, v0}, Lcom/android/permission/util/UserUtils;->enforceCrossUserPermission(IZZLjava/lang/String;Landroid/content/Context;)V

    .line 962
    iget-object v0, p0, Lcom/android/role/RoleService$Stub;->this$0:Lcom/android/role/RoleService;

    invoke-virtual {v0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {p2, v0}, Lcom/android/permission/util/UserUtils;->isUserExistent(ILandroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_33

    .line 963
    invoke-static {}, Lcom/android/role/RoleService;->-$$Nest$sfgetLOG_TAG()Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "user "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " does not exist"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 967
    :cond_33
    iget-object v0, p0, Lcom/android/role/RoleService$Stub;->this$0:Lcom/android/role/RoleService;

    invoke-virtual {v0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "android.permission.MANAGE_ROLE_HOLDERS"

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 970
    const-string v0, "roleName cannot be null or empty"

    invoke-static {p1, v0}, Lcom/android/permission/jarjar/com/android/internal/util/Preconditions;->checkStringNotEmpty(Ljava/lang/CharSequence;Ljava/lang/Object;)Ljava/lang/CharSequence;

    .line 972
    iget-object p0, p0, Lcom/android/role/RoleService$Stub;->this$0:Lcom/android/role/RoleService;

    invoke-static {p0, p2}, Lcom/android/role/RoleService;->-$$Nest$mgetOrCreateUserState(Lcom/android/role/RoleService;I)Lcom/android/role/RoleUserState;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/android/role/RoleUserState;->isFallbackEnabled(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public isRoleHeldAsUser(Ljava/lang/String;Ljava/lang/String;I)Z
    .registers 7

    .line 631
    iget-object v0, p0, Lcom/android/role/RoleService$Stub;->this$0:Lcom/android/role/RoleService;

    invoke-static {v0}, Lcom/android/role/RoleService;->-$$Nest$fgetmAppOpsManager(Lcom/android/role/RoleService;)Landroid/app/AppOpsManager;

    move-result-object v0

    invoke-static {}, Landroid/app/role/IRoleManager$Stub;->getCallingUid()I

    move-result v1

    invoke-virtual {v0, v1, p2}, Landroid/app/AppOpsManager;->checkPackage(ILjava/lang/String;)V

    .line 633
    iget-object v0, p0, Lcom/android/role/RoleService$Stub;->this$0:Lcom/android/role/RoleService;

    .line 634
    invoke-virtual {v0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x0

    .line 633
    const-string v2, "isRoleHeldAsUser"

    invoke-static {p3, v1, v1, v2, v0}, Lcom/android/permission/util/UserUtils;->enforceCrossUserPermission(IZZLjava/lang/String;Landroid/content/Context;)V

    .line 635
    iget-object v0, p0, Lcom/android/role/RoleService$Stub;->this$0:Lcom/android/role/RoleService;

    invoke-virtual {v0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {p3, v0}, Lcom/android/permission/util/UserUtils;->isUserExistent(ILandroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_40

    .line 636
    invoke-static {}, Lcom/android/role/RoleService;->-$$Nest$sfgetLOG_TAG()Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "user "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " does not exist"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 640
    :cond_40
    const-string v0, "roleName cannot be null or empty"

    invoke-static {p1, v0}, Lcom/android/permission/jarjar/com/android/internal/util/Preconditions;->checkStringNotEmpty(Ljava/lang/CharSequence;Ljava/lang/Object;)Ljava/lang/CharSequence;

    .line 641
    const-string v0, "packageName cannot be null or empty"

    invoke-static {p2, v0}, Lcom/android/permission/jarjar/com/android/internal/util/Preconditions;->checkStringNotEmpty(Ljava/lang/CharSequence;Ljava/lang/Object;)Ljava/lang/CharSequence;

    .line 643
    iget-object p0, p0, Lcom/android/role/RoleService$Stub;->this$0:Lcom/android/role/RoleService;

    invoke-static {p0, p3}, Lcom/android/role/RoleService;->-$$Nest$mgetOrCreateUserState(Lcom/android/role/RoleService;I)Lcom/android/role/RoleUserState;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/android/role/RoleUserState;->getRoleHolders(Ljava/lang/String;)Landroid/util/ArraySet;

    move-result-object p0

    if-nez p0, :cond_57

    return v1

    .line 647
    :cond_57
    invoke-virtual {p0, p2}, Landroid/util/ArraySet;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public isRoleVisibleAsUser(Ljava/lang/String;I)Z
    .registers 6

    .line 1222
    iget-object v0, p0, Lcom/android/role/RoleService$Stub;->this$0:Lcom/android/role/RoleService;

    .line 1223
    invoke-virtual {v0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x0

    .line 1222
    const-string v2, "isRoleVisibleAsUser"

    invoke-static {p2, v1, v1, v2, v0}, Lcom/android/permission/util/UserUtils;->enforceCrossUserPermission(IZZLjava/lang/String;Landroid/content/Context;)V

    .line 1224
    iget-object v0, p0, Lcom/android/role/RoleService$Stub;->this$0:Lcom/android/role/RoleService;

    invoke-virtual {v0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {p2, v0}, Lcom/android/permission/util/UserUtils;->isUserExistent(ILandroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_33

    .line 1225
    invoke-static {}, Lcom/android/role/RoleService;->-$$Nest$sfgetLOG_TAG()Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "user "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " does not exist"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 1229
    :cond_33
    iget-object v0, p0, Lcom/android/role/RoleService$Stub;->this$0:Lcom/android/role/RoleService;

    invoke-virtual {v0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "android.permission.MANAGE_ROLE_HOLDERS"

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 1232
    const-string v0, "roleName cannot be null or empty"

    invoke-static {p1, v0}, Lcom/android/permission/jarjar/com/android/internal/util/Preconditions;->checkStringNotEmpty(Ljava/lang/CharSequence;Ljava/lang/Object;)Ljava/lang/CharSequence;

    .line 1234
    iget-object p0, p0, Lcom/android/role/RoleService$Stub;->this$0:Lcom/android/role/RoleService;

    invoke-static {p0, p2}, Lcom/android/role/RoleService;->-$$Nest$mgetOrCreateController(Lcom/android/role/RoleService;I)Lcom/android/role/RoleController;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/android/role/RoleController;->isRoleVisible(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public isRoleVisibleForTestAsUser(Ljava/lang/String;I)Z
    .registers 6

    .line 1287
    invoke-static {}, Lcom/android/role/controller/util/RoleFlags;->isProfileGroupExclusivityAvailable()Z

    move-result v0

    const-string v1, "isRoleVisibleForTest not available"

    invoke-static {v0, v1}, Lcom/android/permission/jarjar/com/android/internal/util/Preconditions;->checkState(ZLjava/lang/String;)V

    .line 1289
    iget-object v0, p0, Lcom/android/role/RoleService$Stub;->this$0:Lcom/android/role/RoleService;

    invoke-virtual {v0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "android.permission.MANAGE_ROLE_HOLDERS"

    const-string v2, "isRoleVisibleForTest"

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 1291
    const-string v0, "roleName cannot be null or empty"

    invoke-static {p1, v0}, Lcom/android/permission/jarjar/com/android/internal/util/Preconditions;->checkStringNotEmpty(Ljava/lang/CharSequence;Ljava/lang/Object;)Ljava/lang/CharSequence;

    .line 1292
    invoke-static {}, Lcom/android/role/RoleService;->-$$Nest$sfgetTEST_ROLES()[Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/android/permission/jarjar/com/android/internal/util/Preconditions;->checkArgumentIsSupported([Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 1294
    iget-object p0, p0, Lcom/android/role/RoleService$Stub;->this$0:Lcom/android/role/RoleService;

    invoke-static {p0, p2}, Lcom/android/role/RoleService;->-$$Nest$mgetOrCreateUserState(Lcom/android/role/RoleService;I)Lcom/android/role/RoleUserState;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/android/role/RoleUserState;->isRoleVisibleForTest(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public removeOnRoleHoldersChangedListenerAsUser(Landroid/app/role/IOnRoleHoldersChangedListener;I)V
    .registers 7

    .line 905
    iget-object v0, p0, Lcom/android/role/RoleService$Stub;->this$0:Lcom/android/role/RoleService;

    .line 907
    invoke-virtual {v0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 905
    const-string v3, "removeOnRoleHoldersChangedListenerAsUser"

    invoke-static {p2, v1, v2, v3, v0}, Lcom/android/permission/util/UserUtils;->enforceCrossUserPermission(IZZLjava/lang/String;Landroid/content/Context;)V

    .line 908
    sget v0, Landroid/permission/internal/compat/UserHandleCompat;->USER_ALL:I

    if-eq p2, v0, :cond_38

    iget-object v0, p0, Lcom/android/role/RoleService$Stub;->this$0:Lcom/android/role/RoleService;

    .line 909
    invoke-virtual {v0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 908
    invoke-static {p2, v0}, Lcom/android/permission/util/UserUtils;->isUserExistent(ILandroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_38

    .line 910
    invoke-static {}, Lcom/android/role/RoleService;->-$$Nest$sfgetLOG_TAG()Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "user "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " does not exist"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 914
    :cond_38
    iget-object v0, p0, Lcom/android/role/RoleService$Stub;->this$0:Lcom/android/role/RoleService;

    invoke-virtual {v0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "android.permission.OBSERVE_ROLE_HOLDERS"

    invoke-virtual {v0, v1, v3}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 917
    const-string v0, "listener cannot be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 919
    iget-object p0, p0, Lcom/android/role/RoleService$Stub;->this$0:Lcom/android/role/RoleService;

    invoke-static {p0, p2}, Lcom/android/role/RoleService;->-$$Nest$mgetListeners(Lcom/android/role/RoleService;I)Landroid/os/RemoteCallbackList;

    move-result-object p0

    .line 923
    invoke-virtual {p0, p1}, Landroid/os/RemoteCallbackList;->unregister(Landroid/os/IInterface;)Z

    return-void
.end method

.method public removeRoleHolderAsUser(Ljava/lang/String;Ljava/lang/String;IILandroid/os/RemoteCallback;)V
    .registers 9

    .line 707
    iget-object v0, p0, Lcom/android/role/RoleService$Stub;->this$0:Lcom/android/role/RoleService;

    .line 708
    invoke-virtual {v0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x0

    .line 707
    const-string v2, "removeRoleHolderAsUser"

    invoke-static {p4, v1, v1, v2, v0}, Lcom/android/permission/util/UserUtils;->enforceCrossUserPermission(IZZLjava/lang/String;Landroid/content/Context;)V

    .line 709
    iget-object v0, p0, Lcom/android/role/RoleService$Stub;->this$0:Lcom/android/role/RoleService;

    invoke-virtual {v0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {p4, v0}, Lcom/android/permission/util/UserUtils;->isUserExistent(ILandroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_33

    .line 710
    invoke-static {}, Lcom/android/role/RoleService;->-$$Nest$sfgetLOG_TAG()Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "user "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " does not exist"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 714
    :cond_33
    iget-object v0, p0, Lcom/android/role/RoleService$Stub;->this$0:Lcom/android/role/RoleService;

    invoke-virtual {v0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "android.permission.MANAGE_ROLE_HOLDERS"

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 717
    const-string v0, "roleName cannot be null or empty"

    invoke-static {p1, v0}, Lcom/android/permission/jarjar/com/android/internal/util/Preconditions;->checkStringNotEmpty(Ljava/lang/CharSequence;Ljava/lang/Object;)Ljava/lang/CharSequence;

    .line 718
    const-string v0, "packageName cannot be null or empty"

    invoke-static {p2, v0}, Lcom/android/permission/jarjar/com/android/internal/util/Preconditions;->checkStringNotEmpty(Ljava/lang/CharSequence;Ljava/lang/Object;)Ljava/lang/CharSequence;

    .line 719
    const-string v0, "callback cannot be null"

    invoke-static {p5, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 721
    iget-object p0, p0, Lcom/android/role/RoleService$Stub;->this$0:Lcom/android/role/RoleService;

    invoke-static {p0, p4}, Lcom/android/role/RoleService;->-$$Nest$mgetOrCreateController(Lcom/android/role/RoleService;I)Lcom/android/role/RoleController;

    move-result-object p0

    invoke-interface {p0, p1, p2, p3, p5}, Lcom/android/role/RoleController;->onRemoveRoleHolder(Ljava/lang/String;Ljava/lang/String;ILandroid/os/RemoteCallback;)V

    return-void
.end method

.method public removeRoleHolderFromControllerAsUser(Ljava/lang/String;Ljava/lang/String;I)Z
    .registers 7

    .line 1038
    iget-object v0, p0, Lcom/android/role/RoleService$Stub;->this$0:Lcom/android/role/RoleService;

    .line 1040
    invoke-virtual {v0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x0

    .line 1038
    const-string v2, "removeRoleHolderFromControllerAsUser"

    invoke-static {p3, v1, v1, v2, v0}, Lcom/android/permission/util/UserUtils;->enforceCrossUserPermission(IZZLjava/lang/String;Landroid/content/Context;)V

    .line 1041
    iget-object v0, p0, Lcom/android/role/RoleService$Stub;->this$0:Lcom/android/role/RoleService;

    invoke-virtual {v0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {p3, v0}, Lcom/android/permission/util/UserUtils;->isUserExistent(ILandroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_33

    .line 1042
    invoke-static {}, Lcom/android/role/RoleService;->-$$Nest$sfgetLOG_TAG()Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "user "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " does not exist"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 1046
    :cond_33
    iget-object v0, p0, Lcom/android/role/RoleService$Stub;->this$0:Lcom/android/role/RoleService;

    invoke-virtual {v0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "com.android.permissioncontroller.permission.MANAGE_ROLES_FROM_CONTROLLER"

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 1050
    const-string v0, "roleName cannot be null or empty"

    invoke-static {p1, v0}, Lcom/android/permission/jarjar/com/android/internal/util/Preconditions;->checkStringNotEmpty(Ljava/lang/CharSequence;Ljava/lang/Object;)Ljava/lang/CharSequence;

    .line 1051
    const-string v0, "packageName cannot be null or empty"

    invoke-static {p2, v0}, Lcom/android/permission/jarjar/com/android/internal/util/Preconditions;->checkStringNotEmpty(Ljava/lang/CharSequence;Ljava/lang/Object;)Ljava/lang/CharSequence;

    .line 1053
    iget-object p0, p0, Lcom/android/role/RoleService$Stub;->this$0:Lcom/android/role/RoleService;

    invoke-static {p0, p3}, Lcom/android/role/RoleService;->-$$Nest$mgetOrCreateUserState(Lcom/android/role/RoleService;I)Lcom/android/role/RoleUserState;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/android/role/RoleUserState;->removeRoleHolder(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public setActiveUserForRoleAsUser(Ljava/lang/String;III)V
    .registers 13

    .line 864
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/android/role/RoleService;->-$$Nest$sfgetTRACE_TAG()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "_setActiveUserForRoleAsUser"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V

    .line 866
    :try_start_18
    invoke-static {}, Lcom/android/role/controller/util/RoleFlags;->isProfileGroupExclusivityAvailable()Z

    move-result v0

    const-string v1, "setActiveUserForRoleAsUser not available"

    invoke-static {v0, v1}, Lcom/android/permission/jarjar/com/android/internal/util/Preconditions;->checkState(ZLjava/lang/String;)V

    .line 868
    const-string v0, "setActiveUserForRole"

    iget-object v1, p0, Lcom/android/role/RoleService$Stub;->this$0:Lcom/android/role/RoleService;

    .line 869
    invoke-virtual {v1}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    .line 868
    invoke-static {p4, v2, v3, v0, v1}, Lcom/android/permission/util/UserUtils;->enforceCrossUserPermission(IZZLjava/lang/String;Landroid/content/Context;)V

    .line 870
    const-string v0, "android.permission.MANAGE_DEFAULT_APPLICATIONS"

    const-string v1, "android.permission.MANAGE_ROLE_HOLDERS"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    const-string v1, "setActiveUserForRoleAsUser"

    invoke-direct {p0, v0, v1}, Lcom/android/role/RoleService$Stub;->enforceCallingOrSelfAnyPermissions([Ljava/lang/String;Ljava/lang/String;)V

    .line 874
    iget-object v2, p0, Lcom/android/role/RoleService$Stub;->this$0:Lcom/android/role/RoleService;

    const/4 v6, 0x1

    move-object v3, p1

    move v4, p2

    move v5, p3

    move v7, p4

    invoke-static/range {v2 .. v7}, Lcom/android/role/RoleService;->-$$Nest$msetActiveUserForRoleAsUserInternal(Lcom/android/role/RoleService;Ljava/lang/String;IIZI)V
    :try_end_45
    .catchall {:try_start_18 .. :try_end_45} :catchall_49

    .line 876
    invoke-static {}, Landroid/os/Trace;->endSection()V

    return-void

    :catchall_49
    move-exception v0

    move-object p0, v0

    invoke-static {}, Landroid/os/Trace;->endSection()V

    .line 877
    throw p0
.end method

.method public setBrowserRoleHolder(Ljava/lang/String;I)Z
    .registers 14

    .line 1126
    const-string v1, "Exception while setting default browser: "

    iget-object v0, p0, Lcom/android/role/RoleService$Stub;->this$0:Lcom/android/role/RoleService;

    invoke-virtual {v0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 1127
    const-string v2, "android.permission.SET_PREFERRED_APPLICATIONS"

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 1129
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v2

    invoke-static {v2}, Landroid/permission/internal/compat/UserHandleCompat;->getUserId(I)I

    move-result v2

    if-eq v2, p2, :cond_1d

    .line 1130
    const-string v2, "android.permission.INTERACT_ACROSS_USERS_FULL"

    invoke-virtual {v0, v2, v3}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 1134
    :cond_1d
    invoke-static {p2, v0}, Lcom/android/permission/util/UserUtils;->isUserExistent(ILandroid/content/Context;)Z

    move-result v0

    const/4 v2, 0x0

    if-nez v0, :cond_25

    return v2

    .line 1138
    :cond_25
    new-instance v0, Lcom/android/permission/jarjar/com/android/internal/infra/AndroidFuture;

    invoke-direct {v0}, Lcom/android/permission/jarjar/com/android/internal/infra/AndroidFuture;-><init>()V

    .line 1139
    new-instance v8, Landroid/os/RemoteCallback;

    new-instance v3, Lcom/android/role/RoleService$Stub$$ExternalSyntheticLambda1;

    invoke-direct {v3, v0}, Lcom/android/role/RoleService$Stub$$ExternalSyntheticLambda1;-><init>(Lcom/android/permission/jarjar/com/android/internal/infra/AndroidFuture;)V

    invoke-direct {v8, v3}, Landroid/os/RemoteCallback;-><init>(Landroid/os/RemoteCallback$OnResultListener;)V

    .line 1147
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v9

    if-eqz p1, :cond_47

    .line 1150
    :try_start_3a
    const-string v4, "android.app.role.BROWSER"

    const/4 v6, 0x0

    move-object v3, p0

    move-object v5, p1

    move v7, p2

    invoke-virtual/range {v3 .. v8}, Lcom/android/role/RoleService$Stub;->addRoleHolderAsUser(Ljava/lang/String;Ljava/lang/String;IILandroid/os/RemoteCallback;)V

    goto :goto_4f

    :catchall_44
    move-exception v0

    move-object p0, v0

    goto :goto_74

    :cond_47
    move-object v3, p0

    move-object v5, p1

    move v7, p2

    .line 1152
    const-string p0, "android.app.role.BROWSER"

    invoke-virtual {v3, p0, v2, v7, v8}, Lcom/android/role/RoleService$Stub;->clearRoleHoldersAsUser(Ljava/lang/String;IILandroid/os/RemoteCallback;)V
    :try_end_4f
    .catchall {:try_start_3a .. :try_end_4f} :catchall_44

    .line 1155
    :goto_4f
    :try_start_4f
    sget-object p0, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 p1, 0x5

    invoke-virtual {v0, p1, p2, p0}, Ljava/util/concurrent/CompletableFuture;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;
    :try_end_56
    .catch Ljava/lang/InterruptedException; {:try_start_4f .. :try_end_56} :catch_5b
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_4f .. :try_end_56} :catch_5b
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_4f .. :try_end_56} :catch_5b
    .catchall {:try_start_4f .. :try_end_56} :catchall_44

    .line 1161
    invoke-static {v9, v10}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    const/4 p0, 0x1

    return p0

    :catch_5b
    move-exception v0

    move-object p0, v0

    .line 1157
    :try_start_5d
    invoke-static {}, Lcom/android/role/RoleService;->-$$Nest$sfgetLOG_TAG()Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_70
    .catchall {:try_start_5d .. :try_end_70} :catchall_44

    .line 1161
    invoke-static {v9, v10}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return v2

    :goto_74
    invoke-static {v9, v10}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1162
    throw p0
.end method

.method public setBypassingRoleQualification(Z)V
    .registers 6

    .line 938
    iget-object v0, p0, Lcom/android/role/RoleService$Stub;->this$0:Lcom/android/role/RoleService;

    invoke-virtual {v0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "android.permission.BYPASS_ROLE_QUALIFICATION"

    const-string v2, "setBypassingRoleQualification"

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 941
    iget-object v0, p0, Lcom/android/role/RoleService$Stub;->this$0:Lcom/android/role/RoleService;

    invoke-static {v0}, Lcom/android/role/RoleService;->-$$Nest$fgetmLock(Lcom/android/role/RoleService;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 942
    :try_start_14
    iget-object v1, p0, Lcom/android/role/RoleService$Stub;->this$0:Lcom/android/role/RoleService;

    invoke-static {v1}, Lcom/android/role/RoleService;->-$$Nest$fgetmBypassingRoleQualification(Lcom/android/role/RoleService;)Z

    move-result v1

    if-ne v1, p1, :cond_20

    .line 943
    monitor-exit v0

    return-void

    :catchall_1e
    move-exception p0

    goto :goto_46

    .line 945
    :cond_20
    iget-object v1, p0, Lcom/android/role/RoleService$Stub;->this$0:Lcom/android/role/RoleService;

    invoke-static {v1, p1}, Lcom/android/role/RoleService;->-$$Nest$fputmBypassingRoleQualification(Lcom/android/role/RoleService;Z)V

    .line 947
    iget-object v1, p0, Lcom/android/role/RoleService$Stub;->this$0:Lcom/android/role/RoleService;

    invoke-static {v1}, Lcom/android/role/RoleService;->-$$Nest$fgetmUserStates(Lcom/android/role/RoleService;)Landroid/util/SparseArray;

    move-result-object v1

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_30
    if-ge v2, v1, :cond_44

    .line 949
    iget-object v3, p0, Lcom/android/role/RoleService$Stub;->this$0:Lcom/android/role/RoleService;

    invoke-static {v3}, Lcom/android/role/RoleService;->-$$Nest$fgetmUserStates(Lcom/android/role/RoleService;)Landroid/util/SparseArray;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/role/RoleUserState;

    .line 951
    invoke-virtual {v3, p1}, Lcom/android/role/RoleUserState;->setBypassingRoleQualification(Z)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_30

    .line 953
    :cond_44
    monitor-exit v0

    return-void

    :goto_46
    monitor-exit v0
    :try_end_47
    .catchall {:try_start_14 .. :try_end_47} :catchall_1e

    throw p0
.end method

.method public setDefaultApplicationAsUser(Ljava/lang/String;Ljava/lang/String;IILandroid/os/RemoteCallback;)V
    .registers 10

    .line 807
    invoke-static {}, Lcom/android/permission/jarjar/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result v0

    const-string v1, "This API is only available on Android 34 and above"

    invoke-static {v0, v1}, Lcom/android/permission/jarjar/com/android/internal/util/Preconditions;->checkState(ZLjava/lang/String;)V

    .line 809
    iget-object v0, p0, Lcom/android/role/RoleService$Stub;->this$0:Lcom/android/role/RoleService;

    invoke-virtual {v0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/android/role/RoleService;->-$$Nest$smisProfileGroupExclusiveRole(Ljava/lang/String;Landroid/content/Context;)Z

    move-result v0

    .line 810
    iget-object v1, p0, Lcom/android/role/RoleService$Stub;->this$0:Lcom/android/role/RoleService;

    .line 811
    invoke-virtual {v1}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v1

    const/4 v2, 0x0

    .line 810
    const-string v3, "setDefaultApplicationAsUser"

    invoke-static {p4, v2, v0, v3, v1}, Lcom/android/permission/util/UserUtils;->enforceCrossUserPermission(IZZLjava/lang/String;Landroid/content/Context;)V

    .line 812
    iget-object v0, p0, Lcom/android/role/RoleService$Stub;->this$0:Lcom/android/role/RoleService;

    invoke-virtual {v0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {p4, v0}, Lcom/android/permission/util/UserUtils;->isUserExistent(ILandroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_46

    .line 813
    invoke-static {}, Lcom/android/role/RoleService;->-$$Nest$sfgetLOG_TAG()Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "user "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " does not exist"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 817
    :cond_46
    iget-object v0, p0, Lcom/android/role/RoleService$Stub;->this$0:Lcom/android/role/RoleService;

    invoke-virtual {v0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "android.permission.MANAGE_DEFAULT_APPLICATIONS"

    invoke-virtual {v0, v1, v3}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 820
    const-string v0, "roleName cannot be null or empty"

    invoke-static {p1, v0}, Lcom/android/permission/jarjar/com/android/internal/util/Preconditions;->checkStringNotEmpty(Ljava/lang/CharSequence;Ljava/lang/Object;)Ljava/lang/CharSequence;

    .line 821
    invoke-static {}, Lcom/android/role/RoleService;->-$$Nest$sfgetDEFAULT_APPLICATION_ROLES()[Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/android/permission/jarjar/com/android/internal/util/Preconditions;->checkArgumentIsSupported([Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 822
    const-string v0, "callback cannot be null"

    invoke-static {p5, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 824
    iget-object p0, p0, Lcom/android/role/RoleService$Stub;->this$0:Lcom/android/role/RoleService;

    invoke-static {p0, p4}, Lcom/android/role/RoleService;->-$$Nest$mgetOrCreateController(Lcom/android/role/RoleService;I)Lcom/android/role/RoleController;

    move-result-object p0

    if-eqz p2, :cond_6e

    .line 826
    invoke-interface {p0, p1, p2, p3, p5}, Lcom/android/role/RoleController;->onAddRoleHolder(Ljava/lang/String;Ljava/lang/String;ILandroid/os/RemoteCallback;)V

    return-void

    .line 828
    :cond_6e
    invoke-interface {p0, p1, p3, p5}, Lcom/android/role/RoleController;->onClearRoleHolders(Ljava/lang/String;ILandroid/os/RemoteCallback;)V

    return-void
.end method

.method public setDefaultHoldersForTestAsUser(Ljava/lang/String;Ljava/util/List;I)V
    .registers 7

    .line 1274
    invoke-static {}, Lcom/android/role/controller/util/RoleFlags;->isProfileGroupExclusivityAvailable()Z

    move-result v0

    const-string v1, "setDefaultHoldersForTest not available"

    invoke-static {v0, v1}, Lcom/android/permission/jarjar/com/android/internal/util/Preconditions;->checkState(ZLjava/lang/String;)V

    .line 1276
    iget-object v0, p0, Lcom/android/role/RoleService$Stub;->this$0:Lcom/android/role/RoleService;

    invoke-virtual {v0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "android.permission.MANAGE_ROLE_HOLDERS"

    const-string v2, "setDefaultHoldersForTest"

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 1278
    const-string v0, "roleName cannot be null or empty"

    invoke-static {p1, v0}, Lcom/android/permission/jarjar/com/android/internal/util/Preconditions;->checkStringNotEmpty(Ljava/lang/CharSequence;Ljava/lang/Object;)Ljava/lang/CharSequence;

    .line 1279
    invoke-static {}, Lcom/android/role/RoleService;->-$$Nest$sfgetTEST_ROLES()[Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/android/permission/jarjar/com/android/internal/util/Preconditions;->checkArgumentIsSupported([Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 1280
    const-string v0, "packageNames cannot be null"

    invoke-static {p2, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 1282
    iget-object p0, p0, Lcom/android/role/RoleService$Stub;->this$0:Lcom/android/role/RoleService;

    invoke-static {p0, p3}, Lcom/android/role/RoleService;->-$$Nest$mgetOrCreateUserState(Lcom/android/role/RoleService;I)Lcom/android/role/RoleUserState;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/android/role/RoleUserState;->setDefaultHoldersForTest(Ljava/lang/String;Ljava/util/List;)V

    return-void
.end method

.method public setRoleFallbackEnabledAsUser(Ljava/lang/String;ZI)V
    .registers 7

    .line 978
    iget-object v0, p0, Lcom/android/role/RoleService$Stub;->this$0:Lcom/android/role/RoleService;

    .line 980
    invoke-virtual {v0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x0

    .line 978
    const-string v2, "setRoleFallbackEnabledAsUser"

    invoke-static {p3, v1, v1, v2, v0}, Lcom/android/permission/util/UserUtils;->enforceCrossUserPermission(IZZLjava/lang/String;Landroid/content/Context;)V

    .line 981
    iget-object v0, p0, Lcom/android/role/RoleService$Stub;->this$0:Lcom/android/role/RoleService;

    invoke-virtual {v0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {p3, v0}, Lcom/android/permission/util/UserUtils;->isUserExistent(ILandroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_33

    .line 982
    invoke-static {}, Lcom/android/role/RoleService;->-$$Nest$sfgetLOG_TAG()Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "user "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " does not exist"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 986
    :cond_33
    iget-object v0, p0, Lcom/android/role/RoleService$Stub;->this$0:Lcom/android/role/RoleService;

    invoke-virtual {v0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "android.permission.MANAGE_ROLE_HOLDERS"

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 989
    const-string v0, "roleName cannot be null or empty"

    invoke-static {p1, v0}, Lcom/android/permission/jarjar/com/android/internal/util/Preconditions;->checkStringNotEmpty(Ljava/lang/CharSequence;Ljava/lang/Object;)Ljava/lang/CharSequence;

    .line 991
    iget-object p0, p0, Lcom/android/role/RoleService$Stub;->this$0:Lcom/android/role/RoleService;

    invoke-static {p0, p3}, Lcom/android/role/RoleService;->-$$Nest$mgetOrCreateUserState(Lcom/android/role/RoleService;I)Lcom/android/role/RoleUserState;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/android/role/RoleUserState;->setFallbackEnabled(Ljava/lang/String;Z)V

    return-void
.end method

.method public setRoleNamesFromControllerAsUser(Ljava/util/List;I)V
    .registers 6

    .line 997
    iget-object v0, p0, Lcom/android/role/RoleService$Stub;->this$0:Lcom/android/role/RoleService;

    .line 999
    invoke-virtual {v0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x0

    .line 997
    const-string v2, "setRoleNamesFromControllerAsUser"

    invoke-static {p2, v1, v1, v2, v0}, Lcom/android/permission/util/UserUtils;->enforceCrossUserPermission(IZZLjava/lang/String;Landroid/content/Context;)V

    .line 1000
    iget-object v0, p0, Lcom/android/role/RoleService$Stub;->this$0:Lcom/android/role/RoleService;

    invoke-virtual {v0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {p2, v0}, Lcom/android/permission/util/UserUtils;->isUserExistent(ILandroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_33

    .line 1001
    invoke-static {}, Lcom/android/role/RoleService;->-$$Nest$sfgetLOG_TAG()Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "user "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " does not exist"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1005
    :cond_33
    iget-object v0, p0, Lcom/android/role/RoleService$Stub;->this$0:Lcom/android/role/RoleService;

    invoke-virtual {v0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "com.android.permissioncontroller.permission.MANAGE_ROLES_FROM_CONTROLLER"

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 1009
    const-string v0, "roleNames cannot be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 1011
    iget-object p0, p0, Lcom/android/role/RoleService$Stub;->this$0:Lcom/android/role/RoleService;

    invoke-static {p0, p2}, Lcom/android/role/RoleService;->-$$Nest$mgetOrCreateUserState(Lcom/android/role/RoleService;I)Lcom/android/role/RoleUserState;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/android/role/RoleUserState;->setRoleNames(Ljava/util/List;)V

    return-void
.end method

.method public setRoleVisibleForTestAsUser(Ljava/lang/String;ZI)V
    .registers 7

    .line 1300
    invoke-static {}, Lcom/android/role/controller/util/RoleFlags;->isProfileGroupExclusivityAvailable()Z

    move-result v0

    const-string v1, "setRoleVisibleForTest not available"

    invoke-static {v0, v1}, Lcom/android/permission/jarjar/com/android/internal/util/Preconditions;->checkState(ZLjava/lang/String;)V

    .line 1302
    iget-object v0, p0, Lcom/android/role/RoleService$Stub;->this$0:Lcom/android/role/RoleService;

    invoke-virtual {v0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "android.permission.MANAGE_ROLE_HOLDERS"

    const-string v2, "setRoleVisibleForTest"

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 1304
    const-string v0, "roleName cannot be null or empty"

    invoke-static {p1, v0}, Lcom/android/permission/jarjar/com/android/internal/util/Preconditions;->checkStringNotEmpty(Ljava/lang/CharSequence;Ljava/lang/Object;)Ljava/lang/CharSequence;

    .line 1305
    invoke-static {}, Lcom/android/role/RoleService;->-$$Nest$sfgetTEST_ROLES()[Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/android/permission/jarjar/com/android/internal/util/Preconditions;->checkArgumentIsSupported([Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 1307
    iget-object p0, p0, Lcom/android/role/RoleService$Stub;->this$0:Lcom/android/role/RoleService;

    invoke-static {p0, p3}, Lcom/android/role/RoleService;->-$$Nest$mgetOrCreateUserState(Lcom/android/role/RoleService;I)Lcom/android/role/RoleUserState;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/android/role/RoleUserState;->setRoleVisibleForTest(Ljava/lang/String;Z)V

    return-void
.end method
