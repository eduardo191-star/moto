.class Lcom/motorola/server/security/securevault/ContextPolicy;
.super Lcom/motorola/server/security/securevault/BasePolicy;
.source "ContextPolicy.java"


# direct methods
.method public static synthetic $r8$lambda$Q6FnQpeIjvxIv1pUKEO44uYl3ak(Lcom/motorola/server/security/securevault/ContextPolicy;I)Ljava/lang/Boolean;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/server/security/securevault/ContextPolicy;->lambda$isFullUserContext$0(I)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$UKnIYD7M0xruK8m3k0wKcnfj-C4(Lcom/motorola/server/security/securevault/ContextPolicy;I)Ljava/lang/Boolean;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/server/security/securevault/ContextPolicy;->lambda$isVaultProfileContext$1(I)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method constructor <init>()V
    .registers 1

    .line 13
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/BasePolicy;-><init>()V

    return-void
.end method

.method private synthetic lambda$isFullUserContext$0(I)Ljava/lang/Boolean;
    .registers 2

    .line 21
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/Injector;->getUserManager()Landroid/os/UserManager;

    move-result-object p0

    invoke-static {p0, p1}, Lcom/motorola/server/security/securevault/utils/Utils;->isFullUser(Landroid/os/UserManager;I)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$isVaultProfileContext$1(I)Ljava/lang/Boolean;
    .registers 2

    .line 31
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/Injector;->getUserManager()Landroid/os/UserManager;

    move-result-object p0

    invoke-static {p0, p1}, Lcom/motorola/server/security/securevault/utils/Utils;->isVaultProfileUser(Landroid/os/UserManager;I)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public isFullUserContext()Z
    .registers 3

    .line 16
    const-string v0, "isFullUserContext"

    invoke-virtual {p0, v0}, Lcom/motorola/server/security/securevault/BasePolicy;->slogd(Ljava/lang/String;)V

    .line 17
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getAuthorizer()Lcom/motorola/server/security/securevault/Authorizer;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/motorola/server/security/securevault/Authorizer;->checkCallerApp(I)V

    .line 19
    invoke-static {}, Lcom/motorola/server/security/securevault/utils/Utils;->getCurrentUserId()I

    move-result v0

    .line 20
    new-instance v1, Lcom/motorola/server/security/securevault/ContextPolicy$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, v0}, Lcom/motorola/server/security/securevault/ContextPolicy$$ExternalSyntheticLambda0;-><init>(Lcom/motorola/server/security/securevault/ContextPolicy;I)V

    invoke-static {v1}, Lcom/motorola/server/security/securevault/invoker/SafeInvoker;->invokeWithClearCallingWithBooleanReturn(Lcom/motorola/server/security/securevault/invoker/Callable;)Z

    move-result p0

    return p0
.end method

.method public isVaultProfileContext()Z
    .registers 3

    .line 26
    const-string v0, "isVaultProfileContext"

    invoke-virtual {p0, v0}, Lcom/motorola/server/security/securevault/BasePolicy;->slogd(Ljava/lang/String;)V

    .line 27
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getAuthorizer()Lcom/motorola/server/security/securevault/Authorizer;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/motorola/server/security/securevault/Authorizer;->checkCallerApp(I)V

    .line 29
    invoke-static {}, Lcom/motorola/server/security/securevault/utils/Utils;->getCurrentUserId()I

    move-result v0

    .line 30
    new-instance v1, Lcom/motorola/server/security/securevault/ContextPolicy$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, v0}, Lcom/motorola/server/security/securevault/ContextPolicy$$ExternalSyntheticLambda1;-><init>(Lcom/motorola/server/security/securevault/ContextPolicy;I)V

    invoke-static {v1}, Lcom/motorola/server/security/securevault/invoker/SafeInvoker;->invokeWithClearCallingWithBooleanReturn(Lcom/motorola/server/security/securevault/invoker/Callable;)Z

    move-result p0

    return p0
.end method
