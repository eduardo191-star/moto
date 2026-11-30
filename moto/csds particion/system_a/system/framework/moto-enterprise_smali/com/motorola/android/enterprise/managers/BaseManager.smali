.class public Lcom/motorola/android/enterprise/managers/BaseManager;
.super Ljava/lang/Object;
.source "BaseManager.java"


# instance fields
.field private final mApplier:Lcom/motorola/android/enterprise/managers/appliers/PolicyApplier;

.field private final mAuthorizer:Lcom/motorola/android/enterprise/authorizer/Authorizer;

.field private final mContext:Landroid/content/Context;

.field private final mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

.field protected tag:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 5
    .param p1, "context"    # Landroid/content/Context;

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/motorola/android/enterprise/managers/BaseManager;->tag:Ljava/lang/String;

    .line 34
    iget-object v0, p0, Lcom/motorola/android/enterprise/managers/BaseManager;->tag:Ljava/lang/String;

    const-string v1, "Calling BaseManager constructor"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 36
    iput-object p1, p0, Lcom/motorola/android/enterprise/managers/BaseManager;->mContext:Landroid/content/Context;

    .line 39
    :try_start_16
    const-string v0, "mot_device_policy"

    .line 40
    invoke-static {v0}, Landroid/os/ServiceManager;->getServiceOrThrow(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    .line 39
    invoke-static {v0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService$Stub;->asInterface(Landroid/os/IBinder;)Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    move-result-object v0

    iput-object v0, p0, Lcom/motorola/android/enterprise/managers/BaseManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;
    :try_end_22
    .catch Landroid/os/ServiceManager$ServiceNotFoundException; {:try_start_16 .. :try_end_22} :catch_36

    .line 45
    nop

    .line 47
    new-instance v0, Lcom/motorola/android/enterprise/authorizer/Authorizer;

    iget-object v1, p0, Lcom/motorola/android/enterprise/managers/BaseManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-direct {v0, v1}, Lcom/motorola/android/enterprise/authorizer/Authorizer;-><init>(Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;)V

    iput-object v0, p0, Lcom/motorola/android/enterprise/managers/BaseManager;->mAuthorizer:Lcom/motorola/android/enterprise/authorizer/Authorizer;

    .line 48
    new-instance v0, Lcom/motorola/android/enterprise/managers/appliers/DefaultPolicyApplier;

    iget-object v1, p0, Lcom/motorola/android/enterprise/managers/BaseManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    invoke-direct {v0, v1}, Lcom/motorola/android/enterprise/managers/appliers/DefaultPolicyApplier;-><init>(Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;)V

    iput-object v0, p0, Lcom/motorola/android/enterprise/managers/BaseManager;->mApplier:Lcom/motorola/android/enterprise/managers/appliers/PolicyApplier;

    .line 49
    return-void

    .line 41
    :catch_36
    move-exception v0

    .line 42
    .local v0, "e":Landroid/os/ServiceManager$ServiceNotFoundException;
    const-string v1, "failed to get MOTO_DEVICE_POLICY_MANAGER_SERVICE"

    .line 43
    .local v1, "err":Ljava/lang/String;
    iget-object v2, p0, Lcom/motorola/android/enterprise/managers/BaseManager;->tag:Ljava/lang/String;

    invoke-static {v2, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 44
    new-instance v2, Lcom/motorola/android/enterprise/exceptions/UnavailableManagerException;

    invoke-direct {v2, v1}, Lcom/motorola/android/enterprise/exceptions/UnavailableManagerException;-><init>(Ljava/lang/String;)V

    throw v2
.end method


# virtual methods
.method protected getApplier()Lcom/motorola/android/enterprise/managers/appliers/PolicyApplier;
    .registers 2

    .line 64
    iget-object v0, p0, Lcom/motorola/android/enterprise/managers/BaseManager;->mApplier:Lcom/motorola/android/enterprise/managers/appliers/PolicyApplier;

    return-object v0
.end method

.method protected getAuthorizer()Lcom/motorola/android/enterprise/authorizer/Authorizer;
    .registers 2

    .line 56
    iget-object v0, p0, Lcom/motorola/android/enterprise/managers/BaseManager;->mAuthorizer:Lcom/motorola/android/enterprise/authorizer/Authorizer;

    return-object v0
.end method

.method protected getContext()Landroid/content/Context;
    .registers 2

    .line 60
    iget-object v0, p0, Lcom/motorola/android/enterprise/managers/BaseManager;->mContext:Landroid/content/Context;

    return-object v0
.end method

.method protected getMotoDevicePolicyManagerService()Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;
    .registers 2

    .line 52
    iget-object v0, p0, Lcom/motorola/android/enterprise/managers/BaseManager;->mService:Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;

    return-object v0
.end method
