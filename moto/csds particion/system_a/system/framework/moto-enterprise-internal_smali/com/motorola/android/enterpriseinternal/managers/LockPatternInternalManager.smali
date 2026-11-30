.class public Lcom/motorola/android/enterpriseinternal/managers/LockPatternInternalManager;
.super Lcom/motorola/android/enterpriseinternal/managers/BaseInternalManager;
.source "LockPatternInternalManager.java"


# direct methods
.method public static synthetic $r8$lambda$4DEFCTbXWyAfYE74cGACQkEzLoo(Lcom/motorola/android/enterpriseinternal/managers/LockPatternInternalManager;I)Ljava/lang/Boolean;
    .registers 2

    invoke-direct {p0, p1}, Lcom/motorola/android/enterpriseinternal/managers/LockPatternInternalManager;->lambda$isDeviceSecure$2(I)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$AGjcAc1U6f_7Rp06ONeH9UL0Z5c(Lcom/motorola/android/enterpriseinternal/managers/LockPatternInternalManager;)Ljava/lang/Boolean;
    .registers 1

    invoke-direct {p0}, Lcom/motorola/android/enterpriseinternal/managers/LockPatternInternalManager;->lambda$isDeviceEncryptionEnabled$1()Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$di1NWRnTxHIVW0uLuOaJ4Re6cvA(Lcom/motorola/android/enterpriseinternal/managers/LockPatternInternalManager;)Ljava/lang/Boolean;
    .registers 1

    invoke-direct {p0}, Lcom/motorola/android/enterpriseinternal/managers/LockPatternInternalManager;->lambda$isLockScreenSecuredByPin$0()Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public constructor <init>()V
    .registers 1

    .line 14
    invoke-direct {p0}, Lcom/motorola/android/enterpriseinternal/managers/BaseInternalManager;-><init>()V

    return-void
.end method

.method private synthetic lambda$isDeviceEncryptionEnabled$1()Ljava/lang/Boolean;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 34
    invoke-virtual {p0}, Lcom/motorola/android/enterpriseinternal/managers/LockPatternInternalManager;->getMotoSecurityManagerService()Lcom/motorola/internal/security/IMotoSecurityManagerService;

    move-result-object v0

    invoke-interface {v0}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->isDeviceEncryptionEnabled()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

.method private synthetic lambda$isDeviceSecure$2(I)Ljava/lang/Boolean;
    .registers 3
    .param p1, "userId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 48
    invoke-virtual {p0}, Lcom/motorola/android/enterpriseinternal/managers/LockPatternInternalManager;->getMotoSecurityManagerService()Lcom/motorola/internal/security/IMotoSecurityManagerService;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->isDeviceSecure(I)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

.method private synthetic lambda$isLockScreenSecuredByPin$0()Ljava/lang/Boolean;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 23
    invoke-virtual {p0}, Lcom/motorola/android/enterpriseinternal/managers/LockPatternInternalManager;->getMotoSecurityManagerService()Lcom/motorola/internal/security/IMotoSecurityManagerService;

    move-result-object v0

    invoke-interface {v0}, Lcom/motorola/internal/security/IMotoSecurityManagerService;->isLockScreenSecuredByPin()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public isDeviceEncryptionEnabled()Z
    .registers 3

    .line 33
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    new-instance v1, Lcom/motorola/android/enterpriseinternal/managers/LockPatternInternalManager$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/motorola/android/enterpriseinternal/managers/LockPatternInternalManager$$ExternalSyntheticLambda0;-><init>(Lcom/motorola/android/enterpriseinternal/managers/LockPatternInternalManager;)V

    invoke-static {v1}, Lcom/motorola/android/enterpriseinternal/managers/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/android/enterpriseinternal/managers/invoker/Callable;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public isDeviceSecure()Z
    .registers 4

    .line 46
    invoke-static {}, Landroid/os/UserHandle;->myUserId()I

    move-result v0

    .line 47
    .local v0, "userId":I
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    new-instance v2, Lcom/motorola/android/enterpriseinternal/managers/LockPatternInternalManager$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0, v0}, Lcom/motorola/android/enterpriseinternal/managers/LockPatternInternalManager$$ExternalSyntheticLambda1;-><init>(Lcom/motorola/android/enterpriseinternal/managers/LockPatternInternalManager;I)V

    invoke-static {v2}, Lcom/motorola/android/enterpriseinternal/managers/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/android/enterpriseinternal/managers/invoker/Callable;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    return v1
.end method

.method public isLockScreenSecuredByPin()Z
    .registers 3

    .line 22
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    new-instance v1, Lcom/motorola/android/enterpriseinternal/managers/LockPatternInternalManager$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lcom/motorola/android/enterpriseinternal/managers/LockPatternInternalManager$$ExternalSyntheticLambda2;-><init>(Lcom/motorola/android/enterpriseinternal/managers/LockPatternInternalManager;)V

    invoke-static {v1}, Lcom/motorola/android/enterpriseinternal/managers/invoker/SafeServiceInvoker;->invoke(Lcom/motorola/android/enterpriseinternal/managers/invoker/Callable;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method
