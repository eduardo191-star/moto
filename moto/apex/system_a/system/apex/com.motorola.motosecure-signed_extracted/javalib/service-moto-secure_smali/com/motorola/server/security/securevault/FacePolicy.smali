.class Lcom/motorola/server/security/securevault/FacePolicy;
.super Lcom/motorola/server/security/securevault/BasePolicy;
.source "FacePolicy.java"


# direct methods
.method public static synthetic $r8$lambda$-9aDpOauM4riiyHrMz4wC7JjvJE(Landroid/hardware/face/FaceSensorProperties;)Z
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/motorola/server/security/securevault/FacePolicy;->lambda$hasFaceId$2(Landroid/hardware/face/FaceSensorProperties;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$TJgJB9o4--raB23UJQzFxwJdUCQ(Lcom/motorola/server/security/securevault/FacePolicy;)Ljava/lang/Boolean;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/FacePolicy;->lambda$hasEnrolledFace$1()Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$YH_l8BrYfgjoUv7SVIY0197xUyE(Lcom/motorola/server/security/securevault/FacePolicy;)Ljava/lang/Boolean;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/FacePolicy;->lambda$isFaceEnabled$0()Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$tVMhdF2evcqIq3xcCKqpuxL51l4(Lcom/motorola/server/security/securevault/FacePolicy;)Ljava/lang/Boolean;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/FacePolicy;->lambda$hasFaceId$3()Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method constructor <init>()V
    .registers 1

    .line 17
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/BasePolicy;-><init>()V

    return-void
.end method

.method private synthetic lambda$hasEnrolledFace$1()Ljava/lang/Boolean;
    .registers 3

    .line 30
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getUserManager()Landroid/os/UserManager;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/motorola/server/security/securevault/utils/Utils;->getVaultProfileUserId(Landroid/os/UserManager;I)I

    move-result v0

    if-ltz v0, :cond_1e

    .line 31
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/Injector;->getFaceManager()Landroid/hardware/face/FaceManager;

    move-result-object p0

    invoke-virtual {p0, v1}, Landroid/hardware/face/FaceManager;->hasEnrolledTemplates(I)Z

    move-result p0

    if-eqz p0, :cond_1e

    const/4 v1, 0x1

    :cond_1e
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private static synthetic lambda$hasFaceId$2(Landroid/hardware/face/FaceSensorProperties;)Z
    .registers 2

    if-eqz p0, :cond_b

    .line 40
    invoke-virtual {p0}, Landroid/hardware/face/FaceSensorProperties;->getSensorStrength()I

    move-result p0

    const/4 v0, 0x2

    if-ne p0, v0, :cond_b

    const/4 p0, 0x1

    goto :goto_c

    :cond_b
    const/4 p0, 0x0

    :goto_c
    return p0
.end method

.method private synthetic lambda$hasFaceId$3()Ljava/lang/Boolean;
    .registers 3

    .line 37
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getUserManager()Landroid/os/UserManager;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/motorola/server/security/securevault/utils/Utils;->getVaultProfileUserId(Landroid/os/UserManager;I)I

    move-result v0

    if-ltz v0, :cond_39

    .line 38
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getFaceManager()Landroid/hardware/face/FaceManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/hardware/face/FaceManager;->isHardwareDetected()Z

    move-result v0

    if-eqz v0, :cond_39

    .line 39
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/Injector;->getFaceManager()Landroid/hardware/face/FaceManager;

    move-result-object p0

    invoke-virtual {p0}, Landroid/hardware/face/FaceManager;->getSensorProperties()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Lcom/motorola/server/security/securevault/FacePolicy$$ExternalSyntheticLambda3;

    invoke-direct {v0}, Lcom/motorola/server/security/securevault/FacePolicy$$ExternalSyntheticLambda3;-><init>()V

    .line 40
    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->anyMatch(Ljava/util/function/Predicate;)Z

    move-result p0

    if-eqz p0, :cond_39

    const/4 v1, 0x1

    .line 38
    :cond_39
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$isFaceEnabled$0()Ljava/lang/Boolean;
    .registers 5

    .line 22
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getUserManager()Landroid/os/UserManager;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/motorola/server/security/securevault/utils/Utils;->getVaultProfileUserId(Landroid/os/UserManager;I)I

    move-result v0

    if-ltz v0, :cond_3a

    .line 23
    invoke-static {v0}, Lcom/motorola/server/security/securevault/utils/Utils;->isUserUnlockedInternal(I)Z

    move-result v2

    if-nez v2, :cond_25

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v2

    invoke-virtual {v2}, Lcom/motorola/server/security/securevault/Injector;->getPersistenceController()Lcom/motorola/server/security/securevault/PersistenceController;

    move-result-object v2

    const/16 v3, 0xe

    invoke-virtual {v2, v3}, Lcom/motorola/server/security/securevault/PersistenceController;->getInt(I)I

    move-result v2

    if-lez v2, :cond_3a

    .line 24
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

    .line 23
    :cond_3a
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public hasEnrolledFace()Z
    .registers 2

    .line 29
    new-instance v0, Lcom/motorola/server/security/securevault/FacePolicy$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lcom/motorola/server/security/securevault/FacePolicy$$ExternalSyntheticLambda2;-><init>(Lcom/motorola/server/security/securevault/FacePolicy;)V

    invoke-static {v0}, Lcom/motorola/server/security/securevault/invoker/SafeInvoker;->invokeWithClearCallingWithBooleanReturn(Lcom/motorola/server/security/securevault/invoker/Callable;)Z

    move-result p0

    return p0
.end method

.method public hasFaceId()Z
    .registers 2

    .line 36
    new-instance v0, Lcom/motorola/server/security/securevault/FacePolicy$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/motorola/server/security/securevault/FacePolicy$$ExternalSyntheticLambda1;-><init>(Lcom/motorola/server/security/securevault/FacePolicy;)V

    invoke-static {v0}, Lcom/motorola/server/security/securevault/invoker/SafeInvoker;->invokeWithClearCallingWithBooleanReturn(Lcom/motorola/server/security/securevault/invoker/Callable;)Z

    move-result p0

    return p0
.end method

.method public isFaceEnabled()Z
    .registers 2

    .line 21
    new-instance v0, Lcom/motorola/server/security/securevault/FacePolicy$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/motorola/server/security/securevault/FacePolicy$$ExternalSyntheticLambda0;-><init>(Lcom/motorola/server/security/securevault/FacePolicy;)V

    invoke-static {v0}, Lcom/motorola/server/security/securevault/invoker/SafeInvoker;->invokeWithClearCallingWithBooleanReturn(Lcom/motorola/server/security/securevault/invoker/Callable;)Z

    move-result p0

    return p0
.end method
