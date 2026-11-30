.class public Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;
.super Ljava/lang/Object;
.source "MotoEnterpriseLicenseManager.java"


# static fields
.field private static final blacklist DEBUG:Z

.field private static final blacklist TAG:Ljava/lang/String;


# instance fields
.field private final blacklist mContext:Landroid/content/Context;

.field private final blacklist mService:Lcom/motorola/internal/enterprise/license/IMotoEnterpriseLicenseService;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 19
    invoke-static {}, Lcom/motorola/internal/enterprise/utils/DeviceAndBuildInformation;->isDebuggable()Z

    move-result v0

    sput-boolean v0, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->DEBUG:Z

    .line 20
    const-class v0, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor whitelist <init>(Landroid/content/Context;Lcom/motorola/internal/enterprise/license/IMotoEnterpriseLicenseService;)V
    .registers 3

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    iput-object p1, p0, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->mContext:Landroid/content/Context;

    .line 28
    iput-object p2, p0, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->mService:Lcom/motorola/internal/enterprise/license/IMotoEnterpriseLicenseService;

    if-nez p2, :cond_10

    .line 30
    sget-object p0, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->TAG:Ljava/lang/String;

    const-string p1, "MotoEnterpriseLicenseManager is null"

    invoke-static {p0, p1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_10
    return-void
.end method


# virtual methods
.method public whitelist checkLicense(Ljava/lang/String;)V
    .registers 5

    .line 69
    iget-object v0, p0, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_29

    sget-boolean v0, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->DEBUG:Z

    if-eqz v0, :cond_29

    .line 70
    sget-object v0, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "checkLicense by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->mContext:Landroid/content/Context;

    .line 71
    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 70
    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 75
    :cond_29
    :try_start_29
    iget-object p0, p0, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->mService:Lcom/motorola/internal/enterprise/license/IMotoEnterpriseLicenseService;

    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/license/IMotoEnterpriseLicenseService;->checkLicense(Ljava/lang/String;)V
    :try_end_2e
    .catch Landroid/os/RemoteException; {:try_start_29 .. :try_end_2e} :catch_2f

    return-void

    :catch_2f
    move-exception p0

    .line 77
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist enroll(Ljava/lang/String;)V
    .registers 5

    .line 52
    iget-object v0, p0, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_29

    sget-boolean v0, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->DEBUG:Z

    if-eqz v0, :cond_29

    .line 53
    sget-object v0, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "enroll by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->mContext:Landroid/content/Context;

    .line 54
    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 53
    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 58
    :cond_29
    :try_start_29
    iget-object p0, p0, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->mService:Lcom/motorola/internal/enterprise/license/IMotoEnterpriseLicenseService;

    invoke-interface {p0, p1}, Lcom/motorola/internal/enterprise/license/IMotoEnterpriseLicenseService;->enroll(Ljava/lang/String;)V
    :try_end_2e
    .catch Landroid/os/RemoteException; {:try_start_29 .. :try_end_2e} :catch_2f

    return-void

    :catch_2f
    move-exception p0

    .line 60
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method

.method public whitelist isCallerLicensed(ILjava/lang/String;)Z
    .registers 6

    .line 88
    iget-object v0, p0, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_29

    sget-boolean v0, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->DEBUG:Z

    if-eqz v0, :cond_29

    .line 89
    sget-object v0, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isCallerLicensed by ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->mContext:Landroid/content/Context;

    .line 90
    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 89
    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 95
    :cond_29
    :try_start_29
    iget-object p0, p0, Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;->mService:Lcom/motorola/internal/enterprise/license/IMotoEnterpriseLicenseService;

    invoke-interface {p0, p1, p2}, Lcom/motorola/internal/enterprise/license/IMotoEnterpriseLicenseService;->isCallerLicensed(ILjava/lang/String;)Z

    move-result p0
    :try_end_2f
    .catch Landroid/os/RemoteException; {:try_start_29 .. :try_end_2f} :catch_30

    return p0

    :catch_30
    move-exception p0

    .line 97
    invoke-virtual {p0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object p0

    throw p0
.end method
