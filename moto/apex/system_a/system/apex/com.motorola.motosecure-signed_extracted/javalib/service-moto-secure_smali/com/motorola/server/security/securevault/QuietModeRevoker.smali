.class Lcom/motorola/server/security/securevault/QuietModeRevoker;
.super Lcom/motorola/server/security/securevault/BasePolicy;
.source "QuietModeRevoker.java"


# direct methods
.method public static synthetic $r8$lambda$0MLBYD3eOog0RQ0LN2nAvSaKkbU(Lcom/motorola/server/security/securevault/QuietModeRevoker;)Ljava/lang/Boolean;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/QuietModeRevoker;->lambda$isQuietModeEnabled$1()Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$so7t02KicmW_yRhd8GAOpQ7ZV-M(Lcom/motorola/server/security/securevault/QuietModeRevoker;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/QuietModeRevoker;->lambda$revokeQuietModeIfNeeded$0()V

    return-void
.end method

.method constructor <init>()V
    .registers 1

    .line 15
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/BasePolicy;-><init>()V

    return-void
.end method

.method private getVaultProfileUserId()I
    .registers 2

    .line 34
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/Injector;->getUserManager()Landroid/os/UserManager;

    move-result-object p0

    invoke-static {}, Lcom/motorola/server/security/securevault/utils/Utils;->getCurrentUserId()I

    move-result v0

    invoke-static {p0, v0}, Lcom/motorola/server/security/securevault/utils/Utils;->getVaultProfileUserId(Landroid/os/UserManager;I)I

    move-result p0

    return p0
.end method

.method private isQuietModeEnabled()Z
    .registers 2

    .line 28
    new-instance v0, Lcom/motorola/server/security/securevault/QuietModeRevoker$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/motorola/server/security/securevault/QuietModeRevoker$$ExternalSyntheticLambda1;-><init>(Lcom/motorola/server/security/securevault/QuietModeRevoker;)V

    invoke-static {v0}, Lcom/motorola/server/security/securevault/invoker/SafeInvoker;->invokeWithClearCallingWithBooleanReturn(Lcom/motorola/server/security/securevault/invoker/Callable;)Z

    move-result p0

    return p0
.end method

.method private synthetic lambda$isQuietModeEnabled$1()Ljava/lang/Boolean;
    .registers 2

    .line 29
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getUserManager()Landroid/os/UserManager;

    move-result-object v0

    invoke-direct {p0}, Lcom/motorola/server/security/securevault/QuietModeRevoker;->getVaultProfileUserId()I

    move-result p0

    invoke-static {p0}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/os/UserManager;->isQuietModeEnabled(Landroid/os/UserHandle;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$revokeQuietModeIfNeeded$0()V
    .registers 4

    .line 19
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/QuietModeRevoker;->isQuietModeEnabled()Z

    move-result v0

    if-eqz v0, :cond_1b

    .line 20
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getUserManager()Landroid/os/UserManager;

    move-result-object v0

    .line 21
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/QuietModeRevoker;->getVaultProfileUserId()I

    move-result p0

    invoke-static {p0}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object p0

    const/4 v1, 0x2

    const/4 v2, 0x0

    .line 20
    invoke-virtual {v0, v2, p0, v1}, Landroid/os/UserManager;->requestQuietModeEnabled(ZLandroid/os/UserHandle;I)Z

    :cond_1b
    return-void
.end method


# virtual methods
.method public revokeQuietModeIfNeeded()V
    .registers 2

    .line 18
    new-instance v0, Lcom/motorola/server/security/securevault/QuietModeRevoker$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/motorola/server/security/securevault/QuietModeRevoker$$ExternalSyntheticLambda0;-><init>(Lcom/motorola/server/security/securevault/QuietModeRevoker;)V

    invoke-static {v0}, Lcom/motorola/server/security/securevault/invoker/SafeInvoker;->invokeWithClearCalling(Lcom/motorola/server/security/securevault/invoker/CallableWithVoidReturn;)V

    return-void
.end method
