.class Lcom/android/ecm/EnhancedConfirmationService$Stub;
.super Landroid/app/ecm/IEnhancedConfirmationManager$Stub;
.source "EnhancedConfirmationService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/ecm/EnhancedConfirmationService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "Stub"
.end annotation


# instance fields
.field private final mAppOpsManager:Landroid/app/AppOpsManager;

.field private final mAttributionTag:Ljava/lang/String;

.field private final mContext:Landroid/content/Context;

.field final synthetic this$0:Lcom/android/ecm/EnhancedConfirmationService;


# direct methods
.method constructor <init>(Lcom/android/ecm/EnhancedConfirmationService;)V
    .registers 3

    .line 286
    iput-object p1, p0, Lcom/android/ecm/EnhancedConfirmationService$Stub;->this$0:Lcom/android/ecm/EnhancedConfirmationService;

    invoke-direct {p0}, Landroid/app/ecm/IEnhancedConfirmationManager$Stub;-><init>()V

    .line 287
    invoke-virtual {p1}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object p1

    .line 288
    iput-object p1, p0, Lcom/android/ecm/EnhancedConfirmationService$Stub;->mContext:Landroid/content/Context;

    .line 289
    invoke-virtual {p1}, Landroid/content/Context;->getAttributionTag()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/ecm/EnhancedConfirmationService$Stub;->mAttributionTag:Ljava/lang/String;

    .line 290
    const-class v0, Landroid/app/AppOpsManager;

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/AppOpsManager;

    iput-object p1, p0, Lcom/android/ecm/EnhancedConfirmationService$Stub;->mAppOpsManager:Landroid/app/AppOpsManager;

    return-void
.end method

.method private enforcePermissions(Ljava/lang/String;I)V
    .registers 5

    const/4 v0, 0x0

    .line 387
    iget-object v1, p0, Lcom/android/ecm/EnhancedConfirmationService$Stub;->mContext:Landroid/content/Context;

    invoke-static {p2, v0, v0, p1, v1}, Lcom/android/permission/util/UserUtils;->enforceCrossUserPermission(IZZLjava/lang/String;Landroid/content/Context;)V

    .line 389
    iget-object p0, p0, Lcom/android/ecm/EnhancedConfirmationService$Stub;->mContext:Landroid/content/Context;

    const-string p2, "android.permission.MANAGE_ENHANCED_CONFIRMATION_STATES"

    invoke-virtual {p0, p2, p1}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private getAppEcmState(Ljava/lang/String;I)I
    .registers 12

    .line 505
    iget-object v0, p0, Lcom/android/ecm/EnhancedConfirmationService$Stub;->this$0:Lcom/android/ecm/EnhancedConfirmationService;

    invoke-static {v0}, Lcom/android/ecm/EnhancedConfirmationService;->-$$Nest$fgetmPackageManager(Lcom/android/ecm/EnhancedConfirmationService;)Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-static {v0, p1, p2}, Lcom/android/ecm/EnhancedConfirmationService;->getPackageUid(Landroid/content/pm/PackageManager;Ljava/lang/String;I)I

    move-result v3

    .line 506
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v7

    .line 508
    :try_start_e
    iget-object v1, p0, Lcom/android/ecm/EnhancedConfirmationService$Stub;->mAppOpsManager:Landroid/app/AppOpsManager;

    const-string v2, "android:access_restricted_settings"

    iget-object v5, p0, Lcom/android/ecm/EnhancedConfirmationService$Stub;->mAttributionTag:Ljava/lang/String;

    const/4 v6, 0x0

    move-object v4, p1

    invoke-virtual/range {v1 .. v6}, Landroid/app/AppOpsManager;->noteOpNoThrow(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0
    :try_end_1a
    .catchall {:try_start_e .. :try_end_1a} :catchall_1e

    .line 511
    invoke-static {v7, v8}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return p0

    :catchall_1e
    move-exception v0

    move-object p0, v0

    invoke-static {v7, v8}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 512
    throw p0
.end method

.method private getApplicationInfoAsUser(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;
    .registers 5

    const/4 v0, 0x0

    if-nez p1, :cond_d

    .line 584
    invoke-static {}, Lcom/android/ecm/EnhancedConfirmationService;->-$$Nest$sfgetLOG_TAG()Ljava/lang/String;

    move-result-object p0

    const-string p1, "The packageName should not be null."

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0

    .line 588
    :cond_d
    :try_start_d
    iget-object p0, p0, Lcom/android/ecm/EnhancedConfirmationService$Stub;->this$0:Lcom/android/ecm/EnhancedConfirmationService;

    invoke-static {p0}, Lcom/android/ecm/EnhancedConfirmationService;->-$$Nest$fgetmPackageManager(Lcom/android/ecm/EnhancedConfirmationService;)Landroid/content/pm/PackageManager;

    move-result-object p0

    .line 589
    invoke-static {p2}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object p2

    const/4 v1, 0x0

    .line 588
    invoke-virtual {p0, p1, v1, p2}, Landroid/content/pm/PackageManager;->getApplicationInfoAsUser(Ljava/lang/String;ILandroid/os/UserHandle;)Landroid/content/pm/ApplicationInfo;

    move-result-object p0
    :try_end_1c
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_d .. :try_end_1c} :catch_1d

    return-object p0

    :catch_1d
    move-exception p0

    .line 591
    invoke-static {}, Lcom/android/ecm/EnhancedConfirmationService;->-$$Nest$sfgetLOG_TAG()Ljava/lang/String;

    move-result-object p2

    const-string v1, "Package not found: "

    invoke-virtual {v1, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-object v0
.end method

.method private getGlobalProtectionReason(Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;
    .registers 7

    .line 535
    iget-object v0, p0, Lcom/android/ecm/EnhancedConfirmationService$Stub;->this$0:Lcom/android/ecm/EnhancedConfirmationService;

    iget-object v0, v0, Lcom/android/ecm/EnhancedConfirmationService;->mUntrustedCallRestrictedSettings:Landroid/util/ArraySet;

    invoke-virtual {v0, p1}, Landroid/util/ArraySet;->contains(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_c

    return-object v1

    .line 538
    :cond_c
    iget-object v0, p0, Lcom/android/ecm/EnhancedConfirmationService$Stub;->this$0:Lcom/android/ecm/EnhancedConfirmationService;

    invoke-static {v0}, Lcom/android/ecm/EnhancedConfirmationService;->-$$Nest$fgetmCallTracker(Lcom/android/ecm/EnhancedConfirmationService;)Lcom/android/ecm/EnhancedConfirmationService$CallTracker;

    move-result-object v0

    if-nez v0, :cond_15

    return-object v1

    .line 542
    :cond_15
    iget-object v0, p0, Lcom/android/ecm/EnhancedConfirmationService$Stub;->this$0:Lcom/android/ecm/EnhancedConfirmationService;

    invoke-static {v0}, Lcom/android/ecm/EnhancedConfirmationService;->-$$Nest$fgetmCallTracker(Lcom/android/ecm/EnhancedConfirmationService;)Lcom/android/ecm/EnhancedConfirmationService$CallTracker;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/ecm/EnhancedConfirmationService$CallTracker;->isUntrustedCallOngoing()Z

    move-result v0

    if-eqz v0, :cond_33

    .line 543
    const-string v0, "android:bind_accessibility_service"

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v2, "phone_state"

    if-nez v0, :cond_2c

    move-object v1, v2

    .line 546
    :cond_2c
    invoke-direct {p0, p2, p3}, Lcom/android/ecm/EnhancedConfirmationService$Stub;->isAccessibilityTool(Ljava/lang/String;I)Z

    move-result v0

    if-nez v0, :cond_33

    move-object v1, v2

    .line 550
    :cond_33
    iget-object p0, p0, Lcom/android/ecm/EnhancedConfirmationService$Stub;->this$0:Lcom/android/ecm/EnhancedConfirmationService;

    invoke-static {p0}, Lcom/android/ecm/EnhancedConfirmationService;->-$$Nest$fgetmCallTracker(Lcom/android/ecm/EnhancedConfirmationService;)Lcom/android/ecm/EnhancedConfirmationService$CallTracker;

    move-result-object p0

    if-nez v1, :cond_3d

    const/4 v0, 0x1

    goto :goto_3e

    :cond_3d
    const/4 v0, 0x0

    :goto_3e
    invoke-virtual {p0, p2, p3, p1, v0}, Lcom/android/ecm/EnhancedConfirmationService$CallTracker;->onEcmInteraction(Ljava/lang/String;ILjava/lang/String;Z)V

    return-object v1
.end method

.method private isAccessibilityTool(Ljava/lang/String;I)Z
    .registers 9

    .line 557
    iget-object v0, p0, Lcom/android/ecm/EnhancedConfirmationService$Stub;->this$0:Lcom/android/ecm/EnhancedConfirmationService;

    invoke-static {v0}, Lcom/android/ecm/EnhancedConfirmationService;->-$$Nest$fgetmUserAccessibilityManagers(Lcom/android/ecm/EnhancedConfirmationService;)Ljava/util/Map;

    move-result-object v0

    monitor-enter v0

    .line 558
    :try_start_7
    iget-object v1, p0, Lcom/android/ecm/EnhancedConfirmationService$Stub;->this$0:Lcom/android/ecm/EnhancedConfirmationService;

    invoke-static {v1}, Lcom/android/ecm/EnhancedConfirmationService;->-$$Nest$fgetmUserAccessibilityManagers(Lcom/android/ecm/EnhancedConfirmationService;)Ljava/util/Map;

    move-result-object v1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_3e

    .line 559
    iget-object v1, p0, Lcom/android/ecm/EnhancedConfirmationService$Stub;->this$0:Lcom/android/ecm/EnhancedConfirmationService;

    .line 560
    invoke-virtual {v1}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {p2}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object v3

    invoke-virtual {v1, v3, v2}, Landroid/content/Context;->createContextAsUser(Landroid/os/UserHandle;I)Landroid/content/Context;

    move-result-object v1

    .line 561
    iget-object v3, p0, Lcom/android/ecm/EnhancedConfirmationService$Stub;->this$0:Lcom/android/ecm/EnhancedConfirmationService;

    invoke-static {v3}, Lcom/android/ecm/EnhancedConfirmationService;->-$$Nest$fgetmUserAccessibilityManagers(Lcom/android/ecm/EnhancedConfirmationService;)Ljava/util/Map;

    move-result-object v3

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const-class v5, Landroid/view/accessibility/AccessibilityManager;

    invoke-virtual {v1, v5}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/accessibility/AccessibilityManager;

    invoke-interface {v3, v4, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_3e

    :catchall_3c
    move-exception p0

    goto :goto_87

    .line 564
    :cond_3e
    :goto_3e
    iget-object p0, p0, Lcom/android/ecm/EnhancedConfirmationService$Stub;->this$0:Lcom/android/ecm/EnhancedConfirmationService;

    invoke-static {p0}, Lcom/android/ecm/EnhancedConfirmationService;->-$$Nest$fgetmUserAccessibilityManagers(Lcom/android/ecm/EnhancedConfirmationService;)Ljava/util/Map;

    move-result-object p0

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {p0, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/accessibility/AccessibilityManager;

    .line 565
    monitor-exit v0
    :try_end_4f
    .catchall {:try_start_7 .. :try_end_4f} :catchall_3c

    .line 566
    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityManager;->getInstalledAccessibilityServiceList()Ljava/util/List;

    move-result-object p0

    move p2, v2

    .line 567
    :goto_54
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p2, v0, :cond_86

    .line 568
    invoke-interface {p0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/accessibilityservice/AccessibilityServiceInfo;

    .line 570
    invoke-virtual {v0}, Landroid/accessibilityservice/AccessibilityServiceInfo;->getResolveInfo()Landroid/content/pm/ResolveInfo;

    move-result-object v1

    if-eqz v1, :cond_77

    invoke-virtual {v0}, Landroid/accessibilityservice/AccessibilityServiceInfo;->getResolveInfo()Landroid/content/pm/ResolveInfo;

    move-result-object v1

    iget-object v1, v1, Landroid/content/pm/ResolveInfo;->serviceInfo:Landroid/content/pm/ServiceInfo;

    if-eqz v1, :cond_77

    .line 571
    invoke-virtual {v0}, Landroid/accessibilityservice/AccessibilityServiceInfo;->getResolveInfo()Landroid/content/pm/ResolveInfo;

    move-result-object v1

    iget-object v1, v1, Landroid/content/pm/ResolveInfo;->serviceInfo:Landroid/content/pm/ServiceInfo;

    iget-object v1, v1, Landroid/content/pm/ServiceInfo;->packageName:Ljava/lang/String;

    goto :goto_78

    :cond_77
    const/4 v1, 0x0

    .line 573
    :goto_78
    invoke-virtual {p1, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_83

    .line 574
    invoke-virtual {v0}, Landroid/accessibilityservice/AccessibilityServiceInfo;->isAccessibilityTool()Z

    move-result p0

    return p0

    :cond_83
    add-int/lit8 p2, p2, 0x1

    goto :goto_54

    :cond_86
    return v2

    .line 565
    :goto_87
    :try_start_87
    monitor-exit v0
    :try_end_88
    .catchall {:try_start_87 .. :try_end_88} :catchall_3c

    throw p0
.end method

.method private isAllowlistedInstaller(Ljava/lang/String;)Z
    .registers 3

    .line 457
    iget-object v0, p0, Lcom/android/ecm/EnhancedConfirmationService$Stub;->this$0:Lcom/android/ecm/EnhancedConfirmationService;

    invoke-static {v0}, Lcom/android/ecm/EnhancedConfirmationService;->-$$Nest$fgetmTrustedInstallerCertDigests(Lcom/android/ecm/EnhancedConfirmationService;)Ljava/util/Map;

    move-result-object v0

    .line 458
    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 457
    invoke-direct {p0, p1, v0}, Lcom/android/ecm/EnhancedConfirmationService$Stub;->isPackageSignedWithAnyOf(Ljava/lang/String;Ljava/util/List;)Z

    move-result p0

    return p0
.end method

.method private isAllowlistedPackage(Ljava/lang/String;)Z
    .registers 3

    .line 452
    iget-object v0, p0, Lcom/android/ecm/EnhancedConfirmationService$Stub;->this$0:Lcom/android/ecm/EnhancedConfirmationService;

    invoke-static {v0}, Lcom/android/ecm/EnhancedConfirmationService;->-$$Nest$fgetmTrustedPackageCertDigests(Lcom/android/ecm/EnhancedConfirmationService;)Ljava/util/Map;

    move-result-object v0

    .line 453
    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 452
    invoke-direct {p0, p1, v0}, Lcom/android/ecm/EnhancedConfirmationService$Stub;->isPackageSignedWithAnyOf(Ljava/lang/String;Ljava/util/List;)Z

    move-result p0

    return p0
.end method

.method private isPackageEcmGuarded(Ljava/lang/String;I)Z
    .registers 7

    .line 395
    invoke-direct {p0, p1, p2}, Lcom/android/ecm/EnhancedConfirmationService$Stub;->getApplicationInfoAsUser(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    .line 397
    invoke-direct {p0, p1}, Lcom/android/ecm/EnhancedConfirmationService$Stub;->isAllowlistedPackage(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_77

    invoke-direct {p0, p1}, Lcom/android/ecm/EnhancedConfirmationService$Stub;->isAllowlistedInstaller(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_77

    .line 398
    invoke-direct {p0, v0}, Lcom/android/ecm/EnhancedConfirmationService$Stub;->isPackagePreinstalled(Landroid/content/pm/ApplicationInfo;)Z

    move-result v0

    if-eqz v0, :cond_18

    goto :goto_77

    .line 403
    :cond_18
    invoke-direct {p0, p1, p2}, Lcom/android/ecm/EnhancedConfirmationService$Stub;->getAppEcmState(Ljava/lang/String;I)I

    move-result v0

    const/4 v1, 0x2

    const/4 v3, 0x1

    if-eq v0, v1, :cond_76

    if-ne v0, v3, :cond_23

    goto :goto_76

    :cond_23
    if-nez v0, :cond_26

    return v2

    .line 415
    :cond_26
    :try_start_26
    iget-object v0, p0, Lcom/android/ecm/EnhancedConfirmationService$Stub;->mContext:Landroid/content/Context;

    invoke-static {p2}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object v1

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->createContextAsUser(Landroid/os/UserHandle;I)Landroid/content/Context;

    move-result-object v0

    .line 416
    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 417
    invoke-virtual {v0, p1}, Landroid/content/pm/PackageManager;->getInstallSourceInfo(Ljava/lang/String;)Landroid/content/pm/InstallSourceInfo;

    move-result-object p1
    :try_end_38
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_26 .. :try_end_38} :catch_60

    .line 426
    invoke-virtual {p1}, Landroid/content/pm/InstallSourceInfo;->getPackageSource()I

    move-result v0

    const/4 v1, 0x3

    if-eq v0, v1, :cond_5f

    const/4 v1, 0x4

    if-ne v0, v1, :cond_43

    goto :goto_5f

    .line 431
    :cond_43
    invoke-virtual {p1}, Landroid/content/pm/InstallSourceInfo;->getInstallingPackageName()Ljava/lang/String;

    move-result-object p1

    .line 433
    invoke-direct {p0, p1, p2}, Lcom/android/ecm/EnhancedConfirmationService$Stub;->getApplicationInfoAsUser(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object p2

    .line 438
    invoke-direct {p0}, Lcom/android/ecm/EnhancedConfirmationService$Stub;->trustPackagesInstalledViaNonAllowlistedInstallers()Z

    move-result v0

    if-nez v0, :cond_5e

    .line 439
    invoke-direct {p0, p2}, Lcom/android/ecm/EnhancedConfirmationService$Stub;->isPackagePreinstalled(Landroid/content/pm/ApplicationInfo;)Z

    move-result p2

    if-nez p2, :cond_5e

    .line 440
    invoke-direct {p0, p1}, Lcom/android/ecm/EnhancedConfirmationService$Stub;->isAllowlistedInstaller(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_5e

    return v3

    :cond_5e
    return v2

    :cond_5f
    :goto_5f
    return v3

    .line 419
    :catch_60
    invoke-static {}, Lcom/android/ecm/EnhancedConfirmationService;->-$$Nest$sfgetLOG_TAG()Ljava/lang/String;

    move-result-object p0

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Package not found: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    :cond_76
    :goto_76
    return v3

    :cond_77
    :goto_77
    return v2
.end method

.method private isPackagePreinstalled(Landroid/content/pm/ApplicationInfo;)Z
    .registers 3

    const/4 p0, 0x0

    if-nez p1, :cond_4

    return p0

    .line 487
    :cond_4
    iget p1, p1, Landroid/content/pm/ApplicationInfo;->flags:I

    const/4 v0, 0x1

    and-int/2addr p1, v0

    if-eqz p1, :cond_b

    return v0

    :cond_b
    return p0
.end method

.method private isPackageSignedWithAnyOf(Ljava/lang/String;Ljava/util/List;)Z
    .registers 9

    const/4 v0, 0x0

    if-eqz p1, :cond_23

    if-eqz p2, :cond_23

    .line 463
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    move v2, v0

    :goto_a
    if-ge v2, v1, :cond_23

    .line 464
    invoke-interface {p2, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [B

    .line 465
    iget-object v4, p0, Lcom/android/ecm/EnhancedConfirmationService$Stub;->this$0:Lcom/android/ecm/EnhancedConfirmationService;

    invoke-static {v4}, Lcom/android/ecm/EnhancedConfirmationService;->-$$Nest$fgetmPackageManager(Lcom/android/ecm/EnhancedConfirmationService;)Landroid/content/pm/PackageManager;

    move-result-object v4

    const/4 v5, 0x1

    invoke-virtual {v4, p1, v3, v5}, Landroid/content/pm/PackageManager;->hasSigningCertificate(Ljava/lang/String;[BI)Z

    move-result v3

    if-eqz v3, :cond_20

    return v5

    :cond_20
    add-int/lit8 v2, v2, 0x1

    goto :goto_a

    :cond_23
    return v0
.end method

.method private isSettingEcmGuardedForPackage(Ljava/lang/String;Ljava/lang/String;I)Z
    .registers 5

    .line 445
    iget-object v0, p0, Lcom/android/ecm/EnhancedConfirmationService$Stub;->this$0:Lcom/android/ecm/EnhancedConfirmationService;

    iget-object v0, v0, Lcom/android/ecm/EnhancedConfirmationService;->mPerPackageProtectedSettings:Landroid/util/ArraySet;

    invoke-virtual {v0, p1}, Landroid/util/ArraySet;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_c

    const/4 p0, 0x0

    return p0

    .line 448
    :cond_c
    invoke-direct {p0, p2, p3}, Lcom/android/ecm/EnhancedConfirmationService$Stub;->isPackageEcmGuarded(Ljava/lang/String;I)Z

    move-result p0

    return p0
.end method

.method private isSettingEcmProtected(Ljava/lang/String;)Z
    .registers 5

    .line 516
    iget-object v0, p0, Lcom/android/ecm/EnhancedConfirmationService$Stub;->this$0:Lcom/android/ecm/EnhancedConfirmationService;

    invoke-static {v0}, Lcom/android/ecm/EnhancedConfirmationService;->-$$Nest$fgetmPackageManager(Lcom/android/ecm/EnhancedConfirmationService;)Landroid/content/pm/PackageManager;

    move-result-object v0

    const-string v1, "android.software.leanback"

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_35

    iget-object v0, p0, Lcom/android/ecm/EnhancedConfirmationService$Stub;->this$0:Lcom/android/ecm/EnhancedConfirmationService;

    invoke-static {v0}, Lcom/android/ecm/EnhancedConfirmationService;->-$$Nest$fgetmPackageManager(Lcom/android/ecm/EnhancedConfirmationService;)Landroid/content/pm/PackageManager;

    move-result-object v0

    const-string v2, "android.hardware.type.automotive"

    .line 517
    invoke-virtual {v0, v2}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1e

    goto :goto_35

    .line 521
    :cond_1e
    iget-object v0, p0, Lcom/android/ecm/EnhancedConfirmationService$Stub;->this$0:Lcom/android/ecm/EnhancedConfirmationService;

    iget-object v0, v0, Lcom/android/ecm/EnhancedConfirmationService;->mPerPackageProtectedSettings:Landroid/util/ArraySet;

    invoke-virtual {v0, p1}, Landroid/util/ArraySet;->contains(Ljava/lang/Object;)Z

    move-result v0

    const/4 v2, 0x1

    if-eqz v0, :cond_2a

    return v2

    .line 524
    :cond_2a
    iget-object p0, p0, Lcom/android/ecm/EnhancedConfirmationService$Stub;->this$0:Lcom/android/ecm/EnhancedConfirmationService;

    iget-object p0, p0, Lcom/android/ecm/EnhancedConfirmationService;->mUntrustedCallRestrictedSettings:Landroid/util/ArraySet;

    invoke-virtual {p0, p1}, Landroid/util/ArraySet;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_35

    return v2

    :cond_35
    :goto_35
    return v1
.end method

.method private setAppEcmState(Ljava/lang/String;II)V
    .registers 7

    .line 493
    iget-object v0, p0, Lcom/android/ecm/EnhancedConfirmationService$Stub;->this$0:Lcom/android/ecm/EnhancedConfirmationService;

    invoke-static {v0}, Lcom/android/ecm/EnhancedConfirmationService;->-$$Nest$fgetmPackageManager(Lcom/android/ecm/EnhancedConfirmationService;)Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-static {v0, p1, p3}, Lcom/android/ecm/EnhancedConfirmationService;->getPackageUid(Landroid/content/pm/PackageManager;Ljava/lang/String;I)I

    move-result p3

    .line 494
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 496
    :try_start_e
    iget-object p0, p0, Lcom/android/ecm/EnhancedConfirmationService$Stub;->mAppOpsManager:Landroid/app/AppOpsManager;

    const-string v2, "android:access_restricted_settings"

    invoke-virtual {p0, v2, p3, p1, p2}, Landroid/app/AppOpsManager;->setMode(Ljava/lang/String;ILjava/lang/String;I)V
    :try_end_15
    .catchall {:try_start_e .. :try_end_15} :catchall_19

    .line 499
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :catchall_19
    move-exception p0

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 500
    throw p0
.end method

.method private trustPackagesInstalledViaNonAllowlistedInstallers()Z
    .registers 1

    .line 480
    iget-object p0, p0, Lcom/android/ecm/EnhancedConfirmationService$Stub;->this$0:Lcom/android/ecm/EnhancedConfirmationService;

    invoke-static {p0}, Lcom/android/ecm/EnhancedConfirmationService;->-$$Nest$fgetmTrustedInstallerCertDigests(Lcom/android/ecm/EnhancedConfirmationService;)Ljava/util/Map;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Map;->isEmpty()Z

    move-result p0

    return p0
.end method


# virtual methods
.method public clearRestriction(Ljava/lang/String;I)V
    .registers 5

    .line 330
    const-string v0, "clearRestriction"

    invoke-direct {p0, v0, p2}, Lcom/android/ecm/EnhancedConfirmationService$Stub;->enforcePermissions(Ljava/lang/String;I)V

    .line 331
    iget-object v0, p0, Lcom/android/ecm/EnhancedConfirmationService$Stub;->this$0:Lcom/android/ecm/EnhancedConfirmationService;

    invoke-virtual {v0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {p2, v0}, Lcom/android/permission/util/UserUtils;->isUserExistent(ILandroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_12

    return-void

    .line 335
    :cond_12
    const-string v0, "packageName cannot be null or empty"

    invoke-static {p1, v0}, Lcom/android/permission/jarjar/com/android/internal/util/Preconditions;->checkStringNotEmpty(Ljava/lang/CharSequence;Ljava/lang/Object;)Ljava/lang/CharSequence;

    .line 338
    :try_start_17
    invoke-direct {p0, p1, p2}, Lcom/android/ecm/EnhancedConfirmationService$Stub;->getAppEcmState(Ljava/lang/String;I)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_30

    const/4 v0, 0x0

    .line 343
    invoke-direct {p0, p1, v0, p2}, Lcom/android/ecm/EnhancedConfirmationService$Stub;->setAppEcmState(Ljava/lang/String;II)V

    .line 344
    iget-object p0, p0, Lcom/android/ecm/EnhancedConfirmationService$Stub;->this$0:Lcom/android/ecm/EnhancedConfirmationService;

    invoke-static {p0}, Lcom/android/ecm/EnhancedConfirmationService;->-$$Nest$fgetmPackageManager(Lcom/android/ecm/EnhancedConfirmationService;)Landroid/content/pm/PackageManager;

    move-result-object p0

    .line 345
    invoke-static {p0, p1, p2}, Lcom/android/ecm/EnhancedConfirmationService;->getPackageUid(Landroid/content/pm/PackageManager;Ljava/lang/String;I)I

    move-result p0

    .line 344
    invoke-static {p0}, Lcom/android/ecm/EnhancedConfirmationStatsLogUtils;->logRestrictionCleared(I)V

    return-void

    .line 341
    :cond_30
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Clear restriction attempted but not allowed"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_38
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_17 .. :try_end_38} :catch_38

    :catch_38
    move-exception p0

    .line 347
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method

.method public getRestrictionReason(Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;
    .registers 6

    .line 301
    const-string v0, "isRestricted"

    invoke-direct {p0, v0, p3}, Lcom/android/ecm/EnhancedConfirmationService$Stub;->enforcePermissions(Ljava/lang/String;I)V

    .line 302
    iget-object v0, p0, Lcom/android/ecm/EnhancedConfirmationService$Stub;->this$0:Lcom/android/ecm/EnhancedConfirmationService;

    invoke-virtual {v0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {p3, v0}, Lcom/android/permission/util/UserUtils;->isUserExistent(ILandroid/content/Context;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_2d

    .line 303
    invoke-static {}, Lcom/android/ecm/EnhancedConfirmationService;->-$$Nest$sfgetLOG_TAG()Ljava/lang/String;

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

    return-object v1

    .line 307
    :cond_2d
    const-string v0, "packageName cannot be null or empty"

    invoke-static {p1, v0}, Lcom/android/permission/jarjar/com/android/internal/util/Preconditions;->checkStringNotEmpty(Ljava/lang/CharSequence;Ljava/lang/Object;)Ljava/lang/CharSequence;

    .line 308
    const-string v0, "settingIdentifier cannot be null or empty"

    invoke-static {p2, v0}, Lcom/android/permission/jarjar/com/android/internal/util/Preconditions;->checkStringNotEmpty(Ljava/lang/CharSequence;Ljava/lang/Object;)Ljava/lang/CharSequence;

    .line 312
    :try_start_37
    invoke-direct {p0, p2}, Lcom/android/ecm/EnhancedConfirmationService$Stub;->isSettingEcmProtected(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_3e

    return-object v1

    .line 315
    :cond_3e
    invoke-direct {p0, p2, p1, p3}, Lcom/android/ecm/EnhancedConfirmationService$Stub;->isSettingEcmGuardedForPackage(Ljava/lang/String;Ljava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_47

    .line 316
    const-string p0, "package_restricted"

    return-object p0

    .line 319
    :cond_47
    invoke-direct {p0, p2, p1, p3}, Lcom/android/ecm/EnhancedConfirmationService$Stub;->getGlobalProtectionReason(Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0
    :try_end_4b
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_37 .. :try_end_4b} :catch_4f

    if-eqz p0, :cond_4e

    return-object p0

    :cond_4e
    return-object v1

    :catch_4f
    move-exception p0

    .line 325
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method

.method public isClearRestrictionAllowed(Ljava/lang/String;I)Z
    .registers 5

    .line 353
    const-string v0, "isClearRestrictionAllowed"

    invoke-direct {p0, v0, p2}, Lcom/android/ecm/EnhancedConfirmationService$Stub;->enforcePermissions(Ljava/lang/String;I)V

    .line 354
    iget-object v0, p0, Lcom/android/ecm/EnhancedConfirmationService$Stub;->this$0:Lcom/android/ecm/EnhancedConfirmationService;

    invoke-virtual {v0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {p2, v0}, Lcom/android/permission/util/UserUtils;->isUserExistent(ILandroid/content/Context;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_13

    return v1

    .line 358
    :cond_13
    const-string v0, "packageName cannot be null or empty"

    invoke-static {p1, v0}, Lcom/android/permission/jarjar/com/android/internal/util/Preconditions;->checkStringNotEmpty(Ljava/lang/CharSequence;Ljava/lang/Object;)Ljava/lang/CharSequence;

    .line 361
    :try_start_18
    invoke-direct {p0, p1, p2}, Lcom/android/ecm/EnhancedConfirmationService$Stub;->getAppEcmState(Ljava/lang/String;I)I

    move-result p0
    :try_end_1c
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_18 .. :try_end_1c} :catch_21

    const/4 p1, 0x1

    if-ne p0, p1, :cond_20

    return p1

    :cond_20
    return v1

    :catch_21
    move-exception p0

    .line 364
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method

.method public isRestricted(Ljava/lang/String;Ljava/lang/String;I)Z
    .registers 4

    .line 295
    invoke-virtual {p0, p1, p2, p3}, Lcom/android/ecm/EnhancedConfirmationService$Stub;->getRestrictionReason(Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method public setClearRestrictionAllowed(Ljava/lang/String;I)V
    .registers 4

    .line 369
    const-string v0, "setClearRestrictionAllowed"

    invoke-direct {p0, v0, p2}, Lcom/android/ecm/EnhancedConfirmationService$Stub;->enforcePermissions(Ljava/lang/String;I)V

    .line 370
    iget-object v0, p0, Lcom/android/ecm/EnhancedConfirmationService$Stub;->this$0:Lcom/android/ecm/EnhancedConfirmationService;

    invoke-virtual {v0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {p2, v0}, Lcom/android/permission/util/UserUtils;->isUserExistent(ILandroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_12

    goto :goto_21

    .line 374
    :cond_12
    const-string v0, "packageName cannot be null or empty"

    invoke-static {p1, v0}, Lcom/android/permission/jarjar/com/android/internal/util/Preconditions;->checkStringNotEmpty(Ljava/lang/CharSequence;Ljava/lang/Object;)Ljava/lang/CharSequence;

    .line 377
    :try_start_17
    invoke-direct {p0, p1, p2}, Lcom/android/ecm/EnhancedConfirmationService$Stub;->isPackageEcmGuarded(Ljava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_21

    const/4 v0, 0x1

    .line 378
    invoke-direct {p0, p1, v0, p2}, Lcom/android/ecm/EnhancedConfirmationService$Stub;->setAppEcmState(Ljava/lang/String;II)V
    :try_end_21
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_17 .. :try_end_21} :catch_22

    :cond_21
    :goto_21
    return-void

    :catch_22
    move-exception p0

    .line 382
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method
