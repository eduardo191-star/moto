.class Lcom/motorola/server/security/securevault/InvalidateBiometricPolicy;
.super Lcom/motorola/server/security/securevault/BasePolicy;
.source "InvalidateBiometricPolicy.java"


# direct methods
.method public static synthetic $r8$lambda$t4xSlm0fhDO4F7g-9aFNjWCi3P0(Lcom/motorola/server/security/securevault/InvalidateBiometricPolicy;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/InvalidateBiometricPolicy;->lambda$invalidateSecureVaultBiometricAuthentication$0()V

    return-void
.end method

.method constructor <init>()V
    .registers 1

    .line 17
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/BasePolicy;-><init>()V

    return-void
.end method

.method private synthetic lambda$invalidateSecureVaultBiometricAuthentication$0()V
    .registers 3

    .line 22
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getUserManager()Landroid/os/UserManager;

    move-result-object v0

    const/4 v1, 0x0

    .line 21
    invoke-static {v0, v1}, Lcom/motorola/server/security/securevault/utils/Utils;->getVaultProfileUserId(Landroid/os/UserManager;I)I

    move-result v0

    if-ltz v0, :cond_1b

    .line 24
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/Injector;->getLockPatternUtils()Lcom/android/internal/widget/LockPatternUtils;

    move-result-object p0

    const/4 v1, 0x2

    invoke-virtual {p0, v1, v0}, Lcom/android/internal/widget/LockPatternUtils;->requireStrongAuth(II)V

    :cond_1b
    return-void
.end method


# virtual methods
.method public invalidateSecureVaultBiometricAuthentication()V
    .registers 2

    .line 20
    new-instance v0, Lcom/motorola/server/security/securevault/InvalidateBiometricPolicy$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/motorola/server/security/securevault/InvalidateBiometricPolicy$$ExternalSyntheticLambda0;-><init>(Lcom/motorola/server/security/securevault/InvalidateBiometricPolicy;)V

    invoke-static {v0}, Lcom/motorola/server/security/securevault/invoker/SafeInvoker;->invokeWithClearCalling(Lcom/motorola/server/security/securevault/invoker/CallableWithVoidReturn;)V

    return-void
.end method
