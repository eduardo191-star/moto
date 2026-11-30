.class public Lcom/android/commands/monkey/MonkeyPermissionEvent;
.super Lcom/android/commands/monkey/MonkeyEvent;
.source "MonkeyPermissionEvent.java"


# instance fields
.field private mPermissionInfo:Landroid/content/pm/PermissionInfo;

.field private mPkg:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Landroid/content/pm/PermissionInfo;)V
    .registers 4
    .param p1, "pkg"    # Ljava/lang/String;
    .param p2, "permissionInfo"    # Landroid/content/pm/PermissionInfo;

    .line 35
    const/4 v0, 0x7

    invoke-direct {p0, v0}, Lcom/android/commands/monkey/MonkeyEvent;-><init>(I)V

    .line 36
    iput-object p1, p0, Lcom/android/commands/monkey/MonkeyPermissionEvent;->mPkg:Ljava/lang/String;

    .line 37
    iput-object p2, p0, Lcom/android/commands/monkey/MonkeyPermissionEvent;->mPermissionInfo:Landroid/content/pm/PermissionInfo;

    .line 38
    return-void
.end method


# virtual methods
.method public injectEvent(Landroid/view/IWindowManager;Landroid/app/IActivityManager;I)I
    .registers 18
    .param p1, "iwm"    # Landroid/view/IWindowManager;
    .param p2, "iam"    # Landroid/app/IActivityManager;
    .param p3, "verbose"    # I

    .line 42
    move-object v1, p0

    invoke-static {}, Landroid/app/AppGlobals;->getPackageManager()Landroid/content/pm/IPackageManager;

    move-result-object v2

    .line 43
    .local v2, "packageManager":Landroid/content/pm/IPackageManager;
    invoke-static {}, Landroid/app/AppGlobals;->getPermissionManager()Landroid/permission/IPermissionManager;

    move-result-object v9

    .line 44
    .local v9, "permissionManager":Landroid/permission/IPermissionManager;
    invoke-static {}, Landroid/app/ActivityManager;->getCurrentUser()I

    move-result v10

    .line 47
    .local v10, "currentUser":I
    const/4 v11, -0x1

    :try_start_e
    iget-object v0, v1, Lcom/android/commands/monkey/MonkeyPermissionEvent;->mPermissionInfo:Landroid/content/pm/PermissionInfo;

    iget-object v0, v0, Landroid/content/pm/PermissionInfo;->name:Ljava/lang/String;

    iget-object v3, v1, Lcom/android/commands/monkey/MonkeyPermissionEvent;->mPkg:Ljava/lang/String;

    invoke-interface {v2, v0, v3, v10}, Landroid/content/pm/IPackageManager;->checkPermission(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v0

    .line 48
    .local v0, "perm":I
    const/4 v12, 0x1

    if-ne v0, v11, :cond_1d

    move v3, v12

    goto :goto_1e

    :cond_1d
    const/4 v3, 0x0

    :goto_1e
    move v13, v3

    .line 50
    .local v13, "grant":Z
    sget-object v3, Lcom/android/commands/monkey/Logger;->out:Lcom/android/commands/monkey/Logger;

    const-string v4, ":Permission %s %s to package %s"

    .line 51
    if-eqz v13, :cond_28

    const-string v5, "grant"

    goto :goto_2a

    :cond_28
    const-string v5, "revoke"

    :goto_2a
    iget-object v6, v1, Lcom/android/commands/monkey/MonkeyPermissionEvent;->mPermissionInfo:Landroid/content/pm/PermissionInfo;

    iget-object v6, v6, Landroid/content/pm/PermissionInfo;->name:Ljava/lang/String;

    iget-object v7, v1, Lcom/android/commands/monkey/MonkeyPermissionEvent;->mPkg:Ljava/lang/String;

    filled-new-array {v5, v6, v7}, [Ljava/lang/Object;

    move-result-object v5

    .line 50
    invoke-static {v4, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/android/commands/monkey/Logger;->println(Ljava/lang/String;)V

    .line 52
    if-eqz v13, :cond_49

    .line 53
    iget-object v3, v1, Lcom/android/commands/monkey/MonkeyPermissionEvent;->mPkg:Ljava/lang/String;

    iget-object v4, v1, Lcom/android/commands/monkey/MonkeyPermissionEvent;->mPermissionInfo:Landroid/content/pm/PermissionInfo;

    iget-object v4, v4, Landroid/content/pm/PermissionInfo;->name:Ljava/lang/String;

    const-string v5, "default:0"

    invoke-interface {v9, v3, v4, v5, v10}, Landroid/permission/IPermissionManager;->grantRuntimePermission(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    goto :goto_57

    .line 56
    :cond_49
    iget-object v4, v1, Lcom/android/commands/monkey/MonkeyPermissionEvent;->mPkg:Ljava/lang/String;

    iget-object v3, v1, Lcom/android/commands/monkey/MonkeyPermissionEvent;->mPermissionInfo:Landroid/content/pm/PermissionInfo;

    iget-object v5, v3, Landroid/content/pm/PermissionInfo;->name:Ljava/lang/String;

    const-string v6, "default:0"

    const/4 v8, 0x0

    move-object v3, v9

    move v7, v10

    invoke-interface/range {v3 .. v8}, Landroid/permission/IPermissionManager;->revokeRuntimePermission(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V
    :try_end_57
    .catch Landroid/os/RemoteException; {:try_start_e .. :try_end_57} :catch_58

    .line 59
    :goto_57
    return v12

    .line 60
    .end local v0    # "perm":I
    .end local v13    # "grant":Z
    :catch_58
    move-exception v0

    .line 61
    .local v0, "re":Landroid/os/RemoteException;
    return v11
.end method
