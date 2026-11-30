.class Lcom/motorola/server/security/securevault/IntentPolicy;
.super Lcom/motorola/server/security/securevault/BasePolicy;
.source "IntentPolicy.java"


# direct methods
.method public static synthetic $r8$lambda$4LF6eu0OatqzoOWqP9hwDIeTKRU(Lcom/motorola/server/security/securevault/IntentPolicy;Ljava/lang/String;Landroid/content/Context;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/motorola/server/security/securevault/IntentPolicy;->lambda$startActivityAsVaultProfile$2(Ljava/lang/String;Landroid/content/Context;)V

    return-void
.end method

.method public static synthetic $r8$lambda$UvvV60MQWA4spjv0pw25-mKISDo(Lcom/motorola/server/security/securevault/IntentPolicy;Landroid/content/Intent;Landroid/content/Context;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/motorola/server/security/securevault/IntentPolicy;->lambda$sendIntentAsVaultProfile$1(Landroid/content/Intent;Landroid/content/Context;)V

    return-void
.end method

.method public static synthetic $r8$lambda$ZhIwBXOYmceoUoMrxQBsvW43_Z8(Lcom/motorola/server/security/securevault/IntentPolicy;ILandroid/content/Intent;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/motorola/server/security/securevault/IntentPolicy;->lambda$sendIntentAsParentUser$0(ILandroid/content/Intent;)V

    return-void
.end method

.method constructor <init>()V
    .registers 1

    .line 19
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/BasePolicy;-><init>()V

    return-void
.end method

.method private synthetic lambda$sendIntentAsParentUser$0(ILandroid/content/Intent;)V
    .registers 4

    .line 27
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getUserManager()Landroid/os/UserManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/os/UserManager;->getProfileParent(I)Landroid/content/pm/UserInfo;

    move-result-object p1

    if-eqz p1, :cond_1f

    .line 29
    iget p1, p1, Landroid/content/pm/UserInfo;->id:I

    invoke-static {p1}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object p1

    .line 30
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/Injector;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0, p2, p1}, Landroid/content/Context;->startActivityAsUser(Landroid/content/Intent;Landroid/os/UserHandle;)V

    :cond_1f
    return-void
.end method

.method private synthetic lambda$sendIntentAsVaultProfile$1(Landroid/content/Intent;Landroid/content/Context;)V
    .registers 3

    .line 41
    invoke-virtual {p2}, Landroid/content/Context;->getUserId()I

    move-result p2

    invoke-static {p2}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object p2

    .line 42
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/Injector;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Landroid/content/Context;->startActivityAsUser(Landroid/content/Intent;Landroid/os/UserHandle;)V

    return-void
.end method

.method private synthetic lambda$startActivityAsVaultProfile$2(Ljava/lang/String;Landroid/content/Context;)V
    .registers 5

    .line 53
    invoke-virtual {p2}, Landroid/content/Context;->getUserId()I

    move-result v0

    invoke-static {v0}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object v0

    .line 54
    invoke-virtual {p2}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p2

    .line 55
    invoke-virtual {p2, p1}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p2

    if-eqz p2, :cond_3f

    const/high16 v1, 0x10000000

    .line 57
    invoke-virtual {p2, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 58
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v1

    invoke-virtual {v1}, Lcom/motorola/server/security/securevault/Injector;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1, p2, v0}, Landroid/content/Context;->startActivityAsUser(Landroid/content/Intent;Landroid/os/UserHandle;)V

    .line 59
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "launching "

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " under user "

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/motorola/server/security/securevault/BasePolicy;->slogd(Ljava/lang/String;)V

    goto :goto_5d

    .line 61
    :cond_3f
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "Couldn\'t find  pkg: "

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " under user: "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "SecureVault"

    invoke-static {p1, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_5d
    return-void
.end method


# virtual methods
.method public sendIntentAsParentUser(Landroid/content/Intent;)V
    .registers 4

    .line 22
    const-string v0, "sendIntentAsParentUser"

    invoke-virtual {p0, v0}, Lcom/motorola/server/security/securevault/BasePolicy;->slogd(Ljava/lang/String;)V

    .line 23
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getAuthorizer()Lcom/motorola/server/security/securevault/Authorizer;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/motorola/server/security/securevault/Authorizer;->checkCallerApp(I)V

    .line 25
    invoke-static {}, Lcom/motorola/server/security/securevault/utils/Utils;->getCurrentUserId()I

    move-result v0

    .line 26
    new-instance v1, Lcom/motorola/server/security/securevault/IntentPolicy$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, v0, p1}, Lcom/motorola/server/security/securevault/IntentPolicy$$ExternalSyntheticLambda1;-><init>(Lcom/motorola/server/security/securevault/IntentPolicy;ILandroid/content/Intent;)V

    invoke-static {v1}, Lcom/motorola/server/security/securevault/invoker/SafeInvoker;->invokeWithClearCalling(Lcom/motorola/server/security/securevault/invoker/CallableWithVoidReturn;)V

    return-void
.end method

.method public sendIntentAsVaultProfile(Landroid/content/Intent;)V
    .registers 5

    .line 36
    const-string v0, "sendIntentAsVaultProfile"

    invoke-virtual {p0, v0}, Lcom/motorola/server/security/securevault/BasePolicy;->slogd(Ljava/lang/String;)V

    .line 37
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getAuthorizer()Lcom/motorola/server/security/securevault/Authorizer;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/motorola/server/security/securevault/Authorizer;->checkCallerApp(I)V

    .line 39
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v1

    invoke-virtual {v1}, Lcom/motorola/server/security/securevault/Injector;->getUserManager()Landroid/os/UserManager;

    move-result-object v1

    new-instance v2, Lcom/motorola/server/security/securevault/IntentPolicy$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, p1}, Lcom/motorola/server/security/securevault/IntentPolicy$$ExternalSyntheticLambda0;-><init>(Lcom/motorola/server/security/securevault/IntentPolicy;Landroid/content/Intent;)V

    invoke-static {v0, v1, v2}, Lcom/motorola/server/security/securevault/invoker/SafeInvoker;->invokeInVaultProfileContext(Landroid/content/Context;Landroid/os/UserManager;Lcom/motorola/server/security/securevault/invoker/CallableContextWithVoidReturn;)V

    return-void
.end method

.method public startActivityAsVaultProfile(Ljava/lang/String;)V
    .registers 5

    .line 48
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "startActivityAsVaultProfile: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/motorola/server/security/securevault/BasePolicy;->slogd(Ljava/lang/String;)V

    .line 49
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getAuthorizer()Lcom/motorola/server/security/securevault/Authorizer;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/motorola/server/security/securevault/Authorizer;->checkCallerApp(I)V

    .line 51
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v1

    invoke-virtual {v1}, Lcom/motorola/server/security/securevault/Injector;->getUserManager()Landroid/os/UserManager;

    move-result-object v1

    new-instance v2, Lcom/motorola/server/security/securevault/IntentPolicy$$ExternalSyntheticLambda2;

    invoke-direct {v2, p0, p1}, Lcom/motorola/server/security/securevault/IntentPolicy$$ExternalSyntheticLambda2;-><init>(Lcom/motorola/server/security/securevault/IntentPolicy;Ljava/lang/String;)V

    invoke-static {v0, v1, v2}, Lcom/motorola/server/security/securevault/invoker/SafeInvoker;->invokeInVaultProfileContext(Landroid/content/Context;Landroid/os/UserManager;Lcom/motorola/server/security/securevault/invoker/CallableContextWithVoidReturn;)V

    return-void
.end method
