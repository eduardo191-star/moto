.class Lcom/motorola/server/security/securevault/FeatureAvailablePolicy;
.super Lcom/motorola/server/security/securevault/BasePolicy;
.source "FeatureAvailablePolicy.java"


# direct methods
.method public static synthetic $r8$lambda$94WPW4o2ZHf6PycYOYBcJjmaN2A(Lcom/motorola/server/security/securevault/FeatureAvailablePolicy;ILjava/lang/String;)Ljava/lang/Boolean;
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/motorola/server/security/securevault/FeatureAvailablePolicy;->lambda$isFeatureUnavailableForVaultApp$0(ILjava/lang/String;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method constructor <init>()V
    .registers 1

    .line 17
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/BasePolicy;-><init>()V

    return-void
.end method

.method private synthetic lambda$isFeatureUnavailableForVaultApp$0(ILjava/lang/String;)Ljava/lang/Boolean;
    .registers 5

    .line 21
    invoke-static {p1}, Landroid/os/UserHandle;->getUserId(I)I

    move-result p1

    .line 22
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getUserManager()Landroid/os/UserManager;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/motorola/server/security/securevault/utils/Utils;->getVaultProfileUserId(Landroid/os/UserManager;I)I

    move-result v0

    if-ltz v0, :cond_30

    if-eq p1, v0, :cond_16

    goto :goto_30

    .line 26
    :cond_16
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/Injector;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Lcom/motorola/server/security/securevault/utils/Utils;->getFeatureBlockList(Landroid/content/Context;)Ljava/util/List;

    move-result-object p0

    if-eqz p0, :cond_2b

    .line 27
    invoke-interface {p0, p2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2b

    const/4 v1, 0x1

    :cond_2b
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    .line 24
    :cond_30
    :goto_30
    sget-object p0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object p0
.end method


# virtual methods
.method public isFeatureUnavailableForVaultApp(Ljava/lang/String;I)Z
    .registers 4

    .line 20
    new-instance v0, Lcom/motorola/server/security/securevault/FeatureAvailablePolicy$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p2, p1}, Lcom/motorola/server/security/securevault/FeatureAvailablePolicy$$ExternalSyntheticLambda0;-><init>(Lcom/motorola/server/security/securevault/FeatureAvailablePolicy;ILjava/lang/String;)V

    invoke-static {v0}, Lcom/motorola/server/security/securevault/invoker/SafeInvoker;->invokeWithClearCallingWithBooleanReturn(Lcom/motorola/server/security/securevault/invoker/Callable;)Z

    move-result p0

    return p0
.end method
