.class public Lcom/motorola/internal/security/MotoSecurityManager;
.super Ljava/lang/Object;
.source "MotoSecurityManager.java"


# static fields
.field private static final blacklist DEBUG:Z

.field private static final blacklist TAG:Ljava/lang/String;


# instance fields
.field private blacklist mContext:Landroid/content/Context;

.field private blacklist mService:Lcom/motorola/internal/security/IMotoSecurityManagerService;


# direct methods
.method public static synthetic blacklist $r8$lambda$lPT8Lbz_rznMOe4wWN28c8OWzHI(Lcom/motorola/internal/security/MotoSecurityManager;)Ljava/lang/Boolean;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->lambda$isDeviceEncryptionEnabled$1()Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic blacklist $r8$lambda$omEwtK5wsRvAYhLdcUmdk0bZdqo(Lcom/motorola/internal/security/MotoSecurityManager;)Ljava/lang/Boolean;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->lambda$isLockScreenSecuredByPin$0()Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic blacklist $r8$lambda$uNZh0AjgE6jcfYW800lPDaZywXw(Lcom/motorola/internal/security/MotoSecurityManager;I)Ljava/lang/Boolean;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/internal/security/MotoSecurityManager;->lambda$isDeviceSecure$2(I)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method static constructor blacklist <clinit>()V
    .registers 1

    .line 31
    invoke-static {}, Lcom/motorola/internal/security/reflection/DeviceAndBuildInformation;->isDebuggable()Z

    move-result v0

    sput-boolean v0, Lcom/motorola/internal/security/MotoSecurityManager;->DEBUG:Z

    .line 32
    const-class v0, Lcom/motorola/internal/security/MotoSecurityManager;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/motorola/internal/security/MotoSecurityManager;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor whitelist <init>(Landroid/content/Context;Lcom/motorola/internal/security/IMotoSecurityManagerService;)V
    .registers 3

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    invoke-direct {p0, p1}, Lcom/motorola/internal/security/MotoSecurityManager;->setContext(Landroid/content/Context;)V

    .line 39
    invoke-direct {p0, p2}, Lcom/motorola/internal/security/MotoSecurityManager;->setService(Lcom/motorola/internal/security/IMotoSecurityManagerService;)V

    .line 40
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getService()Lcom/motorola/internal/security/IMotoSecurityManagerService;

    move-result-object p0

    if-nez p0, :cond_16

    .line 41
    sget-object p0, Lcom/motorola/internal/security/MotoSecurityManager;->TAG:Ljava/lang/String;

    const-string p1, "MotoSecurityManagerService is null"

    invoke-static {p0, p1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_16
    return-void
.end method

.method private blacklist getContext()Landroid/content/Context;
    .registers 1

    .line 49
    iget-object p0, p0, Lcom/motorola/internal/security/MotoSecurityManager;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method private blacklist getService()Lcom/motorola/internal/security/IMotoSecurityManagerService;
    .registers 1

    .line 57
    iget-object p0, p0, Lcom/motorola/internal/security/MotoSecurityManager;->mService:Lcom/motorola/internal/security/IMotoSecurityManagerService;

    return-object p0
.end method

.method private synthetic blacklist lambda$isDeviceEncryptionEnabled$1()Ljava/lang/Boolean;
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 156
    iget-object p0, p0, Lcom/motorola/internal/security/MotoSecurityManager;->mService:Lcom/motorola/internal/security/IMotoSecurityManagerService;

    invoke-interface {p0}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->isDeviceEncryptionEnabled()Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic blacklist lambda$isDeviceSecure$2(I)Ljava/lang/Boolean;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 170
    iget-object p0, p0, Lcom/motorola/internal/security/MotoSecurityManager;->mService:Lcom/motorola/internal/security/IMotoSecurityManagerService;

    invoke-interface {p0, p1}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->isDeviceSecure(I)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic blacklist lambda$isLockScreenSecuredByPin$0()Ljava/lang/Boolean;
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 142
    iget-object p0, p0, Lcom/motorola/internal/security/MotoSecurityManager;->mService:Lcom/motorola/internal/security/IMotoSecurityManagerService;

    invoke-interface {p0}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->isLockScreenSecuredByPin()Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private blacklist setContext(Landroid/content/Context;)V
    .registers 2

    .line 45
    iput-object p1, p0, Lcom/motorola/internal/security/MotoSecurityManager;->mContext:Landroid/content/Context;

    return-void
.end method

.method private blacklist setService(Lcom/motorola/internal/security/IMotoSecurityManagerService;)V
    .registers 2

    .line 53
    iput-object p1, p0, Lcom/motorola/internal/security/MotoSecurityManager;->mService:Lcom/motorola/internal/security/IMotoSecurityManagerService;

    return-void
.end method


# virtual methods
.method public whitelist buildSecureVaultAppNotification(Landroid/app/Notification;)Landroid/app/Notification;
    .registers 5

    .line 352
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_2b

    sget-boolean v0, Lcom/motorola/internal/security/MotoSecurityManager;->DEBUG:Z

    if-eqz v0, :cond_2b

    .line 353
    sget-object v0, Lcom/motorola/internal/security/MotoSecurityManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "buildSecureVaultAppNotification by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/security/MotoSecurityManager;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 356
    :cond_2b
    :try_start_2b
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getService()Lcom/motorola/internal/security/IMotoSecurityManagerService;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->buildSecureVaultAppNotification(Landroid/app/Notification;)Landroid/app/Notification;

    move-result-object p0
    :try_end_33
    .catch Landroid/os/RemoteException; {:try_start_2b .. :try_end_33} :catch_34

    return-object p0

    :catch_34
    move-exception p0

    .line 358
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist canAppBeInstalled(Ljava/lang/String;)Z
    .registers 5

    .line 242
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_2b

    sget-boolean v0, Lcom/motorola/internal/security/MotoSecurityManager;->DEBUG:Z

    if-eqz v0, :cond_2b

    .line 243
    sget-object v0, Lcom/motorola/internal/security/MotoSecurityManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "canAppBeInstalled by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/security/MotoSecurityManager;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 246
    :cond_2b
    :try_start_2b
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getService()Lcom/motorola/internal/security/IMotoSecurityManagerService;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->canAppBeInstalled(Ljava/lang/String;)Z

    move-result p0
    :try_end_33
    .catch Landroid/os/RemoteException; {:try_start_2b .. :try_end_33} :catch_34

    return p0

    :catch_34
    move-exception p0

    .line 248
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist changeSecureVaultIconAndLabel(Landroid/content/ComponentName;II)Z
    .registers 7

    .line 79
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_2b

    sget-boolean v0, Lcom/motorola/internal/security/MotoSecurityManager;->DEBUG:Z

    if-eqz v0, :cond_2b

    .line 80
    sget-object v0, Lcom/motorola/internal/security/MotoSecurityManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "changeSecureVaultIconAndLabel by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/security/MotoSecurityManager;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 83
    :cond_2b
    :try_start_2b
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getService()Lcom/motorola/internal/security/IMotoSecurityManagerService;

    move-result-object p0

    invoke-interface {p0, p1, p2, p3}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->changeSecureVaultIconAndLabel(Landroid/content/ComponentName;II)Z

    move-result p0
    :try_end_33
    .catch Landroid/os/RemoteException; {:try_start_2b .. :try_end_33} :catch_34

    return p0

    :catch_34
    move-exception p0

    .line 85
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist changeSecureVaultIconAndLabel(Landroid/content/ComponentName;ILjava/lang/String;)Z
    .registers 7

    .line 90
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_2b

    sget-boolean v0, Lcom/motorola/internal/security/MotoSecurityManager;->DEBUG:Z

    if-eqz v0, :cond_2b

    .line 91
    sget-object v0, Lcom/motorola/internal/security/MotoSecurityManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "changeSecureVaultIconAndLabel by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/security/MotoSecurityManager;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 94
    :cond_2b
    :try_start_2b
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getService()Lcom/motorola/internal/security/IMotoSecurityManagerService;

    move-result-object p0

    invoke-interface {p0, p1, p2, p3}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->changeSecureVaultIconAndLabelStr(Landroid/content/ComponentName;ILjava/lang/String;)Z

    move-result p0
    :try_end_33
    .catch Landroid/os/RemoteException; {:try_start_2b .. :try_end_33} :catch_34

    return p0

    :catch_34
    move-exception p0

    .line 96
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist clearResetPasswordToken()Z
    .registers 1

    .line 802
    :try_start_0
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getService()Lcom/motorola/internal/security/IMotoSecurityManagerService;

    move-result-object p0

    invoke-interface {p0}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->clearResetPasswordToken()Z

    move-result p0
    :try_end_8
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_8} :catch_9

    return p0

    :catch_9
    move-exception p0

    .line 804
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist forceUnlockDevice()V
    .registers 1

    .line 770
    :try_start_0
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getService()Lcom/motorola/internal/security/IMotoSecurityManagerService;

    move-result-object p0

    invoke-interface {p0}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->forceUnlockDevice()V
    :try_end_7
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_7} :catch_8

    return-void

    :catch_8
    move-exception p0

    .line 772
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist getAvailableAppsToVaultProfile()Ljava/util/List;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/content/pm/ApplicationInfo;",
            ">;"
        }
    .end annotation

    .line 198
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_2b

    sget-boolean v0, Lcom/motorola/internal/security/MotoSecurityManager;->DEBUG:Z

    if-eqz v0, :cond_2b

    .line 199
    sget-object v0, Lcom/motorola/internal/security/MotoSecurityManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getAvailableAppsToVaultProfile by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/security/MotoSecurityManager;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 202
    :cond_2b
    :try_start_2b
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getService()Lcom/motorola/internal/security/IMotoSecurityManagerService;

    move-result-object p0

    invoke-interface {p0}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->getAvailableAppsToVaultProfile()Ljava/util/List;

    move-result-object p0
    :try_end_33
    .catch Landroid/os/RemoteException; {:try_start_2b .. :try_end_33} :catch_34

    return-object p0

    :catch_34
    move-exception p0

    .line 204
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist getCheckinValues()Landroid/os/Bundle;
    .registers 4

    .line 561
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_2b

    sget-boolean v0, Lcom/motorola/internal/security/MotoSecurityManager;->DEBUG:Z

    if-eqz v0, :cond_2b

    .line 562
    sget-object v0, Lcom/motorola/internal/security/MotoSecurityManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getCheckinValues by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/security/MotoSecurityManager;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 565
    :cond_2b
    :try_start_2b
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getService()Lcom/motorola/internal/security/IMotoSecurityManagerService;

    move-result-object p0

    invoke-interface {p0}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->getCheckinValues()Landroid/os/Bundle;

    move-result-object p0
    :try_end_33
    .catch Landroid/os/RemoteException; {:try_start_2b .. :try_end_33} :catch_34

    return-object p0

    :catch_34
    move-exception p0

    .line 567
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist getFeaturesValue()Landroid/os/Bundle;
    .registers 4

    .line 632
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_2b

    sget-boolean v0, Lcom/motorola/internal/security/MotoSecurityManager;->DEBUG:Z

    if-eqz v0, :cond_2b

    .line 633
    sget-object v0, Lcom/motorola/internal/security/MotoSecurityManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getFeaturesValue by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/security/MotoSecurityManager;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 636
    :cond_2b
    :try_start_2b
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getService()Lcom/motorola/internal/security/IMotoSecurityManagerService;

    move-result-object p0

    invoke-interface {p0}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->getFeaturesValue()Landroid/os/Bundle;

    move-result-object p0
    :try_end_33
    .catch Landroid/os/RemoteException; {:try_start_2b .. :try_end_33} :catch_34

    return-object p0

    :catch_34
    move-exception p0

    .line 638
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist getGoogleAccounts()[Landroid/accounts/Account;
    .registers 4

    .line 654
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_2b

    sget-boolean v0, Lcom/motorola/internal/security/MotoSecurityManager;->DEBUG:Z

    if-eqz v0, :cond_2b

    .line 655
    sget-object v0, Lcom/motorola/internal/security/MotoSecurityManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getGoogleAccounts by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/security/MotoSecurityManager;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 658
    :cond_2b
    :try_start_2b
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getService()Lcom/motorola/internal/security/IMotoSecurityManagerService;

    move-result-object p0

    invoke-interface {p0}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->getGoogleAccounts()[Landroid/accounts/Account;

    move-result-object p0
    :try_end_33
    .catch Landroid/os/RemoteException; {:try_start_2b .. :try_end_33} :catch_34

    return-object p0

    :catch_34
    move-exception p0

    .line 660
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist getMainUserApps()Ljava/util/List;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/content/pm/ApplicationInfo;",
            ">;"
        }
    .end annotation

    .line 209
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_2b

    sget-boolean v0, Lcom/motorola/internal/security/MotoSecurityManager;->DEBUG:Z

    if-eqz v0, :cond_2b

    .line 210
    sget-object v0, Lcom/motorola/internal/security/MotoSecurityManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getMainUserApps by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/security/MotoSecurityManager;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 213
    :cond_2b
    :try_start_2b
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getService()Lcom/motorola/internal/security/IMotoSecurityManagerService;

    move-result-object p0

    invoke-interface {p0}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->getMainUserApps()Ljava/util/List;

    move-result-object p0
    :try_end_33
    .catch Landroid/os/RemoteException; {:try_start_2b .. :try_end_33} :catch_34

    return-object p0

    :catch_34
    move-exception p0

    .line 215
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public blacklist getMotoSecurityVersion()Ljava/lang/String;
    .registers 4

    .line 68
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_2b

    sget-boolean v0, Lcom/motorola/internal/security/MotoSecurityManager;->DEBUG:Z

    if-eqz v0, :cond_2b

    .line 69
    sget-object v0, Lcom/motorola/internal/security/MotoSecurityManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getMotoSecurityVersion by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/security/MotoSecurityManager;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 72
    :cond_2b
    :try_start_2b
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getService()Lcom/motorola/internal/security/IMotoSecurityManagerService;

    move-result-object p0

    invoke-interface {p0}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->getMotoSecurityVersion()Ljava/lang/String;

    move-result-object p0
    :try_end_33
    .catch Landroid/os/RemoteException; {:try_start_2b .. :try_end_33} :catch_34

    return-object p0

    :catch_34
    move-exception p0

    .line 74
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist getPolicyBoolean(I)Z
    .registers 5

    .line 528
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_2b

    sget-boolean v0, Lcom/motorola/internal/security/MotoSecurityManager;->DEBUG:Z

    if-eqz v0, :cond_2b

    .line 529
    sget-object v0, Lcom/motorola/internal/security/MotoSecurityManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getPolicyBoolean by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/security/MotoSecurityManager;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 532
    :cond_2b
    :try_start_2b
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getService()Lcom/motorola/internal/security/IMotoSecurityManagerService;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->getPolicyBoolean(I)Z

    move-result p0
    :try_end_33
    .catch Landroid/os/RemoteException; {:try_start_2b .. :try_end_33} :catch_34

    return p0

    :catch_34
    move-exception p0

    .line 534
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist getPolicyInt(I)I
    .registers 2

    .line 818
    :try_start_0
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getService()Lcom/motorola/internal/security/IMotoSecurityManagerService;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->getPolicyInt(I)I

    move-result p0
    :try_end_8
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_8} :catch_9

    return p0

    :catch_9
    move-exception p0

    .line 820
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist getPolicyString(I)Ljava/lang/String;
    .registers 2

    .line 842
    :try_start_0
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getService()Lcom/motorola/internal/security/IMotoSecurityManagerService;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->getPolicyString(I)Ljava/lang/String;

    move-result-object p0
    :try_end_8
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_8} :catch_9

    return-object p0

    :catch_9
    move-exception p0

    .line 844
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist getSecureVaultAppStringResource(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 495
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_2b

    sget-boolean v0, Lcom/motorola/internal/security/MotoSecurityManager;->DEBUG:Z

    if-eqz v0, :cond_2b

    .line 496
    sget-object v0, Lcom/motorola/internal/security/MotoSecurityManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getSecureVaultAppStringResource by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/security/MotoSecurityManager;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 499
    :cond_2b
    :try_start_2b
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getService()Lcom/motorola/internal/security/IMotoSecurityManagerService;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->getSecureVaultAppStringResource(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_33
    .catch Landroid/os/RemoteException; {:try_start_2b .. :try_end_33} :catch_34

    return-object p0

    :catch_34
    move-exception p0

    .line 501
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist getSecureVaultIconId()I
    .registers 4

    .line 101
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_2b

    sget-boolean v0, Lcom/motorola/internal/security/MotoSecurityManager;->DEBUG:Z

    if-eqz v0, :cond_2b

    .line 102
    sget-object v0, Lcom/motorola/internal/security/MotoSecurityManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getSecureVaultIconId by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/security/MotoSecurityManager;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 105
    :cond_2b
    :try_start_2b
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getService()Lcom/motorola/internal/security/IMotoSecurityManagerService;

    move-result-object p0

    invoke-interface {p0}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->getSecureVaultIconId()I

    move-result p0
    :try_end_33
    .catch Landroid/os/RemoteException; {:try_start_2b .. :try_end_33} :catch_34

    return p0

    :catch_34
    move-exception p0

    .line 107
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist getSecureVaultLockTimeout()J
    .registers 4

    .line 573
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_2b

    sget-boolean v0, Lcom/motorola/internal/security/MotoSecurityManager;->DEBUG:Z

    if-eqz v0, :cond_2b

    .line 574
    sget-object v0, Lcom/motorola/internal/security/MotoSecurityManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getSecureVaultLockTimeout by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/security/MotoSecurityManager;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 577
    :cond_2b
    :try_start_2b
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getService()Lcom/motorola/internal/security/IMotoSecurityManagerService;

    move-result-object p0

    invoke-interface {p0}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->getSecureVaultLockTimeout()J

    move-result-wide v0
    :try_end_33
    .catch Landroid/os/RemoteException; {:try_start_2b .. :try_end_33} :catch_34

    return-wide v0

    :catch_34
    move-exception p0

    .line 579
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist getSecureVaultName()Ljava/lang/String;
    .registers 4

    .line 123
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_2b

    sget-boolean v0, Lcom/motorola/internal/security/MotoSecurityManager;->DEBUG:Z

    if-eqz v0, :cond_2b

    .line 124
    sget-object v0, Lcom/motorola/internal/security/MotoSecurityManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getSecureVaultName by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/security/MotoSecurityManager;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 127
    :cond_2b
    :try_start_2b
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getService()Lcom/motorola/internal/security/IMotoSecurityManagerService;

    move-result-object p0

    invoke-interface {p0}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->getSecureVaultName()Ljava/lang/String;

    move-result-object p0
    :try_end_33
    .catch Landroid/os/RemoteException; {:try_start_2b .. :try_end_33} :catch_34

    return-object p0

    :catch_34
    move-exception p0

    .line 129
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist getSecureVaultNameId()I
    .registers 4

    .line 112
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_2b

    sget-boolean v0, Lcom/motorola/internal/security/MotoSecurityManager;->DEBUG:Z

    if-eqz v0, :cond_2b

    .line 113
    sget-object v0, Lcom/motorola/internal/security/MotoSecurityManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getSecureVaultNameId by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/security/MotoSecurityManager;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 116
    :cond_2b
    :try_start_2b
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getService()Lcom/motorola/internal/security/IMotoSecurityManagerService;

    move-result-object p0

    invoke-interface {p0}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->getSecureVaultNameId()I

    move-result p0
    :try_end_33
    .catch Landroid/os/RemoteException; {:try_start_2b .. :try_end_33} :catch_34

    return p0

    :catch_34
    move-exception p0

    .line 118
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist getUidsAllowedOnSecureLock()[I
    .registers 1

    .line 762
    :try_start_0
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getService()Lcom/motorola/internal/security/IMotoSecurityManagerService;

    move-result-object p0

    invoke-interface {p0}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->getUidsAllowedOnSecureLock()[I

    move-result-object p0
    :try_end_8
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_8} :catch_9

    return-object p0

    :catch_9
    move-exception p0

    .line 764
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist getUidsBlockedOnUnsecureNetworks()[I
    .registers 1

    .line 691
    :try_start_0
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getService()Lcom/motorola/internal/security/IMotoSecurityManagerService;

    move-result-object p0

    invoke-interface {p0}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->getUidsBlockedOnUnsecureNetworks()[I

    move-result-object p0
    :try_end_8
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_8} :catch_9

    return-object p0

    :catch_9
    move-exception p0

    .line 693
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist getUserIconBadgeResId(I)I
    .registers 2

    .line 718
    :try_start_0
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getService()Lcom/motorola/internal/security/IMotoSecurityManagerService;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->getUserIconBadgeResId(I)I

    move-result p0
    :try_end_8
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_8} :catch_9

    return p0

    :catch_9
    move-exception p0

    .line 720
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist getVaultProfileActivityInfos()Ljava/util/List;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/content/pm/ActivityInfo;",
            ">;"
        }
    .end annotation

    .line 231
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_2b

    sget-boolean v0, Lcom/motorola/internal/security/MotoSecurityManager;->DEBUG:Z

    if-eqz v0, :cond_2b

    .line 232
    sget-object v0, Lcom/motorola/internal/security/MotoSecurityManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getVaultProfileActivityInfos by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/security/MotoSecurityManager;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 235
    :cond_2b
    :try_start_2b
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getService()Lcom/motorola/internal/security/IMotoSecurityManagerService;

    move-result-object p0

    invoke-interface {p0}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->getVaultProfileActivityInfos()Ljava/util/List;

    move-result-object p0
    :try_end_33
    .catch Landroid/os/RemoteException; {:try_start_2b .. :try_end_33} :catch_34

    return-object p0

    :catch_34
    move-exception p0

    .line 237
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist getVaultProfileApps()Ljava/util/List;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/content/pm/ApplicationInfo;",
            ">;"
        }
    .end annotation

    .line 220
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_2b

    sget-boolean v0, Lcom/motorola/internal/security/MotoSecurityManager;->DEBUG:Z

    if-eqz v0, :cond_2b

    .line 221
    sget-object v0, Lcom/motorola/internal/security/MotoSecurityManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getVaultProfileApps by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/security/MotoSecurityManager;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 224
    :cond_2b
    :try_start_2b
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getService()Lcom/motorola/internal/security/IMotoSecurityManagerService;

    move-result-object p0

    invoke-interface {p0}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->getVaultProfileApps()Ljava/util/List;

    move-result-object p0
    :try_end_33
    .catch Landroid/os/RemoteException; {:try_start_2b .. :try_end_33} :catch_34

    return-object p0

    :catch_34
    move-exception p0

    .line 226
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist getVaultProfileUid()I
    .registers 4

    .line 363
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_2b

    sget-boolean v0, Lcom/motorola/internal/security/MotoSecurityManager;->DEBUG:Z

    if-eqz v0, :cond_2b

    .line 364
    sget-object v0, Lcom/motorola/internal/security/MotoSecurityManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getVaultProfileUid by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/security/MotoSecurityManager;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 367
    :cond_2b
    :try_start_2b
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getService()Lcom/motorola/internal/security/IMotoSecurityManagerService;

    move-result-object p0

    invoke-interface {p0}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->getVaultProfileUid()I

    move-result p0
    :try_end_33
    .catch Landroid/os/RemoteException; {:try_start_2b .. :try_end_33} :catch_34

    return p0

    :catch_34
    move-exception p0

    .line 369
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist handleFailedActivityStart(Landroid/content/Intent;)V
    .registers 5

    .line 484
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_2b

    sget-boolean v0, Lcom/motorola/internal/security/MotoSecurityManager;->DEBUG:Z

    if-eqz v0, :cond_2b

    .line 485
    sget-object v0, Lcom/motorola/internal/security/MotoSecurityManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleFailedActivityStart by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/security/MotoSecurityManager;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 488
    :cond_2b
    :try_start_2b
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getService()Lcom/motorola/internal/security/IMotoSecurityManagerService;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->handleFailedActivityStart(Landroid/content/Intent;)V
    :try_end_32
    .catch Landroid/os/RemoteException; {:try_start_2b .. :try_end_32} :catch_33

    return-void

    :catch_33
    move-exception p0

    .line 490
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist hasLauncherActivityEnabledInMainUser()Z
    .registers 4

    .line 407
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_2b

    sget-boolean v0, Lcom/motorola/internal/security/MotoSecurityManager;->DEBUG:Z

    if-eqz v0, :cond_2b

    .line 408
    sget-object v0, Lcom/motorola/internal/security/MotoSecurityManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "hasLauncherActivityEnabledInMainUser by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/security/MotoSecurityManager;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 411
    :cond_2b
    :try_start_2b
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getService()Lcom/motorola/internal/security/IMotoSecurityManagerService;

    move-result-object p0

    invoke-interface {p0}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->hasLauncherActivityEnabledInMainUser()Z

    move-result p0
    :try_end_33
    .catch Landroid/os/RemoteException; {:try_start_2b .. :try_end_33} :catch_34

    return p0

    :catch_34
    move-exception p0

    .line 413
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist hasVaultProfile()Z
    .registers 4

    .line 253
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_2b

    sget-boolean v0, Lcom/motorola/internal/security/MotoSecurityManager;->DEBUG:Z

    if-eqz v0, :cond_2b

    .line 254
    sget-object v0, Lcom/motorola/internal/security/MotoSecurityManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "hasVaultProfile by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/security/MotoSecurityManager;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 257
    :cond_2b
    :try_start_2b
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getService()Lcom/motorola/internal/security/IMotoSecurityManagerService;

    move-result-object p0

    invoke-interface {p0}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->hasVaultProfile()Z

    move-result p0
    :try_end_33
    .catch Landroid/os/RemoteException; {:try_start_2b .. :try_end_33} :catch_34

    return p0

    :catch_34
    move-exception p0

    .line 259
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist hideSecureVaultApp(Z)Z
    .registers 5

    .line 374
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_2b

    sget-boolean v0, Lcom/motorola/internal/security/MotoSecurityManager;->DEBUG:Z

    if-eqz v0, :cond_2b

    .line 375
    sget-object v0, Lcom/motorola/internal/security/MotoSecurityManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "hideSecureVaultApp by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/security/MotoSecurityManager;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 378
    :cond_2b
    :try_start_2b
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getService()Lcom/motorola/internal/security/IMotoSecurityManagerService;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->hideSecureVaultApp(Z)Z

    move-result p0
    :try_end_33
    .catch Landroid/os/RemoteException; {:try_start_2b .. :try_end_33} :catch_34

    return p0

    :catch_34
    move-exception p0

    .line 380
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist installExistingPackageToVaultProfile(Ljava/lang/String;)V
    .registers 5

    .line 308
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_2b

    sget-boolean v0, Lcom/motorola/internal/security/MotoSecurityManager;->DEBUG:Z

    if-eqz v0, :cond_2b

    .line 309
    sget-object v0, Lcom/motorola/internal/security/MotoSecurityManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "installExistingPackageToVaultProfile by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/security/MotoSecurityManager;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 312
    :cond_2b
    :try_start_2b
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getService()Lcom/motorola/internal/security/IMotoSecurityManagerService;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->installExistingPackageToVaultProfile(Ljava/lang/String;)V
    :try_end_32
    .catch Landroid/os/RemoteException; {:try_start_2b .. :try_end_32} :catch_33

    return-void

    :catch_33
    move-exception p0

    .line 314
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist invalidateSecureVaultBiometricAuthentication()V
    .registers 1

    .line 730
    :try_start_0
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getService()Lcom/motorola/internal/security/IMotoSecurityManagerService;

    move-result-object p0

    invoke-interface {p0}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->invalidateSecureVaultBiometricAuthentication()V
    :try_end_7
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_7} :catch_8

    return-void

    :catch_8
    move-exception p0

    .line 732
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist isDeviceEncryptionEnabled()Z
    .registers 4

    .line 153
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iget-object v1, p0, Lcom/motorola/internal/security/MotoSecurityManager;->mContext:Landroid/content/Context;

    new-instance v2, Lcom/motorola/internal/security/MotoSecurityManager$$ExternalSyntheticLambda2;

    invoke-direct {v2, p0}, Lcom/motorola/internal/security/MotoSecurityManager$$ExternalSyntheticLambda2;-><init>(Lcom/motorola/internal/security/MotoSecurityManager;)V

    .line 154
    invoke-static {v1, v2}, Lcom/motorola/internal/security/invoker/SafeServiceInvoker;->invoke(Landroid/content/Context;Lcom/motorola/internal/security/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    .line 153
    invoke-virtual {v0, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public whitelist isDeviceSecure(I)Z
    .registers 5

    .line 167
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iget-object v1, p0, Lcom/motorola/internal/security/MotoSecurityManager;->mContext:Landroid/content/Context;

    new-instance v2, Lcom/motorola/internal/security/MotoSecurityManager$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, p1}, Lcom/motorola/internal/security/MotoSecurityManager$$ExternalSyntheticLambda0;-><init>(Lcom/motorola/internal/security/MotoSecurityManager;I)V

    .line 168
    invoke-static {v1, v2}, Lcom/motorola/internal/security/invoker/SafeServiceInvoker;->invoke(Landroid/content/Context;Lcom/motorola/internal/security/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    .line 167
    invoke-virtual {v0, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public whitelist isFeatureUnavailableForVaultApp(Ljava/lang/String;I)Z
    .registers 6

    .line 584
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_2b

    sget-boolean v0, Lcom/motorola/internal/security/MotoSecurityManager;->DEBUG:Z

    if-eqz v0, :cond_2b

    .line 585
    sget-object v0, Lcom/motorola/internal/security/MotoSecurityManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isFeatureUnavailableForVaultApp by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/security/MotoSecurityManager;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 588
    :cond_2b
    :try_start_2b
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getService()Lcom/motorola/internal/security/IMotoSecurityManagerService;

    move-result-object p0

    invoke-interface {p0, p1, p2}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->isFeatureUnavailableForVaultApp(Ljava/lang/String;I)Z

    move-result p0
    :try_end_33
    .catch Landroid/os/RemoteException; {:try_start_2b .. :try_end_33} :catch_34

    return p0

    :catch_34
    move-exception p0

    .line 590
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist isFullUserContext()Z
    .registers 4

    .line 286
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_2b

    sget-boolean v0, Lcom/motorola/internal/security/MotoSecurityManager;->DEBUG:Z

    if-eqz v0, :cond_2b

    .line 287
    sget-object v0, Lcom/motorola/internal/security/MotoSecurityManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isFullUserContext by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/security/MotoSecurityManager;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 290
    :cond_2b
    :try_start_2b
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getService()Lcom/motorola/internal/security/IMotoSecurityManagerService;

    move-result-object p0

    invoke-interface {p0}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->isFullUserContext()Z

    move-result p0
    :try_end_33
    .catch Landroid/os/RemoteException; {:try_start_2b .. :try_end_33} :catch_34

    return p0

    :catch_34
    move-exception p0

    .line 292
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist isIconThemeEnabled()Z
    .registers 4

    .line 473
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_2b

    sget-boolean v0, Lcom/motorola/internal/security/MotoSecurityManager;->DEBUG:Z

    if-eqz v0, :cond_2b

    .line 474
    sget-object v0, Lcom/motorola/internal/security/MotoSecurityManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isIconThemeEnabled by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/security/MotoSecurityManager;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 477
    :cond_2b
    :try_start_2b
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getService()Lcom/motorola/internal/security/IMotoSecurityManagerService;

    move-result-object p0

    invoke-interface {p0}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->isIconThemeEnabled()Z

    move-result p0
    :try_end_33
    .catch Landroid/os/RemoteException; {:try_start_2b .. :try_end_33} :catch_34

    return p0

    :catch_34
    move-exception p0

    .line 479
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist isLastResumedActivityOfVaultProfile()Z
    .registers 4

    .line 385
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_2b

    sget-boolean v0, Lcom/motorola/internal/security/MotoSecurityManager;->DEBUG:Z

    if-eqz v0, :cond_2b

    .line 386
    sget-object v0, Lcom/motorola/internal/security/MotoSecurityManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isLastResumedActivityOfVaultProfile by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/security/MotoSecurityManager;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 389
    :cond_2b
    :try_start_2b
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getService()Lcom/motorola/internal/security/IMotoSecurityManagerService;

    move-result-object p0

    invoke-interface {p0}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->isLastResumedActivityOfVaultProfile()Z

    move-result p0
    :try_end_33
    .catch Landroid/os/RemoteException; {:try_start_2b .. :try_end_33} :catch_34

    return p0

    :catch_34
    move-exception p0

    .line 391
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist isLockScreenSecuredByPin()Z
    .registers 4

    .line 139
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iget-object v1, p0, Lcom/motorola/internal/security/MotoSecurityManager;->mContext:Landroid/content/Context;

    new-instance v2, Lcom/motorola/internal/security/MotoSecurityManager$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0}, Lcom/motorola/internal/security/MotoSecurityManager$$ExternalSyntheticLambda1;-><init>(Lcom/motorola/internal/security/MotoSecurityManager;)V

    .line 140
    invoke-static {v1, v2}, Lcom/motorola/internal/security/invoker/SafeServiceInvoker;->invoke(Landroid/content/Context;Lcom/motorola/internal/security/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    .line 139
    invoke-virtual {v0, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public whitelist isMigratingGoogleAccount()Z
    .registers 4

    .line 676
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_2b

    sget-boolean v0, Lcom/motorola/internal/security/MotoSecurityManager;->DEBUG:Z

    if-eqz v0, :cond_2b

    .line 677
    sget-object v0, Lcom/motorola/internal/security/MotoSecurityManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isMigratingGoogleAccount by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/security/MotoSecurityManager;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 680
    :cond_2b
    :try_start_2b
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getService()Lcom/motorola/internal/security/IMotoSecurityManagerService;

    move-result-object p0

    invoke-interface {p0}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->isMigratingGoogleAccount()Z

    move-result p0
    :try_end_33
    .catch Landroid/os/RemoteException; {:try_start_2b .. :try_end_33} :catch_34

    return p0

    :catch_34
    move-exception p0

    .line 682
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist isResetPasswordTokenActive()Z
    .registers 1

    .line 786
    :try_start_0
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getService()Lcom/motorola/internal/security/IMotoSecurityManagerService;

    move-result-object p0

    invoke-interface {p0}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->isResetPasswordTokenActive()Z

    move-result p0
    :try_end_8
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_8} :catch_9

    return p0

    :catch_9
    move-exception p0

    .line 788
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist isSecureLockEnforcedForUid(I)Z
    .registers 2

    .line 826
    :try_start_0
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getService()Lcom/motorola/internal/security/IMotoSecurityManagerService;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->isSecureLockEnforcedForUid(I)Z

    move-result p0
    :try_end_8
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_8} :catch_9

    return p0

    :catch_9
    move-exception p0

    .line 828
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist isSecureVaultFaceEnabled()Z
    .registers 4

    .line 607
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_2b

    sget-boolean v0, Lcom/motorola/internal/security/MotoSecurityManager;->DEBUG:Z

    if-eqz v0, :cond_2b

    .line 608
    sget-object v0, Lcom/motorola/internal/security/MotoSecurityManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isSecureVaultFaceEnabled by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/security/MotoSecurityManager;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 611
    :cond_2b
    :try_start_2b
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getService()Lcom/motorola/internal/security/IMotoSecurityManagerService;

    move-result-object p0

    invoke-interface {p0}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->isSecureVaultFaceEnabled()Z

    move-result p0
    :try_end_33
    .catch Landroid/os/RemoteException; {:try_start_2b .. :try_end_33} :catch_34

    return p0

    :catch_34
    move-exception p0

    .line 613
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist isSecureVaultFileTransferSupported()Z
    .registers 4

    .line 429
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_2b

    sget-boolean v0, Lcom/motorola/internal/security/MotoSecurityManager;->DEBUG:Z

    if-eqz v0, :cond_2b

    .line 430
    sget-object v0, Lcom/motorola/internal/security/MotoSecurityManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isSecureVaultFileTransferSupported by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/security/MotoSecurityManager;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 433
    :cond_2b
    :try_start_2b
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getService()Lcom/motorola/internal/security/IMotoSecurityManagerService;

    move-result-object p0

    invoke-interface {p0}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->isSecureVaultFileTransferSupported()Z

    move-result p0
    :try_end_33
    .catch Landroid/os/RemoteException; {:try_start_2b .. :try_end_33} :catch_34

    return p0

    :catch_34
    move-exception p0

    .line 435
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist isSecureVaultFingerprintEnabled()Z
    .registers 4

    .line 596
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_2b

    sget-boolean v0, Lcom/motorola/internal/security/MotoSecurityManager;->DEBUG:Z

    if-eqz v0, :cond_2b

    .line 597
    sget-object v0, Lcom/motorola/internal/security/MotoSecurityManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isSecureVaultFingerprintEnabled by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/security/MotoSecurityManager;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 600
    :cond_2b
    :try_start_2b
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getService()Lcom/motorola/internal/security/IMotoSecurityManagerService;

    move-result-object p0

    invoke-interface {p0}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->isSecureVaultFingerprintEnabled()Z

    move-result p0
    :try_end_33
    .catch Landroid/os/RemoteException; {:try_start_2b .. :try_end_33} :catch_34

    return p0

    :catch_34
    move-exception p0

    .line 602
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist isSecureVaultUsbFileTransferEnabled()Z
    .registers 4

    .line 539
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_2b

    sget-boolean v0, Lcom/motorola/internal/security/MotoSecurityManager;->DEBUG:Z

    if-eqz v0, :cond_2b

    .line 540
    sget-object v0, Lcom/motorola/internal/security/MotoSecurityManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isSecureVaultUsbFileTransferEnabled by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/security/MotoSecurityManager;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 543
    :cond_2b
    :try_start_2b
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getService()Lcom/motorola/internal/security/IMotoSecurityManagerService;

    move-result-object p0

    invoke-interface {p0}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->isSecureVaultUsbFileTransferEnabled()Z

    move-result p0
    :try_end_33
    .catch Landroid/os/RemoteException; {:try_start_2b .. :try_end_33} :catch_34

    return p0

    :catch_34
    move-exception p0

    .line 545
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist isVaultProfileContext()Z
    .registers 4

    .line 297
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_2b

    sget-boolean v0, Lcom/motorola/internal/security/MotoSecurityManager;->DEBUG:Z

    if-eqz v0, :cond_2b

    .line 298
    sget-object v0, Lcom/motorola/internal/security/MotoSecurityManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isVaultProfileContext by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/security/MotoSecurityManager;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 301
    :cond_2b
    :try_start_2b
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getService()Lcom/motorola/internal/security/IMotoSecurityManagerService;

    move-result-object p0

    invoke-interface {p0}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->isVaultProfileContext()Z

    move-result p0
    :try_end_33
    .catch Landroid/os/RemoteException; {:try_start_2b .. :try_end_33} :catch_34

    return p0

    :catch_34
    move-exception p0

    .line 303
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist isVaultProfileUnlocked()Z
    .registers 4

    .line 396
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_2b

    sget-boolean v0, Lcom/motorola/internal/security/MotoSecurityManager;->DEBUG:Z

    if-eqz v0, :cond_2b

    .line 397
    sget-object v0, Lcom/motorola/internal/security/MotoSecurityManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isVaultProfileUnlocked by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/security/MotoSecurityManager;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 400
    :cond_2b
    :try_start_2b
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getService()Lcom/motorola/internal/security/IMotoSecurityManagerService;

    move-result-object p0

    invoke-interface {p0}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->isVaultProfileUnlocked()Z

    move-result p0
    :try_end_33
    .catch Landroid/os/RemoteException; {:try_start_2b .. :try_end_33} :catch_34

    return p0

    :catch_34
    move-exception p0

    .line 402
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist migrateGoogleAccount(Ljava/lang/String;)V
    .registers 5

    .line 665
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_2b

    sget-boolean v0, Lcom/motorola/internal/security/MotoSecurityManager;->DEBUG:Z

    if-eqz v0, :cond_2b

    .line 666
    sget-object v0, Lcom/motorola/internal/security/MotoSecurityManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "migrateGoogleAccount by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/security/MotoSecurityManager;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 669
    :cond_2b
    :try_start_2b
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getService()Lcom/motorola/internal/security/IMotoSecurityManagerService;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->migrateGoogleAccount(Ljava/lang/String;)V
    :try_end_32
    .catch Landroid/os/RemoteException; {:try_start_2b .. :try_end_32} :catch_33

    return-void

    :catch_33
    move-exception p0

    .line 671
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist processShareIntentQueryList(Ljava/util/List;Landroid/content/Intent;JII)Ljava/util/List;
    .registers 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/content/pm/ResolveInfo;",
            ">;",
            "Landroid/content/Intent;",
            "JII)",
            "Ljava/util/List<",
            "Landroid/content/pm/ResolveInfo;",
            ">;"
        }
    .end annotation

    .line 620
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_2b

    sget-boolean v0, Lcom/motorola/internal/security/MotoSecurityManager;->DEBUG:Z

    if-eqz v0, :cond_2b

    .line 621
    sget-object v0, Lcom/motorola/internal/security/MotoSecurityManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "processShareIntentQueryList by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/security/MotoSecurityManager;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 624
    :cond_2b
    :try_start_2b
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getService()Lcom/motorola/internal/security/IMotoSecurityManagerService;

    move-result-object v2

    move-object v3, p1

    move-object v4, p2

    move-wide v5, p3

    move v7, p5

    move v8, p6

    invoke-interface/range {v2 .. v8}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->processShareIntentQueryList(Ljava/util/List;Landroid/content/Intent;JII)Ljava/util/List;

    move-result-object p0
    :try_end_38
    .catch Landroid/os/RemoteException; {:try_start_2b .. :try_end_38} :catch_39

    return-object p0

    :catch_39
    move-exception p0

    .line 627
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist registerEventToCheckinAnalytics(I)V
    .registers 5

    .line 550
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_2b

    sget-boolean v0, Lcom/motorola/internal/security/MotoSecurityManager;->DEBUG:Z

    if-eqz v0, :cond_2b

    .line 551
    sget-object v0, Lcom/motorola/internal/security/MotoSecurityManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "registerEventToCheckinAnalytics by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/security/MotoSecurityManager;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 554
    :cond_2b
    :try_start_2b
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getService()Lcom/motorola/internal/security/IMotoSecurityManagerService;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->registerEventToCheckinAnalytics(I)V
    :try_end_32
    .catch Landroid/os/RemoteException; {:try_start_2b .. :try_end_32} :catch_33

    return-void

    :catch_33
    move-exception p0

    .line 556
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist removeVaultProfileUser()V
    .registers 4

    .line 275
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_2b

    sget-boolean v0, Lcom/motorola/internal/security/MotoSecurityManager;->DEBUG:Z

    if-eqz v0, :cond_2b

    .line 276
    sget-object v0, Lcom/motorola/internal/security/MotoSecurityManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "removeVaultProfileUser by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/security/MotoSecurityManager;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 279
    :cond_2b
    :try_start_2b
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getService()Lcom/motorola/internal/security/IMotoSecurityManagerService;

    move-result-object p0

    invoke-interface {p0}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->removeVaultProfileUser()V
    :try_end_32
    .catch Landroid/os/RemoteException; {:try_start_2b .. :try_end_32} :catch_33

    return-void

    :catch_33
    move-exception p0

    .line 281
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist resetPasswordWithToken()Z
    .registers 1

    .line 794
    :try_start_0
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getService()Lcom/motorola/internal/security/IMotoSecurityManagerService;

    move-result-object p0

    invoke-interface {p0}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->resetPasswordWithToken()Z

    move-result p0
    :try_end_8
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_8} :catch_9

    return p0

    :catch_9
    move-exception p0

    .line 796
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist sendIntentAsParentUser(Landroid/content/Intent;)V
    .registers 5

    .line 176
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_2b

    sget-boolean v0, Lcom/motorola/internal/security/MotoSecurityManager;->DEBUG:Z

    if-eqz v0, :cond_2b

    .line 177
    sget-object v0, Lcom/motorola/internal/security/MotoSecurityManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "sendIntentAsParentUser by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/security/MotoSecurityManager;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 180
    :cond_2b
    :try_start_2b
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getService()Lcom/motorola/internal/security/IMotoSecurityManagerService;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->sendIntentAsParentUser(Landroid/content/Intent;)V
    :try_end_32
    .catch Landroid/os/RemoteException; {:try_start_2b .. :try_end_32} :catch_33

    return-void

    :catch_33
    move-exception p0

    .line 182
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist sendIntentAsVaultProfile(Landroid/content/Intent;)V
    .registers 5

    .line 187
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_2b

    sget-boolean v0, Lcom/motorola/internal/security/MotoSecurityManager;->DEBUG:Z

    if-eqz v0, :cond_2b

    .line 188
    sget-object v0, Lcom/motorola/internal/security/MotoSecurityManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "sendIntentAsVaultProfile by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/security/MotoSecurityManager;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 191
    :cond_2b
    :try_start_2b
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getService()Lcom/motorola/internal/security/IMotoSecurityManagerService;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->sendIntentAsVaultProfile(Landroid/content/Intent;)V
    :try_end_32
    .catch Landroid/os/RemoteException; {:try_start_2b .. :try_end_32} :catch_33

    return-void

    :catch_33
    move-exception p0

    .line 193
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist setLauncherActivitiesEnabledSettingInMainUser(Z)V
    .registers 5

    .line 418
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_2b

    sget-boolean v0, Lcom/motorola/internal/security/MotoSecurityManager;->DEBUG:Z

    if-eqz v0, :cond_2b

    .line 419
    sget-object v0, Lcom/motorola/internal/security/MotoSecurityManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setLauncherActivitiesEnabledSettingInMainUser by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/security/MotoSecurityManager;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 422
    :cond_2b
    :try_start_2b
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getService()Lcom/motorola/internal/security/IMotoSecurityManagerService;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->setLauncherActivitiesEnabledSettingInMainUser(Z)V
    :try_end_32
    .catch Landroid/os/RemoteException; {:try_start_2b .. :try_end_32} :catch_33

    return-void

    :catch_33
    move-exception p0

    .line 424
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist setPolicy(IZ)V
    .registers 6

    .line 506
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_2b

    sget-boolean v0, Lcom/motorola/internal/security/MotoSecurityManager;->DEBUG:Z

    if-eqz v0, :cond_2b

    .line 507
    sget-object v0, Lcom/motorola/internal/security/MotoSecurityManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setPolicy by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/security/MotoSecurityManager;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 510
    :cond_2b
    :try_start_2b
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getService()Lcom/motorola/internal/security/IMotoSecurityManagerService;

    move-result-object p0

    invoke-interface {p0, p1, p2}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->setPolicy(IZ)V
    :try_end_32
    .catch Landroid/os/RemoteException; {:try_start_2b .. :try_end_32} :catch_33

    return-void

    :catch_33
    move-exception p0

    .line 512
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist setPolicyInt(II)V
    .registers 3

    .line 810
    :try_start_0
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getService()Lcom/motorola/internal/security/IMotoSecurityManagerService;

    move-result-object p0

    invoke-interface {p0, p1, p2}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->setPolicyInt(II)V
    :try_end_7
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_7} :catch_8

    return-void

    :catch_8
    move-exception p0

    .line 812
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist setPolicyString(ILjava/lang/String;)V
    .registers 3

    .line 834
    :try_start_0
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getService()Lcom/motorola/internal/security/IMotoSecurityManagerService;

    move-result-object p0

    invoke-interface {p0, p1, p2}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->setPolicyString(ILjava/lang/String;)V
    :try_end_7
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_7} :catch_8

    return-void

    :catch_8
    move-exception p0

    .line 836
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist setResetPasswordToken([B)Z
    .registers 2

    .line 778
    :try_start_0
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getService()Lcom/motorola/internal/security/IMotoSecurityManagerService;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->setResetPasswordToken([B)Z

    move-result p0
    :try_end_8
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_8} :catch_9

    return p0

    :catch_9
    move-exception p0

    .line 780
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist setSecureVaultAppNotificationState(I)Z
    .registers 5

    .line 341
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_2b

    sget-boolean v0, Lcom/motorola/internal/security/MotoSecurityManager;->DEBUG:Z

    if-eqz v0, :cond_2b

    .line 342
    sget-object v0, Lcom/motorola/internal/security/MotoSecurityManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setSecureVaultAppNotificationState by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/security/MotoSecurityManager;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 345
    :cond_2b
    :try_start_2b
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getService()Lcom/motorola/internal/security/IMotoSecurityManagerService;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->setSecureVaultAppNotificationState(I)Z

    move-result p0
    :try_end_33
    .catch Landroid/os/RemoteException; {:try_start_2b .. :try_end_33} :catch_34

    return p0

    :catch_34
    move-exception p0

    .line 347
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist setSecureVaultLockOnScreenLock(Z)V
    .registers 5

    .line 451
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_2b

    sget-boolean v0, Lcom/motorola/internal/security/MotoSecurityManager;->DEBUG:Z

    if-eqz v0, :cond_2b

    .line 452
    sget-object v0, Lcom/motorola/internal/security/MotoSecurityManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setSecureVaultLockOnScreenLock by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/security/MotoSecurityManager;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 455
    :cond_2b
    :try_start_2b
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getService()Lcom/motorola/internal/security/IMotoSecurityManagerService;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->setSecureVaultLockOnScreenLock(Z)V
    :try_end_32
    .catch Landroid/os/RemoteException; {:try_start_2b .. :try_end_32} :catch_33

    return-void

    :catch_33
    move-exception p0

    .line 457
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist setSecureVaultLockTimeout(J)V
    .registers 6

    .line 462
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_2b

    sget-boolean v0, Lcom/motorola/internal/security/MotoSecurityManager;->DEBUG:Z

    if-eqz v0, :cond_2b

    .line 463
    sget-object v0, Lcom/motorola/internal/security/MotoSecurityManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setSecureVaultLockTimeout by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/security/MotoSecurityManager;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 466
    :cond_2b
    :try_start_2b
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getService()Lcom/motorola/internal/security/IMotoSecurityManagerService;

    move-result-object p0

    invoke-interface {p0, p1, p2}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->setSecureVaultLockTimeout(J)V
    :try_end_32
    .catch Landroid/os/RemoteException; {:try_start_2b .. :try_end_32} :catch_33

    return-void

    :catch_33
    move-exception p0

    .line 468
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist setSecureVaultUsbFileTransferEnabled(Z)V
    .registers 5

    .line 517
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_2b

    sget-boolean v0, Lcom/motorola/internal/security/MotoSecurityManager;->DEBUG:Z

    if-eqz v0, :cond_2b

    .line 518
    sget-object v0, Lcom/motorola/internal/security/MotoSecurityManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setSecureVaultUsbFileTransferEnabled by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/security/MotoSecurityManager;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 521
    :cond_2b
    :try_start_2b
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getService()Lcom/motorola/internal/security/IMotoSecurityManagerService;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->setSecureVaultUsbFileTransferEnabled(Z)V
    :try_end_32
    .catch Landroid/os/RemoteException; {:try_start_2b .. :try_end_32} :catch_33

    return-void

    :catch_33
    move-exception p0

    .line 523
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist setUidAllowedInSecureLock(IZ)V
    .registers 3

    .line 754
    :try_start_0
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getService()Lcom/motorola/internal/security/IMotoSecurityManagerService;

    move-result-object p0

    invoke-interface {p0, p1, p2}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->setUidAllowedInSecureLock(IZ)V
    :try_end_7
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_7} :catch_8

    return-void

    :catch_8
    move-exception p0

    .line 756
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist setUidBlockedOnUnsecureNetworks(IZ)V
    .registers 3

    .line 704
    :try_start_0
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getService()Lcom/motorola/internal/security/IMotoSecurityManagerService;

    move-result-object p0

    invoke-interface {p0, p1, p2}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->setUidBlockedOnUnsecureNetworks(IZ)V
    :try_end_7
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_7} :catch_8

    return-void

    :catch_8
    move-exception p0

    .line 706
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist setUsbFunctionsAuthenticated(JZ)V
    .registers 7

    .line 440
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_2b

    sget-boolean v0, Lcom/motorola/internal/security/MotoSecurityManager;->DEBUG:Z

    if-eqz v0, :cond_2b

    .line 441
    sget-object v0, Lcom/motorola/internal/security/MotoSecurityManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setUsbFunctionsAuthenticated by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/security/MotoSecurityManager;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 444
    :cond_2b
    :try_start_2b
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getService()Lcom/motorola/internal/security/IMotoSecurityManagerService;

    move-result-object p0

    invoke-interface {p0, p1, p2, p3}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->setUsbFunctionsAuthenticated(JZ)V
    :try_end_32
    .catch Landroid/os/RemoteException; {:try_start_2b .. :try_end_32} :catch_33

    return-void

    :catch_33
    move-exception p0

    .line 446
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist setupVaultProfileUser(Landroid/content/ComponentName;)V
    .registers 5

    .line 264
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_2b

    sget-boolean v0, Lcom/motorola/internal/security/MotoSecurityManager;->DEBUG:Z

    if-eqz v0, :cond_2b

    .line 265
    sget-object v0, Lcom/motorola/internal/security/MotoSecurityManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setupVaultProfileUser by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/security/MotoSecurityManager;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 268
    :cond_2b
    :try_start_2b
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getService()Lcom/motorola/internal/security/IMotoSecurityManagerService;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->setupVaultProfileUser(Landroid/content/ComponentName;)V
    :try_end_32
    .catch Landroid/os/RemoteException; {:try_start_2b .. :try_end_32} :catch_33

    return-void

    :catch_33
    move-exception p0

    .line 270
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist setupVaultProfileUserWithAccount(Landroid/content/ComponentName;Ljava/lang/String;)V
    .registers 6

    .line 643
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_2b

    sget-boolean v0, Lcom/motorola/internal/security/MotoSecurityManager;->DEBUG:Z

    if-eqz v0, :cond_2b

    .line 644
    sget-object v0, Lcom/motorola/internal/security/MotoSecurityManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setupVaultProfileUserWithAccount by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/security/MotoSecurityManager;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 647
    :cond_2b
    :try_start_2b
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getService()Lcom/motorola/internal/security/IMotoSecurityManagerService;

    move-result-object p0

    invoke-interface {p0, p1, p2}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->setupVaultProfileUserWithAccount(Landroid/content/ComponentName;Ljava/lang/String;)V
    :try_end_32
    .catch Landroid/os/RemoteException; {:try_start_2b .. :try_end_32} :catch_33

    return-void

    :catch_33
    move-exception p0

    .line 649
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist shouldExcludeVaultProfile(I)Z
    .registers 2

    .line 746
    :try_start_0
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getService()Lcom/motorola/internal/security/IMotoSecurityManagerService;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->shouldExcludeVaultProfile(I)Z

    move-result p0
    :try_end_8
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_8} :catch_9

    return p0

    :catch_9
    move-exception p0

    .line 748
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist startActivityAsVaultProfile(Ljava/lang/String;)V
    .registers 5

    .line 330
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_2b

    sget-boolean v0, Lcom/motorola/internal/security/MotoSecurityManager;->DEBUG:Z

    if-eqz v0, :cond_2b

    .line 331
    sget-object v0, Lcom/motorola/internal/security/MotoSecurityManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "startActivityAsVaultProfile by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/security/MotoSecurityManager;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 334
    :cond_2b
    :try_start_2b
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getService()Lcom/motorola/internal/security/IMotoSecurityManagerService;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->startActivityAsVaultProfile(Ljava/lang/String;)V
    :try_end_32
    .catch Landroid/os/RemoteException; {:try_start_2b .. :try_end_32} :catch_33

    return-void

    :catch_33
    move-exception p0

    .line 336
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist uninstallAppInVaultProfile(Ljava/lang/String;)V
    .registers 5

    .line 319
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_2b

    sget-boolean v0, Lcom/motorola/internal/security/MotoSecurityManager;->DEBUG:Z

    if-eqz v0, :cond_2b

    .line 320
    sget-object v0, Lcom/motorola/internal/security/MotoSecurityManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "uninstallAppInVaultProfile by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/security/MotoSecurityManager;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 323
    :cond_2b
    :try_start_2b
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getService()Lcom/motorola/internal/security/IMotoSecurityManagerService;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->uninstallAppInVaultProfile(Ljava/lang/String;)V
    :try_end_32
    .catch Landroid/os/RemoteException; {:try_start_2b .. :try_end_32} :catch_33

    return-void

    :catch_33
    move-exception p0

    .line 325
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist uninstallAppsFromPrimaryProfile(Ljava/util/List;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 738
    :try_start_0
    invoke-direct {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getService()Lcom/motorola/internal/security/IMotoSecurityManagerService;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->uninstallAppsFromPrimaryProfile(Ljava/util/List;)V
    :try_end_7
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_7} :catch_8

    return-void

    :catch_8
    move-exception p0

    .line 740
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method
