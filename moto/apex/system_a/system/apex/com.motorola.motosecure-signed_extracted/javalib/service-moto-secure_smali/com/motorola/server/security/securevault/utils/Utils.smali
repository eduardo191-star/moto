.class public abstract Lcom/motorola/server/security/securevault/utils/Utils;
.super Ljava/lang/Object;
.source "Utils.java"


# direct methods
.method public static synthetic $r8$lambda$WzdJmTo8lb9lfwc3W_yWL7lnuNk()Ljava/lang/Boolean;
    .registers 1

    .line 0
    invoke-static {}, Lcom/motorola/server/security/securevault/utils/Utils;->lambda$hasVaultProfile$0()Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

.method public static synthetic $r8$lambda$aSqRLchRy2ED__GYCrjf1wpss2w(Ljava/lang/String;)Ljava/lang/String;
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/motorola/server/security/securevault/utils/Utils;->lambda$getSecureVaultAppStringResource$1(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static addSFContextUsageTime(J)V
    .registers 4

    .line 341
    invoke-static {}, Lcom/motorola/server/security/securevault/utils/Utils;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getPersistenceController()Lcom/motorola/server/security/securevault/PersistenceController;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1, p0, p1}, Lcom/motorola/server/security/securevault/PersistenceController;->putCheckinLong(IJ)Z

    return-void
.end method

.method public static appIsValidAndHasInternetPermissionGranted(Landroid/content/pm/PackageManager;Ljava/util/HashMap;Landroid/content/pm/ApplicationInfo;)Z
    .registers 5

    .line 207
    invoke-static {p2}, Lcom/motorola/server/security/securevault/utils/Utils;->isAppDisabledBySystem(Landroid/content/pm/ApplicationInfo;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    return v1

    .line 211
    :cond_8
    iget-object v0, p2, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-static {p1, v0}, Lcom/motorola/server/security/securevault/utils/Utils;->isHiddenModule(Ljava/util/HashMap;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_11

    return v1

    .line 215
    :cond_11
    iget p1, p2, Landroid/content/pm/ApplicationInfo;->uid:I

    invoke-static {p1}, Lcom/motorola/server/security/securevault/utils/Utils;->isAppUid(I)Z

    move-result p1

    if-nez p1, :cond_1a

    return v1

    .line 219
    :cond_1a
    invoke-static {p0, p2}, Lcom/motorola/server/security/securevault/utils/Utils;->hasInternetPermissionGranted(Landroid/content/pm/PackageManager;Landroid/content/pm/ApplicationInfo;)Z

    move-result p0

    if-nez p0, :cond_21

    return v1

    :cond_21
    const/4 p0, 0x1

    return p0
.end method

.method public static calculateTimeDifference(J)J
    .registers 6

    .line 379
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 380
    invoke-static {}, Lcom/motorola/server/security/securevault/utils/Utils;->getSFContextUsageTime()J

    move-result-wide v2

    sub-long/2addr v0, p0

    add-long/2addr v2, v0

    return-wide v2
.end method

.method public static getAddAppBlocklist(Landroid/content/Context;)Ljava/util/List;
    .registers 2

    .line 104
    const-string v0, "apps_block_list"

    invoke-static {p0, v0}, Lcom/motorola/server/security/securevault/utils/Utils;->getSecureVaultAppStringArrayResource(Landroid/content/Context;Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static getAllowedAppsDuringSetup(Landroid/content/Context;)Ljava/util/List;
    .registers 2

    .line 114
    const-string v0, "apps_setup_allow_list"

    invoke-static {p0, v0}, Lcom/motorola/server/security/securevault/utils/Utils;->getSecureVaultAppStringArrayResource(Landroid/content/Context;Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static getApplicationIntResource(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    .registers 5

    .line 77
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/pm/PackageManager;->getResourcesForApplication(Ljava/lang/String;)Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "integer"

    .line 78
    invoke-static {p0, p2, v1, p1}, Lcom/motorola/server/security/securevault/utils/Utils;->getApplicationResourceIdentifier(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    invoke-virtual {v0, p0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p0

    return p0
.end method

.method public static getApplicationResourceEntryName(Landroid/content/Context;Ljava/lang/String;I)Ljava/lang/String;
    .registers 3

    .line 83
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/pm/PackageManager;->getResourcesForApplication(Ljava/lang/String;)Landroid/content/res/Resources;

    move-result-object p0

    .line 84
    invoke-virtual {p0, p2}, Landroid/content/res/Resources;->getResourceEntryName(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getApplicationResourceIdentifier(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    .registers 4

    .line 89
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    invoke-virtual {p0, p3}, Landroid/content/pm/PackageManager;->getResourcesForApplication(Ljava/lang/String;)Landroid/content/res/Resources;

    move-result-object p0

    .line 90
    invoke-virtual {p0, p1, p2, p3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public static getApplicationStringResource(Landroid/content/Context;Ljava/lang/String;I)Ljava/lang/String;
    .registers 3

    .line 71
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/pm/PackageManager;->getResourcesForApplication(Ljava/lang/String;)Landroid/content/res/Resources;

    move-result-object p0

    .line 72
    invoke-virtual {p0, p2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getAppsWithDisallowedPermissions(Landroid/content/pm/PackageManager;)Ljava/util/Set;
    .registers 10

    const-wide/16 v0, 0x0

    .line 306
    invoke-static {v0, v1}, Landroid/content/pm/PackageManager$ApplicationInfoFlags;->of(J)Landroid/content/pm/PackageManager$ApplicationInfoFlags;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/content/pm/PackageManager;->getInstalledApplications(Landroid/content/pm/PackageManager$ApplicationInfoFlags;)Ljava/util/List;

    move-result-object v0

    .line 307
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 309
    :try_start_f
    invoke-static {}, Lcom/motorola/server/security/securevault/utils/Utils;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v2

    invoke-virtual {v2}, Lcom/motorola/server/security/securevault/Injector;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/motorola/server/security/securevault/utils/Utils;->getBlockedPermissionsDuringSetup(Landroid/content/Context;)Ljava/util/List;

    move-result-object v2

    .line 310
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_70

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/content/pm/ApplicationInfo;

    .line 311
    iget-object v4, v3, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    const/16 v5, 0x1000

    invoke-virtual {p0, v4, v5}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v4

    .line 312
    iget-object v4, v4, Landroid/content/pm/PackageInfo;->requestedPermissions:[Ljava/lang/String;

    if-eqz v4, :cond_1f

    .line 313
    array-length v5, v4

    const/4 v6, 0x0

    :goto_39
    if-ge v6, v5, :cond_1f

    aget-object v7, v4, v6

    .line 314
    invoke-interface {v2, v7}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_66

    .line 315
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Adding "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, v3, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, " to permissions block list"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lcom/motorola/server/security/securevault/utils/Utils;->slogd(Ljava/lang/String;)V

    .line 316
    iget-object v7, v3, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-interface {v1, v7}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_63
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_63} :catch_64

    goto :goto_66

    :catch_64
    move-exception p0

    goto :goto_69

    :cond_66
    :goto_66
    add-int/lit8 v6, v6, 0x1

    goto :goto_39

    .line 322
    :goto_69
    const-string v0, "SecureVault"

    const-string v2, "getAppsWithDisallowedPermissions"

    invoke-static {v0, v2, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_70
    return-object v1
.end method

.method public static getBlockedPermissionsDuringSetup(Landroid/content/Context;)Ljava/util/List;
    .registers 2

    .line 119
    const-string v0, "permissions_setup_block_list"

    invoke-static {p0, v0}, Lcom/motorola/server/security/securevault/utils/Utils;->getSecureVaultAppStringArrayResource(Landroid/content/Context;Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static getCurrentUserId()I
    .registers 1

    .line 152
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    invoke-static {v0}, Landroid/os/UserHandle;->getUserId(I)I

    move-result v0

    return v0
.end method

.method public static getFeatureBlockList(Landroid/content/Context;)Ljava/util/List;
    .registers 2

    .line 129
    const-string v0, "feature_block_list"

    invoke-static {p0, v0}, Lcom/motorola/server/security/securevault/utils/Utils;->getSecureVaultAppStringArrayResource(Landroid/content/Context;Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private static getInjector()Lcom/motorola/server/security/securevault/Injector;
    .registers 1

    .line 390
    invoke-static {}, Lcom/motorola/server/security/securevault/Injector;->getInstance()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    return-object v0
.end method

.method public static getInstalledAppsOnVault(Landroid/content/pm/PackageManager;)Ljava/util/List;
    .registers 4

    const-wide v0, 0x100000200L

    .line 199
    invoke-static {v0, v1}, Landroid/content/pm/PackageManager$ApplicationInfoFlags;->of(J)Landroid/content/pm/PackageManager$ApplicationInfoFlags;

    move-result-object v0

    .line 200
    invoke-static {}, Lcom/motorola/server/security/securevault/utils/Utils;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v1

    invoke-virtual {v1}, Lcom/motorola/server/security/securevault/Injector;->getUserManager()Landroid/os/UserManager;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/motorola/server/security/securevault/utils/Utils;->getVaultProfileUserId(Landroid/os/UserManager;I)I

    move-result v1

    .line 201
    invoke-virtual {p0, v0, v1}, Landroid/content/pm/PackageManager;->getInstalledApplicationsAsUser(Landroid/content/pm/PackageManager$ApplicationInfoFlags;I)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static getInstalledSystemApps(Landroid/content/pm/PackageManager;)Ljava/util/Set;
    .registers 4

    const-wide/16 v0, 0x0

    .line 253
    invoke-static {v0, v1}, Landroid/content/pm/PackageManager$ApplicationInfoFlags;->of(J)Landroid/content/pm/PackageManager$ApplicationInfoFlags;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/content/pm/PackageManager;->getInstalledApplications(Landroid/content/pm/PackageManager$ApplicationInfoFlags;)Ljava/util/List;

    move-result-object p0

    .line 254
    new-instance v0, Ljava/util/HashSet;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(I)V

    .line 255
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_17
    :goto_17
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2f

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/pm/ApplicationInfo;

    .line 256
    iget v2, v1, Landroid/content/pm/ApplicationInfo;->flags:I

    and-int/lit8 v2, v2, 0x1

    if-eqz v2, :cond_17

    .line 258
    iget-object v1, v1, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_17

    :cond_2f
    return-object v0
.end method

.method public static getLaunchableActivityInfos(Landroid/content/pm/PackageManager;)Ljava/util/List;
    .registers 2

    const/4 v0, 0x0

    .line 184
    invoke-static {p0, v0}, Lcom/motorola/server/security/securevault/utils/Utils;->getLaunchableActivityInfos(Landroid/content/pm/PackageManager;I)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static getLaunchableActivityInfos(Landroid/content/pm/PackageManager;I)Ljava/util/List;
    .registers 4

    .line 171
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.MAIN"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 172
    const-string v1, "android.intent.category.LAUNCHER"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 173
    invoke-virtual {p0, v0, p1}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object p0

    .line 174
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 175
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_19
    :goto_19
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2d

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/pm/ResolveInfo;

    .line 176
    iget-object v0, v0, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    if-eqz v0, :cond_19

    .line 177
    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_19

    :cond_2d
    return-object p1
.end method

.method public static getLaunchableApps(Landroid/content/pm/PackageManager;)Ljava/util/List;
    .registers 4

    .line 188
    invoke-static {p0}, Lcom/motorola/server/security/securevault/utils/Utils;->getLaunchableActivityInfos(Landroid/content/pm/PackageManager;)Ljava/util/List;

    move-result-object p0

    .line 189
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 190
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_d
    :goto_d
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_27

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/pm/ActivityInfo;

    .line 191
    iget-object v2, v1, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    invoke-static {v0, v2}, Lcom/motorola/server/security/securevault/utils/Utils;->isInAppList(Ljava/util/List;Landroid/content/pm/ApplicationInfo;)Z

    move-result v2

    if-nez v2, :cond_d

    .line 192
    iget-object v1, v1, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_d

    :cond_27
    return-object v0
.end method

.method public static getNonRequiredApps(Landroid/content/ComponentName;Landroid/content/pm/PackageManager;)Ljava/util/Set;
    .registers 6

    .line 284
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    if-eqz p0, :cond_19

    .line 286
    invoke-static {}, Lcom/motorola/server/security/securevault/utils/Utils;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v1

    invoke-virtual {v1}, Lcom/motorola/server/security/securevault/Injector;->getDevicePolicyManager()Landroid/app/admin/DevicePolicyManager;

    move-result-object v1

    const/4 v2, 0x0

    const-string v3, "android.app.action.PROVISION_MANAGED_PROFILE"

    invoke-virtual {v1, p0, v2, v3}, Landroid/app/admin/DevicePolicyManager;->getDisallowedSystemApps(Landroid/content/ComponentName;ILjava/lang/String;)Ljava/util/Set;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 289
    :cond_19
    invoke-static {p1}, Lcom/motorola/server/security/securevault/utils/Utils;->getLaunchableApps(Landroid/content/pm/PackageManager;)Ljava/util/List;

    move-result-object p0

    .line 290
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_21
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_33

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/pm/ApplicationInfo;

    .line 291
    iget-object v1, v1, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_21

    .line 293
    :cond_33
    :try_start_33
    invoke-static {}, Lcom/motorola/server/security/securevault/utils/Utils;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/Injector;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Lcom/motorola/server/security/securevault/utils/Utils;->getNotAllowedAppsToInstallDuringSetup(Landroid/content/Context;)Ljava/util/List;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 294
    invoke-static {p1}, Lcom/motorola/server/security/securevault/utils/Utils;->getAppsWithDisallowedPermissions(Landroid/content/pm/PackageManager;)Ljava/util/Set;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 295
    invoke-static {}, Lcom/motorola/server/security/securevault/utils/Utils;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/Injector;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Lcom/motorola/server/security/securevault/utils/Utils;->getAllowedAppsDuringSetup(Landroid/content/Context;)Ljava/util/List;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/Set;->removeAll(Ljava/util/Collection;)Z
    :try_end_58
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_33 .. :try_end_58} :catch_59
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_33 .. :try_end_58} :catch_59

    goto :goto_6b

    :catch_59
    move-exception p0

    .line 297
    const-string p1, "SecureVault"

    const-string v1, "could\'t call getAppsSetupAllowList "

    invoke-static {p1, v1, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 299
    const-string p0, "com.android.settings"

    invoke-interface {v0, p0}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 300
    const-string p0, "com.android.vending"

    invoke-interface {v0, p0}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    :goto_6b
    return-object v0
.end method

.method public static getNotAllowedAppsToInstall(Landroid/content/Context;)Ljava/util/List;
    .registers 2

    .line 99
    const-string v0, "apps_not_allowed_install"

    invoke-static {p0, v0}, Lcom/motorola/server/security/securevault/utils/Utils;->getSecureVaultAppStringArrayResource(Landroid/content/Context;Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static getNotAllowedAppsToInstallDuringSetup(Landroid/content/Context;)Ljava/util/List;
    .registers 2

    .line 109
    const-string v0, "apps_not_allowed_install_during_setup"

    invoke-static {p0, v0}, Lcom/motorola/server/security/securevault/utils/Utils;->getSecureVaultAppStringArrayResource(Landroid/content/Context;Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static getSFContextUsageTime()J
    .registers 2

    .line 356
    invoke-static {}, Lcom/motorola/server/security/securevault/utils/Utils;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getPersistenceController()Lcom/motorola/server/security/securevault/PersistenceController;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/motorola/server/security/securevault/PersistenceController;->getCheckinLong(I)J

    move-result-wide v0

    return-wide v0
.end method

.method private static getSecureVaultAppStringArrayResource(Landroid/content/Context;Ljava/lang/String;)Ljava/util/List;
    .registers 4

    .line 371
    const-string v0, "array"

    const-string v1, "com.motorola.securevault"

    invoke-static {p0, p1, v0, v1}, Lcom/motorola/server/security/securevault/utils/Utils;->getApplicationResourceIdentifier(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 373
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    .line 374
    invoke-virtual {p0, v1}, Landroid/content/pm/PackageManager;->getResourcesForApplication(Ljava/lang/String;)Landroid/content/res/Resources;

    move-result-object p0

    .line 375
    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p0

    .line 373
    invoke-static {p0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static getSecureVaultAppStringResource(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 361
    new-instance v0, Lcom/motorola/server/security/securevault/utils/Utils$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/motorola/server/security/securevault/utils/Utils$$ExternalSyntheticLambda0;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lcom/motorola/server/security/securevault/invoker/SafeInvoker;->invoke(Lcom/motorola/server/security/securevault/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public static getSystemModules(Landroid/content/pm/PackageManager;)Ljava/util/HashMap;
    .registers 4

    .line 235
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const/4 v1, 0x0

    .line 236
    invoke-virtual {p0, v1}, Landroid/content/pm/PackageManager;->getInstalledModules(I)Ljava/util/List;

    move-result-object p0

    .line 237
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_e
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2a

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/pm/ModuleInfo;

    .line 238
    invoke-virtual {v1}, Landroid/content/pm/ModuleInfo;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1}, Landroid/content/pm/ModuleInfo;->isHidden()Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_e

    :cond_2a
    return-object v0
.end method

.method public static getTimeOfLastAppResumedInSFContext()J
    .registers 2

    .line 351
    invoke-static {}, Lcom/motorola/server/security/securevault/utils/Utils;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getPersistenceController()Lcom/motorola/server/security/securevault/PersistenceController;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/motorola/server/security/securevault/PersistenceController;->getCheckinLong(I)J

    move-result-wide v0

    return-wide v0
.end method

.method public static getTransferByShareActivityName()Ljava/lang/String;
    .registers 1

    .line 386
    const-string v0, "com.motorola.securevault.TransferByShareActivity"

    return-object v0
.end method

.method public static getUserIconBadgeResId(Landroid/content/Context;I)I
    .registers 3

    .line 275
    const-class v0, Landroid/os/UserManager;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/UserManager;

    invoke-virtual {p0, p1}, Landroid/os/UserManager;->getUserIconBadgeResId(I)I

    move-result p0

    return p0
.end method

.method public static getVaultProfileFilterList(Landroid/content/Context;)Ljava/util/List;
    .registers 2

    .line 124
    const-string v0, "vault_profile_filter_list"

    invoke-static {p0, v0}, Lcom/motorola/server/security/securevault/utils/Utils;->getSecureVaultAppStringArrayResource(Landroid/content/Context;Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static getVaultProfileUserId(Landroid/os/UserManager;I)I
    .registers 8

    .line 133
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 135
    :try_start_4
    invoke-virtual {p0, p1}, Landroid/os/UserManager;->getUserInfo(I)Landroid/content/pm/UserInfo;

    move-result-object v2

    if-eqz v2, :cond_16

    .line 136
    invoke-virtual {v2}, Landroid/content/pm/UserInfo;->isVaultProfile()Z

    move-result v2
    :try_end_e
    .catchall {:try_start_4 .. :try_end_e} :catchall_14

    if-eqz v2, :cond_16

    .line 145
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return p1

    :catchall_14
    move-exception p0

    goto :goto_3a

    :cond_16
    const/4 v2, 0x0

    .line 138
    :try_start_17
    invoke-virtual {p0, p1, v2}, Landroid/os/UserManager;->getProfileIds(IZ)[I

    move-result-object p1

    .line 139
    array-length v3, p1

    :goto_1c
    if-ge v2, v3, :cond_35

    aget v4, p1, v2

    .line 140
    invoke-virtual {p0, v4}, Landroid/os/UserManager;->getUserInfo(I)Landroid/content/pm/UserInfo;

    move-result-object v4

    if-eqz v4, :cond_32

    .line 141
    invoke-virtual {v4}, Landroid/content/pm/UserInfo;->isVaultProfile()Z

    move-result v5

    if-eqz v5, :cond_32

    .line 142
    iget p0, v4, Landroid/content/pm/UserInfo;->id:I
    :try_end_2e
    .catchall {:try_start_17 .. :try_end_2e} :catchall_14

    .line 145
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return p0

    :cond_32
    add-int/lit8 v2, v2, 0x1

    goto :goto_1c

    :cond_35
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    const/4 p0, -0x1

    return p0

    :goto_3a
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 146
    throw p0
.end method

.method private static hasInternetPermissionGranted(Landroid/content/pm/PackageManager;Landroid/content/pm/ApplicationInfo;)Z
    .registers 3

    .line 230
    const-string v0, "android.permission.INTERNET"

    iget-object p1, p1, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-virtual {p0, v0, p1}, Landroid/content/pm/PackageManager;->checkPermission(Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    if-nez p0, :cond_c

    const/4 p0, 0x1

    goto :goto_d

    :cond_c
    const/4 p0, 0x0

    :goto_d
    return p0
.end method

.method public static hasVaultProfile()Z
    .registers 1

    .line 334
    new-instance v0, Lcom/motorola/server/security/securevault/utils/Utils$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lcom/motorola/server/security/securevault/utils/Utils$$ExternalSyntheticLambda1;-><init>()V

    invoke-static {v0}, Lcom/motorola/server/security/securevault/invoker/SafeInvoker;->invokeWithClearCallingWithBooleanReturn(Lcom/motorola/server/security/securevault/invoker/Callable;)Z

    move-result v0

    return v0
.end method

.method private static isAppDisabledBySystem(Landroid/content/pm/ApplicationInfo;)Z
    .registers 2

    .line 226
    iget-boolean v0, p0, Landroid/content/pm/ApplicationInfo;->enabled:Z

    if-nez v0, :cond_b

    iget p0, p0, Landroid/content/pm/ApplicationInfo;->enabledSetting:I

    const/4 v0, 0x3

    if-eq p0, v0, :cond_b

    const/4 p0, 0x1

    goto :goto_c

    :cond_b
    const/4 p0, 0x0

    :goto_c
    return p0
.end method

.method private static isAppUid(I)Z
    .registers 1

    .line 249
    invoke-static {p0}, Landroid/os/UserHandle;->isApp(I)Z

    move-result p0

    return p0
.end method

.method public static isFullUser(Landroid/os/UserManager;I)Z
    .registers 2

    .line 270
    invoke-virtual {p0, p1}, Landroid/os/UserManager;->getUserInfo(I)Landroid/content/pm/UserInfo;

    move-result-object p0

    .line 271
    invoke-virtual {p0}, Landroid/content/pm/UserInfo;->isFull()Z

    move-result p0

    return p0
.end method

.method private static isHiddenModule(Ljava/util/HashMap;Ljava/lang/String;)Z
    .registers 2

    .line 244
    invoke-virtual {p0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    if-eqz p0, :cond_10

    .line 245
    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    if-eqz p0, :cond_10

    const/4 p0, 0x1

    goto :goto_11

    :cond_10
    const/4 p0, 0x0

    :goto_11
    return p0
.end method

.method public static isInAppList(Ljava/util/List;Landroid/content/pm/ApplicationInfo;)Z
    .registers 4

    .line 162
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_4
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1e

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/pm/ApplicationInfo;

    .line 163
    iget-object v1, p1, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    if-eqz v1, :cond_4

    iget-object v0, v0, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    const/4 p0, 0x1

    return p0

    :cond_1e
    const/4 p0, 0x0

    return p0
.end method

.method public static isUserUnlockedInternal(I)Z
    .registers 3

    .line 328
    invoke-static {}, Lcom/motorola/server/security/securevault/utils/Utils;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getKeyguardManager()Landroid/app/KeyguardManager;

    move-result-object v0

    if-eqz v0, :cond_18

    .line 329
    invoke-virtual {v0, p0}, Landroid/app/KeyguardManager;->isDeviceSecure(I)Z

    move-result v1

    if-eqz v1, :cond_18

    .line 330
    invoke-virtual {v0, p0}, Landroid/app/KeyguardManager;->isDeviceLocked(I)Z

    move-result p0

    if-nez p0, :cond_18

    const/4 p0, 0x1

    goto :goto_19

    :cond_18
    const/4 p0, 0x0

    :goto_19
    return p0
.end method

.method public static isVaultProfileUser(Landroid/os/UserManager;I)Z
    .registers 2

    .line 265
    invoke-virtual {p0, p1}, Landroid/os/UserManager;->getUserInfo(I)Landroid/content/pm/UserInfo;

    move-result-object p0

    .line 266
    invoke-virtual {p0}, Landroid/content/pm/UserInfo;->isVaultProfile()Z

    move-result p0

    return p0
.end method

.method private static synthetic lambda$getSecureVaultAppStringResource$1(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 362
    invoke-static {}, Lcom/motorola/server/security/securevault/utils/Utils;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "string"

    const-string v2, "com.motorola.securevault"

    invoke-static {v0, p0, v1, v2}, Lcom/motorola/server/security/securevault/utils/Utils;->getApplicationResourceIdentifier(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    .line 364
    invoke-static {}, Lcom/motorola/server/security/securevault/utils/Utils;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, v2, p0}, Lcom/motorola/server/security/securevault/utils/Utils;->getApplicationStringResource(Landroid/content/Context;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static synthetic lambda$hasVaultProfile$0()Ljava/lang/Boolean;
    .registers 3

    .line 335
    invoke-static {}, Lcom/motorola/server/security/securevault/utils/Utils;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getUserManager()Landroid/os/UserManager;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/motorola/server/security/securevault/utils/Utils;->getVaultProfileUserId(Landroid/os/UserManager;I)I

    move-result v0

    if-ltz v0, :cond_1e

    .line 336
    invoke-static {}, Lcom/motorola/server/security/securevault/utils/Utils;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v2

    invoke-virtual {v2}, Lcom/motorola/server/security/securevault/Injector;->getKeyguardManager()Landroid/app/KeyguardManager;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/app/KeyguardManager;->isDeviceSecure(I)Z

    move-result v0

    if-eqz v0, :cond_1e

    const/4 v1, 0x1

    :cond_1e
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

.method public static registerTimeOfSFContextIsResumed(J)V
    .registers 4

    .line 346
    invoke-static {}, Lcom/motorola/server/security/securevault/utils/Utils;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getPersistenceController()Lcom/motorola/server/security/securevault/PersistenceController;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p0, p1}, Lcom/motorola/server/security/securevault/PersistenceController;->putCheckinLong(IJ)Z

    return-void
.end method

.method public static slogd(Ljava/lang/String;)V
    .registers 2

    .line 279
    sget-boolean v0, Landroid/os/Build;->IS_DEBUGGABLE:Z

    if-eqz v0, :cond_9

    .line 280
    const-string v0, "SecureVault"

    invoke-static {v0, p0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_9
    return-void
.end method
