.class Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;
.super Ljava/lang/Object;
.source "SdkSandboxManagerService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/sdksandbox/SdkSandboxManagerService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Injector"
.end annotation


# static fields
.field private static final IS_EMULATOR:Z


# instance fields
.field private final mAdServicesPackageName:Ljava/lang/String;

.field private final mContext:Landroid/content/Context;

.field private mLocalManager:Lcom/android/server/sdksandbox/SdkSandboxManagerLocal;

.field private final mOnDevicePersonalizationPackageName:Ljava/lang/String;

.field private final mSdkSandboxRestrictionManager:Lcom/android/server/sdksandbox/SdkSandboxRestrictionManager;

.field private mSdkSandboxSettingsListener:Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;

.field private final mSdkSandboxStatsdLogger:Lcom/android/server/sdksandbox/SdkSandboxStatsdLogger;

.field private final mServiceProvider:Lcom/android/server/sdksandbox/SdkSandboxServiceProvider;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 267
    const-string v0, "ro.boot.qemu"

    const/4 v1, 0x0

    .line 268
    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;->IS_EMULATOR:Z

    return-void
.end method

.method constructor <init>(Landroid/content/Context;)V
    .registers 3

    .line 258
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 259
    iput-object p1, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;->mContext:Landroid/content/Context;

    .line 260
    new-instance v0, Lcom/android/server/sdksandbox/SdkSandboxServiceProviderImpl;

    invoke-direct {v0, p1}, Lcom/android/server/sdksandbox/SdkSandboxServiceProviderImpl;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;->mServiceProvider:Lcom/android/server/sdksandbox/SdkSandboxServiceProvider;

    .line 261
    invoke-static {p1}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;->resolveAdServicesPackage(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;->mAdServicesPackageName:Ljava/lang/String;

    .line 262
    invoke-static {p1}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;->resolveOnDevicePersonalizationPackage(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;->mOnDevicePersonalizationPackageName:Ljava/lang/String;

    .line 263
    new-instance v0, Lcom/android/server/sdksandbox/SdkSandboxStatsdLogger;

    invoke-direct {v0}, Lcom/android/server/sdksandbox/SdkSandboxStatsdLogger;-><init>()V

    iput-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;->mSdkSandboxStatsdLogger:Lcom/android/server/sdksandbox/SdkSandboxStatsdLogger;

    .line 264
    new-instance v0, Lcom/android/server/sdksandbox/SdkSandboxRestrictionManager;

    invoke-direct {v0, p1}, Lcom/android/server/sdksandbox/SdkSandboxRestrictionManager;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;->mSdkSandboxRestrictionManager:Lcom/android/server/sdksandbox/SdkSandboxRestrictionManager;

    return-void
.end method

.method private static querySystemServices(Landroid/content/pm/PackageManager;Landroid/content/Intent;)Ljava/util/List;
    .registers 3

    const v0, 0x1c0004

    .line 292
    invoke-virtual {p0, p1, v0}, Landroid/content/pm/PackageManager;->queryIntentServices(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private static resolveAdServicesPackage(Landroid/content/Context;)Ljava/lang/String;
    .registers 3

    .line 271
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.adservices.TOPICS_SERVICE"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 273
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    invoke-static {p0, v0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;->querySystemServices(Landroid/content/pm/PackageManager;Landroid/content/Intent;)Ljava/util/List;

    move-result-object p0

    .line 276
    invoke-virtual {v0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    .line 275
    invoke-static {p0, v0}, Lcom/android/adservices/AdServicesCommon;->resolveAdServicesService(Ljava/util/List;Ljava/lang/String;)Landroid/content/pm/ServiceInfo;

    move-result-object p0

    if-eqz p0, :cond_1c

    .line 277
    iget-object p0, p0, Landroid/content/pm/ServiceInfo;->packageName:Ljava/lang/String;

    return-object p0

    :cond_1c
    const/4 p0, 0x0

    return-object p0
.end method

.method private static resolveOnDevicePersonalizationPackage(Landroid/content/Context;)Ljava/lang/String;
    .registers 3

    .line 281
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.OnDevicePersonalizationService"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 284
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    invoke-static {p0, v0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;->querySystemServices(Landroid/content/pm/PackageManager;Landroid/content/Intent;)Ljava/util/List;

    move-result-object p0

    if-eqz p0, :cond_25

    .line 285
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_19

    goto :goto_25

    :cond_19
    const/4 v0, 0x0

    .line 287
    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/content/pm/ResolveInfo;

    iget-object p0, p0, Landroid/content/pm/ResolveInfo;->serviceInfo:Landroid/content/pm/ServiceInfo;

    iget-object p0, p0, Landroid/content/pm/ServiceInfo;->packageName:Ljava/lang/String;

    return-object p0

    :cond_25
    :goto_25
    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method createShellCommand(Lcom/android/server/sdksandbox/SdkSandboxManagerService;Landroid/content/Context;Z)Lcom/android/server/sdksandbox/SdkSandboxShellCommand;
    .registers 4

    .line 308
    new-instance p0, Lcom/android/server/sdksandbox/SdkSandboxShellCommand;

    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/sdksandbox/SdkSandboxShellCommand;-><init>(Lcom/android/server/sdksandbox/SdkSandboxManagerService;Landroid/content/Context;Z)V

    return-object p0
.end method

.method elapsedRealtime()J
    .registers 3

    .line 301
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    return-wide v0
.end method

.method getAdServicesPackageName()Ljava/lang/String;
    .registers 1

    .line 353
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;->mAdServicesPackageName:Ljava/lang/String;

    return-object p0
.end method

.method getLocalManager()Lcom/android/server/sdksandbox/SdkSandboxManagerLocal;
    .registers 1

    .line 340
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;->mLocalManager:Lcom/android/server/sdksandbox/SdkSandboxManagerLocal;

    return-object p0
.end method

.method getOnDevicePersonalizationPackageName()Ljava/lang/String;
    .registers 1

    .line 357
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;->mOnDevicePersonalizationPackageName:Ljava/lang/String;

    return-object p0
.end method

.method getPackageManagerLocal()Lcom/android/server/pm/PackageManagerLocal;
    .registers 1

    .line 324
    const-class p0, Lcom/android/server/pm/PackageManagerLocal;

    invoke-static {p0}, Lcom/android/server/LocalManagerRegistry;->getManager(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/pm/PackageManagerLocal;

    return-object p0
.end method

.method getSdkSandboxPulledAtoms()Lcom/android/server/sdksandbox/SdkSandboxPulledAtoms;
    .registers 1

    .line 320
    new-instance p0, Lcom/android/server/sdksandbox/SdkSandboxPulledAtoms;

    invoke-direct {p0}, Lcom/android/server/sdksandbox/SdkSandboxPulledAtoms;-><init>()V

    return-object p0
.end method

.method getSdkSandboxRestrictionManager()Lcom/android/server/sdksandbox/SdkSandboxRestrictionManager;
    .registers 1

    .line 369
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;->mSdkSandboxRestrictionManager:Lcom/android/server/sdksandbox/SdkSandboxRestrictionManager;

    return-object p0
.end method

.method getSdkSandboxServiceProvider()Lcom/android/server/sdksandbox/SdkSandboxServiceProvider;
    .registers 1

    .line 316
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;->mServiceProvider:Lcom/android/server/sdksandbox/SdkSandboxServiceProvider;

    return-object p0
.end method

.method public getSdkSandboxSettingsListener()Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;
    .registers 1

    .line 349
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;->mSdkSandboxSettingsListener:Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;

    return-object p0
.end method

.method getSdkSandboxStatsdLogger()Lcom/android/server/sdksandbox/SdkSandboxStatsdLogger;
    .registers 1

    .line 365
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;->mSdkSandboxStatsdLogger:Lcom/android/server/sdksandbox/SdkSandboxStatsdLogger;

    return-object p0
.end method

.method getSdkSandboxStorageManager()Lcom/android/server/sdksandbox/SdkSandboxStorageManager;
    .registers 5

    .line 328
    new-instance v0, Lcom/android/server/sdksandbox/SdkSandboxStorageManager;

    iget-object v1, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;->mLocalManager:Lcom/android/server/sdksandbox/SdkSandboxManagerLocal;

    .line 331
    invoke-virtual {p0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;->getSdkSandboxSettingsListener()Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;

    move-result-object v3

    .line 332
    invoke-virtual {p0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;->getPackageManagerLocal()Lcom/android/server/pm/PackageManagerLocal;

    move-result-object p0

    invoke-direct {v0, v1, v2, v3, p0}, Lcom/android/server/sdksandbox/SdkSandboxStorageManager;-><init>(Landroid/content/Context;Lcom/android/server/sdksandbox/SdkSandboxManagerLocal;Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;Lcom/android/server/pm/PackageManagerLocal;)V

    return-object v0
.end method

.method isAdServiceApkPresent()Z
    .registers 1

    .line 361
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;->mAdServicesPackageName:Ljava/lang/String;

    if-eqz p0, :cond_6

    const/4 p0, 0x1

    return p0

    :cond_6
    const/4 p0, 0x0

    return p0
.end method

.method isEmulator()Z
    .registers 1

    .line 312
    sget-boolean p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;->IS_EMULATOR:Z

    return p0
.end method

.method setLocalManager(Lcom/android/server/sdksandbox/SdkSandboxManagerLocal;)V
    .registers 2

    .line 336
    iput-object p1, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;->mLocalManager:Lcom/android/server/sdksandbox/SdkSandboxManagerLocal;

    return-void
.end method

.method public setSdkSandboxSettingsListener(Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;)V
    .registers 2

    .line 345
    iput-object p1, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;->mSdkSandboxSettingsListener:Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;

    return-void
.end method
