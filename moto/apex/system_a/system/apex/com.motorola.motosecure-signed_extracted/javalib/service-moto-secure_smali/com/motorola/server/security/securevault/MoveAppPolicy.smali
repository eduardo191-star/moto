.class public Lcom/motorola/server/security/securevault/MoveAppPolicy;
.super Lcom/motorola/server/security/securevault/BasePolicy;
.source "MoveAppPolicy.java"


# instance fields
.field private mAppPolicy:Lcom/motorola/server/security/securevault/AppPolicy;

.field private mEntryPointCustomizationPolicy:Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;

.field private mProfilePolicy:Lcom/motorola/server/security/securevault/ProfilePolicy;


# direct methods
.method public constructor <init>(Lcom/motorola/server/security/securevault/AppPolicy;Lcom/motorola/server/security/securevault/ProfilePolicy;Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;)V
    .registers 4

    .line 23
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/BasePolicy;-><init>()V

    .line 25
    iput-object p1, p0, Lcom/motorola/server/security/securevault/MoveAppPolicy;->mAppPolicy:Lcom/motorola/server/security/securevault/AppPolicy;

    .line 26
    iput-object p2, p0, Lcom/motorola/server/security/securevault/MoveAppPolicy;->mProfilePolicy:Lcom/motorola/server/security/securevault/ProfilePolicy;

    .line 27
    iput-object p3, p0, Lcom/motorola/server/security/securevault/MoveAppPolicy;->mEntryPointCustomizationPolicy:Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;

    return-void
.end method

.method private registerTransferToSecureFolderEvent()V
    .registers 4

    .line 49
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 51
    :try_start_4
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/Injector;->getPersistenceController()Lcom/motorola/server/security/securevault/PersistenceController;

    move-result-object p0

    const/4 v2, 0x4

    invoke-virtual {p0, v2}, Lcom/motorola/server/security/securevault/PersistenceController;->registerEventToCheckinAnalytics(I)V
    :try_end_10
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_10} :catch_10
    .catchall {:try_start_4 .. :try_end_10} :catchall_14

    .line 55
    :catch_10
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    goto :goto_19

    :catchall_14
    move-exception p0

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 56
    throw p0

    :goto_19
    return-void
.end method


# virtual methods
.method public addAppToFolder(Ljava/lang/String;Z)V
    .registers 4

    .line 41
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/MoveAppPolicy;->registerTransferToSecureFolderEvent()V

    .line 42
    iget-object v0, p0, Lcom/motorola/server/security/securevault/MoveAppPolicy;->mAppPolicy:Lcom/motorola/server/security/securevault/AppPolicy;

    invoke-virtual {v0, p1}, Lcom/motorola/server/security/securevault/AppPolicy;->installExistingPackageToVaultProfile(Ljava/lang/String;)V

    if-eqz p2, :cond_17

    .line 44
    iget-object p0, p0, Lcom/motorola/server/security/securevault/MoveAppPolicy;->mAppPolicy:Lcom/motorola/server/security/securevault/AppPolicy;

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/motorola/server/security/securevault/AppPolicy;->uninstallAppsFromPrimaryProfile(Ljava/util/List;)V

    :cond_17
    return-void
.end method

.method public canAppBeInstalled(Ljava/lang/String;)Z
    .registers 5

    .line 31
    iget-object v0, p0, Lcom/motorola/server/security/securevault/MoveAppPolicy;->mAppPolicy:Lcom/motorola/server/security/securevault/AppPolicy;

    invoke-virtual {v0, p1}, Lcom/motorola/server/security/securevault/AppPolicy;->isInstallAvailable(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_a

    return v1

    .line 33
    :cond_a
    iget-object v0, p0, Lcom/motorola/server/security/securevault/MoveAppPolicy;->mEntryPointCustomizationPolicy:Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;->isVaultAppDisabledOnMainUser()Z

    move-result v0

    if-eqz v0, :cond_13

    return v1

    .line 34
    :cond_13
    iget-object v0, p0, Lcom/motorola/server/security/securevault/MoveAppPolicy;->mProfilePolicy:Lcom/motorola/server/security/securevault/ProfilePolicy;

    const-string v2, "com.motorola.permission.READ_MOTO_SECURE_VAULT_PROVIDER"

    invoke-virtual {v0, v2}, Lcom/motorola/server/security/securevault/ProfilePolicy;->hasVaultProfileWithPermission(Ljava/lang/String;)Z

    move-result v0

    const/4 v2, 0x1

    if-nez v0, :cond_1f

    return v2

    .line 35
    :cond_1f
    iget-object v0, p0, Lcom/motorola/server/security/securevault/MoveAppPolicy;->mEntryPointCustomizationPolicy:Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/EntryPointCustomizationPolicy;->isStealthModeOn()Z

    move-result v0

    if-eqz v0, :cond_28

    return v1

    .line 37
    :cond_28
    iget-object p0, p0, Lcom/motorola/server/security/securevault/MoveAppPolicy;->mAppPolicy:Lcom/motorola/server/security/securevault/AppPolicy;

    invoke-virtual {p0, p1}, Lcom/motorola/server/security/securevault/AppPolicy;->isAppInstalledOnVault(Ljava/lang/String;)Z

    move-result p0

    xor-int/2addr p0, v2

    return p0
.end method
