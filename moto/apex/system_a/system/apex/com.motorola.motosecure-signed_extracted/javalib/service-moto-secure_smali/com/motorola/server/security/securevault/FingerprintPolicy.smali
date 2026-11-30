.class Lcom/motorola/server/security/securevault/FingerprintPolicy;
.super Lcom/motorola/server/security/securevault/BasePolicy;
.source "FingerprintPolicy.java"


# direct methods
.method public static synthetic $r8$lambda$a7GpeOUhqCQFiCF1RD3vQW2FF4E(Lcom/motorola/server/security/securevault/FingerprintPolicy;)Ljava/lang/Boolean;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/FingerprintPolicy;->lambda$isFingerprintEnabled$0()Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method constructor <init>()V
    .registers 1

    .line 20
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/BasePolicy;-><init>()V

    return-void
.end method

.method private synthetic lambda$isFingerprintEnabled$0()Ljava/lang/Boolean;
    .registers 5

    .line 24
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getUserManager()Landroid/os/UserManager;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/motorola/server/security/securevault/utils/Utils;->getVaultProfileUserId(Landroid/os/UserManager;I)I

    move-result v0

    if-ltz v0, :cond_3a

    .line 25
    invoke-static {v0}, Lcom/motorola/server/security/securevault/utils/Utils;->isUserUnlockedInternal(I)Z

    move-result v2

    if-nez v2, :cond_25

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v2

    invoke-virtual {v2}, Lcom/motorola/server/security/securevault/Injector;->getPersistenceController()Lcom/motorola/server/security/securevault/PersistenceController;

    move-result-object v2

    const/16 v3, 0x9

    invoke-virtual {v2, v3}, Lcom/motorola/server/security/securevault/PersistenceController;->getInt(I)I

    move-result v2

    if-lez v2, :cond_3a

    .line 26
    :cond_25
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/Injector;->getLockPatternUtils()Lcom/android/internal/widget/LockPatternUtils;

    move-result-object p0

    invoke-virtual {p0, v0}, Lcom/android/internal/widget/LockPatternUtils;->isBiometricAllowedForUser(I)Z

    move-result p0

    if-eqz p0, :cond_3a

    invoke-static {v0}, Landroid/os/storage/StorageManager;->isCeStorageUnlocked(I)Z

    move-result p0

    if-eqz p0, :cond_3a

    const/4 v1, 0x1

    .line 25
    :cond_3a
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public isFingerprintEnabled()Z
    .registers 2

    .line 23
    new-instance v0, Lcom/motorola/server/security/securevault/FingerprintPolicy$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/motorola/server/security/securevault/FingerprintPolicy$$ExternalSyntheticLambda0;-><init>(Lcom/motorola/server/security/securevault/FingerprintPolicy;)V

    invoke-static {v0}, Lcom/motorola/server/security/securevault/invoker/SafeInvoker;->invokeWithClearCallingWithBooleanReturn(Lcom/motorola/server/security/securevault/invoker/Callable;)Z

    move-result p0

    return p0
.end method
