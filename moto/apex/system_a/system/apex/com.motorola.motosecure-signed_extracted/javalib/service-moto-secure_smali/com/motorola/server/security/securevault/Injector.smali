.class public Lcom/motorola/server/security/securevault/Injector;
.super Ljava/lang/Object;
.source "Injector.java"


# static fields
.field private static final instance:Lcom/motorola/server/security/securevault/Injector;


# instance fields
.field private mAuthorizer:Lcom/motorola/server/security/securevault/Authorizer;

.field private mContext:Landroid/content/Context;

.field private mDevicePolicyManager:Landroid/app/admin/DevicePolicyManager;

.field private mHandler:Landroid/os/Handler;

.field private mIPackageManager:Landroid/content/pm/IPackageManager;

.field private mLockPatternUtils:Lcom/android/internal/widget/LockPatternUtils;

.field private mMotoSecureProxy:Lcom/motorola/internal/motosecure/proxy/MotoSecureProxyManager;

.field private mPersistenceController:Lcom/motorola/server/security/securevault/PersistenceController;

.field private mSystemAppsSnapshot:Lcom/motorola/server/security/securevault/SystemAppsSnapshot;

.field private mUserManager:Landroid/os/UserManager;

.field private mWiFiBlocklistController:Lcom/motorola/server/security/WiFiBlocklistController;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 35
    new-instance v0, Lcom/motorola/server/security/securevault/Injector;

    invoke-direct {v0}, Lcom/motorola/server/security/securevault/Injector;-><init>()V

    sput-object v0, Lcom/motorola/server/security/securevault/Injector;->instance:Lcom/motorola/server/security/securevault/Injector;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getInstance()Lcom/motorola/server/security/securevault/Injector;
    .registers 1

    .line 54
    sget-object v0, Lcom/motorola/server/security/securevault/Injector;->instance:Lcom/motorola/server/security/securevault/Injector;

    return-object v0
.end method

.method private setAuthorizer(Lcom/motorola/server/security/securevault/Authorizer;)V
    .registers 2

    .line 87
    iput-object p1, p0, Lcom/motorola/server/security/securevault/Injector;->mAuthorizer:Lcom/motorola/server/security/securevault/Authorizer;

    return-void
.end method

.method private setContext(Landroid/content/Context;)V
    .registers 2

    .line 79
    iput-object p1, p0, Lcom/motorola/server/security/securevault/Injector;->mContext:Landroid/content/Context;

    return-void
.end method

.method private setDevicePolicyManager(Landroid/content/Context;)V
    .registers 3

    .line 111
    iget-object p1, p0, Lcom/motorola/server/security/securevault/Injector;->mContext:Landroid/content/Context;

    const-string v0, "device_policy"

    .line 112
    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/admin/DevicePolicyManager;

    iput-object p1, p0, Lcom/motorola/server/security/securevault/Injector;->mDevicePolicyManager:Landroid/app/admin/DevicePolicyManager;

    return-void
.end method

.method private setHandler()V
    .registers 3

    .line 71
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/motorola/server/security/securevault/Injector;->mHandler:Landroid/os/Handler;

    return-void
.end method

.method private setIPackageManager(Landroid/content/pm/IPackageManager;)V
    .registers 2

    .line 132
    iput-object p1, p0, Lcom/motorola/server/security/securevault/Injector;->mIPackageManager:Landroid/content/pm/IPackageManager;

    return-void
.end method

.method private setLockPatternUtils(Lcom/android/internal/widget/LockPatternUtils;)V
    .registers 2

    .line 103
    iput-object p1, p0, Lcom/motorola/server/security/securevault/Injector;->mLockPatternUtils:Lcom/android/internal/widget/LockPatternUtils;

    return-void
.end method

.method private setMotoSecureProxyManager()V
    .registers 3

    .line 184
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/Injector;->getContext()Landroid/content/Context;

    move-result-object v0

    const-class v1, Lcom/motorola/internal/motosecure/proxy/MotoSecureProxyManager;

    .line 185
    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/motorola/internal/motosecure/proxy/MotoSecureProxyManager;

    iput-object v0, p0, Lcom/motorola/server/security/securevault/Injector;->mMotoSecureProxy:Lcom/motorola/internal/motosecure/proxy/MotoSecureProxyManager;

    return-void
.end method

.method private setPersistenceController(Lcom/motorola/server/security/securevault/PersistenceController;)V
    .registers 2

    .line 95
    iput-object p1, p0, Lcom/motorola/server/security/securevault/Injector;->mPersistenceController:Lcom/motorola/server/security/securevault/PersistenceController;

    return-void
.end method

.method private setSystemAppsSnapshot(Landroid/content/Context;)V
    .registers 3

    .line 152
    new-instance v0, Lcom/motorola/server/security/securevault/SystemAppsSnapshot;

    invoke-direct {v0, p1}, Lcom/motorola/server/security/securevault/SystemAppsSnapshot;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/motorola/server/security/securevault/Injector;->mSystemAppsSnapshot:Lcom/motorola/server/security/securevault/SystemAppsSnapshot;

    return-void
.end method

.method private setUserManager(Landroid/os/UserManager;)V
    .registers 2

    .line 140
    iput-object p1, p0, Lcom/motorola/server/security/securevault/Injector;->mUserManager:Landroid/os/UserManager;

    return-void
.end method


# virtual methods
.method public getAccountManager()Landroid/accounts/AccountManager;
    .registers 2

    .line 168
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/Injector;->getContext()Landroid/content/Context;

    move-result-object p0

    const-class v0, Landroid/accounts/AccountManager;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/accounts/AccountManager;

    return-object p0
.end method

.method public getActivityManagerInternal()Landroid/app/ActivityManagerInternal;
    .registers 1

    .line 160
    const-class p0, Landroid/app/ActivityManagerInternal;

    invoke-static {p0}, Lcom/android/server/LocalServices;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/ActivityManagerInternal;

    return-object p0
.end method

.method public getAuthorizer()Lcom/motorola/server/security/securevault/Authorizer;
    .registers 1

    .line 91
    iget-object p0, p0, Lcom/motorola/server/security/securevault/Injector;->mAuthorizer:Lcom/motorola/server/security/securevault/Authorizer;

    return-object p0
.end method

.method public getContext()Landroid/content/Context;
    .registers 1

    .line 83
    iget-object p0, p0, Lcom/motorola/server/security/securevault/Injector;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method public getDevicePolicyManager()Landroid/app/admin/DevicePolicyManager;
    .registers 1

    .line 116
    iget-object p0, p0, Lcom/motorola/server/security/securevault/Injector;->mDevicePolicyManager:Landroid/app/admin/DevicePolicyManager;

    return-object p0
.end method

.method public getFaceManager()Landroid/hardware/face/FaceManager;
    .registers 2

    .line 172
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/Injector;->getContext()Landroid/content/Context;

    move-result-object p0

    const-class v0, Landroid/hardware/face/FaceManager;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/hardware/face/FaceManager;

    return-object p0
.end method

.method public getHandler()Landroid/os/Handler;
    .registers 1

    .line 75
    iget-object p0, p0, Lcom/motorola/server/security/securevault/Injector;->mHandler:Landroid/os/Handler;

    return-object p0
.end method

.method public getIPackageManager()Landroid/content/pm/IPackageManager;
    .registers 1

    .line 136
    iget-object p0, p0, Lcom/motorola/server/security/securevault/Injector;->mIPackageManager:Landroid/content/pm/IPackageManager;

    return-object p0
.end method

.method public getIWindowManager()Landroid/view/IWindowManager;
    .registers 1

    .line 164
    invoke-static {}, Landroid/view/WindowManagerGlobal;->getWindowManagerService()Landroid/view/IWindowManager;

    move-result-object p0

    return-object p0
.end method

.method public getKeyguardManager()Landroid/app/KeyguardManager;
    .registers 2

    .line 120
    iget-object p0, p0, Lcom/motorola/server/security/securevault/Injector;->mContext:Landroid/content/Context;

    const-string v0, "keyguard"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/KeyguardManager;

    return-object p0
.end method

.method public getLockPatternUtils()Lcom/android/internal/widget/LockPatternUtils;
    .registers 1

    .line 107
    iget-object p0, p0, Lcom/motorola/server/security/securevault/Injector;->mLockPatternUtils:Lcom/android/internal/widget/LockPatternUtils;

    return-object p0
.end method

.method public getMotoSecureProxyManager()Lcom/motorola/internal/motosecure/proxy/MotoSecureProxyManager;
    .registers 1

    .line 189
    iget-object p0, p0, Lcom/motorola/server/security/securevault/Injector;->mMotoSecureProxy:Lcom/motorola/internal/motosecure/proxy/MotoSecureProxyManager;

    return-object p0
.end method

.method public getPersistenceController()Lcom/motorola/server/security/securevault/PersistenceController;
    .registers 1

    .line 99
    iget-object p0, p0, Lcom/motorola/server/security/securevault/Injector;->mPersistenceController:Lcom/motorola/server/security/securevault/PersistenceController;

    return-object p0
.end method

.method public getPowerManagerInternal()Landroid/os/PowerManagerInternal;
    .registers 1

    .line 128
    const-class p0, Landroid/os/PowerManagerInternal;

    invoke-static {p0}, Lcom/android/server/LocalServices;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/PowerManagerInternal;

    return-object p0
.end method

.method public getSystemAppsSnapshot()Lcom/motorola/server/security/securevault/SystemAppsSnapshot;
    .registers 1

    .line 156
    iget-object p0, p0, Lcom/motorola/server/security/securevault/Injector;->mSystemAppsSnapshot:Lcom/motorola/server/security/securevault/SystemAppsSnapshot;

    return-object p0
.end method

.method public getTrustManager()Landroid/app/trust/TrustManager;
    .registers 2

    .line 124
    iget-object p0, p0, Lcom/motorola/server/security/securevault/Injector;->mContext:Landroid/content/Context;

    const-string v0, "trust"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/trust/TrustManager;

    return-object p0
.end method

.method public getUsbManager()Landroid/hardware/usb/UsbManager;
    .registers 2

    .line 148
    iget-object p0, p0, Lcom/motorola/server/security/securevault/Injector;->mContext:Landroid/content/Context;

    const-string v0, "usb"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/hardware/usb/UsbManager;

    return-object p0
.end method

.method public getUserManager()Landroid/os/UserManager;
    .registers 1

    .line 144
    iget-object p0, p0, Lcom/motorola/server/security/securevault/Injector;->mUserManager:Landroid/os/UserManager;

    return-object p0
.end method

.method public getWiFiBlocklistController()Lcom/motorola/server/security/WiFiBlocklistController;
    .registers 1

    .line 180
    iget-object p0, p0, Lcom/motorola/server/security/securevault/Injector;->mWiFiBlocklistController:Lcom/motorola/server/security/WiFiBlocklistController;

    return-object p0
.end method

.method public init(Landroid/content/Context;)V
    .registers 4

    .line 58
    invoke-direct {p0, p1}, Lcom/motorola/server/security/securevault/Injector;->setContext(Landroid/content/Context;)V

    .line 59
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/Injector;->setHandler()V

    .line 60
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/Injector;->setMotoSecureProxyManager()V

    .line 61
    new-instance v0, Lcom/motorola/server/security/securevault/Authorizer;

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/Injector;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/motorola/server/security/securevault/Authorizer;-><init>(Landroid/content/Context;)V

    invoke-direct {p0, v0}, Lcom/motorola/server/security/securevault/Injector;->setAuthorizer(Lcom/motorola/server/security/securevault/Authorizer;)V

    .line 62
    new-instance v0, Lcom/motorola/server/security/securevault/PersistenceController;

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/Injector;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/motorola/server/security/securevault/PersistenceController;-><init>(Landroid/content/Context;)V

    invoke-direct {p0, v0}, Lcom/motorola/server/security/securevault/Injector;->setPersistenceController(Lcom/motorola/server/security/securevault/PersistenceController;)V

    .line 63
    new-instance v0, Lcom/android/internal/widget/LockPatternUtils;

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/Injector;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/android/internal/widget/LockPatternUtils;-><init>(Landroid/content/Context;)V

    invoke-direct {p0, v0}, Lcom/motorola/server/security/securevault/Injector;->setLockPatternUtils(Lcom/android/internal/widget/LockPatternUtils;)V

    .line 64
    invoke-direct {p0, p1}, Lcom/motorola/server/security/securevault/Injector;->setDevicePolicyManager(Landroid/content/Context;)V

    .line 65
    invoke-static {}, Landroid/app/AppGlobals;->getPackageManager()Landroid/content/pm/IPackageManager;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/motorola/server/security/securevault/Injector;->setIPackageManager(Landroid/content/pm/IPackageManager;)V

    .line 66
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/Injector;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Landroid/os/UserManager;->get(Landroid/content/Context;)Landroid/os/UserManager;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/motorola/server/security/securevault/Injector;->setUserManager(Landroid/os/UserManager;)V

    .line 67
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/Injector;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/motorola/server/security/securevault/Injector;->setSystemAppsSnapshot(Landroid/content/Context;)V

    return-void
.end method

.method public setWiFiBlocklistController(Lcom/motorola/server/security/WiFiBlocklistController;)V
    .registers 2

    .line 176
    iput-object p1, p0, Lcom/motorola/server/security/securevault/Injector;->mWiFiBlocklistController:Lcom/motorola/server/security/WiFiBlocklistController;

    return-void
.end method
