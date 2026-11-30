.class public abstract Lcom/motorola/android/enterpriseinternal/managers/BaseInternalManager;
.super Ljava/lang/Object;
.source "BaseInternalManager.java"


# instance fields
.field private final mAuthorizer:Lcom/motorola/android/enterpriseinternal/authorizer/Authorizer;

.field private mMotoSecurityManagerService:Lcom/motorola/internal/security/IMotoSecurityManagerService;

.field protected tag:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 4

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/motorola/android/enterpriseinternal/managers/BaseInternalManager;->tag:Ljava/lang/String;

    .line 33
    :try_start_d
    const-string v0, "mot_security"

    .line 34
    invoke-static {v0}, Landroid/os/ServiceManager;->getServiceOrThrow(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    .line 33
    invoke-static {v0}, Lcom/motorola/internal/security/IMotoSecurityManagerService$Stub;->asInterface(Landroid/os/IBinder;)Lcom/motorola/internal/security/IMotoSecurityManagerService;

    move-result-object v0

    iput-object v0, p0, Lcom/motorola/android/enterpriseinternal/managers/BaseInternalManager;->mMotoSecurityManagerService:Lcom/motorola/internal/security/IMotoSecurityManagerService;
    :try_end_19
    .catch Landroid/os/ServiceManager$ServiceNotFoundException; {:try_start_d .. :try_end_19} :catch_24

    .line 40
    nop

    .line 41
    new-instance v0, Lcom/motorola/android/enterpriseinternal/authorizer/Authorizer;

    iget-object v1, p0, Lcom/motorola/android/enterpriseinternal/managers/BaseInternalManager;->mMotoSecurityManagerService:Lcom/motorola/internal/security/IMotoSecurityManagerService;

    invoke-direct {v0, v1}, Lcom/motorola/android/enterpriseinternal/authorizer/Authorizer;-><init>(Lcom/motorola/internal/security/IMotoSecurityManagerService;)V

    iput-object v0, p0, Lcom/motorola/android/enterpriseinternal/managers/BaseInternalManager;->mAuthorizer:Lcom/motorola/android/enterpriseinternal/authorizer/Authorizer;

    .line 42
    return-void

    .line 35
    :catch_24
    move-exception v0

    .line 36
    .local v0, "e":Landroid/os/ServiceManager$ServiceNotFoundException;
    const-string v1, "failed to get either MOTO_SECURITY_MANAGER_SERVICE or MOTO_DEVICE_POLICY_MANAGER_SERVICE"

    .line 38
    .local v1, "err":Ljava/lang/String;
    iget-object v2, p0, Lcom/motorola/android/enterpriseinternal/managers/BaseInternalManager;->tag:Ljava/lang/String;

    invoke-static {v2, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 39
    new-instance v2, Lcom/motorola/android/enterpriseinternal/exceptions/UnavailableInternalManagerException;

    invoke-direct {v2, v1}, Lcom/motorola/android/enterpriseinternal/exceptions/UnavailableInternalManagerException;-><init>(Ljava/lang/String;)V

    throw v2
.end method


# virtual methods
.method protected getAuthorizer()Lcom/motorola/android/enterpriseinternal/authorizer/Authorizer;
    .registers 2

    .line 49
    iget-object v0, p0, Lcom/motorola/android/enterpriseinternal/managers/BaseInternalManager;->mAuthorizer:Lcom/motorola/android/enterpriseinternal/authorizer/Authorizer;

    return-object v0
.end method

.method protected getMotoSecurityManagerService()Lcom/motorola/internal/security/IMotoSecurityManagerService;
    .registers 2

    .line 45
    iget-object v0, p0, Lcom/motorola/android/enterpriseinternal/managers/BaseInternalManager;->mMotoSecurityManagerService:Lcom/motorola/internal/security/IMotoSecurityManagerService;

    return-object v0
.end method
