.class Lcom/motorola/server/security/securevault/WifiBlockListPolicy;
.super Lcom/motorola/server/security/securevault/BasePolicy;
.source "WifiBlockListPolicy.java"


# instance fields
.field private mApplicationManager:Lcom/motorola/server/security/securevault/ApplicationManager;


# direct methods
.method public static synthetic $r8$lambda$8sUbM0KR401FmIiUS1qO3lIG7GI(Lcom/motorola/server/security/securevault/WifiBlockListPolicy;Z)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/server/security/securevault/WifiBlockListPolicy;->lambda$blockAllAppsOnUnsecureNetworksInternal$0(Z)V

    return-void
.end method

.method constructor <init>()V
    .registers 1

    .line 22
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/BasePolicy;-><init>()V

    return-void
.end method

.method private blockAllAppsOnUnsecureNetworksInternal(Z)V
    .registers 3

    .line 64
    new-instance v0, Lcom/motorola/server/security/securevault/WifiBlockListPolicy$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1}, Lcom/motorola/server/security/securevault/WifiBlockListPolicy$$ExternalSyntheticLambda0;-><init>(Lcom/motorola/server/security/securevault/WifiBlockListPolicy;Z)V

    invoke-static {v0}, Lcom/motorola/server/security/securevault/invoker/SafeInvoker;->invokeWithClearCalling(Lcom/motorola/server/security/securevault/invoker/CallableWithVoidReturn;)V

    return-void
.end method

.method private synthetic lambda$blockAllAppsOnUnsecureNetworksInternal$0(Z)V
    .registers 5

    .line 65
    iget-object v0, p0, Lcom/motorola/server/security/securevault/WifiBlockListPolicy;->mApplicationManager:Lcom/motorola/server/security/securevault/ApplicationManager;

    if-eqz v0, :cond_34

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getWiFiBlocklistController()Lcom/motorola/server/security/WiFiBlocklistController;

    move-result-object v0

    if-eqz v0, :cond_34

    .line 66
    iget-object v0, p0, Lcom/motorola/server/security/securevault/WifiBlockListPolicy;->mApplicationManager:Lcom/motorola/server/security/securevault/ApplicationManager;

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/ApplicationManager;->getUidsWithInternetPermissionGranted()Ljava/util/HashSet;

    move-result-object v0

    .line 67
    invoke-virtual {v0}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_18
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_34

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 68
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v2

    invoke-virtual {v2}, Lcom/motorola/server/security/securevault/Injector;->getWiFiBlocklistController()Lcom/motorola/server/security/WiFiBlocklistController;

    move-result-object v2

    invoke-virtual {v2, v1, p1}, Lcom/motorola/server/security/WiFiBlocklistController;->setBlockedStateForUid(IZ)V

    goto :goto_18

    :cond_34
    return-void
.end method

.method private resetBlockAllAppsOnUnsecureNetworks()V
    .registers 4

    const/4 v0, 0x0

    .line 103
    invoke-direct {p0, v0}, Lcom/motorola/server/security/securevault/WifiBlockListPolicy;->blockAllAppsOnUnsecureNetworksInternal(Z)V

    .line 104
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v1

    invoke-virtual {v1}, Lcom/motorola/server/security/securevault/Injector;->getPersistenceController()Lcom/motorola/server/security/securevault/PersistenceController;

    move-result-object v1

    const/4 v2, 0x7

    invoke-virtual {v1, v2, v0}, Lcom/motorola/server/security/securevault/PersistenceController;->put(IZ)Z

    const/4 v0, 0x0

    .line 105
    iput-object v0, p0, Lcom/motorola/server/security/securevault/WifiBlockListPolicy;->mApplicationManager:Lcom/motorola/server/security/securevault/ApplicationManager;

    return-void
.end method

.method private setApplicationManager(I)V
    .registers 5

    .line 59
    new-instance v0, Lcom/motorola/server/security/securevault/ApplicationManager;

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v1

    invoke-virtual {v1}, Lcom/motorola/server/security/securevault/Injector;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 60
    invoke-static {p1}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object p1

    const/4 v2, 0x0

    invoke-virtual {v1, p1, v2}, Landroid/content/Context;->createContextAsUser(Landroid/os/UserHandle;I)Landroid/content/Context;

    move-result-object p1

    invoke-direct {v0, p1}, Lcom/motorola/server/security/securevault/ApplicationManager;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/motorola/server/security/securevault/WifiBlockListPolicy;->mApplicationManager:Lcom/motorola/server/security/securevault/ApplicationManager;

    return-void
.end method

.method private trySetApplicationManager()V
    .registers 9

    .line 37
    const-string v0, "Vault profile not set yet"

    const-string v1, "SecureVault"

    const-string v2, "trySetApplicationManager()"

    invoke-virtual {p0, v2}, Lcom/motorola/server/security/securevault/BasePolicy;->slogd(Ljava/lang/String;)V

    .line 38
    invoke-static {}, Lcom/motorola/server/security/securevault/utils/Utils;->getCurrentUserId()I

    move-result v2

    .line 39
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v3

    const/4 v5, 0x0

    .line 41
    :try_start_12
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v6

    invoke-virtual {v6}, Lcom/motorola/server/security/securevault/Injector;->getUserManager()Landroid/os/UserManager;

    move-result-object v6

    invoke-static {v6, v2}, Lcom/motorola/server/security/securevault/utils/Utils;->getVaultProfileUserId(Landroid/os/UserManager;I)I

    move-result v2

    if-ltz v2, :cond_3c

    .line 43
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "vault profile id: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v1, v6}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 44
    invoke-direct {p0, v2}, Lcom/motorola/server/security/securevault/WifiBlockListPolicy;->setApplicationManager(I)V

    goto :goto_41

    :catchall_38
    move-exception p0

    goto :goto_4c

    :catch_3a
    move-exception v2

    goto :goto_45

    .line 46
    :cond_3c
    iput-object v5, p0, Lcom/motorola/server/security/securevault/WifiBlockListPolicy;->mApplicationManager:Lcom/motorola/server/security/securevault/ApplicationManager;

    .line 47
    invoke-static {v1, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_41
    .catch Ljava/lang/Exception; {:try_start_12 .. :try_end_41} :catch_3a
    .catchall {:try_start_12 .. :try_end_41} :catchall_38

    .line 54
    :goto_41
    invoke-static {v3, v4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    goto :goto_4b

    .line 51
    :goto_45
    :try_start_45
    iput-object v5, p0, Lcom/motorola/server/security/securevault/WifiBlockListPolicy;->mApplicationManager:Lcom/motorola/server/security/securevault/ApplicationManager;

    .line 52
    invoke-static {v1, v0, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_4a
    .catchall {:try_start_45 .. :try_end_4a} :catchall_38

    goto :goto_41

    :goto_4b
    return-void

    .line 54
    :goto_4c
    invoke-static {v3, v4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 55
    throw p0
.end method


# virtual methods
.method public blockAllAppsOnUnsecureNetworks(Z)V
    .registers 4

    .line 75
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getAuthorizer()Lcom/motorola/server/security/securevault/Authorizer;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/motorola/server/security/securevault/Authorizer;->checkCallerApp(I)V

    .line 76
    invoke-direct {p0, p1}, Lcom/motorola/server/security/securevault/WifiBlockListPolicy;->blockAllAppsOnUnsecureNetworksInternal(Z)V

    return-void
.end method

.method public handleLockedBootBroadcast()V
    .registers 1

    .line 81
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/WifiBlockListPolicy;->trySetApplicationManager()V

    return-void
.end method

.method public handlePackageAddedOrRemoved(Ljava/lang/String;Ljava/lang/String;I)V
    .registers 6

    .line 85
    const-string v0, "android.intent.action.PACKAGE_REMOVED"

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x7

    if-eqz v0, :cond_38

    .line 86
    iget-object p1, p0, Lcom/motorola/server/security/securevault/WifiBlockListPolicy;->mApplicationManager:Lcom/motorola/server/security/securevault/ApplicationManager;

    if-eqz p1, :cond_6e

    invoke-virtual {p1, p3}, Lcom/motorola/server/security/securevault/ApplicationManager;->appRemoved(I)Z

    move-result p1

    if-eqz p1, :cond_6e

    .line 87
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object p1

    invoke-virtual {p1}, Lcom/motorola/server/security/securevault/Injector;->getPersistenceController()Lcom/motorola/server/security/securevault/PersistenceController;

    move-result-object p1

    invoke-virtual {p1, v1}, Lcom/motorola/server/security/securevault/PersistenceController;->getBoolean(I)Z

    move-result p1

    if-eqz p1, :cond_6e

    .line 88
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object p1

    invoke-virtual {p1}, Lcom/motorola/server/security/securevault/Injector;->getWiFiBlocklistController()Lcom/motorola/server/security/WiFiBlocklistController;

    move-result-object p1

    if-eqz p1, :cond_6e

    .line 89
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/Injector;->getWiFiBlocklistController()Lcom/motorola/server/security/WiFiBlocklistController;

    move-result-object p0

    const/4 p1, 0x0

    invoke-virtual {p0, p3, p1}, Lcom/motorola/server/security/WiFiBlocklistController;->setBlockedStateForUid(IZ)V

    goto :goto_6e

    .line 92
    :cond_38
    const-string v0, "android.intent.action.PACKAGE_ADDED"

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_6e

    .line 93
    iget-object p1, p0, Lcom/motorola/server/security/securevault/WifiBlockListPolicy;->mApplicationManager:Lcom/motorola/server/security/securevault/ApplicationManager;

    if-eqz p1, :cond_6e

    invoke-virtual {p1, p2}, Lcom/motorola/server/security/securevault/ApplicationManager;->appAdded(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_6e

    .line 94
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object p1

    invoke-virtual {p1}, Lcom/motorola/server/security/securevault/Injector;->getPersistenceController()Lcom/motorola/server/security/securevault/PersistenceController;

    move-result-object p1

    invoke-virtual {p1, v1}, Lcom/motorola/server/security/securevault/PersistenceController;->getBoolean(I)Z

    move-result p1

    if-eqz p1, :cond_6e

    .line 95
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object p1

    invoke-virtual {p1}, Lcom/motorola/server/security/securevault/Injector;->getWiFiBlocklistController()Lcom/motorola/server/security/WiFiBlocklistController;

    move-result-object p1

    if-eqz p1, :cond_6e

    .line 96
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/Injector;->getWiFiBlocklistController()Lcom/motorola/server/security/WiFiBlocklistController;

    move-result-object p0

    const/4 p1, 0x1

    invoke-virtual {p0, p3, p1}, Lcom/motorola/server/security/WiFiBlocklistController;->setBlockedStateForUid(IZ)V

    :cond_6e
    :goto_6e
    return-void
.end method

.method protected onProfileCreated(I)V
    .registers 2

    .line 28
    invoke-direct {p0, p1}, Lcom/motorola/server/security/securevault/WifiBlockListPolicy;->setApplicationManager(I)V

    return-void
.end method

.method protected onProfileRemoved()V
    .registers 1

    .line 33
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/WifiBlockListPolicy;->resetBlockAllAppsOnUnsecureNetworks()V

    return-void
.end method
