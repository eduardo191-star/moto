.class Lcom/motorola/server/security/securevault/ProfilePolicy;
.super Lcom/motorola/server/security/securevault/BasePolicy;
.source "ProfilePolicy.java"


# direct methods
.method public static synthetic $r8$lambda$1SymXkZTaeTHCn96bRqgvoQpyRY(Lcom/motorola/server/security/securevault/ProfilePolicy;Landroid/content/ComponentName;I)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/motorola/server/security/securevault/ProfilePolicy;->lambda$setupVaultProfileUserWithAccount$1(Landroid/content/ComponentName;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$ACTGr6FdD5nY8K-Y6Sjq6Ra3D5M(Lcom/motorola/server/security/securevault/ProfilePolicy;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/ProfilePolicy;->lambda$removeVaultProfileUser$3()V

    return-void
.end method

.method public static synthetic $r8$lambda$Y6wUAkhzmF9R5GcSu3YAUzBr8_Y(Lcom/motorola/server/security/securevault/BasePolicy;)V
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/motorola/server/security/securevault/ProfilePolicy;->lambda$removeVaultProfileUser$2(Lcom/motorola/server/security/securevault/BasePolicy;)V

    return-void
.end method

.method public static synthetic $r8$lambda$_M9RsxtUPWXQwHFe7EqMLE57YDw(Lcom/motorola/server/security/securevault/ProfilePolicy;Ljava/lang/String;I)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/motorola/server/security/securevault/ProfilePolicy;->lambda$enablePackage$4(Ljava/lang/String;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$h-kaREisdg1m1N8-gvMy3eIMcRo(Landroid/content/pm/UserInfo;Lcom/motorola/server/security/securevault/BasePolicy;)V
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/motorola/server/security/securevault/ProfilePolicy;->lambda$setupVaultProfileUserWithAccount$0(Landroid/content/pm/UserInfo;Lcom/motorola/server/security/securevault/BasePolicy;)V

    return-void
.end method

.method public static synthetic $r8$lambda$xT1SZzW6ReEqaunJ51_8jRTYPaA(Lcom/motorola/server/security/securevault/ProfilePolicy;ILcom/motorola/server/security/securevault/UserBroadcastBlockingReceiver;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/motorola/server/security/securevault/ProfilePolicy;->lambda$startUser$5(ILcom/motorola/server/security/securevault/UserBroadcastBlockingReceiver;)V

    return-void
.end method

.method constructor <init>()V
    .registers 1

    .line 38
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/BasePolicy;-><init>()V

    return-void
.end method

.method private enableAdminAndSetProfileOwner(IILandroid/content/ComponentName;)Z
    .registers 4

    .line 133
    invoke-direct {p0, p1, p2, p3}, Lcom/motorola/server/security/securevault/ProfilePolicy;->enableAndSetActiveAdmin(IILandroid/content/ComponentName;)V

    .line 134
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/Injector;->getDevicePolicyManager()Landroid/app/admin/DevicePolicyManager;

    move-result-object p0

    invoke-virtual {p0, p3, p1}, Landroid/app/admin/DevicePolicyManager;->setProfileOwner(Landroid/content/ComponentName;I)Z

    move-result p0

    return p0
.end method

.method private enableAndSetActiveAdmin(IILandroid/content/ComponentName;)V
    .registers 5

    .line 144
    invoke-virtual {p3}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v0

    .line 145
    invoke-direct {p0, v0, p2}, Lcom/motorola/server/security/securevault/ProfilePolicy;->enablePackage(Ljava/lang/String;I)V

    .line 146
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/Injector;->getDevicePolicyManager()Landroid/app/admin/DevicePolicyManager;

    move-result-object p0

    const/4 p2, 0x1

    invoke-virtual {p0, p3, p2, p1}, Landroid/app/admin/DevicePolicyManager;->setActiveAdmin(Landroid/content/ComponentName;ZI)V

    return-void
.end method

.method private enablePackage(Ljava/lang/String;I)V
    .registers 4

    .line 150
    new-instance v0, Lcom/motorola/server/security/securevault/ProfilePolicy$$ExternalSyntheticLambda5;

    invoke-direct {v0, p0, p1, p2}, Lcom/motorola/server/security/securevault/ProfilePolicy$$ExternalSyntheticLambda5;-><init>(Lcom/motorola/server/security/securevault/ProfilePolicy;Ljava/lang/String;I)V

    invoke-static {v0}, Lcom/motorola/server/security/securevault/invoker/SafeInvoker;->invoke(Lcom/motorola/server/security/securevault/invoker/CallableWithVoidReturn;)V

    return-void
.end method

.method private installExistingAdminPackage(ILjava/lang/String;)I
    .registers 3

    .line 139
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/Injector;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    invoke-virtual {p0, p2, p1}, Landroid/content/pm/PackageManager;->installExistingPackageAsUser(Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method private synthetic lambda$enablePackage$4(Ljava/lang/String;I)V
    .registers 10

    .line 151
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getIPackageManager()Landroid/content/pm/IPackageManager;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Landroid/content/pm/IPackageManager;->getApplicationEnabledSetting(Ljava/lang/String;I)I

    move-result v0

    if-eqz v0, :cond_2c

    const/4 v1, 0x1

    if-eq v0, v1, :cond_2c

    .line 155
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getIPackageManager()Landroid/content/pm/IPackageManager;

    move-result-object v1

    .line 160
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/Injector;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v6

    const/4 v3, 0x0

    const/4 v4, 0x1

    move-object v2, p1

    move v5, p2

    .line 155
    invoke-interface/range {v1 .. v6}, Landroid/content/pm/IPackageManager;->setApplicationEnabledSetting(Ljava/lang/String;IIILjava/lang/String;)V

    :cond_2c
    return-void
.end method

.method private static synthetic lambda$removeVaultProfileUser$2(Lcom/motorola/server/security/securevault/BasePolicy;)V
    .registers 1

    .line 111
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->onProfileRemoved()V

    return-void
.end method

.method private synthetic lambda$removeVaultProfileUser$3()V
    .registers 2

    .line 110
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/ProfilePolicy;->removeVaultProfileUserInternal()V

    .line 111
    new-instance v0, Lcom/motorola/server/security/securevault/ProfilePolicy$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Lcom/motorola/server/security/securevault/ProfilePolicy$$ExternalSyntheticLambda2;-><init>()V

    invoke-virtual {p0, v0}, Lcom/motorola/server/security/securevault/BasePolicy;->forAllPolicies(Ljava/util/function/Consumer;)V

    .line 112
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/ProfilePolicy;->resetVaultProfile()V

    return-void
.end method

.method private static synthetic lambda$setupVaultProfileUserWithAccount$0(Landroid/content/pm/UserInfo;Lcom/motorola/server/security/securevault/BasePolicy;)V
    .registers 2

    .line 102
    iget p0, p0, Landroid/content/pm/UserInfo;->id:I

    invoke-virtual {p1, p0}, Lcom/motorola/server/security/securevault/BasePolicy;->onProfileCreated(I)V

    return-void
.end method

.method private synthetic lambda$setupVaultProfileUserWithAccount$1(Landroid/content/ComponentName;I)V
    .registers 12

    .line 67
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getUserManager()Landroid/os/UserManager;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/motorola/server/security/securevault/utils/Utils;->getVaultProfileUserId(Landroid/os/UserManager;I)I

    move-result v0

    if-ltz v0, :cond_17

    .line 68
    const-string v0, "vault profile already set up."

    invoke-virtual {p0, v0}, Lcom/motorola/server/security/securevault/BasePolicy;->slogd(Ljava/lang/String;)V

    .line 69
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/ProfilePolicy;->removeVaultProfileUserInternal()V

    .line 71
    :cond_17
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 72
    invoke-static {p1, v0}, Lcom/motorola/server/security/securevault/utils/Utils;->getNonRequiredApps(Landroid/content/ComponentName;Landroid/content/pm/PackageManager;)Ljava/util/Set;

    move-result-object v0

    .line 73
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v2

    invoke-virtual {v2}, Lcom/motorola/server/security/securevault/Injector;->getUserManager()Landroid/os/UserManager;

    move-result-object v3

    .line 77
    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v2

    new-array v2, v2, [Ljava/lang/String;

    invoke-interface {v0, v2}, Ljava/util/Set;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    move-object v8, v0

    check-cast v8, [Ljava/lang/String;

    .line 73
    const-string v4, "Vault Profile"

    const-string v5, "com.motorola.usertype.profile.VAULT"

    const/16 v6, 0x40

    move v7, p2

    invoke-virtual/range {v3 .. v8}, Landroid/os/UserManager;->createProfileForUserEvenWhenDisallowed(Ljava/lang/String;Ljava/lang/String;II[Ljava/lang/String;)Landroid/content/pm/UserInfo;

    move-result-object v0

    .line 78
    const-string v2, "SecureVault"

    if-nez v0, :cond_51

    .line 79
    const-string p0, "couldn\'t create user."

    invoke-static {v2, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 85
    :cond_51
    :try_start_51
    iget v3, v0, Landroid/content/pm/UserInfo;->id:I

    invoke-virtual {p1}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v3, v4}, Lcom/motorola/server/security/securevault/ProfilePolicy;->installExistingAdminPackage(ILjava/lang/String;)I
    :try_end_5a
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_51 .. :try_end_5a} :catch_af

    .line 94
    iget v1, v0, Landroid/content/pm/UserInfo;->id:I

    invoke-direct {p0, v1, p2, p1}, Lcom/motorola/server/security/securevault/ProfilePolicy;->enableAdminAndSetProfileOwner(IILandroid/content/ComponentName;)Z

    .line 95
    iget p1, v0, Landroid/content/pm/UserInfo;->id:I

    invoke-direct {p0, p1}, Lcom/motorola/server/security/securevault/ProfilePolicy;->setUserSetupComplete(I)V

    .line 96
    iget p1, v0, Landroid/content/pm/UserInfo;->id:I

    invoke-direct {p0, p1}, Lcom/motorola/server/security/securevault/ProfilePolicy;->startUser(I)V

    .line 97
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object p1

    invoke-virtual {p1}, Lcom/motorola/server/security/securevault/Injector;->getUserManager()Landroid/os/UserManager;

    move-result-object p1

    iget p2, v0, Landroid/content/pm/UserInfo;->id:I

    invoke-virtual {p1, p2}, Landroid/os/UserManager;->setUserEnabled(I)V

    .line 98
    new-instance p1, Landroid/content/Intent;

    const-string p2, "com.motorola.securevault.action.VAULT_PROFILE_ADDED"

    invoke-direct {p1, p2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 99
    iget p2, v0, Landroid/content/pm/UserInfo;->id:I

    invoke-static {p2}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object p2

    const-string v1, "android.intent.extra.USER"

    invoke-virtual {p1, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 100
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object p2

    invoke-virtual {p2}, Lcom/motorola/server/security/securevault/Injector;->getContext()Landroid/content/Context;

    move-result-object p2

    iget v1, v0, Landroid/content/pm/UserInfo;->id:I

    invoke-static {v1}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object v1

    invoke-virtual {p2, p1, v1}, Landroid/content/Context;->sendBroadcastAsUser(Landroid/content/Intent;Landroid/os/UserHandle;)V

    .line 101
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object p1

    invoke-virtual {p1}, Lcom/motorola/server/security/securevault/Injector;->getLockPatternUtils()Lcom/android/internal/widget/LockPatternUtils;

    move-result-object p1

    iget p2, v0, Landroid/content/pm/UserInfo;->id:I

    invoke-virtual {p1, p2}, Lcom/android/internal/widget/LockPatternUtils;->userPresent(I)V

    .line 102
    new-instance p1, Lcom/motorola/server/security/securevault/ProfilePolicy$$ExternalSyntheticLambda3;

    invoke-direct {p1, v0}, Lcom/motorola/server/security/securevault/ProfilePolicy$$ExternalSyntheticLambda3;-><init>(Landroid/content/pm/UserInfo;)V

    invoke-virtual {p0, p1}, Lcom/motorola/server/security/securevault/BasePolicy;->forAllPolicies(Ljava/util/function/Consumer;)V

    return-void

    :catch_af
    move-exception p0

    .line 87
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    .line 89
    invoke-virtual {p1}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {p1, p2, v1}, [Ljava/lang/Object;

    move-result-object p1

    .line 87
    const-string p2, "Failed to install existing package %s for user %d with result code %d"

    invoke-static {v0, p2, p1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 90
    invoke-static {v2, p1, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method private synthetic lambda$startUser$5(ILcom/motorola/server/security/securevault/UserBroadcastBlockingReceiver;)V
    .registers 4

    .line 176
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getActivityManagerInternal()Landroid/app/ActivityManagerInternal;

    move-result-object v0

    .line 177
    invoke-virtual {v0, p1}, Landroid/app/ActivityManagerInternal;->startProfileEvenWhenDisabled(I)Z

    move-result p1

    if-eqz p1, :cond_1f

    .line 178
    const-string p1, "starting vault profile user.."

    invoke-virtual {p0, p1}, Lcom/motorola/server/security/securevault/BasePolicy;->slogd(Ljava/lang/String;)V

    .line 179
    invoke-virtual {p2}, Lcom/motorola/server/security/securevault/UserBroadcastBlockingReceiver;->waitBroadcast()Z

    move-result p1

    if-eqz p1, :cond_1f

    .line 180
    const-string p1, "vault profile user startup complete.."

    invoke-virtual {p0, p1}, Lcom/motorola/server/security/securevault/BasePolicy;->slogd(Ljava/lang/String;)V

    return-void

    .line 184
    :cond_1f
    const-string p1, "cannot start vault profile user.."

    invoke-virtual {p0, p1}, Lcom/motorola/server/security/securevault/BasePolicy;->slogd(Ljava/lang/String;)V

    return-void
.end method

.method private removeVaultProfileUserInternal()V
    .registers 10

    .line 117
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getUserManager()Landroid/os/UserManager;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/motorola/server/security/securevault/utils/Utils;->getVaultProfileUserId(Landroid/os/UserManager;I)I

    move-result v0

    if-gez v0, :cond_10

    return-void

    .line 121
    :cond_10
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v1

    invoke-virtual {v1}, Lcom/motorola/server/security/securevault/Injector;->getUserManager()Landroid/os/UserManager;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/os/UserManager;->getUserInfo(I)Landroid/content/pm/UserInfo;

    move-result-object v1

    .line 122
    invoke-virtual {v1}, Landroid/content/pm/UserInfo;->getUserHandle()Landroid/os/UserHandle;

    move-result-object v1

    .line 124
    new-instance v8, Lcom/motorola/server/security/securevault/UserBroadcastBlockingReceiver;

    const-string v2, "android.intent.action.ACTION_SHUTDOWN"

    invoke-direct {v8, v2, v0}, Lcom/motorola/server/security/securevault/UserBroadcastBlockingReceiver;-><init>(Ljava/lang/String;I)V

    .line 125
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v3

    invoke-virtual {v3}, Lcom/motorola/server/security/securevault/Injector;->getContext()Landroid/content/Context;

    move-result-object v3

    new-instance v4, Landroid/os/UserHandle;

    invoke-direct {v4, v0}, Landroid/os/UserHandle;-><init>(I)V

    new-instance v5, Landroid/content/IntentFilter;

    invoke-direct {v5, v2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v2, v3

    move-object v3, v8

    invoke-virtual/range {v2 .. v7}, Landroid/content/Context;->registerReceiverAsUser(Landroid/content/BroadcastReceiver;Landroid/os/UserHandle;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    .line 127
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/Injector;->getUserManager()Landroid/os/UserManager;

    move-result-object p0

    invoke-virtual {v1}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/os/UserManager;->removeUserEvenWhenDisallowed(I)Z

    .line 128
    invoke-virtual {v8}, Lcom/motorola/server/security/securevault/UserBroadcastBlockingReceiver;->waitBroadcast()Z

    return-void
.end method

.method private resetVaultProfile()V
    .registers 2

    .line 191
    const-string v0, "Reseting Vault Profile persistencies..."

    invoke-virtual {p0, v0}, Lcom/motorola/server/security/securevault/BasePolicy;->slogd(Ljava/lang/String;)V

    .line 192
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getPersistenceController()Lcom/motorola/server/security/securevault/PersistenceController;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/PersistenceController;->resetToDefaults()V

    .line 193
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getPersistenceController()Lcom/motorola/server/security/securevault/PersistenceController;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/PersistenceController;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/motorola/server/security/securevault/BasePolicy;->slogd(Ljava/lang/String;)V

    return-void
.end method

.method private setUserSetupComplete(I)V
    .registers 4

    .line 167
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/Injector;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v0, "user_setup_complete"

    const/4 v1, 0x1

    .line 166
    invoke-static {p0, v0, v1, p1}, Landroid/provider/Settings$Secure;->putIntForUser(Landroid/content/ContentResolver;Ljava/lang/String;II)Z

    return-void
.end method

.method private startUser(I)V
    .registers 9

    .line 171
    new-instance v6, Lcom/motorola/server/security/securevault/UserBroadcastBlockingReceiver;

    const-string v0, "android.intent.action.BOOT_COMPLETED"

    invoke-direct {v6, v0, p1}, Lcom/motorola/server/security/securevault/UserBroadcastBlockingReceiver;-><init>(Ljava/lang/String;I)V

    .line 173
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v1

    invoke-virtual {v1}, Lcom/motorola/server/security/securevault/Injector;->getContext()Landroid/content/Context;

    move-result-object v1

    new-instance v2, Landroid/os/UserHandle;

    invoke-direct {v2, p1}, Landroid/os/UserHandle;-><init>(I)V

    new-instance v3, Landroid/content/IntentFilter;

    invoke-direct {v3, v0}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v0, v1

    move-object v1, v6

    invoke-virtual/range {v0 .. v5}, Landroid/content/Context;->registerReceiverAsUser(Landroid/content/BroadcastReceiver;Landroid/os/UserHandle;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    .line 175
    new-instance v0, Lcom/motorola/server/security/securevault/ProfilePolicy$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0, p1, v6}, Lcom/motorola/server/security/securevault/ProfilePolicy$$ExternalSyntheticLambda4;-><init>(Lcom/motorola/server/security/securevault/ProfilePolicy;ILcom/motorola/server/security/securevault/UserBroadcastBlockingReceiver;)V

    invoke-static {v0}, Lcom/motorola/server/security/securevault/invoker/SafeInvoker;->invoke(Lcom/motorola/server/security/securevault/invoker/CallableWithVoidReturn;)V

    .line 186
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/Injector;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0, v6}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    return-void
.end method


# virtual methods
.method public getUid()I
    .registers 2

    .line 42
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/Injector;->getUserManager()Landroid/os/UserManager;

    move-result-object p0

    invoke-static {}, Lcom/motorola/server/security/securevault/utils/Utils;->getCurrentUserId()I

    move-result v0

    invoke-static {p0, v0}, Lcom/motorola/server/security/securevault/utils/Utils;->getVaultProfileUserId(Landroid/os/UserManager;I)I

    move-result p0

    return p0
.end method

.method public hasVaultProfile()Z
    .registers 1

    .line 46
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/Injector;->getAuthorizer()Lcom/motorola/server/security/securevault/Authorizer;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/Authorizer;->checkCaller()V

    .line 47
    invoke-static {}, Lcom/motorola/server/security/securevault/utils/Utils;->hasVaultProfile()Z

    move-result p0

    return p0
.end method

.method public hasVaultProfileWithPermission(Ljava/lang/String;)Z
    .registers 2

    .line 51
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/Injector;->getAuthorizer()Lcom/motorola/server/security/securevault/Authorizer;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/motorola/server/security/securevault/Authorizer;->checkCallerHasPermission(Ljava/lang/String;)V

    .line 52
    invoke-static {}, Lcom/motorola/server/security/securevault/utils/Utils;->hasVaultProfile()Z

    move-result p0

    return p0
.end method

.method public removeVaultProfileUser()V
    .registers 3

    .line 107
    const-string v0, "removeVaultProfileUser"

    invoke-virtual {p0, v0}, Lcom/motorola/server/security/securevault/BasePolicy;->slogd(Ljava/lang/String;)V

    .line 108
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getAuthorizer()Lcom/motorola/server/security/securevault/Authorizer;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/motorola/server/security/securevault/Authorizer;->checkCallerApp(I)V

    .line 109
    new-instance v0, Lcom/motorola/server/security/securevault/ProfilePolicy$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/motorola/server/security/securevault/ProfilePolicy$$ExternalSyntheticLambda1;-><init>(Lcom/motorola/server/security/securevault/ProfilePolicy;)V

    invoke-static {v0}, Lcom/motorola/server/security/securevault/invoker/SafeInvoker;->invokeWithClearCalling(Lcom/motorola/server/security/securevault/invoker/CallableWithVoidReturn;)V

    return-void
.end method

.method public setupVaultProfileUser(Landroid/content/ComponentName;)V
    .registers 3

    const/4 v0, 0x0

    .line 56
    invoke-virtual {p0, p1, v0}, Lcom/motorola/server/security/securevault/ProfilePolicy;->setupVaultProfileUserWithAccount(Landroid/content/ComponentName;Ljava/lang/String;)V

    return-void
.end method

.method public declared-synchronized setupVaultProfileUserWithAccount(Landroid/content/ComponentName;Ljava/lang/String;)V
    .registers 4

    monitor-enter p0

    .line 62
    :try_start_1
    const-string p2, "setupVaultProfileUserWithAccount"

    invoke-virtual {p0, p2}, Lcom/motorola/server/security/securevault/BasePolicy;->slogd(Ljava/lang/String;)V

    .line 63
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object p2

    invoke-virtual {p2}, Lcom/motorola/server/security/securevault/Injector;->getAuthorizer()Lcom/motorola/server/security/securevault/Authorizer;

    move-result-object p2

    const/4 v0, 0x1

    invoke-virtual {p2, v0}, Lcom/motorola/server/security/securevault/Authorizer;->checkCallerApp(I)V

    .line 65
    invoke-static {}, Lcom/motorola/server/security/securevault/utils/Utils;->getCurrentUserId()I

    move-result p2

    .line 66
    new-instance v0, Lcom/motorola/server/security/securevault/ProfilePolicy$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1, p2}, Lcom/motorola/server/security/securevault/ProfilePolicy$$ExternalSyntheticLambda0;-><init>(Lcom/motorola/server/security/securevault/ProfilePolicy;Landroid/content/ComponentName;I)V

    invoke-static {v0}, Lcom/motorola/server/security/securevault/invoker/SafeInvoker;->invokeWithClearCalling(Lcom/motorola/server/security/securevault/invoker/CallableWithVoidReturn;)V
    :try_end_1e
    .catchall {:try_start_1 .. :try_end_1e} :catchall_20

    .line 104
    monitor-exit p0

    return-void

    :catchall_20
    move-exception p1

    monitor-exit p0

    throw p1
.end method
