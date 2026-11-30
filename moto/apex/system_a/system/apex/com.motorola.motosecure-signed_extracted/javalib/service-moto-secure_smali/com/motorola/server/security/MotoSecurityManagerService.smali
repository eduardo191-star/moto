.class public Lcom/motorola/server/security/MotoSecurityManagerService;
.super Lcom/android/server/SystemService;
.source "MotoSecurityManagerService.java"


# annotations
.annotation runtime Landroid/annotation/SystemApi;
    client = .enum Landroid/annotation/SystemApi$Client;->SYSTEM_SERVER:Landroid/annotation/SystemApi$Client;
.end annotation


# static fields
.field private static final DEBUG_LOG:Z

.field private static final LOG_TAG:Ljava/lang/String;


# instance fields
.field private mMotoSecureLockController:Lcom/motorola/server/security/MotoSecureLockController;

.field private mPackageChangedReceiver:Lcom/motorola/server/security/PackageChangedReceiver;

.field private mSecureVault:Lcom/motorola/server/security/securevault/SecureVault;

.field private final mService:Landroid/os/IBinder;

.field private mWiFiBlocklistController:Lcom/motorola/server/security/WiFiBlocklistController;


# direct methods
.method static bridge synthetic -$$Nest$fgetmMotoSecureLockController(Lcom/motorola/server/security/MotoSecurityManagerService;)Lcom/motorola/server/security/MotoSecureLockController;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/security/MotoSecurityManagerService;->mMotoSecureLockController:Lcom/motorola/server/security/MotoSecureLockController;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmWiFiBlocklistController(Lcom/motorola/server/security/MotoSecurityManagerService;)Lcom/motorola/server/security/WiFiBlocklistController;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/security/MotoSecurityManagerService;->mWiFiBlocklistController:Lcom/motorola/server/security/WiFiBlocklistController;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$menforceChangePermission(Lcom/motorola/server/security/MotoSecurityManagerService;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/motorola/server/security/MotoSecurityManagerService;->enforceChangePermission()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mgetSecureVault(Lcom/motorola/server/security/MotoSecurityManagerService;)Lcom/motorola/server/security/securevault/SecureVault;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/motorola/server/security/MotoSecurityManagerService;->getSecureVault()Lcom/motorola/server/security/securevault/SecureVault;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mlogIfDebuggable(Lcom/motorola/server/security/MotoSecurityManagerService;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/server/security/MotoSecurityManagerService;->logIfDebuggable(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetDEBUG_LOG()Z
    .registers 1

    .line 0
    sget-boolean v0, Lcom/motorola/server/security/MotoSecurityManagerService;->DEBUG_LOG:Z

    return v0
.end method

.method static bridge synthetic -$$Nest$sfgetLOG_TAG()Ljava/lang/String;
    .registers 1

    .line 0
    sget-object v0, Lcom/motorola/server/security/MotoSecurityManagerService;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 49
    sget-boolean v0, Landroid/os/Build;->IS_DEBUGGABLE:Z

    sput-boolean v0, Lcom/motorola/server/security/MotoSecurityManagerService;->DEBUG_LOG:Z

    .line 50
    const-class v0, Lcom/motorola/server/security/MotoSecurityManagerService;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/motorola/server/security/MotoSecurityManagerService;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    .line 58
    invoke-direct {p0, p1}, Lcom/android/server/SystemService;-><init>(Landroid/content/Context;)V

    .line 136
    new-instance p1, Lcom/motorola/server/security/MotoSecurityManagerService$1;

    invoke-direct {p1, p0}, Lcom/motorola/server/security/MotoSecurityManagerService$1;-><init>(Lcom/motorola/server/security/MotoSecurityManagerService;)V

    iput-object p1, p0, Lcom/motorola/server/security/MotoSecurityManagerService;->mService:Landroid/os/IBinder;

    .line 59
    new-instance p1, Lcom/motorola/server/security/securevault/SecureVault;

    invoke-virtual {p0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p1, v0}, Lcom/motorola/server/security/securevault/SecureVault;-><init>(Landroid/content/Context;)V

    invoke-direct {p0, p1}, Lcom/motorola/server/security/MotoSecurityManagerService;->setSecureVault(Lcom/motorola/server/security/securevault/SecureVault;)V

    .line 60
    new-instance p1, Lcom/motorola/server/security/PackageChangedReceiver;

    invoke-virtual {p0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p1, v0}, Lcom/motorola/server/security/PackageChangedReceiver;-><init>(Landroid/content/Context;)V

    invoke-direct {p0, p1}, Lcom/motorola/server/security/MotoSecurityManagerService;->setPackageChangedReceiver(Lcom/motorola/server/security/PackageChangedReceiver;)V

    return-void
.end method

.method private enforceChangePermission()V
    .registers 4

    .line 80
    invoke-virtual {p0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object p0

    const-string v0, "android.permission.CHANGE_NETWORK_STATE"

    invoke-virtual {p0, v0}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result p0

    if-nez p0, :cond_d

    return-void

    .line 84
    :cond_d
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result p0

    .line 85
    new-instance v0, Ljava/lang/SecurityException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "caller "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " was not granted CHANGE_NETWORK_STATE."

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private getPackageChangedReceiver()Lcom/motorola/server/security/PackageChangedReceiver;
    .registers 1

    .line 68
    iget-object p0, p0, Lcom/motorola/server/security/MotoSecurityManagerService;->mPackageChangedReceiver:Lcom/motorola/server/security/PackageChangedReceiver;

    return-object p0
.end method

.method private getSecureVault()Lcom/motorola/server/security/securevault/SecureVault;
    .registers 1

    .line 76
    iget-object p0, p0, Lcom/motorola/server/security/MotoSecurityManagerService;->mSecureVault:Lcom/motorola/server/security/securevault/SecureVault;

    return-object p0
.end method

.method private initMotoSecureLockController()V
    .registers 4

    .line 116
    const-string v0, "initMotoSecureLockController"

    invoke-direct {p0, v0}, Lcom/motorola/server/security/MotoSecurityManagerService;->logIfDebuggable(Ljava/lang/String;)V

    .line 117
    new-instance v0, Lcom/motorola/server/security/MotoSecureLockController;

    invoke-virtual {p0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 118
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lcom/motorola/server/security/MotoSecureLockController;-><init>(Landroid/content/Context;Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/motorola/server/security/MotoSecurityManagerService;->mMotoSecureLockController:Lcom/motorola/server/security/MotoSecureLockController;

    return-void
.end method

.method private initWifiBlocklistController()V
    .registers 6

    .line 122
    const-string v0, "initWifiBlocklistController"

    invoke-direct {p0, v0}, Lcom/motorola/server/security/MotoSecurityManagerService;->logIfDebuggable(Ljava/lang/String;)V

    .line 123
    new-instance v0, Lcom/motorola/server/security/WiFiBlocklistController;

    invoke-virtual {p0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 124
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    .line 125
    invoke-virtual {p0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v3

    const-string v4, "netd"

    invoke-virtual {v3, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/IBinder;

    .line 124
    invoke-static {v3}, Landroid/net/INetd$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/INetd;

    move-result-object v3

    invoke-direct {v0, v1, v2, v3}, Lcom/motorola/server/security/WiFiBlocklistController;-><init>(Landroid/content/Context;Landroid/os/Looper;Landroid/net/INetd;)V

    iput-object v0, p0, Lcom/motorola/server/security/MotoSecurityManagerService;->mWiFiBlocklistController:Lcom/motorola/server/security/WiFiBlocklistController;

    .line 126
    invoke-direct {p0}, Lcom/motorola/server/security/MotoSecurityManagerService;->getSecureVault()Lcom/motorola/server/security/securevault/SecureVault;

    move-result-object v0

    iget-object p0, p0, Lcom/motorola/server/security/MotoSecurityManagerService;->mWiFiBlocklistController:Lcom/motorola/server/security/WiFiBlocklistController;

    invoke-virtual {v0, p0}, Lcom/motorola/server/security/securevault/SecureVault;->setWiFiBlocklistController(Lcom/motorola/server/security/WiFiBlocklistController;)V

    return-void
.end method

.method private logIfDebuggable(Ljava/lang/String;)V
    .registers 2

    .line 89
    sget-boolean p0, Lcom/motorola/server/security/MotoSecurityManagerService;->DEBUG_LOG:Z

    if-eqz p0, :cond_9

    .line 90
    sget-object p0, Lcom/motorola/server/security/MotoSecurityManagerService;->LOG_TAG:Ljava/lang/String;

    invoke-static {p0, p1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_9
    return-void
.end method

.method private onBootPhaseInternal(I)V
    .registers 3

    const/16 v0, 0x3e8

    if-ne p1, v0, :cond_11

    .line 109
    invoke-direct {p0}, Lcom/motorola/server/security/MotoSecurityManagerService;->initWifiBlocklistController()V

    .line 110
    invoke-direct {p0}, Lcom/motorola/server/security/MotoSecurityManagerService;->initMotoSecureLockController()V

    .line 111
    invoke-direct {p0}, Lcom/motorola/server/security/MotoSecurityManagerService;->getSecureVault()Lcom/motorola/server/security/securevault/SecureVault;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/motorola/server/security/securevault/SecureVault;->onBootPhase(I)V

    :cond_11
    return-void
.end method

.method private setPackageChangedReceiver(Lcom/motorola/server/security/PackageChangedReceiver;)V
    .registers 2

    .line 64
    iput-object p1, p0, Lcom/motorola/server/security/MotoSecurityManagerService;->mPackageChangedReceiver:Lcom/motorola/server/security/PackageChangedReceiver;

    return-void
.end method

.method private setSecureVault(Lcom/motorola/server/security/securevault/SecureVault;)V
    .registers 2

    .line 72
    iput-object p1, p0, Lcom/motorola/server/security/MotoSecurityManagerService;->mSecureVault:Lcom/motorola/server/security/securevault/SecureVault;

    return-void
.end method


# virtual methods
.method public onBootPhase(I)V
    .registers 2

    .line 104
    invoke-direct {p0, p1}, Lcom/motorola/server/security/MotoSecurityManagerService;->onBootPhaseInternal(I)V

    return-void
.end method

.method public onDestroy()V
    .registers 2

    .line 130
    const-string v0, "onDestroy"

    invoke-direct {p0, v0}, Lcom/motorola/server/security/MotoSecurityManagerService;->logIfDebuggable(Ljava/lang/String;)V

    .line 131
    invoke-direct {p0}, Lcom/motorola/server/security/MotoSecurityManagerService;->getSecureVault()Lcom/motorola/server/security/securevault/SecureVault;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/SecureVault;->onDestroy()V

    .line 132
    iget-object v0, p0, Lcom/motorola/server/security/MotoSecurityManagerService;->mWiFiBlocklistController:Lcom/motorola/server/security/WiFiBlocklistController;

    invoke-virtual {v0}, Lcom/motorola/server/security/WiFiBlocklistController;->closeController()V

    .line 133
    iget-object p0, p0, Lcom/motorola/server/security/MotoSecurityManagerService;->mMotoSecureLockController:Lcom/motorola/server/security/MotoSecureLockController;

    invoke-virtual {p0}, Lcom/motorola/server/security/MotoSecureLockController;->closeController()V

    return-void
.end method

.method public onStart()V
    .registers 3

    .line 96
    sget-boolean v0, Lcom/motorola/server/security/MotoSecurityManagerService;->DEBUG_LOG:Z

    if-eqz v0, :cond_b

    sget-object v0, Lcom/motorola/server/security/MotoSecurityManagerService;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onStart()"

    invoke-static {v0, v1}, Landroid/util/Slog;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 97
    :cond_b
    const-string v0, "mot_security"

    iget-object v1, p0, Lcom/motorola/server/security/MotoSecurityManagerService;->mService:Landroid/os/IBinder;

    invoke-virtual {p0, v0, v1}, Lcom/android/server/SystemService;->publishBinderService(Ljava/lang/String;Landroid/os/IBinder;)V

    .line 98
    invoke-direct {p0}, Lcom/motorola/server/security/MotoSecurityManagerService;->getSecureVault()Lcom/motorola/server/security/securevault/SecureVault;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/SecureVault;->onStart()V

    .line 99
    invoke-direct {p0}, Lcom/motorola/server/security/MotoSecurityManagerService;->getPackageChangedReceiver()Lcom/motorola/server/security/PackageChangedReceiver;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/PackageChangedReceiver;->wireBroadcastReceiver()V

    return-void
.end method
