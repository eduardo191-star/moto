.class public Lcom/motorola/server/enterprise/system/BatteryOptimizationPolicy;
.super Ljava/lang/Object;
.source "BatteryOptimizationPolicy.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String; = "BatteryOptimizationPolicy"


# instance fields
.field private mAppOpsManager:Landroid/app/AppOpsManager;

.field private mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

.field private final mContext:Landroid/content/Context;

.field private final mDeviceIdleService:Landroid/os/IDeviceIdleController;

.field private mPackageManager:Landroid/content/pm/PackageManager;

.field private final mPresetNonBatteryOptimizedApps:Ljava/util/List;

.field private final mProxyPackages:Ljava/util/List;


# direct methods
.method public static synthetic $r8$lambda$TWb7luYi-cdlCt_hLZeAYViSc6I(Lcom/motorola/server/enterprise/system/BatteryOptimizationPolicy;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/system/BatteryOptimizationPolicy;->unsetNonBatteryOptimizedModeForApp(Ljava/lang/String;)V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/motorola/server/enterprise/a11n/Authorizer;)V
    .registers 5

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 58
    iput-object p1, p0, Lcom/motorola/server/enterprise/system/BatteryOptimizationPolicy;->mContext:Landroid/content/Context;

    .line 59
    iput-object p2, p0, Lcom/motorola/server/enterprise/system/BatteryOptimizationPolicy;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    .line 61
    const-string p2, "com.motorola.oemconfig.demo"

    const-string v0, "com.motorola.enterprise.adapter.service"

    const-string v1, "com.motorola.oemconfig.rel"

    filled-new-array {v1, p2, v0}, [Ljava/lang/String;

    move-result-object p2

    .line 62
    invoke-static {p2}, Ljava/util/stream/Stream;->of([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object p2

    .line 67
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object v0

    invoke-interface {p2, v0}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/List;

    .line 69
    invoke-direct {p0, p2}, Lcom/motorola/server/enterprise/system/BatteryOptimizationPolicy;->addOemConfigLicenseFlavorIfDevelopmentSetup(Ljava/util/List;)V

    .line 71
    invoke-static {p2}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p2

    iput-object p2, p0, Lcom/motorola/server/enterprise/system/BatteryOptimizationPolicy;->mPresetNonBatteryOptimizedApps:Ljava/util/List;

    .line 73
    invoke-static {p1}, Lcom/motorola/server/enterprise/utils/ProxyPolicyUtils;->getPackageList(Landroid/content/Context;)Ljava/util/List;

    move-result-object p2

    iput-object p2, p0, Lcom/motorola/server/enterprise/system/BatteryOptimizationPolicy;->mProxyPackages:Ljava/util/List;

    .line 74
    const-string p2, "deviceidle"

    .line 75
    invoke-static {p2}, Landroid/os/ServiceManager;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object p2

    .line 74
    invoke-static {p2}, Landroid/os/IDeviceIdleController$Stub;->asInterface(Landroid/os/IBinder;)Landroid/os/IDeviceIdleController;

    move-result-object p2

    iput-object p2, p0, Lcom/motorola/server/enterprise/system/BatteryOptimizationPolicy;->mDeviceIdleService:Landroid/os/IDeviceIdleController;

    .line 76
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p2

    iput-object p2, p0, Lcom/motorola/server/enterprise/system/BatteryOptimizationPolicy;->mPackageManager:Landroid/content/pm/PackageManager;

    .line 77
    const-string p2, "appops"

    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/AppOpsManager;

    iput-object p1, p0, Lcom/motorola/server/enterprise/system/BatteryOptimizationPolicy;->mAppOpsManager:Landroid/app/AppOpsManager;

    return-void
.end method

.method private addOemConfigLicenseFlavorIfDevelopmentSetup(Ljava/util/List;)V
    .registers 2

    .line 314
    invoke-static {}, Lcom/motorola/server/enterprise/adapter/HardwareAdapter;->getInstance()Lcom/motorola/server/enterprise/adapter/HardwareAdapter;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/adapter/HardwareAdapter;->isSecureHardware()Z

    move-result p0

    if-nez p0, :cond_f

    .line 315
    const-string p0, "com.motorola.oemconfig.license"

    invoke-interface {p1, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_f
    return-void
.end method

.method private getPolicyUserHandleList(Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;)Ljava/util/List;
    .registers 3

    .line 303
    sget-object v0, Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;->BYOD:Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;

    if-ne p1, v0, :cond_13

    .line 304
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 305
    iget-object p0, p0, Lcom/motorola/server/enterprise/system/BatteryOptimizationPolicy;->mContext:Landroid/content/Context;

    invoke-static {p0}, Lcom/motorola/server/enterprise/utils/UserUtils;->getManagedUserHandle(Landroid/content/Context;)Landroid/os/UserHandle;

    move-result-object p0

    invoke-interface {p1, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_19

    .line 307
    :cond_13
    iget-object p0, p0, Lcom/motorola/server/enterprise/system/BatteryOptimizationPolicy;->mContext:Landroid/content/Context;

    invoke-static {p0}, Lcom/motorola/server/enterprise/utils/UserUtils;->getHandlesForAllUsers(Landroid/content/Context;)Ljava/util/List;

    move-result-object p1

    :goto_19
    return-object p1
.end method

.method private isPreOApp(Landroid/content/pm/ApplicationInfo;)Z
    .registers 2

    .line 297
    iget p0, p1, Landroid/content/pm/ApplicationInfo;->targetSdkVersion:I

    const/16 p1, 0x1a

    if-ge p0, p1, :cond_8

    const/4 p0, 0x1

    goto :goto_9

    :cond_8
    const/4 p0, 0x0

    :goto_9
    return p0
.end method

.method private setNonBatteryOptimizedModeForAppList(Ljava/util/List;Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;)V
    .registers 9

    .line 245
    sget-object v0, Lcom/motorola/server/enterprise/system/BatteryOptimizationPolicy;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setNonBatteryOptimizedModeForAppList: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 247
    :try_start_16
    iget-object v0, p0, Lcom/motorola/server/enterprise/system/BatteryOptimizationPolicy;->mDeviceIdleService:Landroid/os/IDeviceIdleController;

    invoke-interface {v0, p1}, Landroid/os/IDeviceIdleController;->addPowerSaveWhitelistApps(Ljava/util/List;)I
    :try_end_1b
    .catch Landroid/os/RemoteException; {:try_start_16 .. :try_end_1b} :catch_7c

    .line 253
    invoke-direct {p0, p2}, Lcom/motorola/server/enterprise/system/BatteryOptimizationPolicy;->getPolicyUserHandleList(Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;)Ljava/util/List;

    move-result-object p2

    .line 254
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_23
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_7b

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/UserHandle;

    .line 255
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_33
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_23

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 257
    :try_start_3f
    iget-object v3, p0, Lcom/motorola/server/enterprise/system/BatteryOptimizationPolicy;->mPackageManager:Landroid/content/pm/PackageManager;

    const/16 v4, 0x80

    invoke-virtual {v3, v2, v4, v0}, Landroid/content/pm/PackageManager;->getApplicationInfoAsUser(Ljava/lang/String;ILandroid/os/UserHandle;)Landroid/content/pm/ApplicationInfo;

    move-result-object v3

    .line 261
    invoke-direct {p0, v3}, Lcom/motorola/server/enterprise/system/BatteryOptimizationPolicy;->isPreOApp(Landroid/content/pm/ApplicationInfo;)Z

    move-result v4

    if-eqz v4, :cond_50

    const/16 v4, 0x3f

    goto :goto_52

    :cond_50
    const/16 v4, 0x46

    .line 263
    :goto_52
    iget v3, v3, Landroid/content/pm/ApplicationInfo;->uid:I

    .line 265
    invoke-direct {p0, v2, v3, v4}, Lcom/motorola/server/enterprise/system/BatteryOptimizationPolicy;->setRunInBackgroundModeForApp(Ljava/lang/String;II)V
    :try_end_57
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_3f .. :try_end_57} :catch_58

    goto :goto_33

    .line 267
    :catch_58
    sget-object v3, Lcom/motorola/server/enterprise/system/BatteryOptimizationPolicy;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Package not found: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " Current user: "

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_33

    :cond_7b
    return-void

    :catch_7c
    move-exception p0

    .line 249
    sget-object p1, Lcom/motorola/server/enterprise/system/BatteryOptimizationPolicy;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {p0}, Landroid/os/RemoteException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private setRunInBackgroundModeForApp(Ljava/lang/String;II)V
    .registers 7

    .line 290
    sget-object v0, Lcom/motorola/server/enterprise/system/BatteryOptimizationPolicy;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Granting permission to run jobs when in background: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "(UID: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 292
    iget-object p0, p0, Lcom/motorola/server/enterprise/system/BatteryOptimizationPolicy;->mAppOpsManager:Landroid/app/AppOpsManager;

    const/4 v0, 0x0

    invoke-virtual {p0, p3, p2, p1, v0}, Landroid/app/AppOpsManager;->setMode(IILjava/lang/String;I)V

    return-void
.end method

.method private unsetNonBatteryOptimizedModeForApp(Ljava/lang/String;)V
    .registers 5

    .line 224
    sget-object v0, Lcom/motorola/server/enterprise/system/BatteryOptimizationPolicy;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "unsetNonBatteryOptimizedModeForApp: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 226
    :try_start_16
    iget-object p0, p0, Lcom/motorola/server/enterprise/system/BatteryOptimizationPolicy;->mDeviceIdleService:Landroid/os/IDeviceIdleController;

    invoke-interface {p0, p1}, Landroid/os/IDeviceIdleController;->removePowerSaveWhitelistApp(Ljava/lang/String;)V
    :try_end_1b
    .catch Ljava/lang/UnsupportedOperationException; {:try_start_16 .. :try_end_1b} :catch_1c
    .catch Landroid/os/RemoteException; {:try_start_16 .. :try_end_1b} :catch_1c

    goto :goto_26

    :catch_1c
    move-exception p0

    .line 228
    sget-object p1, Lcom/motorola/server/enterprise/system/BatteryOptimizationPolicy;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_26
    return-void
.end method

.method private unsetNonBatteryOptimizedModeForAppList(Ljava/util/List;)V
    .registers 5

    .line 211
    sget-object v0, Lcom/motorola/server/enterprise/system/BatteryOptimizationPolicy;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "unsetNonBatteryOptimizedModeForAppList: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 212
    new-instance v0, Lcom/motorola/server/enterprise/system/BatteryOptimizationPolicy$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/motorola/server/enterprise/system/BatteryOptimizationPolicy$$ExternalSyntheticLambda0;-><init>(Lcom/motorola/server/enterprise/system/BatteryOptimizationPolicy;)V

    invoke-interface {p1, v0}, Ljava/util/List;->forEach(Ljava/util/function/Consumer;)V

    return-void
.end method


# virtual methods
.method public getNonBatteryOptimizedAppList(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)Ljava/util/List;
    .registers 7

    .line 137
    sget-boolean v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->DEBUG_LOG:Z

    if-eqz v0, :cond_b

    .line 138
    sget-object v1, Lcom/motorola/server/enterprise/system/BatteryOptimizationPolicy;->LOG_TAG:Ljava/lang/String;

    const-string v2, "getNonBatteryOptimizedAppList... "

    invoke-static {v1, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 141
    :cond_b
    iget-object p1, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mNonBatteryOptimizedApps:Ljava/lang/String;

    .line 143
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v1

    .line 144
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v2

    .line 145
    iget-object v4, p0, Lcom/motorola/server/enterprise/system/BatteryOptimizationPolicy;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    invoke-virtual {v4, v1}, Lcom/motorola/server/enterprise/a11n/Authorizer;->isCallerInDO(I)Z

    move-result v1

    .line 146
    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    if-nez p1, :cond_38

    if-eqz v0, :cond_29

    .line 150
    sget-object p1, Lcom/motorola/server/enterprise/system/BatteryOptimizationPolicy;->LOG_TAG:Ljava/lang/String;

    const-string v0, "-> Non battery optimized app list is null"

    invoke-static {p1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 152
    :cond_29
    new-instance p1, Ljava/util/LinkedList;

    iget-object v0, p0, Lcom/motorola/server/enterprise/system/BatteryOptimizationPolicy;->mPresetNonBatteryOptimizedApps:Ljava/util/List;

    invoke-direct {p1, v0}, Ljava/util/LinkedList;-><init>(Ljava/util/Collection;)V

    if-eqz v1, :cond_37

    .line 154
    iget-object p0, p0, Lcom/motorola/server/enterprise/system/BatteryOptimizationPolicy;->mProxyPackages:Ljava/util/List;

    invoke-interface {p1, p0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    :cond_37
    return-object p1

    .line 160
    :cond_38
    invoke-static {p1}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataHandle;->transformStringToList(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    if-eqz v0, :cond_54

    .line 162
    sget-object v0, Lcom/motorola/server/enterprise/system/BatteryOptimizationPolicy;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "-> Non battery optimized app list: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 164
    :cond_54
    iget-object v0, p0, Lcom/motorola/server/enterprise/system/BatteryOptimizationPolicy;->mPresetNonBatteryOptimizedApps:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    if-eqz v1, :cond_60

    .line 166
    iget-object p0, p0, Lcom/motorola/server/enterprise/system/BatteryOptimizationPolicy;->mProxyPackages:Ljava/util/List;

    invoke-interface {p1, p0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    :cond_60
    return-object p1
.end method

.method public refresh(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V
    .registers 5

    .line 180
    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/system/BatteryOptimizationPolicy;->getNonBatteryOptimizedAppList(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)Ljava/util/List;

    move-result-object p1

    .line 182
    iget-object v0, p0, Lcom/motorola/server/enterprise/system/BatteryOptimizationPolicy;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/a11n/Authorizer;->getCallerTypeByManagedMode()Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;

    move-result-object v0

    .line 183
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v1

    .line 184
    invoke-direct {p0, p1, v0}, Lcom/motorola/server/enterprise/system/BatteryOptimizationPolicy;->setNonBatteryOptimizedModeForAppList(Ljava/util/List;Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;)V

    .line 185
    iget-object p1, p0, Lcom/motorola/server/enterprise/system/BatteryOptimizationPolicy;->mPresetNonBatteryOptimizedApps:Ljava/util/List;

    invoke-direct {p0, p1, v0}, Lcom/motorola/server/enterprise/system/BatteryOptimizationPolicy;->setNonBatteryOptimizedModeForAppList(Ljava/util/List;Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;)V

    .line 186
    sget-object p1, Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;->DO:Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;

    if-ne v0, p1, :cond_1f

    .line 187
    iget-object p1, p0, Lcom/motorola/server/enterprise/system/BatteryOptimizationPolicy;->mProxyPackages:Ljava/util/List;

    invoke-direct {p0, p1, v0}, Lcom/motorola/server/enterprise/system/BatteryOptimizationPolicy;->setNonBatteryOptimizedModeForAppList(Ljava/util/List;Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;)V

    .line 189
    :cond_1f
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void
.end method

.method public reset(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V
    .registers 3

    .line 194
    :try_start_0
    iget-object v0, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mNonBatteryOptimizedApps:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1a

    .line 195
    iget-object p1, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mNonBatteryOptimizedApps:Ljava/lang/String;

    .line 196
    invoke-static {p1}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataHandle;->transformStringToList(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    .line 195
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/system/BatteryOptimizationPolicy;->unsetNonBatteryOptimizedModeForAppList(Ljava/util/List;)V
    :try_end_11
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_11} :catch_12

    goto :goto_1a

    :catch_12
    move-exception p0

    .line 199
    sget-object p1, Lcom/motorola/server/enterprise/system/BatteryOptimizationPolicy;->LOG_TAG:Ljava/lang/String;

    const-string v0, "Cannot reset non battery optimization policy"

    invoke-static {p1, v0, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_1a
    :goto_1a
    return-void
.end method

.method public setNonBatteryOptimizedAppList(Ljava/util/List;Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V
    .registers 7

    .line 99
    sget-boolean v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->DEBUG_LOG:Z

    if-eqz v0, :cond_1a

    .line 100
    sget-object v0, Lcom/motorola/server/enterprise/system/BatteryOptimizationPolicy;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setNonBatteryOptimizedAppList: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1a
    if-eqz p1, :cond_58

    .line 105
    iget-object v0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mNonBatteryOptimizedApps:Ljava/lang/String;

    .line 107
    invoke-static {v0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataHandle;->transformStringToList(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    .line 108
    invoke-static {p1, v0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataHandle;->isListEquals(Ljava/util/List;Ljava/util/List;)Z

    move-result v1

    if-eqz v1, :cond_30

    .line 109
    sget-object p0, Lcom/motorola/server/enterprise/system/BatteryOptimizationPolicy;->LOG_TAG:Ljava/lang/String;

    const-string p1, "Saved and received lists are equal. Nothing has to be done."

    invoke-static {p0, p1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 113
    :cond_30
    iget-object v1, p0, Lcom/motorola/server/enterprise/system/BatteryOptimizationPolicy;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    invoke-virtual {v1}, Lcom/motorola/server/enterprise/a11n/Authorizer;->getCallerTypeByManagedMode()Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;

    move-result-object v1

    .line 114
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v2

    .line 115
    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/system/BatteryOptimizationPolicy;->unsetNonBatteryOptimizedModeForAppList(Ljava/util/List;)V

    .line 116
    invoke-direct {p0, p1, v1}, Lcom/motorola/server/enterprise/system/BatteryOptimizationPolicy;->setNonBatteryOptimizedModeForAppList(Ljava/util/List;Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;)V

    .line 117
    iget-object v0, p0, Lcom/motorola/server/enterprise/system/BatteryOptimizationPolicy;->mPresetNonBatteryOptimizedApps:Ljava/util/List;

    invoke-direct {p0, v0, v1}, Lcom/motorola/server/enterprise/system/BatteryOptimizationPolicy;->setNonBatteryOptimizedModeForAppList(Ljava/util/List;Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;)V

    .line 118
    sget-object v0, Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;->DO:Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;

    if-ne v1, v0, :cond_4e

    .line 119
    iget-object v0, p0, Lcom/motorola/server/enterprise/system/BatteryOptimizationPolicy;->mProxyPackages:Ljava/util/List;

    invoke-direct {p0, v0, v1}, Lcom/motorola/server/enterprise/system/BatteryOptimizationPolicy;->setNonBatteryOptimizedModeForAppList(Ljava/util/List;Lcom/motorola/server/enterprise/a11n/A11nInfo$CALLING_TYPE;)V

    .line 121
    :cond_4e
    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 124
    invoke-static {p1}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataHandle;->transformListToString(Ljava/util/List;)Ljava/lang/String;

    move-result-object p0

    .line 125
    iput-object p0, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mNonBatteryOptimizedApps:Ljava/lang/String;

    return-void

    .line 103
    :cond_58
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "Packages names list is null"

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
