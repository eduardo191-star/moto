.class Lcom/motorola/server/security/securevault/AppPolicy;
.super Lcom/motorola/server/security/securevault/BasePolicy;
.source "AppPolicy.java"


# instance fields
.field private mAddAppBlocklist:Ljava/util/List;

.field private mNotAllowedAppsToInstall:Ljava/util/List;


# direct methods
.method public static synthetic $r8$lambda$0CdpgZlMAxzpr0nWP7e7u5peEIU(Ljava/lang/String;Landroid/content/Context;)V
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/motorola/server/security/securevault/AppPolicy;->lambda$installExistingPackageToVaultProfile$5(Ljava/lang/String;Landroid/content/Context;)V

    return-void
.end method

.method public static synthetic $r8$lambda$2QBxqFCYRHGm2a595a_I__HaXEw(Lcom/motorola/server/security/securevault/AppPolicy;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/AppPolicy;->lambda$maybeInstallVaultInManagedProfile$11()V

    return-void
.end method

.method public static synthetic $r8$lambda$39bCK4YnU1sHpGNCEhk3jUgCYMI(Lcom/motorola/server/security/securevault/AppPolicy;Landroid/content/Context;)Ljava/util/List;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/server/security/securevault/AppPolicy;->lambda$getAvailableAppsToVaultProfile$1(Landroid/content/Context;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$75-jdxa2aNrswZdgTqeN-2iZX8w(Ljava/lang/String;Landroid/content/Context;)V
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/motorola/server/security/securevault/AppPolicy;->lambda$uninstallAppInVaultProfile$6(Ljava/lang/String;Landroid/content/Context;)V

    return-void
.end method

.method public static synthetic $r8$lambda$BVdBPkjqGt6JQhmZgiujMRb8q3M(Landroid/content/Context;)Ljava/util/List;
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/motorola/server/security/securevault/AppPolicy;->lambda$getVaultProfileActivityInfos$4(Landroid/content/Context;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$M9Zpni1PW58G99Rw1Wg62fKBtpw(Lcom/motorola/server/security/securevault/AppPolicy;Landroid/content/pm/PackageManager;Ljava/lang/String;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/motorola/server/security/securevault/AppPolicy;->lambda$uninstallPackageInVaultContext$10(Landroid/content/pm/PackageManager;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$Mf8nZlHJmGj3A3h7LBjrulNjf9w(Landroid/content/Context;)Ljava/util/List;
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/motorola/server/security/securevault/AppPolicy;->lambda$getVaultProfileAppsUnchecked$3(Landroid/content/Context;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$Sgg7x6iNzIOue0FxuJ2ABsSjTeg(Landroid/content/Context;)Ljava/util/List;
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/motorola/server/security/securevault/AppPolicy;->lambda$getInstalledAppsOnVault$9(Landroid/content/Context;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$VPOZedYYN_v2n3Kf6eTCWWZzXPM(Lcom/motorola/server/security/securevault/AppPolicy;Ljava/util/List;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/server/security/securevault/AppPolicy;->lambda$uninstallAppsFromPrimaryProfile$7(Ljava/util/List;)V

    return-void
.end method

.method public static synthetic $r8$lambda$ktRq1bVbYqdXK0xNgcSWEay2ZAU(Lcom/motorola/server/security/securevault/AppPolicy;Ljava/lang/String;)Landroid/content/pm/ApplicationInfo;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/server/security/securevault/AppPolicy;->lambda$getAppInfo$8(Ljava/lang/String;)Landroid/content/pm/ApplicationInfo;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$szRj1lYEt4QCmJAj9nt8nTStrQk(Ljava/util/List;Landroid/content/pm/ApplicationInfo;)Z
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/motorola/server/security/securevault/AppPolicy;->lambda$getAvailableAppsToVaultProfile$0(Ljava/util/List;Landroid/content/pm/ApplicationInfo;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$uGTg1WmPnpUj2YKZCZq2s3jPj_g(Lcom/motorola/server/security/securevault/AppPolicy;Landroid/content/Context;)Ljava/util/List;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/server/security/securevault/AppPolicy;->lambda$getMainUserApps$2(Landroid/content/Context;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mmaybeUninstallPackageInVaultContext(Lcom/motorola/server/security/securevault/AppPolicy;Ljava/lang/String;Landroid/content/pm/PackageManager;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/motorola/server/security/securevault/AppPolicy;->maybeUninstallPackageInVaultContext(Ljava/lang/String;Landroid/content/pm/PackageManager;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mremoveNotAllowedApps(Lcom/motorola/server/security/securevault/AppPolicy;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/server/security/securevault/AppPolicy;->removeNotAllowedApps(I)V

    return-void
.end method

.method constructor <init>()V
    .registers 2

    .line 42
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/BasePolicy;-><init>()V

    .line 45
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/motorola/server/security/securevault/AppPolicy;->mNotAllowedAppsToInstall:Ljava/util/List;

    .line 46
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/motorola/server/security/securevault/AppPolicy;->mAddAppBlocklist:Ljava/util/List;

    return-void
.end method

.method private getAppInfo(Ljava/lang/String;)Landroid/content/pm/ApplicationInfo;
    .registers 3

    .line 175
    new-instance v0, Lcom/motorola/server/security/securevault/AppPolicy$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0, p1}, Lcom/motorola/server/security/securevault/AppPolicy$$ExternalSyntheticLambda3;-><init>(Lcom/motorola/server/security/securevault/AppPolicy;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/motorola/server/security/securevault/invoker/SafeInvoker;->invoke(Lcom/motorola/server/security/securevault/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/content/pm/ApplicationInfo;

    return-object p0
.end method

.method private getInstalledAppsOnVault()Ljava/util/List;
    .registers 3

    .line 183
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/Injector;->getUserManager()Landroid/os/UserManager;

    move-result-object p0

    new-instance v1, Lcom/motorola/server/security/securevault/AppPolicy$$ExternalSyntheticLambda5;

    invoke-direct {v1}, Lcom/motorola/server/security/securevault/AppPolicy$$ExternalSyntheticLambda5;-><init>()V

    .line 182
    invoke-static {v0, p0, v1}, Lcom/motorola/server/security/securevault/invoker/SafeInvoker;->invokeInVaultProfileContextReturnable(Landroid/content/Context;Landroid/os/UserManager;Lcom/motorola/server/security/securevault/invoker/CallableContext;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    return-object p0
.end method

.method private getManagedUserHandle()Landroid/os/UserHandle;
    .registers 6

    .line 292
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 293
    invoke-static {}, Landroid/os/UserHandle;->myUserId()I

    move-result v2

    .line 294
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v3

    invoke-virtual {v3}, Lcom/motorola/server/security/securevault/Injector;->getUserManager()Landroid/os/UserManager;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/os/UserManager;->getProfiles(I)Ljava/util/List;

    move-result-object v2

    .line 297
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_18
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2f

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/content/pm/UserInfo;

    .line 298
    invoke-virtual {v3}, Landroid/content/pm/UserInfo;->isManagedProfile()Z

    move-result v4

    if-eqz v4, :cond_18

    .line 299
    invoke-virtual {v3}, Landroid/content/pm/UserInfo;->getUserHandle()Landroid/os/UserHandle;

    move-result-object v2

    goto :goto_30

    :cond_2f
    const/4 v2, 0x0

    .line 304
    :goto_30
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 305
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "managedUserHandle: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/motorola/server/security/securevault/BasePolicy;->slogd(Ljava/lang/String;)V

    return-object v2
.end method

.method private getVaultProfileAppsUnchecked()Ljava/util/List;
    .registers 3

    .line 82
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/Injector;->getUserManager()Landroid/os/UserManager;

    move-result-object p0

    new-instance v1, Lcom/motorola/server/security/securevault/AppPolicy$$ExternalSyntheticLambda1;

    invoke-direct {v1}, Lcom/motorola/server/security/securevault/AppPolicy$$ExternalSyntheticLambda1;-><init>()V

    .line 81
    invoke-static {v0, p0, v1}, Lcom/motorola/server/security/securevault/invoker/SafeInvoker;->invokeInVaultProfileContextReturnable(Landroid/content/Context;Landroid/os/UserManager;Lcom/motorola/server/security/securevault/invoker/CallableContext;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    return-object p0
.end method

.method private isAppAvailableOnMainUser(Ljava/lang/String;)Z
    .registers 2

    .line 170
    invoke-direct {p0, p1}, Lcom/motorola/server/security/securevault/AppPolicy;->getAppInfo(Ljava/lang/String;)Landroid/content/pm/ApplicationInfo;

    move-result-object p0

    if-nez p0, :cond_8

    const/4 p0, 0x0

    goto :goto_a

    .line 171
    :cond_8
    iget-boolean p0, p0, Landroid/content/pm/ApplicationInfo;->enabled:Z

    :goto_a
    return p0
.end method

.method private isAppOnInstallBlocklist(Ljava/lang/String;)Z
    .registers 3

    .line 191
    iget-object v0, p0, Lcom/motorola/server/security/securevault/AppPolicy;->mNotAllowedAppsToInstall:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_13

    iget-object p0, p0, Lcom/motorola/server/security/securevault/AppPolicy;->mAddAppBlocklist:Ljava/util/List;

    .line 192
    invoke-interface {p0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_11

    goto :goto_13

    :cond_11
    const/4 p0, 0x0

    goto :goto_14

    :cond_13
    :goto_13
    const/4 p0, 0x1

    :goto_14
    return p0
.end method

.method private synthetic lambda$getAppInfo$8(Ljava/lang/String;)Landroid/content/pm/ApplicationInfo;
    .registers 3

    .line 176
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/Injector;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    const/4 v0, 0x0

    .line 177
    invoke-virtual {p0, p1, v0}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object p0

    return-object p0
.end method

.method private static synthetic lambda$getAvailableAppsToVaultProfile$0(Ljava/util/List;Landroid/content/pm/ApplicationInfo;)Z
    .registers 2

    .line 57
    invoke-static {p0, p1}, Lcom/motorola/server/security/securevault/utils/Utils;->isInAppList(Ljava/util/List;Landroid/content/pm/ApplicationInfo;)Z

    move-result p0

    return p0
.end method

.method private synthetic lambda$getAvailableAppsToVaultProfile$1(Landroid/content/Context;)Ljava/util/List;
    .registers 3

    .line 53
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/Injector;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    .line 54
    invoke-static {p0}, Lcom/motorola/server/security/securevault/utils/Utils;->getLaunchableApps(Landroid/content/pm/PackageManager;)Ljava/util/List;

    move-result-object p0

    .line 55
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p1

    const/4 v0, 0x0

    .line 56
    invoke-virtual {p1, v0}, Landroid/content/pm/PackageManager;->getInstalledApplications(I)Ljava/util/List;

    move-result-object p1

    .line 57
    new-instance v0, Lcom/motorola/server/security/securevault/AppPolicy$$ExternalSyntheticLambda9;

    invoke-direct {v0, p1}, Lcom/motorola/server/security/securevault/AppPolicy$$ExternalSyntheticLambda9;-><init>(Ljava/util/List;)V

    invoke-interface {p0, v0}, Ljava/util/List;->removeIf(Ljava/util/function/Predicate;)Z

    return-object p0
.end method

.method private static synthetic lambda$getInstalledAppsOnVault$9(Landroid/content/Context;)Ljava/util/List;
    .registers 1

    .line 185
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    .line 186
    invoke-static {p0}, Lcom/motorola/server/security/securevault/utils/Utils;->getInstalledAppsOnVault(Landroid/content/pm/PackageManager;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$getMainUserApps$2(Landroid/content/Context;)Ljava/util/List;
    .registers 2

    .line 67
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/Injector;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    .line 68
    invoke-static {p0}, Lcom/motorola/server/security/securevault/utils/Utils;->getLaunchableApps(Landroid/content/pm/PackageManager;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private static synthetic lambda$getVaultProfileActivityInfos$4(Landroid/content/Context;)Ljava/util/List;
    .registers 1

    .line 95
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    .line 96
    invoke-static {p0}, Lcom/motorola/server/security/securevault/utils/Utils;->getLaunchableActivityInfos(Landroid/content/pm/PackageManager;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private static synthetic lambda$getVaultProfileAppsUnchecked$3(Landroid/content/Context;)Ljava/util/List;
    .registers 1

    .line 84
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    .line 85
    invoke-static {p0}, Lcom/motorola/server/security/securevault/utils/Utils;->getLaunchableApps(Landroid/content/pm/PackageManager;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private static synthetic lambda$installExistingPackageToVaultProfile$5(Ljava/lang/String;Landroid/content/Context;)V
    .registers 4

    .line 106
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p1

    .line 107
    invoke-virtual {p1}, Landroid/content/pm/PackageManager;->getPackageInstaller()Landroid/content/pm/PackageInstaller;

    move-result-object p1

    const/4 v0, 0x4

    const/4 v1, 0x0

    .line 108
    invoke-virtual {p1, p0, v0, v1}, Landroid/content/pm/PackageInstaller;->installExistingPackage(Ljava/lang/String;ILandroid/content/IntentSender;)V

    return-void
.end method

.method private synthetic lambda$maybeInstallVaultInManagedProfile$11()V
    .registers 6

    .line 312
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/AppPolicy;->getManagedUserHandle()Landroid/os/UserHandle;

    move-result-object v0

    if-nez v0, :cond_7

    return-void

    .line 314
    :cond_7
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v1

    invoke-virtual {v1}, Lcom/motorola/server/security/securevault/Injector;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    const/4 v2, 0x0

    .line 315
    invoke-virtual {v0}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v3

    invoke-virtual {v1, v2, v3}, Landroid/content/pm/PackageManager;->getInstalledPackagesAsUser(II)Ljava/util/List;

    move-result-object v2

    .line 316
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_20
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const-string v4, "com.motorola.securevault"

    if-eqz v3, :cond_39

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/content/pm/PackageInfo;

    if-eqz v3, :cond_20

    .line 317
    iget-object v3, v3, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v4, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_20

    return-void

    .line 321
    :cond_39
    const-string v2, "Installing secure vault in managed profile"

    invoke-virtual {p0, v2}, Lcom/motorola/server/security/securevault/BasePolicy;->slogd(Ljava/lang/String;)V

    .line 322
    invoke-virtual {v0}, Landroid/os/UserHandle;->getIdentifier()I

    move-result p0

    invoke-virtual {v1, v4, p0}, Landroid/content/pm/PackageManager;->installExistingPackageAsUser(Ljava/lang/String;I)I

    return-void
.end method

.method private static synthetic lambda$uninstallAppInVaultProfile$6(Ljava/lang/String;Landroid/content/Context;)V
    .registers 6

    .line 119
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p1

    .line 120
    invoke-virtual {p1}, Landroid/content/pm/PackageManager;->getPackageInstaller()Landroid/content/pm/PackageInstaller;

    move-result-object v0

    const/4 v1, 0x0

    .line 121
    invoke-virtual {p1, p0, v1}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object p0

    .line 122
    new-instance p1, Lcom/motorola/server/security/securevault/AppPolicy$LocalIntentReceiver;

    const/4 v2, 0x0

    invoke-direct {p1, v2}, Lcom/motorola/server/security/securevault/AppPolicy$LocalIntentReceiver;-><init>(Lcom/motorola/server/security/securevault/AppPolicy$LocalIntentReceiver-IA;)V

    .line 124
    iget v2, p0, Landroid/content/pm/ApplicationInfo;->flags:I

    and-int/lit8 v2, v2, 0x1

    if-eqz v2, :cond_1a

    const/4 v1, 0x4

    .line 127
    :cond_1a
    new-instance v2, Landroid/content/pm/VersionedPackage;

    iget-object v3, p0, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    iget p0, p0, Landroid/content/pm/ApplicationInfo;->versionCode:I

    invoke-direct {v2, v3, p0}, Landroid/content/pm/VersionedPackage;-><init>(Ljava/lang/String;I)V

    .line 128
    invoke-virtual {p1}, Lcom/motorola/server/security/securevault/AppPolicy$LocalIntentReceiver;->getIntentSender()Landroid/content/IntentSender;

    move-result-object p0

    .line 127
    invoke-virtual {v0, v2, v1, p0}, Landroid/content/pm/PackageInstaller;->uninstall(Landroid/content/pm/VersionedPackage;ILandroid/content/IntentSender;)V

    return-void
.end method

.method private synthetic lambda$uninstallAppsFromPrimaryProfile$7(Ljava/util/List;)V
    .registers 8

    .line 137
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/Injector;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    .line 138
    invoke-virtual {p0}, Landroid/content/pm/PackageManager;->getPackageInstaller()Landroid/content/pm/PackageInstaller;

    move-result-object v0

    .line 139
    new-instance v1, Lcom/motorola/server/security/securevault/AppPolicy$LocalIntentReceiver;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lcom/motorola/server/security/securevault/AppPolicy$LocalIntentReceiver;-><init>(Lcom/motorola/server/security/securevault/AppPolicy$LocalIntentReceiver-IA;)V

    .line 140
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1a
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_43

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    const/4 v3, 0x0

    .line 141
    invoke-virtual {p0, v2, v3}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v2

    .line 142
    iget v4, v2, Landroid/content/pm/ApplicationInfo;->flags:I

    const/4 v5, 0x1

    and-int/2addr v4, v5

    if-ne v4, v5, :cond_32

    goto :goto_1a

    .line 145
    :cond_32
    new-instance v4, Landroid/content/pm/VersionedPackage;

    iget-object v5, v2, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    iget v2, v2, Landroid/content/pm/ApplicationInfo;->versionCode:I

    invoke-direct {v4, v5, v2}, Landroid/content/pm/VersionedPackage;-><init>(Ljava/lang/String;I)V

    .line 146
    invoke-virtual {v1}, Lcom/motorola/server/security/securevault/AppPolicy$LocalIntentReceiver;->getIntentSender()Landroid/content/IntentSender;

    move-result-object v2

    .line 145
    invoke-virtual {v0, v4, v3, v2}, Landroid/content/pm/PackageInstaller;->uninstall(Landroid/content/pm/VersionedPackage;ILandroid/content/IntentSender;)V

    goto :goto_1a

    :cond_43
    return-void
.end method

.method private synthetic lambda$uninstallPackageInVaultContext$10(Landroid/content/pm/PackageManager;Ljava/lang/String;)V
    .registers 7

    .line 203
    invoke-virtual {p1}, Landroid/content/pm/PackageManager;->getPackageInstaller()Landroid/content/pm/PackageInstaller;

    const/4 v0, 0x0

    .line 206
    :try_start_4
    invoke-virtual {p1, p2, v0}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object p1
    :try_end_8
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_4 .. :try_end_8} :catch_3c

    .line 211
    new-instance p2, Lcom/motorola/server/security/securevault/AppPolicy$LocalIntentReceiver;

    const/4 v1, 0x0

    invoke-direct {p2, v1}, Lcom/motorola/server/security/securevault/AppPolicy$LocalIntentReceiver;-><init>(Lcom/motorola/server/security/securevault/AppPolicy$LocalIntentReceiver-IA;)V

    .line 213
    iget p2, p1, Landroid/content/pm/ApplicationInfo;->flags:I

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_16

    const/4 p2, 0x4

    goto :goto_17

    :cond_16
    move p2, v0

    .line 216
    :goto_17
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v1

    invoke-virtual {v1}, Lcom/motorola/server/security/securevault/Injector;->getUserManager()Landroid/os/UserManager;

    move-result-object v1

    invoke-static {v1, v0}, Lcom/motorola/server/security/securevault/utils/Utils;->getVaultProfileUserId(Landroid/os/UserManager;I)I

    move-result v0

    .line 217
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v1

    invoke-virtual {v1}, Lcom/motorola/server/security/securevault/Injector;->getIPackageManager()Landroid/content/pm/IPackageManager;

    move-result-object v1

    new-instance v2, Landroid/content/pm/VersionedPackage;

    iget-object v3, p1, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    iget p1, p1, Landroid/content/pm/ApplicationInfo;->versionCode:I

    invoke-direct {v2, v3, p1}, Landroid/content/pm/VersionedPackage;-><init>(Ljava/lang/String;I)V

    new-instance p1, Lcom/motorola/server/security/securevault/AppPolicy$1;

    invoke-direct {p1, p0}, Lcom/motorola/server/security/securevault/AppPolicy$1;-><init>(Lcom/motorola/server/security/securevault/AppPolicy;)V

    invoke-interface {v1, v2, p1, v0, p2}, Landroid/content/pm/IPackageManager;->deletePackageVersioned(Landroid/content/pm/VersionedPackage;Landroid/content/pm/IPackageDeleteObserver2;II)V

    :catch_3c
    return-void
.end method

.method private maybeRemoveAppsInstalledByUpdate()V
    .registers 8

    .line 257
    const-string v0, "SecureVault"

    const-string v1, "maybeRemoveAppsInstalledByUpdate"

    invoke-static {v0, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 258
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getUserManager()Landroid/os/UserManager;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/motorola/server/security/securevault/utils/Utils;->getVaultProfileUserId(Landroid/os/UserManager;I)I

    move-result v0

    if-ltz v0, :cond_8e

    .line 260
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v2

    invoke-virtual {v2}, Lcom/motorola/server/security/securevault/Injector;->getSystemAppsSnapshot()Lcom/motorola/server/security/securevault/SystemAppsSnapshot;

    move-result-object v2

    invoke-virtual {v2}, Lcom/motorola/server/security/securevault/SystemAppsSnapshot;->hasSnapshot()Z

    move-result v2

    if-eqz v2, :cond_8e

    .line 261
    invoke-static {v0}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object v2

    .line 262
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v3

    invoke-virtual {v3}, Lcom/motorola/server/security/securevault/Injector;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3, v2, v1}, Landroid/content/Context;->createContextAsUser(Landroid/os/UserHandle;I)Landroid/content/Context;

    move-result-object v1

    .line 263
    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    .line 264
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v2

    invoke-virtual {v2}, Lcom/motorola/server/security/securevault/Injector;->getSystemAppsSnapshot()Lcom/motorola/server/security/securevault/SystemAppsSnapshot;

    move-result-object v2

    invoke-virtual {v2}, Lcom/motorola/server/security/securevault/SystemAppsSnapshot;->getSnapshot()Ljava/util/Set;

    move-result-object v2

    .line 265
    invoke-static {v1}, Lcom/motorola/server/security/securevault/utils/Utils;->getInstalledSystemApps(Landroid/content/pm/PackageManager;)Ljava/util/Set;

    move-result-object v3

    .line 266
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v4

    invoke-virtual {v4}, Lcom/motorola/server/security/securevault/Injector;->getDevicePolicyManager()Landroid/app/admin/DevicePolicyManager;

    move-result-object v4

    invoke-virtual {v4, v0}, Landroid/app/admin/DevicePolicyManager;->getProfileOwnerAsUser(I)Landroid/content/ComponentName;

    move-result-object v0

    .line 267
    invoke-static {v0, v1}, Lcom/motorola/server/security/securevault/utils/Utils;->getNonRequiredApps(Landroid/content/ComponentName;Landroid/content/pm/PackageManager;)Ljava/util/Set;

    move-result-object v0

    .line 268
    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_5c
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_8e

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 269
    invoke-interface {v2, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_6f

    goto :goto_5c

    .line 271
    :cond_6f
    invoke-interface {v0, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_76

    goto :goto_5c

    .line 273
    :cond_76
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Removing disallowed system app added by software update: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v5}, Lcom/motorola/server/security/securevault/BasePolicy;->slogd(Ljava/lang/String;)V

    .line 274
    invoke-direct {p0, v4, v1}, Lcom/motorola/server/security/securevault/AppPolicy;->uninstallPackageInVaultContext(Ljava/lang/String;Landroid/content/pm/PackageManager;)V

    goto :goto_5c

    :cond_8e
    return-void
.end method

.method private maybeUninstallPackageInVaultContext(Ljava/lang/String;Landroid/content/pm/PackageManager;)V
    .registers 4

    .line 196
    iget-object v0, p0, Lcom/motorola/server/security/securevault/AppPolicy;->mNotAllowedAppsToInstall:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 197
    invoke-direct {p0, p1, p2}, Lcom/motorola/server/security/securevault/AppPolicy;->uninstallPackageInVaultContext(Ljava/lang/String;Landroid/content/pm/PackageManager;)V

    :cond_b
    return-void
.end method

.method private removeNotAllowedApps(I)V
    .registers 4

    .line 248
    invoke-static {p1}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object p1

    .line 249
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/content/Context;->createContextAsUser(Landroid/os/UserHandle;I)Landroid/content/Context;

    move-result-object p1

    .line 250
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p1

    .line 251
    iget-object v0, p0, Lcom/motorola/server/security/securevault/AppPolicy;->mNotAllowedAppsToInstall:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 252
    invoke-direct {p0, v1, p1}, Lcom/motorola/server/security/securevault/AppPolicy;->maybeUninstallPackageInVaultContext(Ljava/lang/String;Landroid/content/pm/PackageManager;)V

    goto :goto_1b

    :cond_2b
    return-void
.end method

.method private uninstallPackageInVaultContext(Ljava/lang/String;Landroid/content/pm/PackageManager;)V
    .registers 4

    .line 202
    new-instance v0, Lcom/motorola/server/security/securevault/AppPolicy$$ExternalSyntheticLambda11;

    invoke-direct {v0, p0, p2, p1}, Lcom/motorola/server/security/securevault/AppPolicy$$ExternalSyntheticLambda11;-><init>(Lcom/motorola/server/security/securevault/AppPolicy;Landroid/content/pm/PackageManager;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/motorola/server/security/securevault/invoker/SafeInvoker;->invokeWithClearCalling(Lcom/motorola/server/security/securevault/invoker/CallableWithVoidReturn;)V

    return-void
.end method

.method private updateSystemAppsSnapshot()V
    .registers 5

    .line 281
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getUserManager()Landroid/os/UserManager;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/motorola/server/security/securevault/utils/Utils;->getVaultProfileUserId(Landroid/os/UserManager;I)I

    move-result v0

    if-ltz v0, :cond_35

    .line 283
    const-string v2, "SecureVault"

    const-string v3, "updateSystemAppsSnapshot"

    invoke-static {v2, v3}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 284
    invoke-static {v0}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object v0

    .line 285
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v2

    invoke-virtual {v2}, Lcom/motorola/server/security/securevault/Injector;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2, v0, v1}, Landroid/content/Context;->createContextAsUser(Landroid/os/UserHandle;I)Landroid/content/Context;

    move-result-object v0

    .line 286
    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 287
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/Injector;->getSystemAppsSnapshot()Lcom/motorola/server/security/securevault/SystemAppsSnapshot;

    move-result-object p0

    invoke-virtual {p0, v0}, Lcom/motorola/server/security/securevault/SystemAppsSnapshot;->takeNewSnapshot(Landroid/content/pm/PackageManager;)V

    :cond_35
    return-void
.end method


# virtual methods
.method public getAvailableAppsToVaultProfile()Ljava/util/List;
    .registers 4

    .line 49
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getAuthorizer()Lcom/motorola/server/security/securevault/Authorizer;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/motorola/server/security/securevault/Authorizer;->checkCallerApp(I)V

    .line 51
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v1

    invoke-virtual {v1}, Lcom/motorola/server/security/securevault/Injector;->getUserManager()Landroid/os/UserManager;

    move-result-object v1

    new-instance v2, Lcom/motorola/server/security/securevault/AppPolicy$$ExternalSyntheticLambda6;

    invoke-direct {v2, p0}, Lcom/motorola/server/security/securevault/AppPolicy$$ExternalSyntheticLambda6;-><init>(Lcom/motorola/server/security/securevault/AppPolicy;)V

    invoke-static {v0, v1, v2}, Lcom/motorola/server/security/securevault/invoker/SafeInvoker;->invokeInVaultProfileContextReturnable(Landroid/content/Context;Landroid/os/UserManager;Lcom/motorola/server/security/securevault/invoker/CallableContext;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    return-object p0
.end method

.method public getMainUserApps()Ljava/util/List;
    .registers 4

    .line 63
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getAuthorizer()Lcom/motorola/server/security/securevault/Authorizer;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/motorola/server/security/securevault/Authorizer;->checkCallerApp(I)V

    .line 65
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v1

    invoke-virtual {v1}, Lcom/motorola/server/security/securevault/Injector;->getUserManager()Landroid/os/UserManager;

    move-result-object v1

    new-instance v2, Lcom/motorola/server/security/securevault/AppPolicy$$ExternalSyntheticLambda8;

    invoke-direct {v2, p0}, Lcom/motorola/server/security/securevault/AppPolicy$$ExternalSyntheticLambda8;-><init>(Lcom/motorola/server/security/securevault/AppPolicy;)V

    invoke-static {v0, v1, v2}, Lcom/motorola/server/security/securevault/invoker/SafeInvoker;->invokeInVaultProfileContextReturnable(Landroid/content/Context;Landroid/os/UserManager;Lcom/motorola/server/security/securevault/invoker/CallableContext;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    return-object p0
.end method

.method public getVaultProfileActivityInfos()Ljava/util/List;
    .registers 3

    .line 90
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getAuthorizer()Lcom/motorola/server/security/securevault/Authorizer;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/motorola/server/security/securevault/Authorizer;->checkCallerApp(I)V

    .line 92
    invoke-static {}, Lcom/motorola/server/security/securevault/utils/Utils;->getCurrentUserId()I

    .line 93
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/Injector;->getUserManager()Landroid/os/UserManager;

    move-result-object p0

    new-instance v1, Lcom/motorola/server/security/securevault/AppPolicy$$ExternalSyntheticLambda7;

    invoke-direct {v1}, Lcom/motorola/server/security/securevault/AppPolicy$$ExternalSyntheticLambda7;-><init>()V

    invoke-static {v0, p0, v1}, Lcom/motorola/server/security/securevault/invoker/SafeInvoker;->invokeInVaultProfileContextReturnable(Landroid/content/Context;Landroid/os/UserManager;Lcom/motorola/server/security/securevault/invoker/CallableContext;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    return-object p0
.end method

.method public getVaultProfileApps()Ljava/util/List;
    .registers 3

    .line 74
    const-string v0, "getVaultProfileApps"

    invoke-virtual {p0, v0}, Lcom/motorola/server/security/securevault/BasePolicy;->slogd(Ljava/lang/String;)V

    .line 75
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getAuthorizer()Lcom/motorola/server/security/securevault/Authorizer;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/motorola/server/security/securevault/Authorizer;->checkCallerApp(I)V

    .line 77
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/AppPolicy;->getVaultProfileAppsUnchecked()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public handleLockedBootBroadcast()V
    .registers 2

    .line 327
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getSystemAppsSnapshot()Lcom/motorola/server/security/securevault/SystemAppsSnapshot;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/SystemAppsSnapshot;->hasSnapshot()Z

    move-result v0

    if-eqz v0, :cond_12

    .line 328
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/AppPolicy;->maybeRemoveAppsInstalledByUpdate()V

    goto :goto_15

    .line 330
    :cond_12
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/AppPolicy;->updateSystemAppsSnapshot()V

    :goto_15
    return-void
.end method

.method public handlePackageChanges(Landroid/content/Intent;Ljava/lang/String;Ljava/lang/String;IIZ)V
    .registers 12

    .line 335
    invoke-virtual {p2}, Ljava/lang/Object;->hashCode()I

    move-result v0

    const/4 v1, 0x3

    const/4 v2, 0x2

    const/4 v3, 0x1

    const/4 v4, 0x0

    sparse-switch v0, :sswitch_data_ac

    goto :goto_34

    :sswitch_c
    const-string v0, "android.intent.action.PACKAGE_ADDED"

    invoke-virtual {p2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_34

    move p2, v4

    goto :goto_35

    :sswitch_16
    const-string v0, "android.intent.action.PACKAGE_REMOVED"

    invoke-virtual {p2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_34

    move p2, v3

    goto :goto_35

    :sswitch_20
    const-string v0, "android.intent.action.PACKAGE_CHANGED"

    invoke-virtual {p2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_34

    move p2, v2

    goto :goto_35

    :sswitch_2a
    const-string v0, "android.intent.action.PACKAGE_REPLACED"

    invoke-virtual {p2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_34

    move p2, v1

    goto :goto_35

    :cond_34
    :goto_34
    const/4 p2, -0x1

    :goto_35
    const-string v0, "com.motorola.securevault"

    if-eqz p2, :cond_40

    if-eq p2, v3, :cond_40

    if-eq p2, v2, :cond_83

    if-eq p2, v1, :cond_83

    goto :goto_aa

    .line 338
    :cond_40
    invoke-virtual {p3, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_5b

    if-nez p5, :cond_5b

    if-eqz p6, :cond_5b

    .line 340
    new-instance p2, Lcom/motorola/server/security/securevault/AppPolicy$GroupPackageRunnable;

    invoke-direct {p2, p0, p4}, Lcom/motorola/server/security/securevault/AppPolicy$GroupPackageRunnable;-><init>(Lcom/motorola/server/security/securevault/AppPolicy;I)V

    .line 341
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object p3

    invoke-virtual {p3}, Lcom/motorola/server/security/securevault/Injector;->getHandler()Landroid/os/Handler;

    move-result-object p3

    invoke-virtual {p3, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_83

    :cond_5b
    if-ne p5, p4, :cond_83

    .line 343
    invoke-static {p5}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object p2

    .line 344
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object p6

    invoke-virtual {p6}, Lcom/motorola/server/security/securevault/Injector;->getContext()Landroid/content/Context;

    move-result-object p6

    invoke-virtual {p6, p2, v4}, Landroid/content/Context;->createContextAsUser(Landroid/os/UserHandle;I)Landroid/content/Context;

    move-result-object p2

    .line 345
    invoke-virtual {p2}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p2

    .line 346
    new-instance p6, Lcom/motorola/server/security/securevault/AppPolicy$IndividualPackageRunnable;

    invoke-direct {p6, p0, p3, p2}, Lcom/motorola/server/security/securevault/AppPolicy$IndividualPackageRunnable;-><init>(Lcom/motorola/server/security/securevault/AppPolicy;Ljava/lang/String;Landroid/content/pm/PackageManager;)V

    .line 347
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object p2

    invoke-virtual {p2}, Lcom/motorola/server/security/securevault/Injector;->getHandler()Landroid/os/Handler;

    move-result-object p2

    const-wide/16 v1, 0x7d0

    invoke-virtual {p2, p6, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 351
    :cond_83
    :goto_83
    new-instance p2, Landroid/content/Intent;

    const-string p3, "com.motorola.securevault.action.PACKAGE_UPDATED"

    invoke-direct {p2, p3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 352
    invoke-virtual {p2, v0}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    if-ne p5, p4, :cond_94

    .line 354
    const-string p3, "com.motorola.securevault.intent.extra.ORIGINAL_INTENT"

    invoke-virtual {p2, p3, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 356
    :cond_94
    invoke-static {p4}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object p1

    .line 357
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object p3

    invoke-virtual {p3}, Lcom/motorola/server/security/securevault/Injector;->getContext()Landroid/content/Context;

    move-result-object p3

    const-string p6, "com.motorola.permission.SECURE_VAULT"

    invoke-virtual {p3, p2, p1, p6}, Landroid/content/Context;->sendBroadcastAsUser(Landroid/content/Intent;Landroid/os/UserHandle;Ljava/lang/String;)V

    if-ne p5, p4, :cond_aa

    .line 360
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/AppPolicy;->updateSystemAppsSnapshot()V

    :cond_aa
    :goto_aa
    return-void

    nop

    :sswitch_data_ac
    .sparse-switch
        -0x304ed112 -> :sswitch_2a
        0xa480416 -> :sswitch_20
        0x1f50b9c2 -> :sswitch_16
        0x5c1076e2 -> :sswitch_c
    .end sparse-switch
.end method

.method public installExistingPackageToVaultProfile(Ljava/lang/String;)V
    .registers 4

    .line 101
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "installExistingPackageToVaultProfile: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/motorola/server/security/securevault/BasePolicy;->slogd(Ljava/lang/String;)V

    .line 102
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getAuthorizer()Lcom/motorola/server/security/securevault/Authorizer;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/motorola/server/security/securevault/Authorizer;->checkCallerApp(I)V

    .line 104
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/Injector;->getUserManager()Landroid/os/UserManager;

    move-result-object p0

    new-instance v1, Lcom/motorola/server/security/securevault/AppPolicy$$ExternalSyntheticLambda4;

    invoke-direct {v1, p1}, Lcom/motorola/server/security/securevault/AppPolicy$$ExternalSyntheticLambda4;-><init>(Ljava/lang/String;)V

    invoke-static {v0, p0, v1}, Lcom/motorola/server/security/securevault/invoker/SafeInvoker;->invokeInVaultProfileContext(Landroid/content/Context;Landroid/os/UserManager;Lcom/motorola/server/security/securevault/invoker/CallableContextWithVoidReturn;)V

    return-void
.end method

.method public isAppInstalledOnVault(Ljava/lang/String;)Z
    .registers 4

    .line 159
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getAuthorizer()Lcom/motorola/server/security/securevault/Authorizer;

    move-result-object v0

    const-string v1, "com.motorola.permission.READ_MOTO_SECURE_VAULT_PROVIDER"

    invoke-virtual {v0, v1}, Lcom/motorola/server/security/securevault/Authorizer;->checkCallerHasPermission(Ljava/lang/String;)V

    .line 160
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/AppPolicy;->getInstalledAppsOnVault()Ljava/util/List;

    move-result-object p0

    .line 161
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_15
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2b

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/pm/ApplicationInfo;

    .line 162
    iget-object v0, v0, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_15

    const/4 p0, 0x1

    return p0

    :cond_2b
    const/4 p0, 0x0

    return p0
.end method

.method public isInstallAvailable(Ljava/lang/String;)Z
    .registers 4

    .line 152
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getAuthorizer()Lcom/motorola/server/security/securevault/Authorizer;

    move-result-object v0

    const-string v1, "com.motorola.permission.READ_MOTO_SECURE_VAULT_PROVIDER"

    invoke-virtual {v0, v1}, Lcom/motorola/server/security/securevault/Authorizer;->checkCallerHasPermission(Ljava/lang/String;)V

    .line 154
    invoke-direct {p0, p1}, Lcom/motorola/server/security/securevault/AppPolicy;->isAppAvailableOnMainUser(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1b

    .line 155
    invoke-direct {p0, p1}, Lcom/motorola/server/security/securevault/AppPolicy;->isAppOnInstallBlocklist(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_1b

    const/4 p0, 0x1

    goto :goto_1c

    :cond_1b
    const/4 p0, 0x0

    :goto_1c
    return p0
.end method

.method public maybeInstallVaultInManagedProfile()V
    .registers 2

    .line 311
    new-instance v0, Lcom/motorola/server/security/securevault/AppPolicy$$ExternalSyntheticLambda10;

    invoke-direct {v0, p0}, Lcom/motorola/server/security/securevault/AppPolicy$$ExternalSyntheticLambda10;-><init>(Lcom/motorola/server/security/securevault/AppPolicy;)V

    invoke-static {v0}, Lcom/motorola/server/security/securevault/invoker/SafeInvoker;->invokeWithClearCalling(Lcom/motorola/server/security/securevault/invoker/CallableWithVoidReturn;)V

    return-void
.end method

.method public setupAddAppBlocklist()V
    .registers 3

    .line 241
    :try_start_0
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/motorola/server/security/securevault/utils/Utils;->getAddAppBlocklist(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/motorola/server/security/securevault/AppPolicy;->mAddAppBlocklist:Ljava/util/List;
    :try_end_e
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_e} :catch_f
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_0 .. :try_end_e} :catch_f

    goto :goto_17

    :catch_f
    move-exception p0

    .line 243
    const-string v0, "SecureVault"

    const-string v1, "setupAddAppBlocklist"

    invoke-static {v0, v1, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_17
    return-void
.end method

.method public setupNotAllowedAppstoInstallLists()V
    .registers 3

    .line 233
    :try_start_0
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/motorola/server/security/securevault/utils/Utils;->getNotAllowedAppsToInstall(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/motorola/server/security/securevault/AppPolicy;->mNotAllowedAppsToInstall:Ljava/util/List;
    :try_end_e
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_e} :catch_f
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_0 .. :try_end_e} :catch_f

    goto :goto_17

    :catch_f
    move-exception p0

    .line 235
    const-string v0, "SecureVault"

    const-string v1, "setupNotAllowedAppstoInstallLists"

    invoke-static {v0, v1, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_17
    return-void
.end method

.method public uninstallAppInVaultProfile(Ljava/lang/String;)V
    .registers 4

    .line 114
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "uninstallAppInVaultProfile: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/motorola/server/security/securevault/BasePolicy;->slogd(Ljava/lang/String;)V

    .line 115
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getAuthorizer()Lcom/motorola/server/security/securevault/Authorizer;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/motorola/server/security/securevault/Authorizer;->checkCallerApp(I)V

    .line 117
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/Injector;->getUserManager()Landroid/os/UserManager;

    move-result-object p0

    new-instance v1, Lcom/motorola/server/security/securevault/AppPolicy$$ExternalSyntheticLambda2;

    invoke-direct {v1, p1}, Lcom/motorola/server/security/securevault/AppPolicy$$ExternalSyntheticLambda2;-><init>(Ljava/lang/String;)V

    invoke-static {v0, p0, v1}, Lcom/motorola/server/security/securevault/invoker/SafeInvoker;->invokeInVaultProfileContext(Landroid/content/Context;Landroid/os/UserManager;Lcom/motorola/server/security/securevault/invoker/CallableContextWithVoidReturn;)V

    return-void
.end method

.method public uninstallAppsFromPrimaryProfile(Ljava/util/List;)V
    .registers 4

    .line 133
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "uninstallAppsFromPrimaryProfile: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/motorola/server/security/securevault/BasePolicy;->slogd(Ljava/lang/String;)V

    .line 134
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getAuthorizer()Lcom/motorola/server/security/securevault/Authorizer;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/motorola/server/security/securevault/Authorizer;->checkCallerApp(I)V

    .line 136
    new-instance v0, Lcom/motorola/server/security/securevault/AppPolicy$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1}, Lcom/motorola/server/security/securevault/AppPolicy$$ExternalSyntheticLambda0;-><init>(Lcom/motorola/server/security/securevault/AppPolicy;Ljava/util/List;)V

    invoke-static {v0}, Lcom/motorola/server/security/securevault/invoker/SafeInvoker;->invokeWithClearCalling(Lcom/motorola/server/security/securevault/invoker/CallableWithVoidReturn;)V

    return-void
.end method
