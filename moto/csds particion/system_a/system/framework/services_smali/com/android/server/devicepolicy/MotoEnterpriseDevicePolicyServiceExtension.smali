.class public Lcom/android/server/devicepolicy/MotoEnterpriseDevicePolicyServiceExtension;
.super Lcom/android/server/devicepolicy/DevicePolicyManagerService;
.source "MotoEnterpriseDevicePolicyServiceExtension.java"


# annotations
.annotation build Lcom/android/internal/annotations/Keep;
.end annotation


# static fields
.field private static final CALLED_FROM_PARENT:Ljava/lang/String; = "calledFromParent"

.field private static final COMMON2_CERT_MOTO_PKG_REFERENCE:Ljava/lang/String; = "com.motorola.motosignature2.app"

.field private static final COMMON_CERT_MOTO_PKG_REFERENCE:Ljava/lang/String; = "com.motorola.motosignature.app"

.field private static final DEBUG_LOG:Z

.field private static final LOG_TAG:Ljava/lang/String;

.field private static final MOTO_OEMCONFIG_DEMO_PACKAGE_NAME:Ljava/lang/String; = "com.motorola.oemconfig.demo"

.field private static final MOTO_OEMCONFIG_PACKAGE_NAME:Ljava/lang/String; = "com.motorola.oemconfig.rel"

.field private static final NOT_CALLED_FROM_PARENT:Ljava/lang/String; = "notCalledFromParent"


# instance fields
.field private final mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

.field private final mRestrictionPoliciesSetByMotoDPMS:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/util/Pair<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method public static synthetic $r8$lambda$KzwgFBtnA38CnmGDXzC4MnahYY8(Lcom/android/server/devicepolicy/MotoEnterpriseDevicePolicyServiceExtension;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/devicepolicy/MotoEnterpriseDevicePolicyServiceExtension;->lambda$setUserRestrictionByMotoDpmsInternal$0(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$_Dr8BEoRV7OoG-8xF-L5t_Z5uG4(Lcom/android/server/devicepolicy/MotoEnterpriseDevicePolicyServiceExtension;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/devicepolicy/MotoEnterpriseDevicePolicyServiceExtension;->lambda$setUserRestriction$1(Ljava/lang/String;)V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 48
    const-class v0, Lcom/android/server/devicepolicy/MotoEnterpriseDevicePolicyServiceExtension;

    .line 49
    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/server/devicepolicy/MotoEnterpriseDevicePolicyServiceExtension;->LOG_TAG:Ljava/lang/String;

    .line 51
    sget-boolean v0, Landroid/os/Build;->IS_DEBUGGABLE:Z

    sput-boolean v0, Lcom/android/server/devicepolicy/MotoEnterpriseDevicePolicyServiceExtension;->DEBUG_LOG:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 4
    .param p1, "context"    # Landroid/content/Context;

    .line 73
    invoke-direct {p0, p1}, Lcom/android/server/devicepolicy/DevicePolicyManagerService;-><init>(Landroid/content/Context;)V

    .line 67
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/devicepolicy/MotoEnterpriseDevicePolicyServiceExtension;->mRestrictionPoliciesSetByMotoDPMS:Ljava/util/Map;

    .line 74
    sget-boolean v0, Lcom/android/server/devicepolicy/MotoEnterpriseDevicePolicyServiceExtension;->DEBUG_LOG:Z

    if-eqz v0, :cond_15

    .line 75
    sget-object v0, Lcom/android/server/devicepolicy/MotoEnterpriseDevicePolicyServiceExtension;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Reached constructor"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 78
    :cond_15
    invoke-static {}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getInstance()Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/devicepolicy/MotoEnterpriseDevicePolicyServiceExtension;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    .line 79
    invoke-direct {p0}, Lcom/android/server/devicepolicy/MotoEnterpriseDevicePolicyServiceExtension;->initializeRestrictionPoliciesSetByMotoDPMS()V

    .line 80
    return-void
.end method

.method private callingIsCOPE(Ljava/lang/String;I)Z
    .registers 5
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "userId"    # I

    .line 579
    const/4 v0, 0x0

    if-nez p1, :cond_4

    return v0

    .line 581
    :cond_4
    invoke-virtual {p0, p2}, Lcom/android/server/devicepolicy/DevicePolicyManagerService;->getProfileOwnerAsUser(I)Landroid/content/ComponentName;

    move-result-object v1

    .line 582
    .local v1, "profileOwner":Landroid/content/ComponentName;
    if-nez v1, :cond_b

    .line 583
    return v0

    .line 586
    :cond_b
    invoke-virtual {p0, v1, p2}, Lcom/android/server/devicepolicy/DevicePolicyManagerService;->extendedIsProfileOwnerOfOrganizationOwnedDevice(Landroid/content/ComponentName;I)Z

    move-result v0

    return v0
.end method

.method private callingIsDO(Ljava/lang/String;)Z
    .registers 3
    .param p1, "packageName"    # Ljava/lang/String;

    .line 495
    if-nez p1, :cond_4

    const/4 v0, 0x0

    return v0

    .line 497
    :cond_4
    invoke-direct {p0, p1}, Lcom/android/server/devicepolicy/MotoEnterpriseDevicePolicyServiceExtension;->isDeviceOwnerApp(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method private callingIsOemConfig(Landroid/content/pm/PackageManager;Ljava/lang/String;)Z
    .registers 5
    .param p1, "pm"    # Landroid/content/pm/PackageManager;
    .param p2, "packageName"    # Ljava/lang/String;

    .line 501
    const/4 v0, 0x0

    if-nez p2, :cond_4

    return v0

    .line 503
    :cond_4
    const-string v1, "com.motorola.oemconfig.rel"

    invoke-virtual {v1, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    nop

    if-nez v1, :cond_16

    .line 504
    const-string v1, "com.motorola.oemconfig.demo"

    invoke-virtual {v1, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_16

    return v0

    .line 506
    :cond_16
    invoke-direct {p0, p1, p2}, Lcom/android/server/devicepolicy/MotoEnterpriseDevicePolicyServiceExtension;->isMotoApp(Landroid/content/pm/PackageManager;Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method private canDeviceOwnerChangeByMoto(Ljava/lang/String;)Z
    .registers 9
    .param p1, "key"    # Ljava/lang/String;

    .line 606
    const/4 v0, 0x0

    .line 607
    .local v0, "res":Z
    const-string v1, "canDeviceOwnerChangeByMoto"

    .line 609
    .local v1, "methodName":Ljava/lang/String;
    :try_start_3
    const-string v2, "com.motorola.internal.enterprise.MotoUserRestrictionsUtils"

    .line 610
    .local v2, "className":Ljava/lang/String;
    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    .line 612
    .local v3, "clazz":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Class;

    const-class v5, Ljava/lang/String;

    const/4 v6, 0x0

    aput-object v5, v4, v6

    invoke-virtual {v3, v1, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    .line 613
    .local v4, "method":Ljava/lang/reflect/Method;
    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v5

    const/4 v6, 0x0

    invoke-virtual {v4, v6, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Boolean;

    invoke-virtual {v5}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5
    :try_end_24
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_24} :catch_26

    move v0, v5

    .line 616
    .end local v2    # "className":Ljava/lang/String;
    .end local v3    # "clazz":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .end local v4    # "method":Ljava/lang/reflect/Method;
    goto :goto_3d

    .line 614
    :catch_26
    move-exception v2

    .line 615
    .local v2, "e":Ljava/lang/Exception;
    sget-object v3, Lcom/android/server/devicepolicy/MotoEnterpriseDevicePolicyServiceExtension;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Failed canDeviceOwnerChangeByMoto, "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 617
    .end local v2    # "e":Ljava/lang/Exception;
    :goto_3d
    return v0
.end method

.method private canProfileOwnerOfOrganizationOwnedDeviceChangeByMoto(Ljava/lang/String;)Z
    .registers 9
    .param p1, "key"    # Ljava/lang/String;

    .line 591
    const/4 v0, 0x0

    .line 592
    .local v0, "res":Z
    const-string v1, "canProfileOwnerOfOrganizationOwnedDeviceChangeByMoto"

    .line 594
    .local v1, "methodName":Ljava/lang/String;
    :try_start_3
    const-string v2, "com.motorola.internal.enterprise.MotoUserRestrictionsUtils"

    .line 595
    .local v2, "className":Ljava/lang/String;
    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    .line 597
    .local v3, "clazz":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Class;

    const-class v5, Ljava/lang/String;

    const/4 v6, 0x0

    aput-object v5, v4, v6

    invoke-virtual {v3, v1, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    .line 598
    .local v4, "method":Ljava/lang/reflect/Method;
    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v5

    const/4 v6, 0x0

    invoke-virtual {v4, v6, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Boolean;

    invoke-virtual {v5}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5
    :try_end_24
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_24} :catch_26

    move v0, v5

    .line 601
    .end local v2    # "className":Ljava/lang/String;
    .end local v3    # "clazz":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .end local v4    # "method":Ljava/lang/reflect/Method;
    goto :goto_3d

    .line 599
    :catch_26
    move-exception v2

    .line 600
    .local v2, "e":Ljava/lang/Exception;
    sget-object v3, Lcom/android/server/devicepolicy/MotoEnterpriseDevicePolicyServiceExtension;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Failed canProfileOwnerOfOrganizationOwnedDeviceChangeByMoto, "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 602
    .end local v2    # "e":Ljava/lang/Exception;
    :goto_3d
    return v0
.end method

.method private checkCalling(Ljava/lang/String;)V
    .registers 13
    .param p1, "feature"    # Ljava/lang/String;

    .line 460
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    .line 461
    .local v0, "callingUid":I
    iget-object v1, p0, Lcom/android/server/devicepolicy/DevicePolicyManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    .line 463
    .local v1, "pm":Landroid/content/pm/PackageManager;
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v2

    .line 465
    .local v2, "token":J
    invoke-direct {p0, v1, v0}, Lcom/android/server/devicepolicy/MotoEnterpriseDevicePolicyServiceExtension;->getPackageNameByUid(Landroid/content/pm/PackageManager;I)Ljava/lang/String;

    move-result-object v4

    .line 466
    .local v4, "packageName":Ljava/lang/String;
    invoke-direct {p0, v1, v4}, Lcom/android/server/devicepolicy/MotoEnterpriseDevicePolicyServiceExtension;->callingIsOemConfig(Landroid/content/pm/PackageManager;Ljava/lang/String;)Z

    move-result v5

    .line 468
    .local v5, "isOemConfig":Z
    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 470
    invoke-direct {p0, v4}, Lcom/android/server/devicepolicy/MotoEnterpriseDevicePolicyServiceExtension;->callingIsDO(Ljava/lang/String;)Z

    move-result v6

    .line 471
    .local v6, "isDO":Z
    invoke-static {v0}, Landroid/os/UserHandle;->getUserId(I)I

    move-result v7

    invoke-direct {p0, v4, v7}, Lcom/android/server/devicepolicy/MotoEnterpriseDevicePolicyServiceExtension;->callingIsCOPE(Ljava/lang/String;I)Z

    move-result v7

    .line 472
    .local v7, "isCOPE":Z
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_33

    .line 473
    invoke-direct {p0, v0, p1}, Lcom/android/server/devicepolicy/MotoEnterpriseDevicePolicyServiceExtension;->isCallerLicensedToUseMotoDpms(ILjava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_33

    const/4 v8, 0x1

    goto :goto_34

    :cond_33
    const/4 v8, 0x0

    :goto_34
    nop

    .line 475
    .local v8, "isLicensed":Z
    if-nez v6, :cond_3d

    if-nez v7, :cond_3d

    if-nez v5, :cond_3d

    if-eqz v8, :cond_3e

    :cond_3d
    goto :goto_46

    .line 476
    :cond_3e
    new-instance v9, Ljava/lang/SecurityException;

    const-string v10, "Caller is not authorized to access enterprise API"

    invoke-direct {v9, v10}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v9

    .line 478
    :goto_46
    return-void
.end method

.method private checkCallingIsSystem()V
    .registers 6

    .line 527
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    .line 528
    .local v0, "uid":I
    iget-object v1, p0, Lcom/android/server/devicepolicy/DevicePolicyManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    .line 529
    .local v1, "pm":Landroid/content/pm/PackageManager;
    nop

    .line 530
    const/16 v2, 0x3e8

    invoke-virtual {v1, v0, v2}, Landroid/content/pm/PackageManager;->checkSignatures(II)I

    move-result v2

    if-nez v2, :cond_15

    const/4 v2, 0x1

    goto :goto_16

    :cond_15
    const/4 v2, 0x0

    .line 531
    .local v2, "isSystem":Z
    :goto_16
    if-eqz v2, :cond_19

    .line 534
    return-void

    .line 532
    :cond_19
    new-instance v3, Ljava/lang/SecurityException;

    const-string v4, "Caller is not authorized to access enterprise API"

    invoke-direct {v3, v4}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v3
.end method

.method private enableFDRPrevention(Z)V
    .registers 7
    .param p1, "enable"    # Z

    .line 138
    sget-object v0, Lcom/android/server/devicepolicy/MotoEnterpriseDevicePolicyServiceExtension;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "enableFDRPrevention: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 139
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 140
    .local v0, "id":J
    invoke-direct {p0}, Lcom/android/server/devicepolicy/MotoEnterpriseDevicePolicyServiceExtension;->hasMotoDevicePolicyAdapterService()Z

    move-result v2

    if-eqz v2, :cond_3b

    .line 141
    iget-object v2, p0, Lcom/android/server/devicepolicy/MotoEnterpriseDevicePolicyServiceExtension;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {v2, p1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->setFdrProtection(Z)V

    .line 142
    sget-object v2, Lcom/android/server/devicepolicy/MotoEnterpriseDevicePolicyServiceExtension;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Set FDR state to: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 144
    :cond_3b
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 145
    return-void
.end method

.method private enforceCanSetRestrictionByMotoDPMS(Lcom/android/server/devicepolicy/CallerIdentity;Lcom/android/server/devicepolicy/ActiveAdmin;Ljava/lang/String;)V
    .registers 9
    .param p1, "callerIdentity"    # Lcom/android/server/devicepolicy/CallerIdentity;
    .param p2, "activeAdmin"    # Lcom/android/server/devicepolicy/ActiveAdmin;
    .param p3, "key"    # Ljava/lang/String;

    .line 567
    nop

    .line 568
    invoke-virtual {p0, p1}, Lcom/android/server/devicepolicy/DevicePolicyManagerService;->extendedIsProfileOwnerOfOrganizationOwnedDevice(Lcom/android/server/devicepolicy/CallerIdentity;)Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_11

    .line 569
    invoke-direct {p0, p3}, Lcom/android/server/devicepolicy/MotoEnterpriseDevicePolicyServiceExtension;->canProfileOwnerOfOrganizationOwnedDeviceChangeByMoto(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_11

    move v0, v2

    goto :goto_12

    :cond_11
    move v0, v1

    :goto_12
    nop

    .line 570
    .local v0, "isProfileOwnerOfOrgOwnedDeviceAndCanChangeByMoto":Z
    invoke-virtual {p0, p2}, Lcom/android/server/devicepolicy/DevicePolicyManagerService;->isDeviceOwner(Lcom/android/server/devicepolicy/ActiveAdmin;)Z

    move-result v3

    if-eqz v3, :cond_21

    .line 571
    invoke-direct {p0, p3}, Lcom/android/server/devicepolicy/MotoEnterpriseDevicePolicyServiceExtension;->canDeviceOwnerChangeByMoto(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_21

    move v1, v2

    goto :goto_22

    :cond_21
    nop

    :goto_22
    nop

    .line 572
    .local v1, "isDeviceOwnerAndCanChangeByMoto":Z
    if-nez v0, :cond_27

    if-eqz v1, :cond_28

    :cond_27
    goto :goto_47

    .line 573
    :cond_28
    new-instance v2, Ljava/lang/SecurityException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Cannot set this restriction "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " by "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 576
    :goto_47
    return-void
.end method

.method private getCallerIdentityByMotoDPMS(Landroid/content/ComponentName;I)Lcom/android/server/devicepolicy/CallerIdentity;
    .registers 8
    .param p1, "adminComponent"    # Landroid/content/ComponentName;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "callerId"    # I

    .line 538
    const/4 v0, 0x0

    .line 540
    .local v0, "admin":Lcom/android/server/devicepolicy/ActiveAdmin;
    invoke-virtual {p0, p2}, Lcom/android/server/devicepolicy/DevicePolicyManagerService;->getUserData(I)Lcom/android/server/devicepolicy/DevicePolicyData;

    move-result-object v1

    .line 541
    .local v1, "policy":Lcom/android/server/devicepolicy/DevicePolicyData;
    iget-object v2, v1, Lcom/android/server/devicepolicy/DevicePolicyData;->mAdminMap:Landroid/util/ArrayMap;

    invoke-virtual {v2, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    move-object v0, v2

    check-cast v0, Lcom/android/server/devicepolicy/ActiveAdmin;

    .line 545
    if-eqz v0, :cond_28

    invoke-virtual {v0}, Lcom/android/server/devicepolicy/ActiveAdmin;->getUid()I

    move-result v2

    invoke-static {v2}, Landroid/os/UserHandle;->getUserId(I)I

    move-result v2

    if-ne p2, v2, :cond_28

    .line 551
    new-instance v2, Lcom/android/server/devicepolicy/CallerIdentity;

    invoke-virtual {v0}, Lcom/android/server/devicepolicy/ActiveAdmin;->getUid()I

    move-result v3

    invoke-virtual {p1}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v3, v4, p1}, Lcom/android/server/devicepolicy/CallerIdentity;-><init>(ILjava/lang/String;Landroid/content/ComponentName;)V

    return-object v2

    .line 546
    :cond_28
    new-instance v2, Ljava/lang/SecurityException;

    .line 548
    invoke-virtual {v0}, Lcom/android/server/devicepolicy/ActiveAdmin;->getUid()I

    move-result v3

    invoke-static {v3}, Landroid/os/UserHandle;->getUserId(I)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {p1, v3, v4}, [Ljava/lang/Object;

    move-result-object v3

    .line 546
    const-string v4, "Admin %s (user %d) does not exist or is not owned by user %d"

    invoke-static {v4, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method private getOwnerComponentName(I)Landroid/content/ComponentName;
    .registers 4
    .param p1, "callerUserId"    # I

    .line 555
    iget-object v0, p0, Lcom/android/server/devicepolicy/DevicePolicyManagerService;->mOwners:Lcom/android/server/devicepolicy/Owners;

    invoke-virtual {v0}, Lcom/android/server/devicepolicy/Owners;->getDeviceOwnerUserIdAndComponent()Landroid/util/Pair;

    move-result-object v0

    .line 557
    .local v0, "deviceOwner":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Integer;Landroid/content/ComponentName;>;"
    if-eqz v0, :cond_11

    iget-object v1, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    if-eqz v1, :cond_11

    .line 559
    iget-object v1, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v1, Landroid/content/ComponentName;

    return-object v1

    .line 561
    :cond_11
    invoke-virtual {p0, p1}, Lcom/android/server/devicepolicy/DevicePolicyManagerService;->getProfileOwnerAsUser(I)Landroid/content/ComponentName;

    move-result-object v1

    return-object v1
.end method

.method private getPackageNameByUid(Landroid/content/pm/PackageManager;I)Ljava/lang/String;
    .registers 5
    .param p1, "pm"    # Landroid/content/pm/PackageManager;
    .param p2, "callingUid"    # I

    .line 510
    invoke-virtual {p1, p2}, Landroid/content/pm/PackageManager;->getPackagesForUid(I)[Ljava/lang/String;

    move-result-object v0

    .line 512
    .local v0, "packageNames":[Ljava/lang/String;
    if-nez v0, :cond_8

    const/4 v1, 0x0

    return-object v1

    .line 514
    :cond_8
    const/4 v1, 0x0

    aget-object v1, v0, v1

    return-object v1
.end method

.method private hasMotoDevicePolicyAdapterService()Z
    .registers 2

    .line 429
    iget-object v0, p0, Lcom/android/server/devicepolicy/MotoEnterpriseDevicePolicyServiceExtension;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->hasMotoDevicePolicyAdapterService()Z

    move-result v0

    return v0
.end method

.method private initializeRestrictionPoliciesSetByMotoDPMS()V
    .registers 5

    .line 83
    invoke-direct {p0}, Lcom/android/server/devicepolicy/MotoEnterpriseDevicePolicyServiceExtension;->hasMotoDevicePolicyAdapterService()Z

    move-result v0

    if-nez v0, :cond_7

    .line 84
    return-void

    .line 87
    :cond_7
    iget-object v0, p0, Lcom/android/server/devicepolicy/MotoEnterpriseDevicePolicyServiceExtension;->mRestrictionPoliciesSetByMotoDPMS:Ljava/util/Map;

    new-instance v1, Landroid/util/Pair;

    iget-object v2, p0, Lcom/android/server/devicepolicy/MotoEnterpriseDevicePolicyServiceExtension;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    .line 88
    invoke-virtual {v2}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getFdrCustomPropertyName()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/android/server/devicepolicy/MotoEnterpriseDevicePolicyServiceExtension;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    .line 89
    invoke-virtual {v3}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getFdrGooglePropertyName()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 87
    const-string/jumbo v2, "no_factory_reset"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 90
    iget-object v0, p0, Lcom/android/server/devicepolicy/MotoEnterpriseDevicePolicyServiceExtension;->mRestrictionPoliciesSetByMotoDPMS:Ljava/util/Map;

    new-instance v1, Landroid/util/Pair;

    iget-object v2, p0, Lcom/android/server/devicepolicy/MotoEnterpriseDevicePolicyServiceExtension;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    .line 91
    invoke-virtual {v2}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getAirplaneModeCustomPropertyName()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/android/server/devicepolicy/MotoEnterpriseDevicePolicyServiceExtension;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    .line 92
    invoke-virtual {v3}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getAirplaneModeGooglePropertyName()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 90
    const-string/jumbo v2, "no_airplane_mode"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 94
    iget-object v0, p0, Lcom/android/server/devicepolicy/MotoEnterpriseDevicePolicyServiceExtension;->mRestrictionPoliciesSetByMotoDPMS:Ljava/util/Map;

    new-instance v1, Landroid/util/Pair;

    iget-object v2, p0, Lcom/android/server/devicepolicy/MotoEnterpriseDevicePolicyServiceExtension;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    .line 95
    invoke-virtual {v2}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getSafeModeCustomPropertyName()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/android/server/devicepolicy/MotoEnterpriseDevicePolicyServiceExtension;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    .line 96
    invoke-virtual {v3}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getSafeModeGooglePropertyName()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 94
    const-string/jumbo v2, "no_safe_boot"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 98
    iget-object v0, p0, Lcom/android/server/devicepolicy/MotoEnterpriseDevicePolicyServiceExtension;->mRestrictionPoliciesSetByMotoDPMS:Ljava/util/Map;

    new-instance v1, Landroid/util/Pair;

    iget-object v2, p0, Lcom/android/server/devicepolicy/MotoEnterpriseDevicePolicyServiceExtension;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    .line 99
    invoke-virtual {v2}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getPowerOffCustomPropertyName()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/android/server/devicepolicy/MotoEnterpriseDevicePolicyServiceExtension;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    .line 100
    invoke-virtual {v3}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getPowerOffGooglePropertyName()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 98
    const-string/jumbo v2, "no_debugging_features"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 102
    iget-object v0, p0, Lcom/android/server/devicepolicy/MotoEnterpriseDevicePolicyServiceExtension;->mRestrictionPoliciesSetByMotoDPMS:Ljava/util/Map;

    new-instance v1, Landroid/util/Pair;

    iget-object v2, p0, Lcom/android/server/devicepolicy/MotoEnterpriseDevicePolicyServiceExtension;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    .line 104
    invoke-virtual {v2}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getDisallowBluetoothSharingCustomPropertyName()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/android/server/devicepolicy/MotoEnterpriseDevicePolicyServiceExtension;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    .line 105
    invoke-virtual {v3}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getDisallowBluetoothSharingGooglePropertyName()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 102
    const-string/jumbo v2, "no_bluetooth_sharing"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 107
    return-void
.end method

.method private isCallerLicensedToUseMotoDpms(ILjava/lang/String;)Z
    .registers 5
    .param p1, "callingUid"    # I
    .param p2, "feature"    # Ljava/lang/String;

    .line 518
    iget-object v0, p0, Lcom/android/server/devicepolicy/DevicePolicyManagerService;->mContext:Landroid/content/Context;

    const-class v1, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    .line 521
    .local v0, "licenseManager":Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;
    if-nez v0, :cond_e

    const/4 v1, 0x0

    return v1

    .line 523
    :cond_e
    invoke-virtual {v0, p1, p2}, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->isCallerLicensed(ILjava/lang/String;)Z

    move-result v1

    return v1
.end method

.method private isDeviceOwnerApp(Ljava/lang/String;)Z
    .registers 4
    .param p1, "packageName"    # Ljava/lang/String;

    .line 481
    const/4 v0, 0x0

    if-nez p1, :cond_4

    .line 482
    return v0

    .line 485
    :cond_4
    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Lcom/android/server/devicepolicy/DevicePolicyManagerService;->getDeviceOwnerComponent(Z)Landroid/content/ComponentName;

    move-result-object v1

    .line 487
    .local v1, "deviceOwner":Landroid/content/ComponentName;
    if-nez v1, :cond_c

    .line 488
    return v0

    .line 491
    :cond_c
    invoke-virtual {v1}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method private isMotoApp(Landroid/content/pm/PackageManager;Ljava/lang/String;)Z
    .registers 4
    .param p1, "pm"    # Landroid/content/pm/PackageManager;
    .param p2, "pkgName"    # Ljava/lang/String;

    .line 224
    const-string v0, "com.motorola.motosignature.app"

    invoke-virtual {p1, v0, p2}, Landroid/content/pm/PackageManager;->checkSignatures(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    nop

    if-eqz v0, :cond_14

    .line 226
    const-string v0, "com.motorola.motosignature2.app"

    invoke-virtual {p1, v0, p2}, Landroid/content/pm/PackageManager;->checkSignatures(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_12

    goto :goto_14

    .line 231
    :cond_12
    const/4 v0, 0x0

    return v0

    .line 228
    :cond_14
    :goto_14
    const/4 v0, 0x1

    return v0
.end method

.method private synthetic lambda$setUserRestriction$1(Ljava/lang/String;)V
    .registers 3
    .param p1, "key"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 404
    iget-object v0, p0, Lcom/android/server/devicepolicy/DevicePolicyManagerService;->mUserManager:Landroid/os/UserManager;

    invoke-virtual {v0, p1}, Landroid/os/UserManager;->hasUserRestrictionOnAnyUser(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_c

    .line 405
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/android/server/devicepolicy/MotoEnterpriseDevicePolicyServiceExtension;->enableFDRPrevention(Z)V

    .line 407
    :cond_c
    return-void
.end method

.method private synthetic lambda$setUserRestrictionByMotoDpmsInternal$0(Ljava/lang/String;)V
    .registers 3
    .param p1, "key"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 279
    iget-object v0, p0, Lcom/android/server/devicepolicy/DevicePolicyManagerService;->mUserManager:Landroid/os/UserManager;

    invoke-virtual {v0, p1}, Landroid/os/UserManager;->hasUserRestrictionOnAnyUser(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_c

    .line 280
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/android/server/devicepolicy/MotoEnterpriseDevicePolicyServiceExtension;->enableFDRPrevention(Z)V

    .line 282
    :cond_c
    return-void
.end method

.method private setMinimumRequiredWifiSecurityLevelByMotoDpmsInternal(ILandroid/os/UserHandle;)V
    .registers 12
    .param p1, "level"    # I
    .param p2, "caller"    # Landroid/os/UserHandle;

    .line 341
    const/4 v0, 0x0

    .line 342
    .local v0, "who":Landroid/content/ComponentName;
    const/4 v1, 0x0

    .line 343
    .local v1, "activeAdmin":Lcom/android/server/devicepolicy/ActiveAdmin;
    const/4 v2, 0x0

    .line 344
    .local v2, "callerIdentity":Lcom/android/server/devicepolicy/CallerIdentity;
    invoke-virtual {p2}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v3

    invoke-direct {p0, v3}, Lcom/android/server/devicepolicy/MotoEnterpriseDevicePolicyServiceExtension;->getOwnerComponentName(I)Landroid/content/ComponentName;

    move-result-object v0

    .line 345
    if-nez v0, :cond_15

    .line 346
    sget-object v3, Lcom/android/server/devicepolicy/MotoEnterpriseDevicePolicyServiceExtension;->LOG_TAG:Ljava/lang/String;

    const-string v4, "Device has no owner."

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 347
    return-void

    .line 351
    :cond_15
    invoke-virtual {p2}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v3

    invoke-direct {p0, v0, v3}, Lcom/android/server/devicepolicy/MotoEnterpriseDevicePolicyServiceExtension;->getCallerIdentityByMotoDPMS(Landroid/content/ComponentName;I)Lcom/android/server/devicepolicy/CallerIdentity;

    move-result-object v2

    .line 354
    invoke-virtual {v2}, Lcom/android/server/devicepolicy/CallerIdentity;->getUid()I

    move-result v3

    invoke-static {v3}, Landroid/os/UserHandle;->getUserId(I)I

    move-result v3

    .line 356
    .local v3, "ownerUserId":I
    const/4 v4, 0x0

    .line 359
    .local v4, "changed":Z
    invoke-virtual {p0}, Lcom/android/server/devicepolicy/DevicePolicyManagerService;->getLockObject()Ljava/lang/Object;

    move-result-object v5

    monitor-enter v5

    .line 360
    :try_start_2b
    invoke-virtual {p0, v3}, Lcom/android/server/devicepolicy/DevicePolicyManagerService;->extendedGetProfileOwnerOrDeviceOwnerLocked(I)Lcom/android/server/devicepolicy/ActiveAdmin;

    move-result-object v6

    move-object v1, v6

    .line 361
    if-nez v1, :cond_4c

    .line 362
    sget-object v6, Lcom/android/server/devicepolicy/MotoEnterpriseDevicePolicyServiceExtension;->LOG_TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "No active admin by "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 363
    monitor-exit v5

    return-void

    .line 370
    :catchall_4a
    move-exception v6

    goto :goto_5f

    .line 365
    :cond_4c
    iget v6, v1, Lcom/android/server/devicepolicy/ActiveAdmin;->mWifiMinimumSecurityLevel:I

    if-eq v6, p1, :cond_53

    .line 366
    iput p1, v1, Lcom/android/server/devicepolicy/ActiveAdmin;->mWifiMinimumSecurityLevel:I

    .line 367
    const/4 v4, 0x1

    .line 369
    :cond_53
    if-eqz v4, :cond_58

    invoke-virtual {p0, v3}, Lcom/android/server/devicepolicy/DevicePolicyManagerService;->extendedSaveSettingsLocked(I)V

    .line 370
    :cond_58
    monitor-exit v5
    :try_end_59
    .catchall {:try_start_2b .. :try_end_59} :catchall_4a

    .line 371
    if-eqz v4, :cond_5e

    invoke-virtual {p0, p1}, Lcom/android/server/devicepolicy/DevicePolicyManagerService;->extendedNotifyMinimumRequiredWifiSecurityLevelChanged(I)V

    .line 372
    :cond_5e
    return-void

    .line 370
    :goto_5f
    :try_start_5f
    monitor-exit v5
    :try_end_60
    .catchall {:try_start_5f .. :try_end_60} :catchall_4a

    throw v6
.end method

.method private setUserRestrictionByMotoDpmsInternal(Ljava/lang/String;ZZLandroid/os/UserHandle;)V
    .registers 16
    .param p1, "key"    # Ljava/lang/String;
    .param p2, "enabled"    # Z
    .param p3, "parent"    # Z
    .param p4, "caller"    # Landroid/os/UserHandle;

    .line 236
    invoke-static {p1}, Lcom/android/server/pm/UserRestrictionsUtils;->isValidRestriction(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_7

    .line 237
    return-void

    .line 240
    :cond_7
    const/4 v0, 0x0

    .line 241
    .local v0, "who":Landroid/content/ComponentName;
    const/4 v1, 0x0

    .line 242
    .local v1, "activeAdmin":Lcom/android/server/devicepolicy/ActiveAdmin;
    const/4 v2, 0x0

    .line 243
    .local v2, "callerIdentity":Lcom/android/server/devicepolicy/CallerIdentity;
    invoke-virtual {p4}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v3

    invoke-direct {p0, v3}, Lcom/android/server/devicepolicy/MotoEnterpriseDevicePolicyServiceExtension;->getOwnerComponentName(I)Landroid/content/ComponentName;

    move-result-object v0

    .line 244
    if-nez v0, :cond_1c

    .line 245
    sget-object v3, Lcom/android/server/devicepolicy/MotoEnterpriseDevicePolicyServiceExtension;->LOG_TAG:Ljava/lang/String;

    const-string v4, "Device has no owner."

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 246
    return-void

    .line 250
    :cond_1c
    invoke-virtual {p4}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v3

    invoke-direct {p0, v0, v3}, Lcom/android/server/devicepolicy/MotoEnterpriseDevicePolicyServiceExtension;->getCallerIdentityByMotoDPMS(Landroid/content/ComponentName;I)Lcom/android/server/devicepolicy/CallerIdentity;

    move-result-object v2

    .line 253
    invoke-virtual {v2}, Lcom/android/server/devicepolicy/CallerIdentity;->getUid()I

    move-result v3

    invoke-static {v3}, Landroid/os/UserHandle;->getUserId(I)I

    move-result v3

    .line 256
    .local v3, "ownerUserId":I
    invoke-virtual {p0}, Lcom/android/server/devicepolicy/DevicePolicyManagerService;->getLockObject()Ljava/lang/Object;

    move-result-object v4

    monitor-enter v4

    .line 257
    nop

    .line 258
    :try_start_32
    invoke-virtual {p0, v3}, Lcom/android/server/devicepolicy/DevicePolicyManagerService;->extendedGetDeviceOrProfileOwnerAdminLocked(I)Lcom/android/server/devicepolicy/ActiveAdmin;

    move-result-object v5

    .line 257
    invoke-virtual {p0, v5, p3}, Lcom/android/server/devicepolicy/DevicePolicyManagerService;->getParentOfAdminIfRequired(Lcom/android/server/devicepolicy/ActiveAdmin;Z)Lcom/android/server/devicepolicy/ActiveAdmin;

    move-result-object v5

    move-object v1, v5

    .line 259
    monitor-exit v4
    :try_end_3c
    .catchall {:try_start_32 .. :try_end_3c} :catchall_c2

    .line 260
    if-nez v1, :cond_55

    .line 261
    sget-object v4, Lcom/android/server/devicepolicy/MotoEnterpriseDevicePolicyServiceExtension;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "No active admin by "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 262
    return-void

    .line 266
    :cond_55
    invoke-direct {p0, v2, v1, p1}, Lcom/android/server/devicepolicy/MotoEnterpriseDevicePolicyServiceExtension;->enforceCanSetRestrictionByMotoDPMS(Lcom/android/server/devicepolicy/CallerIdentity;Lcom/android/server/devicepolicy/ActiveAdmin;Ljava/lang/String;)V

    .line 269
    nop

    .line 270
    invoke-static {v0, v3, v1}, Lcom/android/server/devicepolicy/EnforcingAdmin;->createEnterpriseEnforcingAdmin(Landroid/content/ComponentName;ILcom/android/server/devicepolicy/ActiveAdmin;)Lcom/android/server/devicepolicy/EnforcingAdmin;

    move-result-object v10

    .line 271
    .local v10, "admin":Lcom/android/server/devicepolicy/EnforcingAdmin;
    move-object v4, p0

    move-object v5, v2

    move-object v6, v10

    move-object v7, p1

    move v8, p2

    move v9, p3

    invoke-virtual/range {v4 .. v9}, Lcom/android/server/devicepolicy/DevicePolicyManagerService;->extendedSetBackwardCompatibleUserRestriction(Lcom/android/server/devicepolicy/CallerIdentity;Lcom/android/server/devicepolicy/EnforcingAdmin;Ljava/lang/String;ZZ)V

    .line 274
    const-string/jumbo v4, "no_factory_reset"

    invoke-virtual {p1, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_7e

    .line 275
    if-eqz p2, :cond_76

    .line 276
    const/4 v4, 0x1

    invoke-direct {p0, v4}, Lcom/android/server/devicepolicy/MotoEnterpriseDevicePolicyServiceExtension;->enableFDRPrevention(Z)V

    goto :goto_7e

    .line 278
    :cond_76
    new-instance v4, Lcom/android/server/devicepolicy/MotoEnterpriseDevicePolicyServiceExtension$$ExternalSyntheticLambda0;

    invoke-direct {v4, p0, p1}, Lcom/android/server/devicepolicy/MotoEnterpriseDevicePolicyServiceExtension$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/devicepolicy/MotoEnterpriseDevicePolicyServiceExtension;Ljava/lang/String;)V

    invoke-static {v4}, Landroid/os/Binder;->withCleanCallingIdentity(Lcom/android/internal/util/FunctionalUtils$ThrowingRunnable;)V

    .line 286
    :cond_7e
    :goto_7e
    if-eqz p2, :cond_83

    .line 287
    const/16 v4, 0xc

    goto :goto_85

    .line 288
    :cond_83
    const/16 v4, 0xd

    :goto_85
    nop

    .line 289
    .local v4, "eventId":I
    nop

    .line 290
    invoke-static {v4}, Landroid/app/admin/DevicePolicyEventLogger;->createEvent(I)Landroid/app/admin/DevicePolicyEventLogger;

    move-result-object v5

    .line 291
    invoke-virtual {v5, v0}, Landroid/app/admin/DevicePolicyEventLogger;->setAdmin(Landroid/content/ComponentName;)Landroid/app/admin/DevicePolicyEventLogger;

    move-result-object v5

    .line 292
    if-eqz p3, :cond_94

    const-string v6, "calledFromParent"

    goto :goto_97

    :cond_94
    const-string/jumbo v6, "notCalledFromParent"

    :goto_97
    filled-new-array {p1, v6}, [Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/app/admin/DevicePolicyEventLogger;->setStrings([Ljava/lang/String;)Landroid/app/admin/DevicePolicyEventLogger;

    move-result-object v5

    .line 293
    invoke-virtual {v5}, Landroid/app/admin/DevicePolicyEventLogger;->write()V

    .line 294
    invoke-static {}, Landroid/app/admin/SecurityLog;->isLoggingEnabled()Z

    move-result v5

    if-eqz v5, :cond_c1

    .line 295
    if-eqz p2, :cond_ae

    .line 296
    const v5, 0x3346b

    goto :goto_b1

    .line 297
    :cond_ae
    const v5, 0x3346c

    :goto_b1
    nop

    .line 298
    .local v5, "eventTag":I
    invoke-virtual {v0}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v6

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    filled-new-array {v6, v7, p1}, [Ljava/lang/Object;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/app/admin/SecurityLog;->writeEvent(I[Ljava/lang/Object;)I

    .line 300
    .end local v5    # "eventTag":I
    :cond_c1
    return-void

    .line 259
    .end local v4    # "eventId":I
    .end local v10    # "admin":Lcom/android/server/devicepolicy/EnforcingAdmin;
    :catchall_c2
    move-exception v5

    :try_start_c3
    monitor-exit v4
    :try_end_c4
    .catchall {:try_start_c3 .. :try_end_c4} :catchall_c2

    throw v5
.end method

.method private setWifiSsidPolicyByMotoDpmsInternal(Landroid/app/admin/WifiSsidPolicy;Landroid/os/UserHandle;)V
    .registers 12
    .param p1, "policy"    # Landroid/app/admin/WifiSsidPolicy;
    .param p2, "caller"    # Landroid/os/UserHandle;

    .line 303
    const/4 v0, 0x0

    .line 304
    .local v0, "who":Landroid/content/ComponentName;
    const/4 v1, 0x0

    .line 305
    .local v1, "activeAdmin":Lcom/android/server/devicepolicy/ActiveAdmin;
    const/4 v2, 0x0

    .line 306
    .local v2, "callerIdentity":Lcom/android/server/devicepolicy/CallerIdentity;
    invoke-virtual {p2}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v3

    invoke-direct {p0, v3}, Lcom/android/server/devicepolicy/MotoEnterpriseDevicePolicyServiceExtension;->getOwnerComponentName(I)Landroid/content/ComponentName;

    move-result-object v0

    .line 307
    if-nez v0, :cond_15

    .line 308
    sget-object v3, Lcom/android/server/devicepolicy/MotoEnterpriseDevicePolicyServiceExtension;->LOG_TAG:Ljava/lang/String;

    const-string v4, "Device has no owner."

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 309
    return-void

    .line 313
    :cond_15
    invoke-virtual {p2}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v3

    invoke-direct {p0, v0, v3}, Lcom/android/server/devicepolicy/MotoEnterpriseDevicePolicyServiceExtension;->getCallerIdentityByMotoDPMS(Landroid/content/ComponentName;I)Lcom/android/server/devicepolicy/CallerIdentity;

    move-result-object v2

    .line 316
    invoke-virtual {v2}, Lcom/android/server/devicepolicy/CallerIdentity;->getUid()I

    move-result v3

    invoke-static {v3}, Landroid/os/UserHandle;->getUserId(I)I

    move-result v3

    .line 318
    .local v3, "ownerUserId":I
    const/4 v4, 0x0

    .line 321
    .local v4, "changed":Z
    invoke-virtual {p0}, Lcom/android/server/devicepolicy/DevicePolicyManagerService;->getLockObject()Ljava/lang/Object;

    move-result-object v5

    monitor-enter v5

    .line 322
    :try_start_2b
    invoke-virtual {p0, v3}, Lcom/android/server/devicepolicy/DevicePolicyManagerService;->extendedGetProfileOwnerOrDeviceOwnerLocked(I)Lcom/android/server/devicepolicy/ActiveAdmin;

    move-result-object v6

    move-object v1, v6

    .line 323
    if-nez v1, :cond_4c

    .line 324
    sget-object v6, Lcom/android/server/devicepolicy/MotoEnterpriseDevicePolicyServiceExtension;->LOG_TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "No active admin by "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 325
    monitor-exit v5

    return-void

    .line 333
    :catchall_4a
    move-exception v6

    goto :goto_63

    .line 328
    :cond_4c
    iget-object v6, v1, Lcom/android/server/devicepolicy/ActiveAdmin;->mWifiSsidPolicy:Landroid/app/admin/WifiSsidPolicy;

    invoke-static {p1, v6}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_57

    .line 329
    iput-object p1, v1, Lcom/android/server/devicepolicy/ActiveAdmin;->mWifiSsidPolicy:Landroid/app/admin/WifiSsidPolicy;

    .line 330
    const/4 v4, 0x1

    .line 332
    :cond_57
    if-eqz v4, :cond_5c

    invoke-virtual {p0, v3}, Lcom/android/server/devicepolicy/DevicePolicyManagerService;->extendedSaveSettingsLocked(I)V

    .line 333
    :cond_5c
    monitor-exit v5
    :try_end_5d
    .catchall {:try_start_2b .. :try_end_5d} :catchall_4a

    .line 335
    if-eqz v4, :cond_62

    .line 336
    invoke-virtual {p0, p1}, Lcom/android/server/devicepolicy/DevicePolicyManagerService;->extendedNotifyWifiSsidPolicyChanged(Landroid/app/admin/WifiSsidPolicy;)V

    .line 338
    :cond_62
    return-void

    .line 333
    :goto_63
    :try_start_63
    monitor-exit v5
    :try_end_64
    .catchall {:try_start_63 .. :try_end_64} :catchall_4a

    throw v6
.end method


# virtual methods
.method public enforceFdrPrevention(Z)V
    .registers 2
    .param p1, "enable"    # Z

    .line 628
    invoke-direct {p0, p1}, Lcom/android/server/devicepolicy/MotoEnterpriseDevicePolicyServiceExtension;->enableFDRPrevention(Z)V

    .line 629
    return-void
.end method

.method forceWipeDeviceNoLock(ZLjava/lang/String;ZZ)V
    .registers 6
    .param p1, "wipeExtRequested"    # Z
    .param p2, "reason"    # Ljava/lang/String;
    .param p3, "wipeEuicc"    # Z
    .param p4, "wipeResetProtectionData"    # Z

    .line 112
    invoke-virtual {p0}, Lcom/android/server/devicepolicy/DevicePolicyManagerService;->extendedWtfIfInLock()V

    .line 114
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/android/server/devicepolicy/MotoEnterpriseDevicePolicyServiceExtension;->enableFDRPrevention(Z)V

    .line 116
    invoke-super {p0, p1, p2, p3, p4}, Lcom/android/server/devicepolicy/DevicePolicyManagerService;->forceWipeDeviceNoLock(ZLjava/lang/String;ZZ)V

    .line 118
    return-void
.end method

.method public getRestrictionSetting(Ljava/lang/String;)Z
    .registers 11
    .param p1, "property"    # Ljava/lang/String;

    .line 434
    invoke-direct {p0}, Lcom/android/server/devicepolicy/MotoEnterpriseDevicePolicyServiceExtension;->hasMotoDevicePolicyAdapterService()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    .line 435
    return v1

    .line 438
    :cond_8
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v2

    .line 439
    .local v2, "ident":J
    iget-object v0, p0, Lcom/android/server/devicepolicy/MotoEnterpriseDevicePolicyServiceExtension;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getPolicyDisabledState()I

    move-result v0

    .line 441
    .local v0, "state":I
    const/4 v4, 0x1

    :try_start_13
    iget-object v5, p0, Lcom/android/server/devicepolicy/MotoEnterpriseDevicePolicyServiceExtension;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    iget-object v6, p0, Lcom/android/server/devicepolicy/MotoEnterpriseDevicePolicyServiceExtension;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    .line 442
    invoke-virtual {v6}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getPolicyDisabledState()I

    move-result v6

    .line 441
    invoke-virtual {v5, p1, v6}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getGlobalSettingInt(Ljava/lang/String;I)I

    move-result v5
    :try_end_1f
    .catch Ljava/lang/Exception; {:try_start_13 .. :try_end_1f} :catch_2f
    .catchall {:try_start_13 .. :try_end_1f} :catchall_2d

    move v0, v5

    .line 446
    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 447
    iget-object v5, p0, Lcom/android/server/devicepolicy/MotoEnterpriseDevicePolicyServiceExtension;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {v5}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getPolicyEnabledState()I

    move-result v5

    if-ne v0, v5, :cond_2c

    move v1, v4

    :cond_2c
    return v1

    .line 446
    :catchall_2d
    move-exception v5

    goto :goto_55

    .line 443
    :catch_2f
    move-exception v5

    nop

    .line 444
    .local v5, "e":Ljava/lang/Exception;
    :try_start_31
    sget-object v6, Lcom/android/server/devicepolicy/MotoEnterpriseDevicePolicyServiceExtension;->LOG_TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Error: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_47
    .catchall {:try_start_31 .. :try_end_47} :catchall_2d

    .line 446
    nop

    .end local v5    # "e":Ljava/lang/Exception;
    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 447
    iget-object v5, p0, Lcom/android/server/devicepolicy/MotoEnterpriseDevicePolicyServiceExtension;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {v5}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getPolicyEnabledState()I

    move-result v5

    if-ne v0, v5, :cond_54

    move v1, v4

    :cond_54
    return v1

    .line 446
    :goto_55
    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 447
    iget-object v5, p0, Lcom/android/server/devicepolicy/MotoEnterpriseDevicePolicyServiceExtension;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {v5}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getPolicyEnabledState()I

    move-result v5

    if-ne v0, v5, :cond_61

    move v1, v4

    :cond_61
    return v1
.end method

.method public isFdrPreventionEnforced()Z
    .registers 7

    .line 633
    const/4 v0, 0x0

    .line 634
    .local v0, "protectionEnforced":Z
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v1

    .line 636
    .local v1, "id":J
    :try_start_5
    invoke-direct {p0}, Lcom/android/server/devicepolicy/MotoEnterpriseDevicePolicyServiceExtension;->hasMotoDevicePolicyAdapterService()Z

    move-result v3

    if-eqz v3, :cond_2f

    .line 637
    iget-object v3, p0, Lcom/android/server/devicepolicy/MotoEnterpriseDevicePolicyServiceExtension;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {v3}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getFdrProtection()Z

    move-result v3

    move v0, v3

    .line 638
    sget-boolean v3, Lcom/android/server/devicepolicy/MotoEnterpriseDevicePolicyServiceExtension;->DEBUG_LOG:Z

    if-eqz v3, :cond_2f

    .line 639
    sget-object v3, Lcom/android/server/devicepolicy/MotoEnterpriseDevicePolicyServiceExtension;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "FDR prevention has been enforced with: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2c
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_2c} :catch_2d

    goto :goto_2f

    .line 642
    :catch_2d
    move-exception v3

    goto :goto_30

    .line 644
    :cond_2f
    :goto_2f
    goto :goto_38

    .line 642
    :goto_30
    nop

    .line 643
    .local v3, "e":Ljava/lang/Exception;
    sget-object v4, Lcom/android/server/devicepolicy/MotoEnterpriseDevicePolicyServiceExtension;->LOG_TAG:Ljava/lang/String;

    const-string v5, "Check FDR State failed: "

    invoke-static {v4, v5, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 645
    .end local v3    # "e":Ljava/lang/Exception;
    :goto_38
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 646
    return v0
.end method

.method public putRestrictionSetting(Ljava/lang/String;Z)V
    .registers 7
    .param p1, "property"    # Ljava/lang/String;
    .param p2, "state"    # Z

    .line 414
    invoke-direct {p0}, Lcom/android/server/devicepolicy/MotoEnterpriseDevicePolicyServiceExtension;->hasMotoDevicePolicyAdapterService()Z

    move-result v0

    if-nez v0, :cond_7

    .line 415
    return-void

    .line 418
    :cond_7
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 420
    .local v0, "ident":J
    :try_start_b
    iget-object v2, p0, Lcom/android/server/devicepolicy/MotoEnterpriseDevicePolicyServiceExtension;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    .line 421
    if-eqz p2, :cond_18

    iget-object v3, p0, Lcom/android/server/devicepolicy/MotoEnterpriseDevicePolicyServiceExtension;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {v3}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getPolicyEnabledState()I

    move-result v3

    goto :goto_1e

    .line 424
    :catchall_16
    move-exception v2

    goto :goto_26

    .line 422
    :cond_18
    iget-object v3, p0, Lcom/android/server/devicepolicy/MotoEnterpriseDevicePolicyServiceExtension;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {v3}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getPolicyDisabledState()I

    move-result v3

    .line 420
    :goto_1e
    invoke-virtual {v2, p1, v3}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->putGlobalSettingInt(Ljava/lang/String;I)V
    :try_end_21
    .catchall {:try_start_b .. :try_end_21} :catchall_16

    .line 424
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 425
    nop

    .line 426
    return-void

    .line 424
    :goto_26
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 425
    throw v2
.end method

.method public resetMinimumRequiredWifiSecurityLevelByMotoDpms()V
    .registers 4

    .line 198
    invoke-direct {p0}, Lcom/android/server/devicepolicy/MotoEnterpriseDevicePolicyServiceExtension;->checkCallingIsSystem()V

    .line 200
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/android/server/devicepolicy/DevicePolicyManagerService;->getManagedUserId(I)I

    move-result v1

    .line 201
    .local v1, "managedUserId":I
    nop

    .line 202
    if-gez v1, :cond_d

    move v2, v0

    goto :goto_e

    :cond_d
    move v2, v1

    :goto_e
    invoke-static {v2}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object v2

    .line 201
    invoke-direct {p0, v0, v2}, Lcom/android/server/devicepolicy/MotoEnterpriseDevicePolicyServiceExtension;->setMinimumRequiredWifiSecurityLevelByMotoDpmsInternal(ILandroid/os/UserHandle;)V

    .line 203
    return-void
.end method

.method public resetUserRestrictionSetByMotoDpms(Ljava/lang/String;Z)V
    .registers 6
    .param p1, "key"    # Ljava/lang/String;
    .param p2, "parent"    # Z

    .line 217
    invoke-direct {p0}, Lcom/android/server/devicepolicy/MotoEnterpriseDevicePolicyServiceExtension;->checkCallingIsSystem()V

    .line 218
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/android/server/devicepolicy/DevicePolicyManagerService;->getManagedUserId(I)I

    move-result v1

    .line 219
    .local v1, "managedUserId":I
    nop

    .line 220
    if-gez v1, :cond_d

    move v2, v0

    goto :goto_e

    :cond_d
    move v2, v1

    :goto_e
    invoke-static {v2}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object v2

    .line 219
    invoke-direct {p0, p1, v0, p2, v2}, Lcom/android/server/devicepolicy/MotoEnterpriseDevicePolicyServiceExtension;->setUserRestrictionByMotoDpmsInternal(Ljava/lang/String;ZZLandroid/os/UserHandle;)V

    .line 221
    return-void
.end method

.method public resetWifiSsidPolicyByMotoDpms()V
    .registers 4

    .line 169
    invoke-direct {p0}, Lcom/android/server/devicepolicy/MotoEnterpriseDevicePolicyServiceExtension;->checkCallingIsSystem()V

    .line 171
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/android/server/devicepolicy/DevicePolicyManagerService;->getManagedUserId(I)I

    move-result v1

    .line 172
    .local v1, "managedUserId":I
    nop

    .line 173
    if-gez v1, :cond_c

    goto :goto_d

    :cond_c
    move v0, v1

    :goto_d
    invoke-static {v0}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object v0

    .line 172
    const/4 v2, 0x0

    invoke-direct {p0, v2, v0}, Lcom/android/server/devicepolicy/MotoEnterpriseDevicePolicyServiceExtension;->setWifiSsidPolicyByMotoDpmsInternal(Landroid/app/admin/WifiSsidPolicy;Landroid/os/UserHandle;)V

    .line 174
    return-void
.end method

.method public setMinimumRequiredWifiSecurityLevel(Ljava/lang/String;I)V
    .registers 5
    .param p1, "callerPackageName"    # Ljava/lang/String;
    .param p2, "level"    # I

    .line 178
    iget-object v0, p0, Lcom/android/server/devicepolicy/DevicePolicyManagerService;->mContext:Landroid/content/Context;

    .line 179
    const-string/jumbo v1, "mot_device_policy"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;

    .line 181
    .local v0, "motoDPM":Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;
    const-string v1, "disallow_wifi_unsecure_networks"

    invoke-virtual {v0, v1}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->hasUserRestriction(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_14

    .line 182
    return-void

    .line 185
    :cond_14
    iget-object v1, p0, Lcom/android/server/devicepolicy/DevicePolicyManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-super {p0, v1, p2}, Lcom/android/server/devicepolicy/DevicePolicyManagerService;->setMinimumRequiredWifiSecurityLevel(Ljava/lang/String;I)V

    .line 186
    return-void
.end method

.method public setMinimumRequiredWifiSecurityLevelByMotoDpms(I)V
    .registers 3
    .param p1, "level"    # I

    .line 190
    const-string/jumbo v0, "wifi_security"

    invoke-direct {p0, v0}, Lcom/android/server/devicepolicy/MotoEnterpriseDevicePolicyServiceExtension;->checkCalling(Ljava/lang/String;)V

    .line 192
    invoke-static {}, Landroid/os/Binder;->getCallingUserHandle()Landroid/os/UserHandle;

    move-result-object v0

    .line 193
    .local v0, "caller":Landroid/os/UserHandle;
    invoke-direct {p0, p1, v0}, Lcom/android/server/devicepolicy/MotoEnterpriseDevicePolicyServiceExtension;->setMinimumRequiredWifiSecurityLevelByMotoDpmsInternal(ILandroid/os/UserHandle;)V

    .line 194
    return-void
.end method

.method public setRecommendedGlobalProxy(Landroid/content/ComponentName;Landroid/net/ProxyInfo;)V
    .registers 7
    .param p1, "who"    # Landroid/content/ComponentName;
    .param p2, "proxyInfo"    # Landroid/net/ProxyInfo;

    .line 122
    iget-object v0, p0, Lcom/android/server/devicepolicy/DevicePolicyManagerService;->mContext:Landroid/content/Context;

    .line 123
    const-string/jumbo v1, "mot_device_policy"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;

    .line 124
    .local v0, "motoDPM":Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;
    if-eqz v0, :cond_12

    .line 125
    invoke-virtual {v0}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->getGlobalProxyType()I

    move-result v1

    goto :goto_13

    .line 126
    :cond_12
    const/4 v1, 0x0

    :goto_13
    nop

    .line 127
    .local v1, "globalProxyType":I
    if-eqz v1, :cond_22

    .line 128
    sget-boolean v2, Lcom/android/server/devicepolicy/MotoEnterpriseDevicePolicyServiceExtension;->DEBUG_LOG:Z

    if-eqz v2, :cond_21

    .line 129
    sget-object v2, Lcom/android/server/devicepolicy/MotoEnterpriseDevicePolicyServiceExtension;->LOG_TAG:Ljava/lang/String;

    const-string v3, "Global proxy set up by MotoDPMS"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 131
    :cond_21
    return-void

    .line 134
    :cond_22
    invoke-super {p0, p1, p2}, Lcom/android/server/devicepolicy/DevicePolicyManagerService;->setRecommendedGlobalProxy(Landroid/content/ComponentName;Landroid/net/ProxyInfo;)V

    .line 135
    return-void
.end method

.method public setUserRestriction(Landroid/content/ComponentName;Ljava/lang/String;Ljava/lang/String;ZZ)V
    .registers 20
    .param p1, "who"    # Landroid/content/ComponentName;
    .param p2, "callerPackage"    # Ljava/lang/String;
    .param p3, "key"    # Ljava/lang/String;
    .param p4, "enabledFromThisOwner"    # Z
    .param p5, "parent"    # Z

    .line 377
    move-object v7, p0

    move-object/from16 v8, p3

    move/from16 v1, p4

    invoke-virtual {p0, p1}, Lcom/android/server/devicepolicy/DevicePolicyManagerService;->getCallerIdentity(Landroid/content/ComponentName;)Lcom/android/server/devicepolicy/CallerIdentity;

    move-result-object v9

    .line 378
    .local v9, "caller":Lcom/android/server/devicepolicy/CallerIdentity;
    const/4 v2, 0x0

    .line 379
    .local v2, "isDeviceOwner":Z
    const/4 v3, 0x0

    .line 381
    .local v3, "isCOPE":Z
    invoke-virtual {p0}, Lcom/android/server/devicepolicy/DevicePolicyManagerService;->getLockObject()Ljava/lang/Object;

    move-result-object v10

    monitor-enter v10

    .line 383
    :try_start_10
    invoke-virtual {p0, v9}, Lcom/android/server/devicepolicy/DevicePolicyManagerService;->extendedIsDefaultDeviceOwner(Lcom/android/server/devicepolicy/CallerIdentity;)Z

    move-result v0
    :try_end_14
    .catchall {:try_start_10 .. :try_end_14} :catchall_85

    move v11, v0

    .line 384
    .end local v2    # "isDeviceOwner":Z
    .local v11, "isDeviceOwner":Z
    :try_start_15
    invoke-virtual {p0, v9}, Lcom/android/server/devicepolicy/DevicePolicyManagerService;->extendedIsProfileOwnerOfOrganizationOwnedDevice(Lcom/android/server/devicepolicy/CallerIdentity;)Z

    move-result v0
    :try_end_19
    .catchall {:try_start_15 .. :try_end_19} :catchall_82

    move v12, v0

    .line 386
    .end local v3    # "isCOPE":Z
    .local v12, "isCOPE":Z
    const/4 v0, 0x1

    if-nez v11, :cond_1f

    if-eqz v12, :cond_55

    .line 387
    :cond_1f
    :try_start_1f
    iget-object v2, v7, Lcom/android/server/devicepolicy/MotoEnterpriseDevicePolicyServiceExtension;->mRestrictionPoliciesSetByMotoDPMS:Ljava/util/Map;

    invoke-interface {v2, v8}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_55

    .line 389
    iget-object v2, v7, Lcom/android/server/devicepolicy/MotoEnterpriseDevicePolicyServiceExtension;->mRestrictionPoliciesSetByMotoDPMS:Ljava/util/Map;

    invoke-interface {v2, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/util/Pair;

    iget-object v2, v2, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    invoke-virtual {p0, v2, v1}, Lcom/android/server/devicepolicy/MotoEnterpriseDevicePolicyServiceExtension;->putRestrictionSetting(Ljava/lang/String;Z)V

    .line 391
    if-nez v1, :cond_51

    iget-object v2, v7, Lcom/android/server/devicepolicy/MotoEnterpriseDevicePolicyServiceExtension;->mRestrictionPoliciesSetByMotoDPMS:Ljava/util/Map;

    .line 392
    invoke-interface {v2, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/util/Pair;

    iget-object v2, v2, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    invoke-virtual {p0, v2}, Lcom/android/server/devicepolicy/MotoEnterpriseDevicePolicyServiceExtension;->getRestrictionSetting(Ljava/lang/String;)Z

    move-result v2
    :try_end_48
    .catchall {:try_start_1f .. :try_end_48} :catchall_4d

    if-eqz v2, :cond_4b

    goto :goto_51

    :cond_4b
    const/4 v2, 0x0

    goto :goto_52

    .line 397
    :catchall_4d
    move-exception v0

    move v2, v11

    move v3, v12

    goto :goto_86

    .line 392
    :cond_51
    :goto_51
    move v2, v0

    :goto_52
    move v1, v2

    move v13, v1

    .end local p4    # "enabledFromThisOwner":Z
    .local v1, "enabledFromThisOwner":Z
    goto :goto_56

    .line 396
    .end local v1    # "enabledFromThisOwner":Z
    .restart local p4    # "enabledFromThisOwner":Z
    :cond_55
    move v13, v1

    .end local p4    # "enabledFromThisOwner":Z
    .local v13, "enabledFromThisOwner":Z
    :goto_56
    move-object v1, p0

    move-object v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move v5, v13

    move/from16 v6, p5

    :try_start_5f
    invoke-super/range {v1 .. v6}, Lcom/android/server/devicepolicy/DevicePolicyManagerService;->setUserRestriction(Landroid/content/ComponentName;Ljava/lang/String;Ljava/lang/String;ZZ)V

    .line 397
    monitor-exit v10
    :try_end_63
    .catchall {:try_start_5f .. :try_end_63} :catchall_7d

    .line 399
    if-eqz v11, :cond_7c

    const-string/jumbo v1, "no_factory_reset"

    invoke-virtual {v1, v8}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_7c

    .line 400
    if-eqz v13, :cond_74

    .line 401
    invoke-direct {p0, v0}, Lcom/android/server/devicepolicy/MotoEnterpriseDevicePolicyServiceExtension;->enableFDRPrevention(Z)V

    goto :goto_7c

    .line 403
    :cond_74
    new-instance v0, Lcom/android/server/devicepolicy/MotoEnterpriseDevicePolicyServiceExtension$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0, v8}, Lcom/android/server/devicepolicy/MotoEnterpriseDevicePolicyServiceExtension$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/devicepolicy/MotoEnterpriseDevicePolicyServiceExtension;Ljava/lang/String;)V

    invoke-static {v0}, Landroid/os/Binder;->withCleanCallingIdentity(Lcom/android/internal/util/FunctionalUtils$ThrowingRunnable;)V

    .line 410
    :cond_7c
    :goto_7c
    return-void

    .line 397
    :catchall_7d
    move-exception v0

    move v2, v11

    move v3, v12

    move v1, v13

    goto :goto_86

    .end local v12    # "isCOPE":Z
    .end local v13    # "enabledFromThisOwner":Z
    .restart local v3    # "isCOPE":Z
    .restart local p4    # "enabledFromThisOwner":Z
    :catchall_82
    move-exception v0

    move v2, v11

    goto :goto_86

    .end local v11    # "isDeviceOwner":Z
    .restart local v2    # "isDeviceOwner":Z
    :catchall_85
    move-exception v0

    .end local p4    # "enabledFromThisOwner":Z
    .restart local v1    # "enabledFromThisOwner":Z
    :goto_86
    :try_start_86
    monitor-exit v10
    :try_end_87
    .catchall {:try_start_86 .. :try_end_87} :catchall_88

    throw v0

    :catchall_88
    move-exception v0

    goto :goto_86
.end method

.method public setUserRestrictionByMotoDpms(Ljava/lang/String;ZLjava/lang/String;Z)V
    .registers 6
    .param p1, "key"    # Ljava/lang/String;
    .param p2, "enabled"    # Z
    .param p3, "feature"    # Ljava/lang/String;
    .param p4, "parent"    # Z

    .line 208
    invoke-direct {p0, p3}, Lcom/android/server/devicepolicy/MotoEnterpriseDevicePolicyServiceExtension;->checkCalling(Ljava/lang/String;)V

    .line 210
    invoke-static {}, Landroid/os/Binder;->getCallingUserHandle()Landroid/os/UserHandle;

    move-result-object v0

    .line 211
    .local v0, "caller":Landroid/os/UserHandle;
    invoke-direct {p0, p1, p2, p4, v0}, Lcom/android/server/devicepolicy/MotoEnterpriseDevicePolicyServiceExtension;->setUserRestrictionByMotoDpmsInternal(Ljava/lang/String;ZZLandroid/os/UserHandle;)V

    .line 213
    return-void
.end method

.method public setWifiSsidPolicy(Ljava/lang/String;Landroid/app/admin/WifiSsidPolicy;)V
    .registers 5
    .param p1, "callerPackage"    # Ljava/lang/String;
    .param p2, "policy"    # Landroid/app/admin/WifiSsidPolicy;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 149
    iget-object v0, p0, Lcom/android/server/devicepolicy/DevicePolicyManagerService;->mContext:Landroid/content/Context;

    .line 150
    const-string/jumbo v1, "mot_device_policy"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;

    .line 152
    .local v0, "motoDPM":Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;
    const-string/jumbo v1, "no_wifi_connection_by_ssid"

    invoke-virtual {v0, v1}, Lcom/motorola/internal/enterprise/MotoDevicePolicyManager;->hasUserRestriction(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_15

    .line 153
    return-void

    .line 156
    :cond_15
    iget-object v1, p0, Lcom/android/server/devicepolicy/DevicePolicyManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-super {p0, v1, p2}, Lcom/android/server/devicepolicy/DevicePolicyManagerService;->setWifiSsidPolicy(Ljava/lang/String;Landroid/app/admin/WifiSsidPolicy;)V

    .line 157
    return-void
.end method

.method public setWifiSsidPolicyByMotoDpms(Landroid/app/admin/WifiSsidPolicy;)V
    .registers 3
    .param p1, "policy"    # Landroid/app/admin/WifiSsidPolicy;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 161
    const-string/jumbo v0, "wifi_security"

    invoke-direct {p0, v0}, Lcom/android/server/devicepolicy/MotoEnterpriseDevicePolicyServiceExtension;->checkCalling(Ljava/lang/String;)V

    .line 163
    invoke-static {}, Landroid/os/Binder;->getCallingUserHandle()Landroid/os/UserHandle;

    move-result-object v0

    .line 164
    .local v0, "caller":Landroid/os/UserHandle;
    invoke-direct {p0, p1, v0}, Lcom/android/server/devicepolicy/MotoEnterpriseDevicePolicyServiceExtension;->setWifiSsidPolicyByMotoDpmsInternal(Landroid/app/admin/WifiSsidPolicy;Landroid/os/UserHandle;)V

    .line 165
    return-void
.end method
