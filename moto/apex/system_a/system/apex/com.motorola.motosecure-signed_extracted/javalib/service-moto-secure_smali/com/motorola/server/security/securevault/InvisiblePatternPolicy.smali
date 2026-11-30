.class Lcom/motorola/server/security/securevault/InvisiblePatternPolicy;
.super Lcom/motorola/server/security/securevault/BasePolicy;
.source "InvisiblePatternPolicy.java"


# direct methods
.method public static synthetic $r8$lambda$GhoENhk7kY6VCZWzfMQg9MDmzcI(Lcom/motorola/server/security/securevault/InvisiblePatternPolicy;)Ljava/lang/Boolean;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/InvisiblePatternPolicy;->lambda$isLockPatternEnabled$2()Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$HHqPK_Gq1LiiGdnrev5i1RnGhtU(Lcom/motorola/server/security/securevault/InvisiblePatternPolicy;Z)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/server/security/securevault/InvisiblePatternPolicy;->lambda$setPatternInvisible$0(Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$_g-6WIZwGbKf_IGdFWUiE5Jl5l8(Lcom/motorola/server/security/securevault/InvisiblePatternPolicy;)Ljava/lang/Boolean;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/InvisiblePatternPolicy;->lambda$isPatternInvisible$1()Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method constructor <init>()V
    .registers 1

    .line 15
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/BasePolicy;-><init>()V

    return-void
.end method

.method private synthetic lambda$isLockPatternEnabled$2()Ljava/lang/Boolean;
    .registers 3

    .line 35
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getUserManager()Landroid/os/UserManager;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/motorola/server/security/securevault/utils/Utils;->getVaultProfileUserId(Landroid/os/UserManager;I)I

    move-result v0

    if-ltz v0, :cond_1e

    .line 36
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/Injector;->getLockPatternUtils()Lcom/android/internal/widget/LockPatternUtils;

    move-result-object p0

    invoke-virtual {p0, v0}, Lcom/android/internal/widget/LockPatternUtils;->isLockPatternEnabled(I)Z

    move-result p0

    if-eqz p0, :cond_1e

    const/4 v1, 0x1

    :cond_1e
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$isPatternInvisible$1()Ljava/lang/Boolean;
    .registers 3

    .line 28
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getUserManager()Landroid/os/UserManager;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/motorola/server/security/securevault/utils/Utils;->getVaultProfileUserId(Landroid/os/UserManager;I)I

    move-result v0

    if-ltz v0, :cond_1e

    .line 29
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/Injector;->getLockPatternUtils()Lcom/android/internal/widget/LockPatternUtils;

    move-result-object p0

    invoke-virtual {p0, v0}, Lcom/android/internal/widget/LockPatternUtils;->isVisiblePatternEnabled(I)Z

    move-result p0

    if-nez p0, :cond_1e

    const/4 v1, 0x1

    :cond_1e
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$setPatternInvisible$0(Z)V
    .registers 4

    .line 19
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getUserManager()Landroid/os/UserManager;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/motorola/server/security/securevault/utils/Utils;->getVaultProfileUserId(Landroid/os/UserManager;I)I

    move-result v0

    if-ltz v0, :cond_1c

    .line 21
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/Injector;->getLockPatternUtils()Lcom/android/internal/widget/LockPatternUtils;

    move-result-object p0

    xor-int/lit8 p1, p1, 0x1

    invoke-virtual {p0, p1, v0}, Lcom/android/internal/widget/LockPatternUtils;->setVisiblePatternEnabled(ZI)V

    :cond_1c
    return-void
.end method


# virtual methods
.method public isLockPatternEnabled()Z
    .registers 2

    .line 34
    new-instance v0, Lcom/motorola/server/security/securevault/InvisiblePatternPolicy$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lcom/motorola/server/security/securevault/InvisiblePatternPolicy$$ExternalSyntheticLambda2;-><init>(Lcom/motorola/server/security/securevault/InvisiblePatternPolicy;)V

    invoke-static {v0}, Lcom/motorola/server/security/securevault/invoker/SafeInvoker;->invokeWithClearCallingWithBooleanReturn(Lcom/motorola/server/security/securevault/invoker/Callable;)Z

    move-result p0

    return p0
.end method

.method public isPatternInvisible()Z
    .registers 2

    .line 27
    new-instance v0, Lcom/motorola/server/security/securevault/InvisiblePatternPolicy$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/motorola/server/security/securevault/InvisiblePatternPolicy$$ExternalSyntheticLambda1;-><init>(Lcom/motorola/server/security/securevault/InvisiblePatternPolicy;)V

    invoke-static {v0}, Lcom/motorola/server/security/securevault/invoker/SafeInvoker;->invokeWithClearCallingWithBooleanReturn(Lcom/motorola/server/security/securevault/invoker/Callable;)Z

    move-result p0

    return p0
.end method

.method public setPatternInvisible(Z)V
    .registers 3

    .line 18
    new-instance v0, Lcom/motorola/server/security/securevault/InvisiblePatternPolicy$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1}, Lcom/motorola/server/security/securevault/InvisiblePatternPolicy$$ExternalSyntheticLambda0;-><init>(Lcom/motorola/server/security/securevault/InvisiblePatternPolicy;Z)V

    invoke-static {v0}, Lcom/motorola/server/security/securevault/invoker/SafeInvoker;->invokeWithClearCalling(Lcom/motorola/server/security/securevault/invoker/CallableWithVoidReturn;)V

    return-void
.end method
