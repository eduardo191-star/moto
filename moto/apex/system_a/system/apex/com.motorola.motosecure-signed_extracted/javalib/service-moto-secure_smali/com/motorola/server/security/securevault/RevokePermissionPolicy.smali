.class Lcom/motorola/server/security/securevault/RevokePermissionPolicy;
.super Lcom/motorola/server/security/securevault/BasePolicy;
.source "RevokePermissionPolicy.java"


# direct methods
.method constructor <init>()V
    .registers 1

    .line 20
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/BasePolicy;-><init>()V

    return-void
.end method

.method private revokeNearbyPermissions()V
    .registers 7

    .line 36
    new-instance v0, Lcom/motorola/server/security/securevault/RevokePermissionPolicy$1;

    invoke-direct {v0, p0}, Lcom/motorola/server/security/securevault/RevokePermissionPolicy$1;-><init>(Lcom/motorola/server/security/securevault/RevokePermissionPolicy;)V

    .line 45
    :try_start_5
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v1

    invoke-virtual {v1}, Lcom/motorola/server/security/securevault/Injector;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    .line 46
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/Injector;->getUserManager()Landroid/os/UserManager;

    move-result-object p0

    const/4 v2, 0x0

    invoke-static {p0, v2}, Lcom/motorola/server/security/securevault/utils/Utils;->getVaultProfileUserId(Landroid/os/UserManager;I)I

    move-result p0

    .line 47
    :goto_1e
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_3e

    .line 48
    const-string v3, "com.google.android.gms"

    .line 49
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-static {p0}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object v5

    .line 48
    invoke-virtual {v1, v3, v4, v5}, Landroid/content/pm/PackageManager;->revokeRuntimePermission(Ljava/lang/String;Ljava/lang/String;Landroid/os/UserHandle;)V
    :try_end_33
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_33} :catch_36

    add-int/lit8 v2, v2, 0x1

    goto :goto_1e

    :catch_36
    move-exception p0

    .line 52
    const-string v0, "SecureVault"

    const-string v1, "revokeNearbyPermissions"

    invoke-static {v0, v1, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_3e
    return-void
.end method


# virtual methods
.method public onBootPhase(I)V
    .registers 3

    const/16 v0, 0x3e8

    if-ne p1, v0, :cond_7

    .line 26
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/RevokePermissionPolicy;->revokeNearbyPermissions()V

    :cond_7
    return-void
.end method

.method protected onProfileCreated(I)V
    .registers 2

    .line 32
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/RevokePermissionPolicy;->revokeNearbyPermissions()V

    return-void
.end method
